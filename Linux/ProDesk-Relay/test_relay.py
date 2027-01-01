#!/usr/bin/env python3
"""Comprehensive stdlib test suite for ProDesk Relay."""

from __future__ import annotations

import base64
import json
import os
import socket
import tempfile
import threading
import unittest
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timedelta, timezone
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from unittest import mock

import server as relay


def _build_multipart(fields: dict[str, str], file_tuple: tuple[str, str, bytes] | None = None) -> tuple[str, bytes]:
    boundary = "----ProDeskRelayTestBoundary7MA4YWxkTrZu0gW"
    parts: list[bytes] = []
    for k, v in fields.items():
        parts.append(
            f"--{boundary}\r\n"
            f'Content-Disposition: form-data; name="{k}"\r\n\r\n'
            f"{v}\r\n".encode("utf-8")
        )
    if file_tuple is not None:
        fname, ctype, data = file_tuple
        parts.append(
            f"--{boundary}\r\n"
            f'Content-Disposition: form-data; name="file"; filename="{fname}"\r\n'
            f"Content-Type: {ctype}\r\n\r\n".encode("utf-8")
            + data
            + b"\r\n"
        )
    parts.append(f"--{boundary}--\r\n".encode("utf-8"))
    return f"multipart/form-data; boundary={boundary}", b"".join(parts)


class HelperUnitTests(unittest.TestCase):
    def test_wol_magic_packet_builder(self) -> None:
        for mac in ("aa:bb:cc:dd:ee:ff", "AA-BB-CC-DD-EE-FF", "aabb.ccdd.eeff", "AABBCCDDEEFF"):
            pkt = relay.build_magic_packet(mac)
            self.assertEqual(len(pkt), 102)
            self.assertEqual(pkt[:6], b"\xff" * 6)
            expected_mac = bytes.fromhex("aabbccddeeff")
            self.assertEqual(pkt[6:], expected_mac * 16)

        with self.assertRaises(ValueError):
            relay.build_magic_packet("not-a-mac")
        with self.assertRaises(ValueError):
            relay.build_magic_packet("AA:BB:CC:DD:EE")

    def test_send_magic_packet_socket(self) -> None:
        sent: list[tuple[bytes, tuple[str, int]]] = []

        class DummySock:
            def __enter__(self) -> "DummySock":
                return self

            def __exit__(self, *_args: object) -> None:
                return None

            def setsockopt(self, level: int, opt: int, val: int) -> None:
                self.broadcast = (level, opt, val)

            def sendto(self, data: bytes, addr: tuple[str, int]) -> int:
                sent.append((data, addr))
                return len(data)

        with mock.patch.object(socket, "socket", return_value=DummySock()):
            mac, bcast = relay.send_magic_packet("11-22-33-44-55-66", "192.168.2.255")

        self.assertEqual(mac, "11:22:33:44:55:66")
        self.assertEqual(bcast, "192.168.2.255")
        self.assertEqual(len(sent), 1)
        self.assertEqual(len(sent[0][0]), 102)
        self.assertEqual(sent[0][1], ("192.168.2.255", 9))

    def test_sanitize_filename_and_urls(self) -> None:
        self.assertEqual(relay.sanitize_filename("../../etc/passwd"), "passwd")
        self.assertEqual(relay.sanitize_filename("C:\\temp\\notes.txt"), "notes.txt")
        self.assertEqual(relay.sanitize_filename(".."), "file")
        self.assertTrue(relay.is_youtube_url("https://music.youtube.com/watch?v=abc123"))
        self.assertTrue(relay.is_youtube_url("https://youtu.be/abc123"))
        self.assertFalse(relay.is_youtube_url("https://example.com/watch?v=abc123"))
        self.assertFalse(relay.is_http_url("javascript:alert(1)"))


