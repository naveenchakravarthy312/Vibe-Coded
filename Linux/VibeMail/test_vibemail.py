#!/usr/bin/env python3
"""Unit tests for VibeMail (`database.py` and `mail_client.py`).

Covers:
- `discover_remote_folder()` fallback when IMAP servers omit RFC 6154 Special-Use flags
- Thread-safety of `MailDatabase` under concurrent reads and writes
- `clear_cached_messages()` post-delete FTS5 rebuild and settings preservation
"""

from __future__ import annotations

import sys
import tempfile
import threading
import unittest
from pathlib import Path

APP_DIR = Path(__file__).resolve().parent
if str(APP_DIR) not in sys.path:
    sys.path.insert(0, str(APP_DIR))

from database import AccountConfig, MailDatabase  # noqa: E402
import mail_client  # noqa: E402


class _FakeImapNoSpecialUse:
    """Minimal IMAP4_SSL stub whose LIST response contains no Special-Use flags."""

    def __init__(self, boxes: list[bytes]) -> None:
        self._boxes = boxes
        self.list_calls = 0

    def list(self):
        self.list_calls += 1
        return ("OK", list(self._boxes))


class TestVibeMailFolderDiscovery(unittest.TestCase):
    def setUp(self) -> None:
        mail_client._REMOTE_FOLDER_CACHE.clear()

    def tearDown(self) -> None:
        mail_client._REMOTE_FOLDER_CACHE.clear()

    def test_discover_remote_folder_fallback_without_special_use_flags(self) -> None:
        imap = _FakeImapNoSpecialUse(
            [
                rb'(\HasNoChildren) "/" "INBOX"',
                rb'(\HasNoChildren) "/" "Sent Items"',
                rb'(\HasNoChildren) "/" "Deleted"',
            ]
        )

        gmail_cfg = AccountConfig(
            provider="gmail",
            email="user@gmail.com",
            imap_host="imap.gmail.com",
        )
        self.assertEqual(mail_client.discover_remote_folder(imap, gmail_cfg, "Sent"), "[Gmail]/Sent Mail")
        self.assertEqual(mail_client.discover_remote_folder(imap, gmail_cfg, "Drafts"), "[Gmail]/Drafts")
        self.assertEqual(mail_client.discover_remote_folder(imap, gmail_cfg, "Archive"), "[Gmail]/All Mail")
        self.assertEqual(mail_client.discover_remote_folder(imap, gmail_cfg, "Trash"), "[Gmail]/Trash")

        # Subsequent call should hit cache rather than calling LIST again
        calls_before = imap.list_calls
        self.assertEqual(mail_client.discover_remote_folder(imap, gmail_cfg, "Sent"), "[Gmail]/Sent Mail")
        self.assertEqual(imap.list_calls, calls_before)

        generic_cfg = AccountConfig(
            provider="custom",
            email="user@example.org",
            imap_host="mail.example.org",
        )
        self.assertEqual(mail_client.discover_remote_folder(imap, generic_cfg, "Sent"), "Sent")
        self.assertEqual(mail_client.discover_remote_folder(imap, generic_cfg, "Drafts"), "Drafts")
        self.assertEqual(mail_client.discover_remote_folder(imap, generic_cfg, "Archive"), "Archive")
        self.assertEqual(mail_client.discover_remote_folder(imap, generic_cfg, "Trash"), "Trash")

    def test_discover_remote_folder_prefers_special_use_attributes(self) -> None:
        imap = _FakeImapNoSpecialUse(
            [
                rb'(\HasNoChildren \Sent) "/" "[Gmail]/Gesendet"',
                rb'(\HasNoChildren \Trash) "/" "[Gmail]/Papierkorb"',
            ]
        )
        cfg = AccountConfig(provider="gmail", email="de@gmail.com", imap_host="imap.gmail.com")
        self.assertEqual(mail_client.discover_remote_folder(imap, cfg, "Sent"), "[Gmail]/Gesendet")
        self.assertEqual(mail_client.discover_remote_folder(imap, cfg, "Trash"), "[Gmail]/Papierkorb")


