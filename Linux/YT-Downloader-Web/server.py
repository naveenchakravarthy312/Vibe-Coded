#!/usr/bin/env python3
"""
Headless LAN Web Server for YT-Downloader.

Zero external web-framework dependencies (uses Python stdlib ThreadingHTTPServer
+ Server-Sent Events) so it deploys effortlessly on any headless Linux server
with only Python 3, yt-dlp, and ffmpeg.

Usage:
    python3 server.py                        # listens on 0.0.0.0:8080
    python3 server.py --port 9000 --default-dir /srv/music
    python3 server.py --root-dir /srv/media --token mysecret
"""

from __future__ import annotations

import argparse
import hmac
import json
import mimetypes
import os
import queue
import signal
import socket
import sys
import urllib.parse
from http import HTTPStatus
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from typing import Any

from engine import DEFAULT_DESTINATION, DownloadManager

BASE_DIR = Path(__file__).resolve().parent
STATIC_DIR = BASE_DIR / "static"


def get_lan_addresses() -> list[str]:
    """Best-effort discovery of non-loopback IPv4 LAN addresses for startup hints."""
    addrs: list[str] = []
    # Primary outbound interface trick (no packets actually sent)
    try:
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
            s.connect(("192.0.2.1", 80))
            ip = s.getsockname()[0]
            if ip and not ip.startswith("127."):
                addrs.append(ip)
    except OSError:
        pass

    try:
        hostname = socket.gethostname()
        for info in socket.getaddrinfo(hostname, None, socket.AF_INET):
            ip = info[4][0]
            if ip and not ip.startswith("127.") and ip not in addrs:
                addrs.append(ip)
    except OSError:
        pass

    return addrs


class YtDownloaderHTTPServer(ThreadingHTTPServer):
    daemon_threads = True
    allow_reuse_address = True

    def __init__(
        self,
        server_address: tuple[str, int],
        handler_cls: type[BaseHTTPRequestHandler],
        manager: DownloadManager,
        auth_token: str = "",
    ) -> None:
        super().__init__(server_address, handler_cls)
        self.manager = manager
        self.auth_token = auth_token

    def server_close(self) -> None:
        try:
            self.manager.shutdown()
        finally:
            super().server_close()