class RelayServerTests(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        self.data_dir = Path(self.tmp.name) / "relay-data"
        self.srv = relay.create_server(
            host="127.0.0.1",
            port=0,
            data_dir=self.data_dir,
            auth_token="",
            retention_days=14,
            done_retention_hours=24,
            max_upload_mb=1,
            ytdlp_url="",
            enable_background_threads=False,
        )
        self.port = self.srv.server_address[1]
        self.base = f"http://127.0.0.1:{self.port}"
        self.thread = threading.Thread(target=self.srv.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self) -> None:
        self.srv.shutdown()
        self.srv.server_close()
        self.thread.join(timeout=3)
        self.tmp.cleanup()

    def _req(
        self,
        method: str,
        path: str,
        body: bytes | None = None,
        headers: dict[str, str] | None = None,
    ) -> tuple[int, dict[str, str], bytes]:
        req = urllib.request.Request(
            f"{self.base}{path}",
            data=body,
            headers=headers or {},
            method=method,
        )
        try:
            with urllib.request.urlopen(req, timeout=5) as resp:
                return resp.status, dict(resp.headers), resp.read()
        except urllib.error.HTTPError as e:
            return e.code, dict(e.headers), e.read()

    def _json_req(
        self,
        method: str,
        path: str,
        payload: dict | None = None,
        headers: dict[str, str] | None = None,
    ) -> tuple[int, dict]:
        hdrs = dict(headers or {})
        raw = None
        if payload is not None:
            raw = json.dumps(payload).encode("utf-8")
            hdrs["Content-Type"] = "application/json"
        status, _, body = self._req(method, path, raw, hdrs)
        return status, json.loads(body.decode("utf-8"))

    def test_crud_and_target_filtering(self) -> None:
        st, created_hp = self._json_req("POST", "/api/items", {
            "content": "remember to reboot router",
            "sender_device": "MacBook Air",
            "target_device": "hphouse",
        })
        self.assertEqual(st, 201)
        hp_id = created_hp["item"]["id"]
        self.assertEqual(created_hp["item"]["kind"], "text")

        st, created_url = self._json_req("POST", "/api/items", {
            "content": "https://music.youtube.com/watch?v=dQw4w9WgXcQ",
            "sender_device": "Redmi Note 13",
            "target_device": "Any / Shared",
        })
        self.assertEqual(st, 201)
        self.assertEqual(created_url["item"]["kind"], "url")
        self.assertTrue(created_url["item"]["is_youtube"])

        # Strict target filter
        st, data = self._json_req("GET", "/api/items?target=hphouse&include_done=0")
        self.assertEqual(st, 200)
        self.assertEqual([i["id"] for i in data["items"]], [hp_id])

        # Target + shared filter
        st, data = self._json_req("GET", "/api/items?target=hphouse&include_shared=1&include_done=0")
        self.assertEqual(st, 200)
        self.assertEqual(len(data["items"]), 2)

        # Mark done & verify include_done=0 excludes it
        st, done_resp = self._json_req("POST", f"/api/items/{hp_id}/done", {"done": True})
        self.assertEqual(st, 200)
        self.assertTrue(done_resp["item"]["done"])

        st, data = self._json_req("GET", "/api/items?target=hphouse&include_done=0")
        self.assertEqual(len(data["items"]), 0)
        st, data = self._json_req("GET", "/api/items?target=hphouse&include_done=1")
        self.assertEqual(len(data["items"]), 1)

        # Pin toggle
        st, pin_resp = self._json_req("POST", f"/api/items/{hp_id}/pin", {"pinned": True})
        self.assertEqual(st, 200)
        self.assertTrue(pin_resp["item"]["pinned"])
        self.assertIsNone(pin_resp["item"]["expires_at"])

        # Search
        st, search_resp = self._json_req("GET", "/api/items?q=router")
        self.assertEqual(len(search_resp["items"]), 1)
        self.assertEqual(search_resp["items"][0]["id"], hp_id)

        # Delete
        st, _ = self._json_req("DELETE", f"/api/items/{hp_id}")
        self.assertEqual(st, 200)
        st, _ = self._json_req("DELETE", f"/api/items/{hp_id}")
        self.assertEqual(st, 404)

    def test_pin_and_expiry_cleanup(self) -> None:
        item_keep = self.srv.store.create_item(content="keep me pinned", target_device="hphouse", pinned=True)
        item_drop = self.srv.store.create_item(
            content="old file",
            target_device="hphouse",
            file_name="old.txt",
            file_bytes=b"hello expiry",
            file_mime="text/plain",
        )
        old_row = self.srv.store._conn.execute(
            "SELECT file_stored FROM items WHERE id = ?", (item_drop["id"],)
        ).fetchone()
        old_path = self.srv.store.uploads_dir / old_row["file_stored"]
        self.assertTrue(old_path.is_file())

        # Backdate expiry in DB to simulate elapsed retention window
        past = relay.iso_utc(datetime.now(timezone.utc) - timedelta(days=30))
        self.srv.store._conn.execute("UPDATE items SET expires_at = ? WHERE id = ?", (past, item_drop["id"]))
        self.srv.store._conn.commit()

        stats = self.srv.store.cleanup_expired(force=True)
        self.assertEqual(stats["removed_items"], 1)
        self.assertEqual(stats["removed_files"], 1)
        self.assertFalse(old_path.exists())
        self.assertIsNotNone(self.srv.store.get_item(item_keep["id"]))
        self.assertIsNone(self.srv.store.get_item(item_drop["id"]))

    def test_multipart_and_base64_file_upload_download_and_size_guard(self) -> None:
        payload_bytes = b"\x89PNG\r\n\x1a\nfake-png-content-1234"
        ctype, body = _build_multipart(
            {"content": "screenshot note", "sender_device": "MacBook Air", "target_device": "Redmi Note 13"},
            ("../../evil/snap.png", "image/png", payload_bytes),
        )
        st, _hdrs, raw = self._req("POST", "/api/items", body, {"Content-Type": ctype})
        self.assertEqual(st, 201)
        item = json.loads(raw.decode("utf-8"))["item"]
        self.assertEqual(item["kind"], "file")
        self.assertEqual(item["file_name"], "snap.png")
        self.assertTrue(item["is_image"])

        # Download as attachment (default)
        st, hdrs, dl_bytes = self._req("GET", f"/api/files/{item['id']}")
        self.assertEqual(st, 200)
        self.assertEqual(dl_bytes, payload_bytes)
        self.assertIn("attachment", hdrs.get("Content-Disposition", ""))
        self.assertEqual(hdrs.get("X-Content-Type-Options"), "nosniff")

        # Inline allowed for safe raster image
        st, hdrs, _ = self._req("GET", f"/api/files/{item['id']}?inline=1")
        self.assertEqual(st, 200)
        self.assertIn("inline", hdrs.get("Content-Disposition", ""))

        # Base64 JSON upload of HTML must NEVER serve inline
        html_b64 = base64.b64encode(b"<script>alert(1)</script>").decode("ascii")
        st, html_resp = self._json_req("POST", "/api/items", {
            "sender_device": "Test",
            "target_device": "Any / Shared",
            "file_name": "evil.html",
            "file_mime": "text/html",
            "file_data_base64": html_b64,
        })
        self.assertEqual(st, 201)
        html_id = html_resp["item"]["id"]
        st, hdrs, _ = self._req("GET", f"/api/files/{html_id}?inline=1")
        self.assertEqual(st, 200)
        self.assertIn("attachment", hdrs.get("Content-Disposition", ""))

        # Upload exceeding 1 MB guard returns 413
        big_data = b"x" * (1024 * 1024 + 1024)
        ctype2, big_body = _build_multipart(
            {"target_device": "hphouse"},
            ("huge.bin", "application/octet-stream", big_data),
        )
        st, _hdrs, _ = self._req("POST", "/api/items", big_body, {"Content-Type": ctype2})
        self.assertEqual(st, 413)

    def test_path_traversal_safety(self) -> None:
        # Static traversal blocked
        for bad in ("/static/../../etc/passwd", "/static/%2e%2e/%2e%2e/etc/passwd"):
            st, _hdrs, _ = self._req("GET", bad)
            self.assertIn(st, (403, 404))

        # File API traversal blocked
        st, _hdrs, _ = self._req("GET", "/api/files/..%2f..%2fetc%2fpasswd")
        self.assertIn(st, (400, 403, 404))

        # Direct DB tampering with escaping filename must be rejected
        secret_outside = Path(self.tmp.name) / "secret.txt"
        secret_outside.write_text("top-secret", encoding="utf-8")
        self.srv.store._conn.execute(
            """
            INSERT INTO items (id, kind, content, sender_device, target_device,
                file_name, file_stored, file_mime, file_size, pinned, done, created_at)
            VALUES ('badfile1', 'file', '', 'x', 'Any / Shared', 'secret.txt', '../secret.txt', 'text/plain', 10, 0, 0, '2026-01-01T00:00:00Z')
            """
        )
        self.srv.store._conn.commit()
        st, _hdrs, _ = self._req("GET", "/api/files/badfile1")
        self.assertEqual(st, 403)

    def test_device_crud_and_wake_endpoint(self) -> None:
        st, resp = self._json_req("POST", "/api/devices", {
            "name": "Office PC",
            "ip": "192.168.2.99",
            "mac": "aa-bb-cc-11-22-33",
            "broadcast": "192.168.2.255",
        })
        self.assertEqual(st, 200)
        dev = resp["device"]
        self.assertEqual(dev["mac"], "AA:BB:CC:11:22:33")
        self.assertTrue(dev["can_wake"])

        with mock.patch.object(relay, "send_magic_packet", return_value=("AA:BB:CC:11:22:33", "192.168.2.255")) as m_wol:
            st, wake_resp = self._json_req("POST", f"/api/devices/{dev['id']}/wake", {})
            self.assertEqual(st, 200)
            self.assertTrue(wake_resp["ok"])
            m_wol.assert_called_once_with("AA:BB:CC:11:22:33", "192.168.2.255")

        # Cannot delete shared bucket
        st, _ = self._json_req("DELETE", "/api/devices/shared")
        self.assertEqual(st, 400)

        st, _ = self._json_req("DELETE", f"/api/devices/{dev['id']}")
        self.assertEqual(st, 200)

    def test_sse_initial_snapshot(self) -> None:
        self.srv.store.create_item(content="hello sse", target_device="hphouse")
        req = urllib.request.Request(f"{self.base}/api/events")
        with urllib.request.urlopen(req, timeout=5) as resp:
            self.assertEqual(resp.status, 200)
            self.assertIn("text/event-stream", resp.headers.get("Content-Type", ""))
            lines: list[str] = []
            while True:
                line = resp.readline().decode("utf-8")
                if not line or line == "\n":
                    break
                lines.append(line.strip())
            self.assertIn("event: snapshot", lines)
            data_line = next(l for l in lines if l.startswith("data: "))
            snap = json.loads(data_line[6:])
            self.assertIn("items", snap)
            self.assertIn("devices", snap)
            self.assertEqual(snap["items"][0]["content"], "hello sse")

    def test_ytdlp_forwarding(self) -> None:
        received: list[dict] = []

        class MockYtdlp(BaseHTTPRequestHandler):
            def log_message(self, *_args: object) -> None:
                return None

            def do_GET(self) -> None:  # noqa: N802
                if self.path == "/api/state":
                    body = json.dumps({
                        "ok": True,
                        "state": {
                            "last_output_dir": "/home/prodesk/media/Music",
                            "last_format": "Audio Only (MP3 320kbps)",
                            "settings": {
                                "default_dir": "/home/prodesk/media/Music",
                                "default_format": "Audio Only (MP3 320kbps)",
                            },
                        },
                    }).encode("utf-8")
                    self.send_response(200)
                else:
                    body = json.dumps({"ok": False, "error": "Not found"}).encode("utf-8")
                    self.send_response(404)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)

            def do_POST(self) -> None:  # noqa: N802
                length = int(self.headers.get("Content-Length") or "0")
                payload = json.loads(self.rfile.read(length).decode("utf-8"))
                received.append(payload)
                if not payload.get("output_dir") or not payload.get("format_choice"):
                    body = json.dumps({"ok": False, "error": "Missing defaults"}).encode("utf-8")
                    self.send_response(400)
                else:
                    body = json.dumps({"ok": True, "message": "Queued"}).encode("utf-8")
                    self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)

        mock_srv = HTTPServer(("127.0.0.1", 0), MockYtdlp)
        mock_thread = threading.Thread(target=mock_srv.serve_forever, daemon=True)
        mock_thread.start()
        try:
            mock_url = f"http://127.0.0.1:{mock_srv.server_address[1]}"
            self.srv.store.update_settings({"ytdlp_url": mock_url})
            item = self.srv.store.create_item(
                content="https://music.youtube.com/watch?v=abc123",
                target_device="Any / Shared",
            )
            st, resp = self._json_req("POST", f"/api/items/{item['id']}/ytdlp", {})
            self.assertEqual(st, 200)
            self.assertTrue(resp["ok"])
            self.assertEqual(received[0]["url"], "https://music.youtube.com/watch?v=abc123")
            self.assertEqual(received[0]["output_dir"], "/home/prodesk/media/Music")
            self.assertEqual(received[0]["format_choice"], "Audio Only (MP3 320kbps)")
            self.assertFalse(received[0]["download_playlist"])
        finally:
            mock_srv.shutdown()
            mock_srv.server_close()
            mock_thread.join(timeout=3)


    def test_screentime_upsert_idempotency_aggregation_and_sse(self) -> None:
        sub_q = self.srv.store.subscribe()
        try:
            payload = {
                "device_name": "hphouse",
                "source": "vibewatch",
                "days": [
                    {
                        "date": "2026-12-30",
                        "total_seconds": 3600,
                        "afk_seconds": 600,
                        "hourly": [0] * 10 + [1800, 1800] + [0] * 12,
                        "apps": [
                            {"app_id": "zen-bin", "app_name": "Zen", "category": "Browsing", "color": "#826cb6", "seconds": 2400},
                            {"app_id": "aces", "app_name": "War Thunder", "category": "Gaming", "color": "#D08770", "seconds": 1200},
                        ],
                    }
                ],
            }
            st, resp = self._json_req("POST", "/api/screentime", payload)
            self.assertEqual(st, 200)
            self.assertEqual(resp["dates"], ["2026-12-30"])

            # Verify SSE event published
            ev_name, ev_data = sub_q.get(timeout=2.0)
            self.assertEqual(ev_name, "screentime_updated")
            self.assertEqual(ev_data["device_name"], "hphouse")

            # Re-posting same day replaces (NEVER double-counts)
            st, _ = self._json_req("POST", "/api/screentime", payload)
            self.assertEqual(st, 200)
            st, agg = self._json_req("GET", "/api/screentime?days=1&date=2026-12-30")
            self.assertEqual(st, 200)
            self.assertEqual(agg["total_seconds"], 3600)
            self.assertEqual(agg["afk_seconds"], 600)
            self.assertEqual(agg["hourly"][10], 1800)

            # Second device merges cleanly
            payload2 = {
                "device_name": "Redmi Note 13",
                "source": "android_usage_stats",
                "days": [
                    {
                        "date": "2026-12-30",
                        "total_seconds": 1800,
                        "afk_seconds": 0,
                        "hourly": [0] * 10 + [900] + [0] * 9 + [900] + [0] * 3,
                        "apps": [
                            {"app_id": "zen", "app_name": "Zen", "category": "Browsing", "color": "#826cb6", "seconds": 1800},
                        ],
                    }
                ],
            }
            st, _ = self._json_req("POST", "/api/screentime", payload2)
            self.assertEqual(st, 200)

            st, agg_all = self._json_req("GET", "/api/screentime?days=7&date=2026-12-30")
            self.assertEqual(agg_all["total_seconds"], 5400)
            self.assertEqual(len(agg_all["devices"]), 2)
            self.assertEqual(agg_all["hourly"][10], 2700)
            zen = next(a for a in agg_all["apps"] if a["app_name"] == "Zen Browser")
            self.assertEqual(zen["seconds"], 4200)
            self.assertEqual(zen["by_device"]["hphouse"], 2400)
            self.assertEqual(zen["by_device"]["Redmi Note 13"], 1800)

            # Filter by single device
            st, agg_hp = self._json_req("GET", "/api/screentime?days=1&date=2026-12-30&device=hphouse")
            self.assertEqual(agg_hp["total_seconds"], 3600)
            self.assertEqual(len(agg_hp["apps"]), 2)

            # Bounds validation
            st, _ = self._json_req("POST", "/api/screentime", {
                "device_name": "bad",
                "days": [{"date": "2026-12-30", "hourly": [0] * 5}],
            })
            self.assertEqual(st, 400)
            st, _ = self._json_req("POST", "/api/screentime", {
                "device_name": "bad",
                "days": [{"date": "2026-12-30", "total_seconds": -5}],
            })
            self.assertEqual(st, 400)
            st, _ = self._json_req("POST", "/api/screentime", {
                "device_name": "bad",
                "days": [{"date": f"2026-12-{(i % 28) + 1:02d}"} for i in range(32)],
            })
            self.assertEqual(st, 400)
            st, _ = self._json_req("POST", "/api/screentime", {
                "device_name": "bad",
                "days": [{
                    "date": "2026-12-30",
                    "apps": [{"app_id": f"app-{i}", "seconds": 1} for i in range(301)],
                }],
            })
            self.assertEqual(st, 400)

            # Delete device data
            st, del_resp = self._json_req("DELETE", "/api/screentime/Redmi%20Note%2013")
            self.assertEqual(st, 200)
            self.assertEqual(del_resp["removed_days"], 1)
            st, agg_after = self._json_req("GET", "/api/screentime?days=7&date=2026-12-30")
            self.assertEqual(agg_after["total_seconds"], 3600)
            self.assertEqual(len(agg_after["devices"]), 1)
        finally:
            self.srv.store.unsubscribe(sub_q)