class TestVibeMailDatabase(unittest.TestCase):
    def setUp(self) -> None:
        self._tmp = tempfile.TemporaryDirectory()
        self.db_path = Path(self._tmp.name) / "cache.db"
        self.db = MailDatabase(self.db_path)

    def tearDown(self) -> None:
        self.db.close()
        self._tmp.cleanup()

    def test_concurrent_reads_and_writes(self) -> None:
        errors: list[BaseException] = []
        barrier = threading.Barrier(6)

        def writer(worker_idx: int) -> None:
            try:
                barrier.wait(timeout=5.0)
                for i in range(30):
                    uid = f"{worker_idx * 1000 + i}"
                    self.db.upsert_messages(
                        [
                            {
                                "uid": uid,
                                "folder": "INBOX",
                                "sender": f"Sender {worker_idx}",
                                "sender_email": f"s{worker_idx}@example.com",
                                "subject": f"Concurrent subject {worker_idx}-{i}",
                                "body": f"Threadsafe payload token_{worker_idx}_{i}",
                                "snippet": "Threadsafe payload",
                                "timestamp": 1_700_000_000 + i,
                                "date_display": "10:00",
                                "is_read": False,
                                "is_starred": False,
                                "attachments": [
                                    {
                                        "filename": f"att_{i}.txt",
                                        "content_type": "text/plain",
                                        "size_bytes": 5,
                                        "payload": b"hello",
                                    }
                                ],
                            }
                        ]
                    )
                    self.db.update_flags_by_uid("INBOX", [(uid, i % 2 == 0, i % 3 == 0)])
                    self.db.set_setting(f"k_{worker_idx}", str(i))
            except BaseException as exc:  # pragma: no cover - asserted empty below
                errors.append(exc)

        def reader(reader_idx: int) -> None:
            try:
                barrier.wait(timeout=5.0)
                for _ in range(40):
                    self.db.list_messages("INBOX", limit=50)
                    self.db.list_messages("INBOX", query="Threadsafe", limit=20)
                    self.db.folder_counts()
                    self.db.get_folder_uids("INBOX")
                    self.db.unread_count("INBOX")
                    self.db.get_setting(f"k_{reader_idx % 3}")
            except BaseException as exc:  # pragma: no cover - asserted empty below
                errors.append(exc)

        threads = [threading.Thread(target=writer, args=(i,)) for i in range(3)] + [
            threading.Thread(target=reader, args=(i,)) for i in range(3)
        ]
        for t in threads:
            t.start()
        for t in threads:
            t.join(timeout=20.0)
            self.assertFalse(t.is_alive(), "Worker thread timed out")

        self.assertEqual(errors, [], f"Concurrent DB errors occurred: {errors}")
        uids = self.db.get_folder_uids("INBOX")
        self.assertGreaterEqual(len(uids), 90)
        fts_hits = self.db.list_messages("INBOX", query="token_2_29", limit=10)
        self.assertEqual(len(fts_hits), 1)

    def test_clear_cached_messages_rebuilds_fts_and_preserves_settings(self) -> None:
        cfg = AccountConfig(
            provider="custom",
            email="tester@example.org",
            display_name="Tester",
            imap_host="imap.example.org",
            smtp_host="smtp.example.org",
        )
        self.db.save_account_config(cfg)
        self.db.upsert_messages(
            [
                {
                    "uid": "42",
                    "folder": "INBOX",
                    "sender": "Alice",
                    "sender_email": "alice@example.org",
                    "subject": "Unique quantumtelemetry alert",
                    "body": "Body containing quantumtelemetry marker",
                    "snippet": "Body containing quantumtelemetry",
                    "timestamp": 1_700_000_100,
                    "date_display": "11:00",
                    "attachments": [
                        {
                            "filename": "report.bin",
                            "content_type": "application/octet-stream",
                            "size_bytes": 4,
                            "payload": b"\x00\x01\x02\x03",
                        }
                    ],
                }
            ]
        )

        found = self.db.list_messages("INBOX", query="quantumtelemetry")
        self.assertEqual(len(found), 1)
        self.assertEqual(len(self.db.get_attachments(found[0].id)), 1)

        deleted = self.db.clear_cached_messages()
        self.assertGreaterEqual(deleted, 1)
        self.assertEqual(self.db.list_messages("INBOX"), [])
        self.assertEqual(self.db.list_messages("INBOX", query="quantumtelemetry"), [])

        # FTS5 integrity check must pass after post-delete rebuild, and attachments must be empty
        with self.db._lock:
            self.db._conn.execute("INSERT INTO messages_fts(messages_fts) VALUES('integrity-check')")
            att_count = self.db._conn.execute("SELECT COUNT(*) AS cnt FROM attachments").fetchone()["cnt"]
            self.assertEqual(att_count, 0)

        # Settings preserved
        loaded_cfg = self.db.load_account_config()
        self.assertEqual(loaded_cfg.email, "tester@example.org")
        self.assertEqual(self.db.get_setting("initialized"), "1")

        # Subsequent inserts are still indexed cleanly by FTS5
        self.db.save_local_message(
            folder="INBOX",
            sender="Bob",
            sender_email="bob@example.org",
            recipients="tester@example.org",
            cc="",
            subject="Fresh postclearmsg",
            body="Index still healthy after clear",
        )
        self.assertEqual(len(self.db.list_messages("INBOX", query="postclearmsg")), 1)


if __name__ == "__main__":
    unittest.main(verbosity=2)
