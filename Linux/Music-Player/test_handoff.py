"""Tests for Minimal Music Player offline-first cross-device playback handoff."""

from __future__ import annotations

import json
import os
import sys
import tempfile
import threading
import time
import unittest
import urllib.request
from pathlib import Path

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")

PLAYER_DIR = Path(__file__).resolve().parent
WEB_DIR = PLAYER_DIR.parent / "YT-Downloader-Web"
if str(PLAYER_DIR) not in sys.path:
    sys.path.insert(0, str(PLAYER_DIR))
if str(WEB_DIR) not in sys.path:
    sys.path.insert(0, str(WEB_DIR))

from PyQt6.QtCore import QCoreApplication  # type: ignore[import-not-found]

import music_player as mp  # noqa: E402
import server as web_server  # noqa: E402


class TestMinimalPlayerHandoff(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls._app = QCoreApplication.instance() or QCoreApplication([])

    def test_offline_first_track_resolution_priority(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            f_by_id = root / "09 - Locally Renamed [wRENuDrnXcs].mp3"
            f_by_name = root / "02 - Exact Name.mp3"
            f_by_title = root / "15 - 本当だよ.mp3"
            f_tmp = root / "__tmp_sync_01 - Ignored [aaaaaaaaaaa].mp3"
            for p in (f_by_id, f_by_name, f_by_title, f_tmp):
                p.write_bytes(b"ID3")

            idx = mp.index_local_audio_files([root])

            # 1. Local match by track_id beats remote server path
            t1 = mp.resolve_handoff_track(
                {
                    "path": "/srv/media/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
                    "name": "01 - よるつむぎ [wRENuDrnXcs].mp3",
                    "title": "よるつむぎ",
                    "track_id": "wRENuDrnXcs",
                },
                local_index=idx,
                server_url="http://192.168.2.66:8082",
                server_token="tok",
            )
            self.assertIsNotNone(t1)
            assert t1 is not None
            self.assertEqual(t1.stream_url, "")
            self.assertEqual(t1.path.resolve(), f_by_id.resolve())
            self.assertEqual(t1.remote_path, "/srv/media/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3")

            # 2. Match by exact filename when track_id absent
            t2 = mp.resolve_handoff_track(
                {"path": "/srv/media/Offline/02 - Exact Name.mp3", "name": "02 - Exact Name.mp3"},
                local_index=idx,
                server_url="http://192.168.2.66:8082",
            )
            self.assertIsNotNone(t2)
            assert t2 is not None
            self.assertEqual(t2.stream_url, "")
            self.assertEqual(t2.path.resolve(), f_by_name.resolve())

            # 3. Match by normalized Unicode title
            t3 = mp.resolve_handoff_track(
                {
                    "path": "/srv/media/Offline/03 - 本当だよ [bbbbbbbbbbb].mp3",
                    "name": "03 - 本当だよ [bbbbbbbbbbb].mp3",
                    "title": "本当だよ",
                    "track_id": "bbbbbbbbbbb",
                },
                local_index=idx,
                server_url="http://192.168.2.66:8082",
            )
            self.assertIsNotNone(t3)
            assert t3 is not None
            self.assertEqual(t3.stream_url, "")
            self.assertEqual(t3.path.resolve(), f_by_title.resolve())

            # 4. LAN stream fallback when missing locally
            t4 = mp.resolve_handoff_track(
                {
                    "path": "/srv/media/Offline/04 - Remote Only [ccccccccccc].mp3",
                    "name": "04 - Remote Only [ccccccccccc].mp3",
                    "title": "Remote Only",
                    "track_id": "ccccccccccc",
                },
                local_index=idx,
                server_url="http://192.168.2.66:8082/",
                server_token="secret",
            )
            self.assertIsNotNone(t4)
            assert t4 is not None
            self.assertTrue(t4.stream_url.startswith("http://192.168.2.66:8082/api/file?path="))
            self.assertTrue(t4.stream_url.endswith("&token=secret"))
            self.assertEqual(t4.artist, "LAN Stream")

            # 5. Offline (no server_url) + missing locally -> None
            t5 = mp.resolve_handoff_track(
                {
                    "path": "/srv/media/Offline/04 - Remote Only [ccccccccccc].mp3",
                    "name": "04 - Remote Only [ccccccccccc].mp3",
                    "track_id": "ccccccccccc",
                },
                local_index=idx,
                server_url="",
            )
            self.assertIsNone(t5)

    def test_discover_yt_downloader_config_and_deciders(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cfg = Path(tmp) / "state.json"
            cfg.write_text(
                json.dumps(
                    {
                        "server_url": "192.168.2.66:8082/",
                        "server_token": "abc",
                        "last_output_dir": "/mnt/Music/Offline",
                    }
                ),
                encoding="utf-8",
            )
            url, tok, last_dir = mp.discover_yt_downloader_server_config(cfg)
            self.assertEqual(url, "http://192.168.2.66:8082")
            self.assertEqual(tok, "abc")
            self.assertEqual(last_dir, "/mnt/Music/Offline")

        remote = {
            "device_id": "android-pixel",
            "device_name": "Pixel 8",
            "track_id": "wRENuDrnXcs",
            "track_title": "よるつむぎ",
            "position_sec": 102.0,
            "is_playing": True,
            "updated_at": 2000.0,
            "command": "pause",
            "command_target_device_id": "linux-hphouse",
        }
        self.assertTrue(mp.should_pause_for_remote(remote, "linux-hphouse", True))
        self.assertFalse(mp.should_pause_for_remote(remote, "linux-hphouse", False))
        self.assertTrue(mp.should_show_handoff_banner(remote, "linux-hphouse", False, 1000.0, 1000.0))
        self.assertFalse(mp.should_show_handoff_banner(remote, "linux-hphouse", False, 1000.0, 2000.0))
        self.assertFalse(mp.should_show_handoff_banner(remote, "android-pixel", False, 0.0, 0.0))
        self.assertEqual(mp.format_handoff_time(102.9), "01:42")
        self.assertEqual(mp.format_handoff_time(3725), "1:02:05")

    def test_live_sse_handoff_and_library_lookup_with_web_server(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / "media"
            pl_dir = root / "Offline"
            pl_dir.mkdir(parents=True)
            track_file = pl_dir / "01 - よるつむぎ [wRENuDrnXcs].mp3"
            track_file.write_bytes(b"ID3" + b"\x00" * 64)
            cfg_path = Path(tmp) / "web_state.json"

            srv = web_server.create_server(
                host="127.0.0.1",
                port=0,
                default_dir=str(pl_dir),
                root_dir=root,
                config_path=cfg_path,
                auth_token="lan-secret",
            )
            mgr = srv.manager
            port = srv.server_address[1]
            t = threading.Thread(target=srv.serve_forever, daemon=True)
            t.start()

            client = mp.PlaybackHandoffClient()
            received: list[dict] = []
            connected_evt = threading.Event()
            received_evt = threading.Event()

            client.connectionChanged.connect(lambda ok: connected_evt.set() if ok else None)

            def _on_pb(payload: dict) -> None:
                if payload.get("device_id") == "android-pixel":
                    received.append(payload)
                    received_evt.set()

            client.playbackReceived.connect(_on_pb)

            try:
                base = f"http://127.0.0.1:{port}"
                client.configure(base, "lan-secret")

                deadline = time.monotonic() + 5.0
                while not connected_evt.is_set() and time.monotonic() < deadline:
                    QCoreApplication.processEvents()
                    time.sleep(0.02)
                self.assertTrue(connected_evt.is_set(), "SSE client failed to connect")

                # Wait briefly for async library index cache to populate
                lib_deadline = time.monotonic() + 3.0
                while time.monotonic() < lib_deadline:
                    if client.lookup_server_path("wRENuDrnXcs", track_file.name):
                        break
                    time.sleep(0.05)
                self.assertEqual(
                    client.lookup_server_path("wRENuDrnXcs", track_file.name),
                    str(track_file.resolve()),
                )

                # Simulate Android pushing playback to server
                req = urllib.request.Request(
                    f"{base}/api/playback",
                    data=json.dumps(
                        {
                            "device_id": "android-pixel",
                            "device_name": "Pixel 8",
                            "track_id": "wRENuDrnXcs",
                            "track_title": "よるつむぎ",
                            "track_path": str(track_file),
                            "playlist_dir": str(pl_dir),
                            "position_sec": 74.5,
                            "is_playing": True,
                        }
                    ).encode("utf-8"),
                    headers={"Content-Type": "application/json", "X-Auth-Token": "lan-secret"},
                    method="POST",
                )
                with urllib.request.urlopen(req, timeout=3.0) as resp:
                    self.assertEqual(resp.status, 200)

                recv_deadline = time.monotonic() + 4.0
                while not received_evt.is_set() and time.monotonic() < recv_deadline:
                    QCoreApplication.processEvents()
                    time.sleep(0.02)
                self.assertTrue(received_evt.is_set(), "Did not receive SSE playback event")
                self.assertEqual(received[-1]["device_name"], "Pixel 8")
                self.assertAlmostEqual(received[-1]["position_sec"], 74.5, places=1)

                # Push takeover from Linux Minimal Music Player
                client.push_state(
                    {
                        "device_id": "linux-hphouse",
                        "device_name": "hphouse",
                        "track_id": "wRENuDrnXcs",
                        "track_title": "よるつむぎ",
                        "track_path": str(track_file),
                        "playlist_dir": str(pl_dir),
                        "position_sec": 75.0,
                        "is_playing": True,
                        "takeover": True,
                    },
                    sync_timeout=2.0,
                )
                latest = mgr.get_playback_state()
                self.assertEqual(latest["device_id"], "linux-hphouse")
                self.assertTrue(latest["is_playing"])

                # Directory fetch fallback works with auth token
                dir_tracks = client.fetch_directory_tracks(str(pl_dir))
                self.assertEqual(len(dir_tracks), 1)
                self.assertEqual(dir_tracks[0]["track_id"], "wRENuDrnXcs")
            finally:
                client.stop()
                srv.shutdown()
                srv.server_close()


if __name__ == "__main__":
    unittest.main()