class RelayTokenAuthTests(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        self.srv = relay.create_server(
            host="127.0.0.1",
            port=0,
            data_dir=Path(self.tmp.name) / "auth-data",
            auth_token="super-secret-lan-token",
            enable_background_threads=False,
        )
        self.base = f"http://127.0.0.1:{self.srv.server_address[1]}"
        self.thread = threading.Thread(target=self.srv.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self) -> None:
        self.srv.shutdown()
        self.srv.server_close()
        self.thread.join(timeout=3)
        self.tmp.cleanup()

    def _status(self, path: str, headers: dict[str, str] | None = None) -> int:
        req = urllib.request.Request(f"{self.base}{path}", headers=headers or {})
        try:
            with urllib.request.urlopen(req, timeout=5) as resp:
                return resp.status
        except urllib.error.HTTPError as e:
            return e.code

    def test_auth_modes(self) -> None:
        # Health endpoint tells UI auth is required
        with urllib.request.urlopen(f"{self.base}/api/health", timeout=5) as resp:
            info = json.loads(resp.read().decode("utf-8"))
            self.assertTrue(info["auth_required"])

        # Missing & wrong token rejected
        self.assertEqual(self._status("/api/items"), 401)
        self.assertEqual(self._status("/api/screentime"), 401)
        self.assertEqual(self._status("/api/sync/manifest"), 401)
        self.assertEqual(self._status("/api/sync/file/vscode/settings.json"), 401)
        self.assertEqual(self._status("/api/items", {"Authorization": "Bearer wrong"}), 401)

        # Valid tokens accepted across all three mechanisms
        self.assertEqual(self._status("/api/items", {"Authorization": "Bearer super-secret-lan-token"}), 200)
        self.assertEqual(self._status("/api/screentime", {"Authorization": "Bearer super-secret-lan-token"}), 200)
        self.assertEqual(self._status("/api/sync/manifest", {"Authorization": "Bearer super-secret-lan-token"}), 200)
        self.assertEqual(self._status("/api/items", {"X-Auth-Token": "super-secret-lan-token"}), 200)
        self.assertEqual(self._status("/api/items?token=super-secret-lan-token"), 200)


class DesktopSyncServerTests(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = tempfile.TemporaryDirectory()
        self.sync_dir = Path(self.tmp.name) / "sync"
        self.srv = relay.create_server(
            host="127.0.0.1",
            port=0,
            data_dir=Path(self.tmp.name) / "data",
            sync_dir=self.sync_dir,
            sync_poll_seconds=0.5,
            enable_background_threads=False,
        )
        self.base = f"http://127.0.0.1:{self.srv.server_address[1]}"
        self.thread = threading.Thread(target=self.srv.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self) -> None:
        self.srv.shutdown()
        self.srv.server_close()
        self.thread.join(timeout=3)
        self.tmp.cleanup()

    def _get(self, path: str, headers: dict[str, str] | None = None) -> tuple[int, bytes, dict[str, str]]:
        req = urllib.request.Request(f"{self.base}{path}", headers=headers or {})
        try:
            with urllib.request.urlopen(req, timeout=5) as resp:
                return resp.status, resp.read(), {k.lower(): v for k, v in resp.headers.items()}
        except urllib.error.HTTPError as e:
            return e.code, e.read(), {k.lower(): v for k, v in e.headers.items()}

    def _post_json(self, path: str, body: dict) -> tuple[int, dict]:
        data = json.dumps(body).encode("utf-8")
        req = urllib.request.Request(
            f"{self.base}{path}",
            data=data,
            headers={"Content-Type": "application/json"},
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=5) as resp:
                return resp.status, json.loads(resp.read().decode("utf-8"))
        except urllib.error.HTTPError as e:
            return e.code, json.loads(e.read().decode("utf-8"))

    def test_manifest_watch_etag_traversal_symlinks_and_upload(self) -> None:
        # Missing sync_dir handled gracefully
        st, raw, _ = self._get("/api/sync/manifest")
        self.assertEqual(st, 200)
        m0 = json.loads(raw.decode("utf-8"))
        self.assertTrue(m0["enabled"])
        self.assertFalse(m0["sync_dir_exists"])
        self.assertEqual(m0["revision"], 0)

        sub_q = self.srv.store.subscribe()
        try:
            # Create wallpaper + VS Code files + ignored dotfiles/temp files
            (self.sync_dir / "wallpaper").mkdir(parents=True)
            (self.sync_dir / "vscode" / "snippets").mkdir(parents=True)
            (self.sync_dir / "vscode" / "vsix").mkdir(parents=True)
            (self.sync_dir / "wallpaper" / "old.jpg").write_bytes(b"old-img")
            (self.sync_dir / "wallpaper" / "current.png").write_bytes(b"png-bytes")
            (self.sync_dir / "wallpaper" / ".hidden.png").write_bytes(b"nope")
            (self.sync_dir / "wallpaper" / "copy.png.tmp").write_bytes(b"nope")
            (self.sync_dir / "vscode" / "settings.json").write_text('{"workbench.colorTheme": "Dark"}\n', encoding="utf-8")
            (self.sync_dir / "vscode" / "snippets" / "py.json").write_text('{"p": {"prefix": "p", "body": ["print()"]}}\n', encoding="utf-8")
            (self.sync_dir / "vscode" / "extensions.txt").write_text("# comment\nms-python.python\n", encoding="utf-8")
            (self.sync_dir / "vscode" / "vsix" / "demo.vsix").write_bytes(b"vsix-v1")

            # Escaping symlink must be ignored & blocked
            outside = Path(self.tmp.name) / "secret.txt"
            outside.write_text("TOP_SECRET", encoding="utf-8")
            esc_link = self.sync_dir / "vscode" / "snippets" / "escape.json"
            esc_link.symlink_to(outside)

            # Refresh bumps revision 0 -> 1 and emits sync_updated
            assert self.srv.sync_watcher is not None
            m1 = self.srv.sync_watcher.refresh(broadcast=True)
            self.assertEqual(m1["revision"], 1)
            self.assertEqual(m1["wallpaper"]["path"], "wallpaper/current.png")
            self.assertEqual([s["path"] for s in m1["vscode"]["snippets"]], ["vscode/snippets/py.json"])
            self.assertEqual(m1["vscode"]["vsix"][0]["path"], "vscode/vsix/demo.vsix")

            ev_name, ev_data = sub_q.get(timeout=2.0)
            self.assertEqual(ev_name, "sync_updated")
            self.assertEqual(ev_data["revision"], 1)

            # Unchanged scan must NOT bump revision or emit SSE
            m_same = self.srv.sync_watcher.refresh(broadcast=True)
            self.assertEqual(m_same["revision"], 1)
            self.assertTrue(sub_q.empty())

            # File download serves ETag & nosniff & handles If-None-Match 304
            st, body, hdrs = self._get("/api/sync/file/vscode/settings.json")
            self.assertEqual(st, 200)
            self.assertIn(b"Dark", body)
            self.assertEqual(hdrs.get("x-content-type-options"), "nosniff")
            etag = hdrs.get("etag")
            self.assertTrue(etag)
            st304, _, _ = self._get("/api/sync/file/vscode/settings.json", {"If-None-Match": etag})
            self.assertEqual(st304, 304)

            # Path traversal, dotfiles, .tmp, and escaping symlink are blocked
            self.assertIn(self._get("/api/sync/file/%2e%2e/secret.txt")[0], (403, 404))
            self.assertEqual(self._get("/api/sync/file/wallpaper/.hidden.png")[0], 403)
            self.assertEqual(self._get("/api/sync/file/wallpaper/copy.png.tmp")[0], 403)
            self.assertEqual(self._get("/api/sync/file/vscode/snippets/escape.json")[0], 403)

            # Modify file -> revision bumps to 2
            (self.sync_dir / "vscode" / "vsix" / "demo.vsix").write_bytes(b"vsix-v2-longer")
            m2 = self.srv.sync_watcher.refresh(broadcast=True)
            self.assertEqual(m2["revision"], 2)
            ev_name, ev_data = sub_q.get(timeout=2.0)
            self.assertEqual(ev_name, "sync_updated")
            self.assertIn("vscode/vsix/demo.vsix", ev_data["changed_paths"])

            # Delete file -> revision bumps to 3
            (self.sync_dir / "vscode" / "vsix" / "demo.vsix").unlink()
            m3 = self.srv.sync_watcher.refresh(broadcast=True)
            self.assertEqual(m3["revision"], 3)
            self.assertEqual(m3["vscode"]["vsix"], [])
            ev_name, _ = sub_q.get(timeout=2.0)
            self.assertEqual(ev_name, "sync_updated")

            # POST /api/sync/upload writes atomically & bumps revision to 4
            st_up, res_up = self._post_json("/api/sync/upload", {
                "path": "vscode/keybindings.json",
                "content": "[]\n",
            })
            self.assertEqual(st_up, 200)
            self.assertEqual(res_up["revision"], 4)
            self.assertEqual((self.sync_dir / "vscode" / "keybindings.json").read_text(encoding="utf-8"), "[]\n")

            # Disallowed upload paths rejected
            st_bad, _ = self._post_json("/api/sync/upload", {"path": "../evil.sh", "content": "x"})
            self.assertEqual(st_bad, 400)
            st_bad2, _ = self._post_json("/api/sync/upload", {"path": "vscode/script.sh", "content": "x"})
            self.assertEqual(st_bad2, 400)
        finally:
            self.srv.store.unsubscribe(sub_q)


if __name__ == "__main__":
    unittest.main()