class YtDownloaderRequestHandler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, format: str, *args: Any) -> None:  # noqa: A002
        # Keep server stdout concise (only errors or explicit startup logs)
        if args and len(args) >= 2 and str(args[1]).startswith(("4", "5")):
            sys.stderr.write(f"[http] {self.address_string()} - {format % args}\n")

    @property
    def manager(self) -> DownloadManager:
        return self.server.manager  # type: ignore[attr-defined]

    @property
    def auth_token(self) -> str:
        return self.server.auth_token  # type: ignore[attr-defined]

    # -------------------------------------------------------------------
    # Auth & Response Helpers
    # -------------------------------------------------------------------
    def _is_authorized(self, query: dict[str, list[str]]) -> bool:
        expected = self.auth_token
        if not expected:
            return True
        auth_hdr = self.headers.get("Authorization", "")
        cand = ""
        if auth_hdr.lower().startswith("bearer "):
            cand = auth_hdr[7:].strip()
        if not cand:
            cand = (self.headers.get("X-Auth-Token") or "").strip()
        if not cand:
            cand = (query.get("token") or [""])[0].strip()
        return bool(cand) and hmac.compare_digest(cand, expected)

    def _send_json(self, status: int, data: dict[str, Any]) -> None:
        body = json.dumps(data, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(body)

    def _send_bytes(self, status: int, body: bytes, content_type: str, cache: str = "no-cache") -> None:
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", cache)
        self.end_headers()
        self.wfile.write(body)

    def _read_json_body(self) -> dict[str, Any]:
        try:
            length = int(self.headers.get("Content-Length") or "0")
        except ValueError:
            length = 0
        if length <= 0:
            return {}
        if length > 2 * 1024 * 1024:
            raise ValueError("Request body too large.")
        raw = self.rfile.read(length)
        data = json.loads(raw.decode("utf-8"))
        if not isinstance(data, dict):
            raise ValueError("JSON body must be an object.")
        return data

    # -------------------------------------------------------------------
    # Static Asset Serving
    # -------------------------------------------------------------------
    def _serve_static(self, rel_path: str) -> None:
        if rel_path in ("", "/"):
            rel_path = "index.html"
        target = (STATIC_DIR / rel_path.lstrip("/")).resolve()
        static_root = STATIC_DIR.resolve()
        if target != static_root and static_root not in target.parents:
            self._send_json(HTTPStatus.FORBIDDEN, {"ok": False, "error": "Forbidden"})
            return
        if not target.is_file():
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})
            return
        mime, _ = mimetypes.guess_type(str(target))
        ctype = mime or "application/octet-stream"
        if ctype.startswith(("text/", "application/javascript")):
            ctype = f"{ctype}; charset=utf-8"
        self._send_bytes(HTTPStatus.OK, target.read_bytes(), ctype)

    # -------------------------------------------------------------------
    # SSE Live Event Stream
    # -------------------------------------------------------------------
    def _handle_sse(self) -> None:
        self.send_response(HTTPStatus.OK)
        self.send_header("Content-Type", "text/event-stream; charset=utf-8")
        self.send_header("Cache-Control", "no-cache, no-transform")
        self.send_header("Connection", "keep-alive")
        self.send_header("X-Accel-Buffering", "no")
        self.end_headers()

        def write_event(name: str, payload: dict[str, Any]) -> None:
            data_str = json.dumps(payload, ensure_ascii=False)
            chunk = f"event: {name}\ndata: {data_str}\n\n".encode("utf-8")
            self.wfile.write(chunk)
            self.wfile.flush()

        sub_q = self.manager.subscribe()
        try:
            write_event("snapshot", self.manager.get_snapshot())
            while True:
                try:
                    ev_name, ev_payload = sub_q.get(timeout=20.0)
                    write_event(ev_name, ev_payload)
                except queue.Empty:
                    self.wfile.write(b": keepalive\n\n")
                    self.wfile.flush()
        except (BrokenPipeError, ConnectionResetError, ConnectionAbortedError, OSError):
            pass
        finally:
            self.manager.unsubscribe(sub_q)

    # -------------------------------------------------------------------
    # Media File Download / Streaming (with Range support)
    # -------------------------------------------------------------------
    def _handle_file_download(self, query: dict[str, list[str]]) -> None:
        raw_path = (query.get("path") or [""])[0]
        download_flag = (query.get("download") or ["0"])[0] == "1"
        try:
            file_path = self.manager.resolve_media_file(raw_path)
        except ValueError as e:
            self._send_json(HTTPStatus.FORBIDDEN, {"ok": False, "error": str(e)})
            return
        except FileNotFoundError as e:
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": str(e)})
            return

        file_size = file_path.stat().st_size
        mime, _ = mimetypes.guess_type(str(file_path))
        ctype = mime or "application/octet-stream"
        encoded_name = urllib.parse.quote(file_path.name)
        disp_kind = "attachment" if download_flag else "inline"

        range_hdr = self.headers.get("Range")
        start = 0
        end = file_size - 1
        status = HTTPStatus.OK

        if range_hdr and range_hdr.startswith("bytes=") and file_size > 0:
            try:
                spec = range_hdr[6:].split(",")[0].strip()
                start_s, end_s = spec.split("-", 1)
                if start_s == "":
                    suffix_len = int(end_s)
                    start = max(0, file_size - suffix_len)
                else:
                    start = int(start_s)
                    if end_s:
                        end = min(file_size - 1, int(end_s))
                if start < 0 or start > end or start >= file_size:
                    self.send_response(HTTPStatus.REQUESTED_RANGE_NOT_SATISFIABLE)
                    self.send_header("Content-Range", f"bytes */{file_size}")
                    self.send_header("Content-Length", "0")
                    self.end_headers()
                    return
                status = HTTPStatus.PARTIAL_CONTENT
            except ValueError:
                start = 0
                end = file_size - 1
                status = HTTPStatus.OK

        content_len = (end - start + 1) if file_size > 0 else 0
        self.send_response(status)
        self.send_header("Content-Type", ctype)
        self.send_header("Accept-Ranges", "bytes")
        self.send_header("Content-Disposition", f"{disp_kind}; filename*=UTF-8''{encoded_name}")
        if status == HTTPStatus.PARTIAL_CONTENT:
            self.send_header("Content-Range", f"bytes {start}-{end}/{file_size}")
        self.send_header("Content-Length", str(content_len))
        self.end_headers()

        if content_len <= 0:
            return

        try:
            with file_path.open("rb") as f:
                f.seek(start)
                remaining = content_len
                while remaining > 0:
                    chunk = f.read(min(65536, remaining))
                    if not chunk:
                        break
                    self.wfile.write(chunk)
                    remaining -= len(chunk)
        except (BrokenPipeError, ConnectionResetError, ConnectionAbortedError, OSError):
            pass

    # -------------------------------------------------------------------
    # HTTP Method Routing
    # -------------------------------------------------------------------
    def do_GET(self) -> None:  # noqa: N802
        parsed = urllib.parse.urlparse(self.path)
        path = parsed.path
        query = urllib.parse.parse_qs(parsed.query)

        if path == "/" or path == "/index.html":
            self._serve_static("index.html")
            return
        if path == "/favicon.ico":
            if (STATIC_DIR / "icon.png").is_file():
                self._serve_static("icon.png")
            else:
                self._send_bytes(HTTPStatus.NO_CONTENT, b"", "image/png")
            return
        if path.startswith("/static/"):
            self._serve_static(path[len("/static/"):])
            return

        if path.startswith("/api/"):
            if not self._is_authorized(query):
                self._send_json(HTTPStatus.UNAUTHORIZED, {"ok": False, "error": "Authentication token required."})
                return

            if path == "/api/state":
                self._send_json(HTTPStatus.OK, {"ok": True, **self.manager.get_snapshot()})
                return
            if path == "/api/events":
                self._handle_sse()
                return
            if path == "/api/fs":
                raw_dir = (query.get("path") or [""])[0]
                try:
                    listing = self.manager.list_directory(raw_dir)
                    self._send_json(HTTPStatus.OK, {"ok": True, **listing})
                except (ValueError, PermissionError, OSError) as e:
                    self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
                return
            if path == "/api/library":
                query_url = (query.get("url") or [""])[0]
                lib = self.manager.get_library_index(query_url=query_url)
                self._send_json(HTTPStatus.OK, {"ok": True, **lib})
                return
            if path == "/api/playback":
                self._send_json(HTTPStatus.OK, {"ok": True, "playback": self.manager.get_playback_state()})
                return
            if path == "/api/file":
                self._handle_file_download(query)
                return

        self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})

    def do_POST(self) -> None:  # noqa: N802
        parsed = urllib.parse.urlparse(self.path)
        path = parsed.path
        query = urllib.parse.parse_qs(parsed.query)

        if not path.startswith("/api/"):
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})
            return

        if not self._is_authorized(query):
            self._send_json(HTTPStatus.UNAUTHORIZED, {"ok": False, "error": "Authentication token required."})
            return

        try:
            body = self._read_json_body()
        except Exception as e:
            self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": f"Invalid JSON: {e}"})
            return

        if path == "/api/download":
            ok, msg = self.manager.start_download(
                url=str(body.get("url") or ""),
                output_dir=str(body.get("output_dir") or ""),
                format_choice=str(body.get("format_choice") or ""),
                download_playlist=bool(body.get("download_playlist", True)),
                number_playlist=bool(body.get("number_playlist", True)),
                sync_mode=bool(body.get("sync_mode", True)),
            )
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/cancel":
            ok, msg = self.manager.cancel_download()
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/logs/clear":
            self.manager.clear_logs()
            self._send_json(HTTPStatus.OK, {"ok": True})
            return

        if path == "/api/fs/mkdir":
            parent = str(body.get("parent") or "")
            name = str(body.get("name") or "")
            try:
                created = self.manager.create_directory(parent, name)
                self._send_json(HTTPStatus.OK, {"ok": True, **created})
            except (ValueError, PermissionError, OSError) as e:
                self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
            return

        if path == "/api/settings":
            ok, msg = self.manager.update_settings(
                auto_sync_enabled=body.get("auto_sync_enabled"),
                interval_minutes=body.get("interval_minutes"),
                default_format=body.get("default_format"),
                default_dir=body.get("default_dir"),
                cookies_browser=body.get("cookies_browser"),
                cookies_file=body.get("cookies_file"),
            )
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/cookies":
            ok, msg = self.manager.save_uploaded_cookies(
                content=str(body.get("content") or ""),
                filename=str(body.get("filename") or "cookies.txt"),
            )
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/cookies/clear":
            ok, msg = self.manager.clear_cookies_file()
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/playback":
            ok, msg, pb = self.manager.update_playback_state(body)
            resp: dict[str, Any] = {"ok": ok, "message": msg}
            if pb is not None:
                resp["playback"] = pb
            if not ok:
                resp["error"] = msg
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, resp)
            return

        if path == "/api/managed/add":
            ok, msg, entry = self.manager.add_managed_playlist(
                name=str(body.get("name") or ""),
                url=str(body.get("url") or ""),
                output_dir=str(body.get("output_dir") or ""),
                format_choice=str(body.get("format_choice") or ""),
                prune_removed=bool(body.get("prune_removed", True)),
                enabled=bool(body.get("enabled", True)),
            )
            payload: dict[str, Any] = {"ok": ok, "message": msg}
            if entry is not None:
                payload["playlist"] = entry
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, payload)
            return

        if path == "/api/managed/update":
            ok, msg = self.manager.update_managed_playlist(str(body.get("id") or ""), body)
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/managed/delete":
            ok, msg = self.manager.delete_managed_playlist(str(body.get("id") or ""))
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        if path == "/api/managed/sync":
            ok, msg = self.manager.sync_managed_playlists(
                playlist_id=str(body.get("id") or "").strip() or None,
                all_enabled=bool(body.get("all", False)),
                trigger="manual",
            )
            self._send_json(HTTPStatus.OK if ok else HTTPStatus.BAD_REQUEST, {"ok": ok, "message": msg})
            return

        self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Headless LAN Web Server for YT-Downloader (yt-dlp + Smart Playlist Sync)."
    )
    parser.add_argument(
        "--host",
        default=os.environ.get("YTDLP_WEB_HOST", "0.0.0.0"),
        help="Bind interface (default: 0.0.0.0 for LAN access).",
    )
    parser.add_argument(
        "--port",
        type=int,
        default=int(os.environ.get("YTDLP_WEB_PORT", "8080")),
        help="TCP port to listen on (default: 8080).",
    )
    parser.add_argument(
        "--default-dir",
        default=os.environ.get("YTDLP_WEB_DIR", ""),
        help=f"Initial default download folder (fallback: {DEFAULT_DESTINATION}).",
    )
    parser.add_argument(
        "--root-dir",
        default=os.environ.get("YTDLP_WEB_ROOT", ""),
        help="Optional root directory jail restricting browsing/downloads to this tree.",
    )
    parser.add_argument(
        "--config",
        default=os.environ.get("YTDLP_WEB_CONFIG", ""),
        help="Path to state.json persistence file.",
    )
    parser.add_argument(
        "--token",
        default=os.environ.get("YTDLP_WEB_TOKEN", ""),
        help="Optional shared secret token for LAN access.",
    )
    parser.add_argument(
        "--cookies-file",
        default=os.environ.get("YTDLP_COOKIES_FILE", ""),
        help="Optional path to a Netscape cookies.txt file for YouTube authentication.",
    )
    parser.add_argument(
        "--cookies-browser",
        default=os.environ.get("YTDLP_COOKIES_BROWSER", ""),
        help="Optional browser for yt-dlp --cookies-from-browser (e.g. auto, firefox, chrome, brave).",
    )
    return parser.parse_args(argv)


