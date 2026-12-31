#!/usr/bin/env python3
"""Stdlib unittest suite for ProDesk Relay cross-platform desktop agent."""

from __future__ import annotations

import io
import json
import sys
import tempfile
import threading
import unittest
from contextlib import redirect_stdout
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from unittest import mock

import relay_agent as agent


class AgentLogicTests(unittest.TestCase):
    def test_config_roundtrip_and_defaults(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cfg_path = Path(tmp) / "nested" / "config.json"
            cfg = agent.load_config(cfg_path, create_if_missing=True)
            self.assertTrue(cfg_path.is_file())
            self.assertEqual(cfg.server_url, "http://192.168.2.66:8083")
            self.assertFalse(cfg.auto_push_clipboard)
            self.assertFalse(cfg.auto_copy_incoming)
            self.assertFalse(cfg.auto_download_files)
            self.assertTrue(cfg.notify_on_startup_catchup)

            cfg_path.write_text(json.dumps({
                "server_url": "192.168.2.66:8083/",
                "device_name": "MacBook Air",
                "auto_copy_incoming": True,
                "unknown_future_key": "ignored",
            }), encoding="utf-8")
            loaded = agent.load_config(cfg_path)
            self.assertEqual(loaded.server_url, "http://192.168.2.66:8083")
            self.assertEqual(loaded.device_name, "MacBook Air")
            self.assertTrue(loaded.auto_copy_incoming)

    def test_notified_tracker_dedup_and_persistence(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            state_path = Path(tmp) / "state.json"
            t1 = agent.NotifiedTracker(state_path, max_ids=3)
            self.assertTrue(t1.mark("a"))
            self.assertFalse(t1.mark("a"))
            self.assertTrue(t1.mark("b"))
            self.assertTrue(t1.mark("c"))
            self.assertTrue(t1.mark("d"))  # evicts "a"
            self.assertFalse(t1.has("a"))
            self.assertTrue(t1.has("d"))

            t2 = agent.NotifiedTracker(state_path, max_ids=3)
            self.assertFalse(t2.has("a"))
            self.assertTrue(t2.has("b"))
            self.assertTrue(t2.has("c"))
            self.assertTrue(t2.has("d"))

    def test_clipboard_watcher_suppresses_echo(self) -> None:
        watcher = agent.ClipboardWatcher(initial_text="initial")
        # Initial text does not trigger push
        self.assertIsNone(watcher.check("initial"))
        # New local copy triggers push once
        self.assertEqual(watcher.check("hello lan"), "hello lan")
        self.assertIsNone(watcher.check("hello lan"))
        # Incoming text written by Relay is suppressed (never echoed back)
        watcher.mark_received("from macbook")
        self.assertIsNone(watcher.check("from macbook"))
        # Subsequent local copy still fires
        self.assertEqual(watcher.check("new local note"), "new local note")

    def test_quiet_hours_and_backoff(self) -> None:
        self.assertTrue(agent.is_in_quiet_hours(22, 22, 6))
        self.assertTrue(agent.is_in_quiet_hours(2, 22, 6))
        self.assertFalse(agent.is_in_quiet_hours(6, 22, 6))
        self.assertFalse(agent.is_in_quiet_hours(14, 22, 6))

        day_delay = agent.next_backoff_seconds(0, hour=14)
        night_delay = agent.next_backoff_seconds(0, hour=2)
        self.assertGreater(night_delay, day_delay)
        self.assertLessEqual(agent.next_backoff_seconds(20, hour=14, normal_max=30.0), 30.0)
        self.assertLessEqual(agent.next_backoff_seconds(20, hour=2, quiet_max=120.0), 120.0)

    def test_unique_download_path(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            d = Path(tmp)
            p1 = agent.unique_download_path(d, "../../evil/photo.png")
            self.assertEqual(p1.name, "photo.png")
            p1.write_bytes(b"1")
            p2 = agent.unique_download_path(d, "photo.png")
            self.assertEqual(p2.name, "photo (1).png")


class MockRelayIntegrationTests(unittest.TestCase):
    def setUp(self) -> None:
        self.items: list[dict] = [
            {
                "id": "m1",
                "kind": "text",
                "content": "Queued note while asleep",
                "sender_device": "Redmi Note 13",
                "target_device": "hphouse",
                "done": False,
                "created_at": "2026-12-30T10:00:00Z",
            },
            {
                "id": "m2",
                "kind": "url",
                "content": "https://music.youtube.com/watch?v=abc123",
                "sender_device": "MacBook Air",
                "target_device": "Any / Shared",
                "done": False,
                "created_at": "2026-12-30T10:05:00Z",
            },
            {
                "id": "self1",
                "kind": "text",
                "content": "Sent by me",
                "sender_device": "hphouse",
                "target_device": "Any / Shared",
                "done": False,
                "created_at": "2026-12-30T10:06:00Z",
            },
        ]
        self.devices = [
            {"id": "hphouse", "name": "hphouse", "mac": "AA:BB:CC:DD:EE:FF"},
            {"id": "macbook-air", "name": "MacBook Air", "mac": ""},
        ]
        self.received_posts: list[tuple[str, str, bytes]] = []
        self.woken: list[str] = []
        parent = self

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, *_args: object) -> None:
                return None

            def _json(self, code: int, data: dict) -> None:
                body = json.dumps(data).encode("utf-8")
                self.send_response(code)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)

            def do_GET(self) -> None:  # noqa: N802
                if self.path.startswith("/api/items"):
                    self._json(200, {"ok": True, "items": parent.items})
                    return
                if self.path == "/api/devices":
                    self._json(200, {"ok": True, "devices": parent.devices})
                    return
                if self.path == "/api/events":
                    self.send_response(200)
                    self.send_header("Content-Type", "text/event-stream")
                    self.end_headers()
                    snap = json.dumps({"items": parent.items, "devices": parent.devices})
                    self.wfile.write(f"event: snapshot\ndata: {snap}\n\n".encode("utf-8"))
                    live = json.dumps({
                        "item": {
                            "id": "live1",
                            "kind": "text",
                            "content": "Live push",
                            "sender_device": "MacBook Air",
                            "target_device": "hphouse",
                            "done": False,
                        }
                    })
                    self.wfile.write(f"event: item_created\ndata: {live}\n\n".encode("utf-8"))
                    self.wfile.flush()
                    return
                self._json(404, {"ok": False})

            def do_POST(self) -> None:  # noqa: N802
                length = int(self.headers.get("Content-Length") or "0")
                raw = self.rfile.read(length)
                ctype = self.headers.get("Content-Type") or ""
                if self.path == "/api/items":
                    parent.received_posts.append((self.path, ctype, raw))
                    self._json(201, {
                        "ok": True,
                        "item": {
                            "id": "new1",
                            "kind": "file" if "multipart" in ctype else "text",
                            "file_name": "test.txt",
                            "target_device": "MacBook Air",
                        },
                    })
                    return
                if self.path.endswith("/wake"):
                    parent.woken.append(self.path)
                    self._json(200, {"ok": True, "device_name": "hphouse", "mac": "AA:BB:CC:DD:EE:FF"})
                    return
                if self.path.endswith("/done"):
                    self._json(200, {"ok": True, "item": {"id": "m1", "done": True}})
                    return
                self._json(404, {"ok": False})

        self.srv = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        self.url = f"http://127.0.0.1:{self.srv.server_address[1]}"
        self.thread = threading.Thread(target=self.srv.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self) -> None:
        self.srv.shutdown()
        self.srv.server_close()
        self.thread.join(timeout=3)

    def test_catchup_dedup_and_auto_copy(self) -> None:
        notifications: list[tuple[str, str]] = []
        copied: list[str] = []

        with tempfile.TemporaryDirectory() as tmp:
            cfg = agent.AgentConfig(
                server_url=self.url,
                device_name="hphouse",
                include_shared=True,
                auto_copy_incoming=True,
                notify_on_startup_catchup=True,
            )
            ag = agent.RelayAgent(
                cfg,
                state_path=Path(tmp) / "state.json",
                notifier=lambda title, body, **_kw: notifications.append((title, body)),
                clipboard_setter=lambda t: copied.append(t) or True,
            )

            # Startup catch-up sees m1 + m2 (ignores self1), posts 1 summary notification, copies direct m1
            count = ag.catchup_unread(is_startup=True)
            self.assertEqual(count, 2)
            self.assertEqual(len(notifications), 1)
            self.assertIn("2 unread", notifications[0][0])
            self.assertEqual(copied, ["Queued note while asleep"])
            # Clipboard watcher suppresses the copied text so it won't echo back
            self.assertIsNone(ag.clipboard_watcher.check("Queued note while asleep"))

            # Calling catch-up again notifies zero times (dedup!)
            self.assertEqual(ag.catchup_unread(is_startup=False), 0)
            self.assertEqual(len(notifications), 1)

            # Live SSE parser reads snapshot + item_created
            with ag.client.open_sse(timeout=5.0) as stream:
                events = list(agent.iter_sse_events(stream))
            self.assertEqual([e[0] for e in events], ["snapshot", "item_created"])
            self.assertTrue(ag.handle_incoming_item(events[1][1]["item"]))
            self.assertEqual(len(notifications), 2)
            self.assertEqual(notifications[1][1], "Live push")

    def test_cli_subcommands(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cfg_path = Path(tmp) / "config.json"
            sample_file = Path(tmp) / "hello.txt"
            sample_file.write_text("file contents", encoding="utf-8")
            agent.save_config(agent.AgentConfig(server_url=self.url, device_name="hphouse"), cfg_path)

            # send
            buf = io.StringIO()
            with redirect_stdout(buf):
                rc = agent.main(["--config", str(cfg_path), "send", "MacBook Air", "hello", "world"])
            self.assertEqual(rc, 0)
            body = json.loads(self.received_posts[-1][2].decode("utf-8"))
            self.assertEqual(body["content"], "hello world")
            self.assertEqual(body["target_device"], "MacBook Air")
            self.assertEqual(body["sender_device"], "hphouse")

            # send-clipboard
            with mock.patch.object(agent, "get_clipboard_text", return_value="copied link"), \
                 mock.patch.object(agent, "send_os_notification"):
                buf = io.StringIO()
                with redirect_stdout(buf):
                    rc = agent.main(["--config", str(cfg_path), "send-clipboard", "MacBook Air"])
            self.assertEqual(rc, 0)
            body = json.loads(self.received_posts[-1][2].decode("utf-8"))
            self.assertEqual(body["content"], "copied link")

            # send-file
            buf = io.StringIO()
            with redirect_stdout(buf):
                rc = agent.main(["--config", str(cfg_path), "send-file", "MacBook Air", str(sample_file), "--note", "hi"])
            self.assertEqual(rc, 0)
            _, ctype, raw = self.received_posts[-1]
            self.assertIn("multipart/form-data", ctype)
            self.assertIn(b"file contents", raw)
            self.assertIn(b"hello.txt", raw)

            # inbox
            buf = io.StringIO()
            with redirect_stdout(buf):
                rc = agent.main(["--config", str(cfg_path), "inbox"])
            self.assertEqual(rc, 0)
            self.assertIn("Queued note while asleep", buf.getvalue())

            # wake
            buf = io.StringIO()
            with redirect_stdout(buf):
                rc = agent.main(["--config", str(cfg_path), "wake", "hphouse"])
            self.assertEqual(rc, 0)
            self.assertEqual(self.woken, ["/api/devices/hphouse/wake"])


class ScreenTimeSyncTests(unittest.TestCase):
    def test_vibewatch_readonly_midnight_hourly_afk_categories_and_privacy(self) -> None:
        import sqlite3
        from datetime import date, datetime

        with tempfile.TemporaryDirectory() as tmp:
            db_path = Path(tmp) / "activity.db"
            cat_path = Path(tmp) / "categories.json"
            cat_path.write_text(json.dumps({
                "categories": [
                    {"name": "Gaming", "color": "#D08770", "pattern": "aces|war thunder"},
                    {"name": "Browsing", "color": "#826cb6", "pattern": "zen|firefox"},
                    {"name": "Uncategorized", "color": "#6C7086", "pattern": ".*"},
                ]
            }), encoding="utf-8")

            conn = sqlite3.connect(str(db_path))
            conn.execute("PRAGMA journal_mode=WAL")
            conn.execute(
                """
                CREATE TABLE events (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    start_ts REAL NOT NULL,
                    end_ts REAL NOT NULL,
                    app_binary TEXT NOT NULL,
                    wm_class TEXT NOT NULL,
                    window_title TEXT NOT NULL,
                    is_afk INTEGER NOT NULL DEFAULT 0
                )
                """
            )
            # Event spanning midnight 2026-12-29 23:30 -> 2026-12-30 00:30 (aces -> War Thunder)
            t1 = datetime(2026, 12, 29, 23, 30, 0).timestamp()
            t2 = datetime(2026, 12, 30, 0, 30, 0).timestamp()
            # Event spanning hour boundary 2026-12-30 10:45 -> 11:15 (zen)
            t3 = datetime(2026, 12, 30, 10, 45, 0).timestamp()
            t4 = datetime(2026, 12, 30, 11, 15, 0).timestamp()
            # AFK event 2026-12-30 12:00 -> 12:20 (must NOT count in total_seconds)
            t5 = datetime(2026, 12, 30, 12, 0, 0).timestamp()
            t6 = datetime(2026, 12, 30, 12, 20, 0).timestamp()

            conn.executemany(
                "INSERT INTO events (start_ts, end_ts, app_binary, wm_class, window_title, is_afk) VALUES (?, ?, ?, ?, ?, ?)",
                [
                    (t1, t2, "aces", "aces", "TOP_SECRET_WINDOW_TITLE_1", 0),
                    (t3, t4, "zen-bin", "zen", "TOP_SECRET_BANK_PAGE", 0),
                    (t5, t6, "zen-bin", "zen", "IDLE_SECRET", 1),
                ],
            )
            conn.commit()
            conn.close()

            days = agent.collect_vibewatch_days(
                db_path,
                cat_path,
                lookback_days=2,
                end_date=date(2026, 12, 30),
            )
            self.assertEqual([d["date"] for d in days], ["2026-12-29", "2026-12-30"])

            d29, d30 = days[0], days[1]
            # Midnight split verification
            self.assertEqual(d29["total_seconds"], 1800)
            self.assertEqual(d29["hourly"][23], 1800)
            self.assertEqual(d29["apps"][0]["app_name"], "War Thunder")
            self.assertEqual(d29["apps"][0]["category"], "Gaming")

            # Hourly split + AFK exclusion verification
            self.assertEqual(d30["total_seconds"], 3600)
            self.assertEqual(d30["afk_seconds"], 1200)
            self.assertEqual(d30["hourly"][0], 1800)
            self.assertEqual(d30["hourly"][10], 900)
            self.assertEqual(d30["hourly"][11], 900)
            self.assertEqual(d30["hourly"][12], 0)

            # Privacy: NO window_title text may appear anywhere in payload
            serialized = json.dumps(days)
            self.assertNotIn("TOP_SECRET", serialized)
            self.assertNotIn("IDLE_SECRET", serialized)

            # Day-hash dedup tracker
            tracker = agent.ScreenTimeHashTracker(Path(tmp) / "hashes.json")
            changed, pending = tracker.filter_changed(days)
            self.assertEqual(len(changed), 2)
            tracker.commit(pending)
            # Reload from disk and verify unchanged days are skipped
            tracker2 = agent.ScreenTimeHashTracker(Path(tmp) / "hashes.json")
            changed2, _ = tracker2.filter_changed(days)
            self.assertEqual(changed2, [])

            # --dry-run CLI outputs valid JSON without uploading
            cfg_path = Path(tmp) / "config.json"
            agent.save_config(agent.AgentConfig(
                server_url="http://127.0.0.1:9",  # unreachable — proves dry-run makes zero network calls
                device_name="hphouse",
                screentime_source="vibewatch",
                vibewatch_db_path=str(db_path),
                vibewatch_categories_path=str(cat_path),
            ), cfg_path)
            buf = io.StringIO()
            with redirect_stdout(buf):
                rc = agent.main(["--config", str(cfg_path), "sync-screentime", "--days", "2", "--dry-run"])
            self.assertEqual(rc, 0)
            dry_json = json.loads(buf.getvalue())
            self.assertEqual(dry_json["source"], "vibewatch")
            self.assertEqual(dry_json["device_name"], "hphouse")
            self.assertNotIn("TOP_SECRET", buf.getvalue())


if __name__ == "__main__":
    unittest.main()
