#!/usr/bin/env python3
"""Unit & mock-server integration tests for ProDesk Relay Desktop App."""

from __future__ import annotations

import json
import sys
import tempfile
import threading
import unittest
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

APP_DIR = Path(__file__).resolve().parent
AGENT_DIR = APP_DIR.parent / "agent"
for _p in (str(APP_DIR), str(AGENT_DIR)):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import clipboard_detect as cd  # noqa: E402
import relay_agent as agent  # noqa: E402
import relay_app  # noqa: E402


class ClipboardDetectTests(unittest.TestCase):
    def test_parse_uri_list_with_comments_and_gnome_header(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            f1 = Path(tmp) / "my report.pdf"
            f2 = Path(tmp) / "photo.png"
            f1.write_bytes(b"pdf")
            f2.write_bytes(b"png")

            raw = (
                "copy\n"
                "# comment\n"
                f"file://{str(f1).replace(' ', '%20')}\n"
                f"file://localhost{f2}\n"
                f"file://{f1}\n"  # duplicate
                "file:///does/not/exist/ghost.txt\n"
                "file://remote-host/share/file.txt\n"
            )
            parsed = cd.parse_uri_list(raw, require_exists=True)
            self.assertEqual(parsed, [f1, f2])

    def test_payload_kinds_and_summaries(self) -> None:
        yt = cd.payload_from_text("https://music.youtube.com/watch?v=abc123")
        self.assertEqual(yt.kind, "url")
        self.assertTrue(yt.is_youtube)
        self.assertFalse(yt.is_empty)

        txt = cd.payload_from_text("hello   world\nsecond line")
        self.assertEqual(txt.kind, "text")
        self.assertFalse(txt.is_youtube)
        self.assertEqual(txt.summary(), "hello world second line")

        img = cd.ClipboardPayload(kind="image", image_bytes=b"\x89PNG" * 1024, image_mime="image/png", image_ext=".png")
        self.assertIn("KB PNG", img.summary())

        empty = cd.payload_from_text("   \n\t ")
        self.assertTrue(empty.is_empty)
        self.assertEqual(empty.kind, "empty")

    def test_file_uri_text_upgrades_to_files_payload(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            f = Path(tmp) / "note.txt"
            f.write_text("hi", encoding="utf-8")
            pl = cd.payload_from_text(f"file://{f}")
            self.assertEqual(pl.kind, "files")
            self.assertEqual(pl.file_paths, [f])

    def test_explicit_paths_priority(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            f = Path(tmp) / "doc.md"
            f.write_text("# hi", encoding="utf-8")
            pl = cd.detect_clipboard_payload([f])
            self.assertEqual(pl.kind, "files")
            self.assertEqual(pl.source, "args")
            self.assertEqual(pl.file_paths, [f])


class SendPayloadIntegrationTests(unittest.TestCase):
    def setUp(self) -> None:
        self.posts: list[tuple[str, bytes]] = []
        parent = self

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, *_args: object) -> None:
                return None

            def do_POST(self) -> None:  # noqa: N802
                length = int(self.headers.get("Content-Length") or "0")
                raw = self.rfile.read(length)
                ctype = self.headers.get("Content-Type") or ""
                parent.posts.append((ctype, raw))
                is_file = "multipart/form-data" in ctype
                resp = json.dumps({
                    "ok": True,
                    "item": {
                        "id": "x1",
                        "kind": "file" if is_file else "url",
                        "file_name": "uploaded.bin",
                    },
                }).encode("utf-8")
                self.send_response(201)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(resp)))
                self.end_headers()
                self.wfile.write(resp)

        self.srv = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        self.client = agent.RelayClient(f"http://127.0.0.1:{self.srv.server_address[1]}")
        self.thread = threading.Thread(target=self.srv.serve_forever, daemon=True)
        self.thread.start()

    def tearDown(self) -> None:
        self.srv.shutdown()
        self.srv.server_close()
        self.thread.join(timeout=3)

    def test_send_text_image_and_files(self) -> None:
        # URL
        msg = relay_app.send_payload_to_device(
            self.client, "hphouse", "Redmi Note 13",
            cd.payload_from_text("https://youtu.be/abc123"),
            note="watch later",
        )
        self.assertIn("Redmi Note 13", msg)
        body = json.loads(self.posts[-1][1].decode("utf-8"))
        self.assertIn("watch later", body["content"])
        self.assertEqual(body["target_device"], "Redmi Note 13")

        # Image bytes
        msg = relay_app.send_payload_to_device(
            self.client, "MacBook Air", "hphouse",
            cd.ClipboardPayload(kind="image", image_bytes=b"\x89PNGfake", image_mime="image/png", image_ext=".png"),
            note="screenshot",
        )
        self.assertIn("image", msg.lower())
        self.assertIn("multipart/form-data", self.posts[-1][0])
        self.assertIn(b"\x89PNGfake", self.posts[-1][1])

        # Multiple files
        with tempfile.TemporaryDirectory() as tmp:
            a = Path(tmp) / "a.txt"
            b = Path(tmp) / "b.txt"
            a.write_text("alpha", encoding="utf-8")
            b.write_text("beta", encoding="utf-8")
            count_before = len(self.posts)
            msg = relay_app.send_payload_to_device(
                self.client, "hphouse", "MacBook Air",
                cd.payload_from_paths([a, b]),
            )
            self.assertEqual(len(self.posts) - count_before, 2)
            self.assertIn("2 files", msg)


if __name__ == "__main__":
    unittest.main()