def create_server(
    host: str = "0.0.0.0",
    port: int = 8080,
    default_dir: str | None = None,
    root_dir: Path | None = None,
    config_path: Path | None = None,
    auth_token: str = "",
    default_cookies_browser: str = "",
    default_cookies_file: str = "",
) -> YtDownloaderHTTPServer:
    manager = DownloadManager(
        config_path=config_path,
        default_dir=default_dir or None,
        root_dir=root_dir,
        default_cookies_browser=default_cookies_browser,
        default_cookies_file=default_cookies_file,
    )
    return YtDownloaderHTTPServer((host, port), YtDownloaderRequestHandler, manager, auth_token=auth_token)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)
    config_path = Path(args.config).expanduser() if args.config else None
    root_dir = Path(args.root_dir).expanduser() if args.root_dir else None

    server = create_server(
        host=args.host,
        port=args.port,
        default_dir=args.default_dir or None,
        root_dir=root_dir,
        config_path=config_path,
        auth_token=args.token,
        default_cookies_browser=args.cookies_browser,
        default_cookies_file=args.cookies_file,
    )

    def _shutdown_handler(signum: int, _frame: Any) -> None:
        print(f"\nReceived signal {signum}, shutting down…", flush=True)
        # shutdown() must be called from another thread to avoid deadlocking serve_forever
        import threading

        threading.Thread(target=server.shutdown, daemon=True).start()

    signal.signal(signal.SIGINT, _shutdown_handler)
    signal.signal(signal.SIGTERM, _shutdown_handler)

    actual_port = server.server_address[1]
    print(f"YT-Downloader Web Server listening on {args.host}:{actual_port}", flush=True)
    print(f"  Local:   http://localhost:{actual_port}", flush=True)
    if args.host in ("0.0.0.0", "::", ""):
        for ip in get_lan_addresses():
            print(f"  Network: http://{ip}:{actual_port}", flush=True)
    if root_dir:
        print(f"  Root:    {root_dir.resolve()}", flush=True)
    if args.token:
        print("  Auth:    token required", flush=True)

    try:
        server.serve_forever()
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
