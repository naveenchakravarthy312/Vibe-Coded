#!/usr/bin/env python3
"""End-to-end automated tests for headless LAN YT-Downloader-Web."""

from __future__ import annotations

import json
import shutil
import sys
import tempfile
import threading
import time
import unittest
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parent))

import engine  # noqa: E402
import server  # noqa: E402

_HAD_PYQT6_AT_IMPORT = "PyQt6" in sys.modules
_HAD_YTDLP_AT_IMPORT = "yt_dlp" in sys.modules


class TestHeadlessWebServer(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = Path(tempfile.mkdtemp(prefix="yt_web_test_"))
        self.root_dir = self.tmp / "media"
        self.music_dir = self.root_dir / "Offline"
        self.music_dir.mkdir(parents=True)
        self.cfg_path = self.tmp / "state.json"

    def tearDown(self) -> None:
        shutil.rmtree(self.tmp, ignore_errors=True)

    def _start_server(self, auth_token: str = "", root_dir: Path | None = None):
        srv = server.create_server(
            host="127.0.0.1",
            port=0,
            default_dir=str(self.music_dir),
            root_dir=root_dir,
            config_path=self.cfg_path,
            auth_token=auth_token,
        )
        t = threading.Thread(target=srv.serve_forever, daemon=True)
        t.start()
        port = srv.server_address[1]
        return srv, t, f"http://127.0.0.1:{port}"

    def _request(self, url: str, method: str = "GET", body: dict | None = None, headers: dict | None = None):
        hdrs = dict(headers or {})
        data = None
        if body is not None:
            data = json.dumps(body).encode("utf-8")
            hdrs["Content-Type"] = "application/json"
        req = urllib.request.Request(url, data=data, method=method, headers=hdrs)
        try:
            with urllib.request.urlopen(req, timeout=10) as resp:
                return resp.status, resp.headers, resp.read()
        except urllib.error.HTTPError as e:
            return e.code, e.headers, e.read()

    def test_zero_gui_and_lazy_yt_dlp_imports(self) -> None:
        self.assertFalse(_HAD_PYQT6_AT_IMPORT)
        self.assertFalse(_HAD_YTDLP_AT_IMPORT)

    def test_static_assets_and_state_endpoint(self) -> None:
        srv, t, base = self._start_server()
        try:
            status, hdrs, body = self._request(f"{base}/")
            self.assertEqual(status, 200)
            self.assertIn("text/html", hdrs.get("Content-Type", ""))
            self.assertIn(b"url-input", body)

            for asset in ("style.css", "app.js", "icon.png"):
                st, _, content = self._request(f"{base}/static/{asset}")
                self.assertEqual(st, 200, f"Missing static asset {asset}")
                self.assertGreater(len(content), 0)

            # Path traversal outside static/ must be blocked
            st_trav, _, _ = self._request(f"{base}/static/../server.py")
            self.assertIn(st_trav, (403, 404))

            st_api, _, raw = self._request(f"{base}/api/state")
            self.assertEqual(st_api, 200)
            payload = json.loads(raw.decode("utf-8"))
            self.assertTrue(payload["ok"])
            self.assertTrue(payload["state"]["sync_mode"])
            self.assertTrue(payload["state"]["download_playlist"])
            self.assertEqual(payload["state"]["last_output_dir"], str(self.music_dir))
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_optional_token_auth(self) -> None:
        srv, t, base = self._start_server(auth_token="s3cr3t")
        try:
            st_unauth, _, _ = self._request(f"{base}/api/state")
            self.assertEqual(st_unauth, 401)

            st_hdr, _, _ = self._request(f"{base}/api/state", headers={"X-Auth-Token": "s3cr3t"})
            self.assertEqual(st_hdr, 200)

            st_bearer, _, _ = self._request(f"{base}/api/state", headers={"Authorization": "Bearer s3cr3t"})
            self.assertEqual(st_bearer, 200)

            st_qs, _, _ = self._request(f"{base}/api/state?token=s3cr3t")
            self.assertEqual(st_qs, 200)
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_fs_browse_mkdir_root_confinement_and_range_streaming(self) -> None:
        sample_mp3 = self.music_dir / "01 - Test Track [aaaaaaaaaaa].mp3"
        sample_mp3.write_bytes(b"0123456789ABCDEF" * 4)

        srv, t, base = self._start_server(root_dir=self.root_dir)
        try:
            # Escape outside root_dir rejected
            qs_escape = urllib.parse.urlencode({"path": str(self.tmp)})
            st_esc, _, _ = self._request(f"{base}/api/fs?{qs_escape}")
            self.assertEqual(st_esc, 400)

            # Create subfolder inside root_dir
            st_mk, _, raw_mk = self._request(
                f"{base}/api/fs/mkdir",
                method="POST",
                body={"parent": str(self.root_dir), "name": "NewPlaylist"},
            )
            self.assertEqual(st_mk, 200)
            mk_data = json.loads(raw_mk.decode("utf-8"))
            self.assertTrue(Path(mk_data["path"]).is_dir())

            # List music_dir sees media file
            qs_ok = urllib.parse.urlencode({"path": str(self.music_dir)})
            st_ls, _, raw_ls = self._request(f"{base}/api/fs?{qs_ok}")
            self.assertEqual(st_ls, 200)
            ls_data = json.loads(raw_ls.decode("utf-8"))
            self.assertEqual(len(ls_data["files"]), 1)
            self.assertEqual(ls_data["files"][0]["name"], sample_mp3.name)

            # Stream Range request on /api/file
            qs_file = urllib.parse.urlencode({"path": str(sample_mp3)})
            st_range, hdrs, chunk = self._request(
                f"{base}/api/file?{qs_file}",
                headers={"Range": "bytes=4-15"},
            )
            self.assertEqual(st_range, 206)
            self.assertEqual(chunk, b"456789ABCDEF")
            self.assertEqual(hdrs.get("Content-Range"), "bytes 4-15/64")
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_sse_initial_snapshot(self) -> None:
        srv, t, base = self._start_server()
        try:
            req = urllib.request.Request(f"{base}/api/events")
            with urllib.request.urlopen(req, timeout=5) as resp:
                self.assertEqual(resp.status, 200)
                self.assertIn("text/event-stream", resp.headers.get("Content-Type", ""))
                ev_line = resp.readline().decode("utf-8").strip()
                data_line = resp.readline().decode("utf-8").strip()
                self.assertEqual(ev_line, "event: snapshot")
                self.assertTrue(data_line.startswith("data: "))
                snap = json.loads(data_line[6:])
                self.assertIn("state", snap)
                self.assertIn("logs", snap)
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_sync_download_and_skip_unavailable_end_to_end(self) -> None:
        # Existing file shifted from 05 -> 01, plus an orphan file to prune
        existing = self.music_dir / "05 - Track One [aaaaaaaaaaa].mp3"
        existing.write_bytes(b"audio1")
        orphan = self.music_dir / "99 - Old Removed Song.mp3"
        orphan.write_bytes(b"old")

        mock_info = {
            "_type": "playlist",
            "title": "HeadlessSyncTest",
            "entries": [
                {"id": "aaaaaaaaaaa", "title": "Track One"},
                None,  # unavailable slot
                {"id": "ccccccccccc", "title": "Track Three"},
            ],
        }
        download_opts_seen: list[dict] = []

        class FakeDownloadCancelled(Exception):
            pass

        class FakeYoutubeDL:
            def __init__(self, opts):
                self.opts = opts

            def __enter__(self):
                return self

            def __exit__(self, *args):
                return False

            def extract_info(self, url, download=False):
                return mock_info

            def download(self, urls):
                download_opts_seen.append(self.opts)
                self.opts["logger"].error("ERROR: [youtube] ccccccccccc: Video unavailable.")
                return 1

        fake_yt_dlp = type(
            "FakeYtDlp",
            (),
            {
                "YoutubeDL": FakeYoutubeDL,
                "version": type("V", (), {"__version__": "2026.12.12"})(),
                "utils": type("U", (), {"sanitize_filename": staticmethod(lambda s: s)})(),
            },
        )

        srv, t, base = self._start_server()
        try:
            # Invalid URL rejected with 400
            st_bad, _, _ = self._request(
                f"{base}/api/download",
                method="POST",
                body={
                    "url": "not-a-url",
                    "output_dir": str(self.music_dir),
                    "format_choice": "Best Audio (Native / No Re-encode)",
                },
            )
            self.assertEqual(st_bad, 400)

            with patch.object(engine, "_get_yt_dlp", return_value=(fake_yt_dlp, FakeDownloadCancelled)), patch.object(
                engine, "move_to_trash_headless", return_value=False
            ):
                st_go, _, _ = self._request(
                    f"{base}/api/download",
                    method="POST",
                    body={
                        "url": "https://music.youtube.com/playlist?list=PLtest123",
                        "output_dir": str(self.music_dir),
                        "format_choice": "Best Audio (Native / No Re-encode)",
                        "download_playlist": True,
                        "number_playlist": True,
                        "sync_mode": True,
                    },
                )
                self.assertEqual(st_go, 200)

                # Wait for background thread completion
                deadline = time.monotonic() + 5.0
                final_state = None
                while time.monotonic() < deadline:
                    _, _, raw = self._request(f"{base}/api/state")
                    final_state = json.loads(raw.decode("utf-8"))["state"]
                    if not final_state["running"]:
                        break
                    time.sleep(0.05)

            self.assertIsNotNone(final_state)
            self.assertFalse(final_state["running"])
            self.assertEqual(final_state["status_kind"], "success")
            self.assertIn("1 unavailable/skipped", final_state["status"])

            # Verify re-indexing and pruning happened cleanly
            self.assertFalse(orphan.exists())
            self.assertTrue((self.music_dir / "01 - Track One [aaaaaaaaaaa].mp3").is_file())
            self.assertEqual(len(download_opts_seen), 1)
            self.assertEqual(download_opts_seen[0]["playlist_items"], "3")
            self.assertTrue(download_opts_seen[0]["ignoreerrors"])

            # Verify persisted state.json
            saved = json.loads(self.cfg_path.read_text(encoding="utf-8"))
            self.assertEqual(saved["last_output_dir"], str(self.music_dir))
            self.assertEqual(saved["last_url"], "https://music.youtube.com/playlist?list=PLtest123")
            self.assertEqual(saved["last_format"], "Best Audio (Native / No Re-encode)")
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_management_settings_and_batch_playlist_sync(self) -> None:
        dir_a = self.root_dir / "PlaylistA"
        dir_b = self.root_dir / "PlaylistB"
        dir_a.mkdir(parents=True)
        dir_b.mkdir(parents=True)

        # Playlist A has prune_removed=True; Playlist B has prune_removed=False
        orphan_a = dir_a / "99 - RemovedA.mp3"
        orphan_a.write_bytes(b"a")
        orphan_b = dir_b / "99 - KeepMeB.mp3"
        orphan_b.write_bytes(b"b")
        existing_b = dir_b / "05 - SongB [bbbbbbbbbbb].mp3"
        existing_b.write_bytes(b"b2")

        class FakeDownloadCancelled(Exception):
            pass

        class FakeYoutubeDL:
            def __init__(self, opts):
                self.opts = opts

            def __enter__(self):
                return self

            def __exit__(self, *args):
                return False

            def extract_info(self, url, download=False):
                if "PLA" in url:
                    return {
                        "_type": "playlist",
                        "title": "Alpha",
                        "entries": [{"id": "aaaaaaaaaaa", "title": "SongA"}],
                    }
                return {
                    "_type": "playlist",
                    "title": "Beta",
                    "entries": [{"id": "bbbbbbbbbbb", "title": "SongB"}],
                }

            def download(self, urls):
                return 0

        fake_yt_dlp = type(
            "FakeYtDlp",
            (),
            {
                "YoutubeDL": FakeYoutubeDL,
                "version": type("V", (), {"__version__": "2026.12.12"})(),
                "utils": type("U", (), {"sanitize_filename": staticmethod(lambda s: s)})(),
            },
        )

        srv, t, base = self._start_server()
        try:
            # 1. Update auto-sync settings
            st_set, _, _ = self._request(
                f"{base}/api/settings",
                method="POST",
                body={
                    "auto_sync_enabled": True,
                    "interval_minutes": 30,
                    "default_format": "Best Audio (Native / No Re-encode)",
                    "default_dir": str(self.root_dir),
                },
            )
            self.assertEqual(st_set, 200)

            # 2. Add two watched playlists
            st_a, _, raw_a = self._request(
                f"{base}/api/managed/add",
                method="POST",
                body={
                    "name": "Alpha",
                    "url": "https://music.youtube.com/playlist?list=PLA123",
                    "output_dir": str(dir_a),
                    "format_choice": "Best Audio (Native / No Re-encode)",
                    "prune_removed": True,
                    "enabled": True,
                },
            )
            self.assertEqual(st_a, 200)
            id_a = json.loads(raw_a.decode("utf-8"))["playlist"]["id"]

            st_b, _, raw_b = self._request(
                f"{base}/api/managed/add",
                method="POST",
                body={
                    "name": "Beta",
                    "url": "https://music.youtube.com/playlist?list=PLB456",
                    "output_dir": str(dir_b),
                    "format_choice": "Best Audio (Native / No Re-encode)",
                    "prune_removed": False,
                    "enabled": True,
                },
            )
            self.assertEqual(st_b, 200)
            id_b = json.loads(raw_b.decode("utf-8"))["playlist"]["id"]

            # 3. Trigger Sync All Now
            with patch.object(engine, "_get_yt_dlp", return_value=(fake_yt_dlp, FakeDownloadCancelled)), patch.object(
                engine, "move_to_trash_headless", return_value=False
            ):
                st_sync, _, _ = self._request(
                    f"{base}/api/managed/sync",
                    method="POST",
                    body={"all": True},
                )
                self.assertEqual(st_sync, 200)

                deadline = time.monotonic() + 5.0
                final_state = None
                while time.monotonic() < deadline:
                    _, _, raw = self._request(f"{base}/api/state")
                    final_state = json.loads(raw.decode("utf-8"))["state"]
                    if not final_state["running"] and final_state["queue_remaining"] == 0:
                        break
                    time.sleep(0.05)

            self.assertIsNotNone(final_state)
            self.assertFalse(final_state["running"])
            self.assertTrue(final_state["settings"]["auto_sync_enabled"])
            self.assertEqual(final_state["settings"]["interval_minutes"], 30)
            self.assertTrue(bool(final_state["next_auto_sync_at"]))

            # Playlist A pruned orphan; Playlist B kept orphan and re-indexed existing_b -> 01
            self.assertFalse(orphan_a.exists())
            self.assertTrue(orphan_b.exists())
            self.assertTrue((dir_b / "01 - SongB [bbbbbbbbbbb].mp3").is_file())

            # Both playlists recorded sync timestamps & ok status
            pl_map = {p["id"]: p for p in final_state["managed_playlists"]}
            self.assertTrue(pl_map[id_a]["last_ok"])
            self.assertTrue(bool(pl_map[id_a]["last_synced_at"]))
            self.assertTrue(pl_map[id_b]["last_ok"])
            self.assertIn("up to date", pl_map[id_b]["last_status"])

            # 4. Update & delete playlist
            st_upd, _, _ = self._request(
                f"{base}/api/managed/update",
                method="POST",
                body={"id": id_a, "enabled": False},
            )
            self.assertEqual(st_upd, 200)

            st_del, _, _ = self._request(
                f"{base}/api/managed/delete",
                method="POST",
                body={"id": id_a},
            )
            self.assertEqual(st_del, 200)
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

        # 5. Restart server and confirm settings + remaining playlist persisted
        srv2, t2, base2 = self._start_server()
        try:
            _, _, raw2 = self._request(f"{base2}/api/state")
            st2 = json.loads(raw2.decode("utf-8"))["state"]
            self.assertTrue(st2["settings"]["auto_sync_enabled"])
            self.assertEqual(st2["settings"]["interval_minutes"], 30)
            self.assertEqual(len(st2["managed_playlists"]), 1)
            self.assertEqual(st2["managed_playlists"][0]["name"], "Beta")
        finally:
            srv2.shutdown()
            srv2.server_close()
            t2.join(timeout=3)

    def test_library_endpoint_and_desktop_server_first_sync(self) -> None:
        # Populate server playlist folder
        server_pl_dir = self.root_dir / "Offline"
        server_pl_dir.mkdir(parents=True, exist_ok=True)
        (server_pl_dir / "01 - Track Alpha [aaaaaaaaaaa].mp3").write_bytes(b"ALPHA_AUDIO_BYTES")
        (server_pl_dir / "02 - Track Beta [bbbbbbbbbbb].mp3").write_bytes(b"BETA_AUDIO_BYTES")

        # Local desktop folder already has Track Beta under old index 05, plus an orphan
        local_dest = self.tmp / "desktop_local"
        local_dest.mkdir(parents=True)
        (local_dest / "05 - Track Beta [bbbbbbbbbbb].mp3").write_bytes(b"BETA_LOCAL")
        (local_dest / "99 - Old Song.mp3").write_bytes(b"OLD")

        srv, t, base = self._start_server()
        try:
            st_add, _, _ = self._request(
                f"{base}/api/managed/add",
                method="POST",
                body={
                    "name": "Offline",
                    "url": "https://music.youtube.com/playlist?list=PLOFFLINE123",
                    "output_dir": str(server_pl_dir),
                    "format_choice": "Audio Only (MP3 320kbps)",
                    "prune_removed": True,
                    "enabled": True,
                },
            )
            self.assertEqual(st_add, 200)

            qs = urllib.parse.urlencode({"url": "https://music.youtube.com/playlist?list=PLOFFLINE123&si=xyz"})
            st_lib, _, raw_lib = self._request(f"{base}/api/library?{qs}")
            self.assertEqual(st_lib, 200)
            lib = json.loads(raw_lib.decode("utf-8"))
            self.assertIsNotNone(lib["matched_playlist"])
            self.assertEqual(lib["matched_playlist"]["file_count"], 2)
            self.assertIn("aaaaaaaaaaa", lib["by_id"])
            self.assertIn("bbbbbbbbbbb", lib["by_id"])

            # Verify desktop DownloadWorker pulls from server with ZERO YouTube calls
            desktop_dir = str(Path(__file__).resolve().parent.parent / "YT-Downloader")
            if desktop_dir not in sys.path:
                sys.path.insert(0, desktop_dir)
            import yt_downloader  # type: ignore[import-not-found]

            class ExplodingYoutubeDL:
                def __init__(self, *args, **kwargs):
                    raise AssertionError("YouTube (yt_dlp.YoutubeDL) must NOT be called when server has the playlist!")

            fake_yt = type("FakeYt", (), {"YoutubeDL": ExplodingYoutubeDL, "version": type("V", (), {"__version__": "test"})()})
            finished = []
            worker = yt_downloader.DownloadWorker(
                url="https://music.youtube.com/playlist?list=PLOFFLINE123&si=xyz",
                output_dir=str(local_dest),
                format_choice="Audio Only (MP3 320kbps)",
                download_playlist=True,
                number_playlist=True,
                sync_mode=True,
                server_url=base,
            )
            worker.downloadFinished.connect(lambda ok, msg, path: finished.append((ok, msg, path)))
            with patch.object(yt_downloader, "_get_yt_dlp", return_value=(fake_yt, RuntimeError)), patch.object(
                yt_downloader.QFile, "moveToTrash", return_value=False
            ):
                worker.run()

            self.assertEqual(len(finished), 1)
            ok, msg, _ = finished[0]
            self.assertTrue(ok, msg)
            self.assertIn("server", msg.lower())
            self.assertEqual((local_dest / "01 - Track Alpha [aaaaaaaaaaa].mp3").read_bytes(), b"ALPHA_AUDIO_BYTES")
            self.assertEqual((local_dest / "02 - Track Beta [bbbbbbbbbbb].mp3").read_bytes(), b"BETA_LOCAL")
            self.assertFalse((local_dest / "99 - Old Song.mp3").exists())
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_cookies_upload_settings_and_ydl_opts(self) -> None:
        sample_cookies = (
            "# Netscape HTTP Cookie File\n"
            ".youtube.com\tTRUE\t/\tTRUE\t1893456000\tSAPISID\tSUPER_SECRET_COOKIE_VALUE\n"
            "#HttpOnly_.youtube.com\tTRUE\t/\tTRUE\t1893456000\tLOGIN_INFO\tANOTHER_SECRET_VALUE\n"
            ".example.com\tTRUE\t/\tFALSE\t1893456000\tPREF\tabc\n"
        )

        # Validation helpers
        ok_v, total, yt_cnt, err = engine.validate_netscape_cookies_text(sample_cookies)
        self.assertTrue(ok_v, err)
        self.assertEqual(total, 3)
        self.assertEqual(yt_cnt, 2)
        bad_ok, _, _, _ = engine.validate_netscape_cookies_text("not a cookies file")
        self.assertFalse(bad_ok)

        self.assertEqual(
            engine.parse_cookies_browser_spec("firefox:default-release"),
            ("firefox", "default-release", None, None),
        )
        self.assertIsNone(engine.parse_cookies_browser_spec("notabrowser"))

        srv, t, base = self._start_server()
        try:
            # Reject invalid upload
            st_bad, _, _ = self._request(
                f"{base}/api/cookies",
                method="POST",
                body={"content": "hello world", "filename": "bad.txt"},
            )
            self.assertEqual(st_bad, 400)

            # Upload valid cookies.txt
            st_up, _, raw_up = self._request(
                f"{base}/api/cookies",
                method="POST",
                body={"content": sample_cookies, "filename": "yt-cookies.txt"},
            )
            self.assertEqual(st_up, 200, raw_up.decode("utf-8"))

            # Verify /api/state exposes metadata only, never raw cookie secrets
            st_s, _, raw_s = self._request(f"{base}/api/state")
            self.assertEqual(st_s, 200)
            body_text = raw_s.decode("utf-8")
            self.assertNotIn("SUPER_SECRET_COOKIE_VALUE", body_text)
            self.assertNotIn("ANOTHER_SECRET_VALUE", body_text)
            snap = json.loads(body_text)["state"]
            ci = snap["cookies_info"]
            self.assertTrue(ci["active"])
            self.assertEqual(ci["mode"], "file")
            self.assertTrue(ci["file_exists"])
            self.assertEqual(ci["yt_cookie_count"], 2)
            self.assertEqual(ci["total_cookie_count"], 3)

            # Verify saved file has 0600 permissions
            saved_cookies_path = Path(ci["file_path"])
            self.assertTrue(saved_cookies_path.is_file())
            self.assertEqual(saved_cookies_path.stat().st_mode & 0o777, 0o600)

            # Verify DownloadJob applies cookiefile
            job_file = engine.DownloadJob(
                url="https://www.youtube.com/watch?v=aaaaaaaaaaa",
                output_dir=str(self.music_dir),
                format_choice="Best Audio (Native / No Re-encode)",
                download_playlist=False,
                number_playlist=False,
                sync_mode=False,
                cookies_browser="firefox",
                cookies_file=str(saved_cookies_path),
                on_progress=lambda *a: None,
                on_log=lambda *a: None,
                on_metadata=lambda *a: None,
                on_finished=lambda *a: None,
            )
            opts_file = job_file._build_ydl_opts(self.music_dir, engine.HeadlessYtDlpLogger(lambda *a: None))
            self.assertEqual(opts_file.get("cookiefile"), str(saved_cookies_path))
            self.assertNotIn("cookiesfrombrowser", opts_file)

            # Clear cookies.txt and configure browser cookies via /api/settings
            st_clr, _, _ = self._request(f"{base}/api/cookies/clear", method="POST", body={})
            self.assertEqual(st_clr, 200)
            self.assertFalse(saved_cookies_path.exists())

            st_set, _, _ = self._request(
                f"{base}/api/settings",
                method="POST",
                body={"cookies_browser": "firefox:default-release"},
            )
            self.assertEqual(st_set, 200)
            _, _, raw_s2 = self._request(f"{base}/api/state")
            ci2 = json.loads(raw_s2.decode("utf-8"))["state"]["cookies_info"]
            self.assertTrue(ci2["active"])
            self.assertEqual(ci2["mode"], "browser")
            self.assertEqual(ci2["browser"], "firefox:default-release")

            job_browser = engine.DownloadJob(
                url="https://www.youtube.com/watch?v=aaaaaaaaaaa",
                output_dir=str(self.music_dir),
                format_choice="Best Audio (Native / No Re-encode)",
                download_playlist=False,
                number_playlist=False,
                sync_mode=False,
                cookies_browser="firefox:default-release",
                cookies_file="",
                on_progress=lambda *a: None,
                on_log=lambda *a: None,
                on_metadata=lambda *a: None,
                on_finished=lambda *a: None,
            )
            opts_browser = job_browser._build_ydl_opts(self.music_dir, engine.HeadlessYtDlpLogger(lambda *a: None))
            self.assertEqual(opts_browser.get("cookiesfrombrowser"), ("firefox", "default-release", None, None))

            # Verify desktop DownloadWorker applies cookies_browser and cookies_file
            desktop_dir = str(Path(__file__).resolve().parent.parent / "YT-Downloader")
            if desktop_dir not in sys.path:
                sys.path.insert(0, desktop_dir)
            import yt_downloader  # type: ignore[import-not-found]

            tmp_cookie = self.tmp / "desk_cookies.txt"
            tmp_cookie.write_text(sample_cookies, encoding="utf-8")
            w_file = yt_downloader.DownloadWorker(
                url="https://www.youtube.com/watch?v=aaaaaaaaaaa",
                output_dir=str(self.music_dir),
                format_choice="Best Audio (Native / No Re-encode)",
                download_playlist=False,
                number_playlist=False,
                sync_mode=False,
                cookies_browser="chrome",
                cookies_file=str(tmp_cookie),
            )
            d_opts = w_file._build_ydl_opts(self.music_dir, engine.HeadlessYtDlpLogger(lambda *a: None))
            self.assertEqual(d_opts.get("cookiefile"), str(tmp_cookie))

            w_browser = yt_downloader.DownloadWorker(
                url="https://www.youtube.com/watch?v=aaaaaaaaaaa",
                output_dir=str(self.music_dir),
                format_choice="Best Audio (Native / No Re-encode)",
                download_playlist=False,
                number_playlist=False,
                sync_mode=False,
                cookies_browser="brave",
                cookies_file="",
            )
            d_opts2 = w_browser._build_ydl_opts(self.music_dir, engine.HeadlessYtDlpLogger(lambda *a: None))
            self.assertEqual(d_opts2.get("cookiesfrombrowser"), ("brave", None, None, None))
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)

    def test_playback_handoff_sse_root_dir_auth_and_throttled_writes(self) -> None:
        token = "handoff-secret-42"
        track1 = self.music_dir / "01 - Track One [aaaaaaaaaaa].mp3"
        track2 = self.music_dir / "02 - Track Two [bbbbbbbbbbb].mp3"
        track1.write_bytes(b"mp3data1")
        track2.write_bytes(b"mp3data2")

        srv, t, base = self._start_server(auth_token=token, root_dir=self.root_dir)
        try:
            # 1. Token auth enforced on GET & POST /api/playback
            st_no_auth, _, _ = self._request(f"{base}/api/playback")
            self.assertEqual(st_no_auth, 401)
            st_no_auth_post, _, _ = self._request(
                f"{base}/api/playback",
                method="POST",
                body={"device_id": "web-1"},
            )
            self.assertEqual(st_no_auth_post, 401)

            hdrs = {"X-Auth-Token": token}

            # 2. Root-dir path validation rejects escaping paths
            outside_path = str(self.tmp / "outside.mp3")
            st_esc, _, _ = self._request(
                f"{base}/api/playback",
                method="POST",
                headers=hdrs,
                body={
                    "device_id": "web-hphouse",
                    "device_name": "hphouse",
                    "track_path": outside_path,
                    "playlist_dir": str(self.music_dir),
                    "is_playing": True,
                },
            )
            self.assertEqual(st_esc, 400)

            st_esc_q, _, _ = self._request(
                f"{base}/api/playback",
                method="POST",
                headers=hdrs,
                body={
                    "device_id": "web-hphouse",
                    "device_name": "hphouse",
                    "track_path": str(track1),
                    "playlist_dir": str(self.music_dir),
                    "queue": [{"path": outside_path, "name": "outside.mp3"}],
                    "is_playing": True,
                },
            )
            self.assertEqual(st_esc_q, 400)

            # 3. Subscribe to manager SSE queue to verify live playback event broadcast
            sub_q = srv.manager.subscribe()
            try:
                # Device A starts playing track1
                st_p1, _, raw_p1 = self._request(
                    f"{base}/api/playback",
                    method="POST",
                    headers=hdrs,
                    body={
                        "device_id": "web-hphouse",
                        "device_name": "hphouse",
                        "track_id": "aaaaaaaaaaa",
                        "track_title": "Track One",
                        "track_name": track1.name,
                        "track_path": str(track1),
                        "playlist_dir": str(self.music_dir),
                        "playlist_name": "Music",
                        "queue": [
                            {"path": str(track1), "name": track1.name, "title": "Track One", "track_id": "aaaaaaaaaaa", "index": 1},
                            {"path": str(track2), "name": track2.name, "title": "Track Two", "track_id": "bbbbbbbbbbb", "index": 2},
                        ],
                        "queue_index": 0,
                        "position_sec": 42.5,
                        "duration_sec": 180.0,
                        "is_playing": True,
                        "takeover": True,
                    },
                )
                self.assertEqual(st_p1, 200, raw_p1.decode("utf-8"))
                ev_name, ev_payload = sub_q.get(timeout=2.0)
                self.assertEqual(ev_name, "playback")
                self.assertEqual(ev_payload["device_id"], "web-hphouse")
                self.assertEqual(ev_payload["position_sec"], 42.5)
                self.assertEqual(ev_payload["command"], "")

                # 4. Throttled disk writes: routine position ticks within 10s should NOT hit disk
                with patch.object(engine, "save_app_state", wraps=engine.save_app_state) as spy_save:
                    st_tick1, _, _ = self._request(
                        f"{base}/api/playback",
                        method="POST",
                        headers=hdrs,
                        body={
                            "device_id": "web-hphouse",
                            "device_name": "hphouse",
                            "track_id": "aaaaaaaaaaa",
                            "track_path": str(track1),
                            "playlist_dir": str(self.music_dir),
                            "queue_index": 0,
                            "position_sec": 48.0,
                            "duration_sec": 180.0,
                            "is_playing": True,
                        },
                    )
                    self.assertEqual(st_tick1, 200)
                    self.assertEqual(spy_save.call_count, 0)

                    # Query-param token works (used by navigator.sendBeacon on tab unload) & force_persist flushes immediately
                    st_beacon, _, _ = self._request(
                        f"{base}/api/playback?token={token}",
                        method="POST",
                        body={
                            "device_id": "web-hphouse",
                            "device_name": "hphouse",
                            "track_id": "aaaaaaaaaaa",
                            "track_path": str(track1),
                            "playlist_dir": str(self.music_dir),
                            "queue_index": 0,
                            "position_sec": 51.2,
                            "duration_sec": 180.0,
                            "is_playing": True,
                            "force_persist": True,
                        },
                    )
                    self.assertEqual(st_beacon, 200)
                    self.assertEqual(spy_save.call_count, 1)

                # Drain two SSE events from ticks
                sub_q.get(timeout=2.0)
                sub_q.get(timeout=2.0)

                # 5. Device B takes over playback -> SSE broadcasts command='pause' targeting Device A
                st_p2, _, raw_p2 = self._request(
                    f"{base}/api/playback",
                    method="POST",
                    headers=hdrs,
                    body={
                        "device_id": "android-pixel",
                        "device_name": "Pixel 8",
                        "track_id": "aaaaaaaaaaa",
                        "track_title": "Track One",
                        "track_name": track1.name,
                        "track_path": str(track1),
                        "playlist_dir": str(self.music_dir),
                        "playlist_name": "Music",
                        "queue_index": 0,
                        "position_sec": 51.2,
                        "duration_sec": 180.0,
                        "is_playing": True,
                        "takeover": True,
                    },
                )
                self.assertEqual(st_p2, 200, raw_p2.decode("utf-8"))
                ev_name2, ev_payload2 = sub_q.get(timeout=2.0)
                self.assertEqual(ev_name2, "playback")
                self.assertEqual(ev_payload2["device_id"], "android-pixel")
                self.assertEqual(ev_payload2["command"], "pause")
                self.assertEqual(ev_payload2["command_target_device_id"], "web-hphouse")
                # Queue preserved from previous state when omitted
                self.assertEqual(len(ev_payload2["queue"]), 2)

                # 6. GET /api/playback returns latest state
                st_get, _, raw_get = self._request(f"{base}/api/playback", headers=hdrs)
                self.assertEqual(st_get, 200)
                pb_get = json.loads(raw_get.decode("utf-8"))["playback"]
                self.assertEqual(pb_get["device_id"], "android-pixel")
                self.assertEqual(pb_get["device_name"], "Pixel 8")
                self.assertAlmostEqual(pb_get["position_sec"], 51.2, places=1)
            finally:
                srv.manager.unsubscribe(sub_q)
        finally:
            srv.shutdown()
            srv.server_close()
            t.join(timeout=3)


if __name__ == "__main__":
    unittest.main(verbosity=2)
