"""VibeMail SQLite local cache with FTS5 full-text search and instant startup.

Stores synced mail envelopes, plain-text & HTML bodies, binary attachments
(including inline cid: images), folder state, and drafts locally under
XDG_DATA_HOME (~/.local/share/vibemail/cache.db) in WAL mode for sub-10ms reads.
"""

from __future__ import annotations

import json
import os
import sqlite3
import threading
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Dict, List, Optional, Sequence, Set, Tuple


DEFAULT_FOLDERS = ("INBOX", "Sent", "Drafts", "Archive", "Trash")


@dataclass
class AccountConfig:
    provider: str = "gmail"
    email: str = ""
    display_name: str = ""
    imap_host: str = "imap.gmail.com"
    imap_port: int = 993
    smtp_host: str = "smtp.gmail.com"
    smtp_port: int = 465
    smtp_starttls: bool = False
    username: str = ""


@dataclass
class AttachmentRecord:
    filename: str
    content_type: str
    size_bytes: int
    payload: Optional[bytes] = None
    content_id: str = ""


@dataclass
class MailMessage:
    id: int
    uid: str
    folder: str
    sender: str
    sender_email: str
    recipients: str
    cc: str
    subject: str
    body: str
    snippet: str
    timestamp: int
    date_display: str
    is_read: bool = False
    is_starred: bool = False
    message_id: str = ""
    in_reply_to: str = ""
    attachments: List[AttachmentRecord] = field(default_factory=list)
    html_body: str = ""


def default_data_dir() -> Path:
    xdg = os.environ.get("XDG_DATA_HOME")
    base = Path(xdg) if xdg else Path.home() / ".local" / "share"
    path = base / "vibemail"
    path.mkdir(parents=True, exist_ok=True)
    return path


def secure_wipe_bytearray(buf: Optional[bytearray]) -> None:
    """Overwrite a mutable bytearray in place before releasing references."""
    if not buf:
        return
    for idx in range(len(buf)):
        buf[idx] = 0
    buf.clear()


class MailDatabase:
    """Zero-latency local SQLite mail store with FTS5 indexing and attachment blobs."""

    def __init__(self, db_path: Optional[Path] = None) -> None:
        self.db_path = db_path or (default_data_dir() / "cache.db")
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        self._lock = threading.RLock()
        self._closed = False
        self._conn = sqlite3.connect(
            str(self.db_path),
            check_same_thread=False,
            timeout=15.0,
        )
        self._conn.row_factory = sqlite3.Row
        self._configure_pragmas()
        self._init_schema()
        self._seed_welcome_messages_if_empty()

    def _configure_pragmas(self) -> None:
        with self._lock:
            cur = self._conn.cursor()
            cur.execute("PRAGMA journal_mode=WAL;")
            cur.execute("PRAGMA synchronous=NORMAL;")
            cur.execute("PRAGMA temp_store=MEMORY;")
            cur.execute("PRAGMA foreign_keys=ON;")
            self._conn.commit()

    def _init_schema(self) -> None:
        with self._lock:
            cur = self._conn.cursor()
            cur.executescript(
                """
                CREATE TABLE IF NOT EXISTS settings (
                    key TEXT PRIMARY KEY,
                    value TEXT NOT NULL
                );

                CREATE TABLE IF NOT EXISTS messages (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    uid TEXT NOT NULL,
                    folder TEXT NOT NULL,
                    sender TEXT NOT NULL,
                    sender_email TEXT NOT NULL,
                    recipients TEXT NOT NULL DEFAULT '',
                    cc TEXT NOT NULL DEFAULT '',
                    subject TEXT NOT NULL,
                    body TEXT NOT NULL,
                    html_body TEXT NOT NULL DEFAULT '',
                    snippet TEXT NOT NULL,
                    timestamp INTEGER NOT NULL,
                    date_display TEXT NOT NULL,
                    is_read INTEGER NOT NULL DEFAULT 0,
                    is_starred INTEGER NOT NULL DEFAULT 0,
                    message_id TEXT NOT NULL DEFAULT '',
                    in_reply_to TEXT NOT NULL DEFAULT '',
                    attachments_json TEXT NOT NULL DEFAULT '[]',
                    UNIQUE(folder, uid)
                );

                CREATE TABLE IF NOT EXISTS attachments (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    message_id INTEGER NOT NULL,
                    filename TEXT NOT NULL,
                    content_type TEXT NOT NULL DEFAULT 'application/octet-stream',
                    size_bytes INTEGER NOT NULL DEFAULT 0,
                    content_id TEXT NOT NULL DEFAULT '',
                    payload BLOB NOT NULL,
                    FOREIGN KEY (message_id) REFERENCES messages(id) ON DELETE CASCADE
                );

                CREATE INDEX IF NOT EXISTS idx_messages_folder_ts
                    ON messages(folder, timestamp DESC);

                CREATE INDEX IF NOT EXISTS idx_messages_unread
                    ON messages(folder, is_read);

                CREATE INDEX IF NOT EXISTS idx_attachments_message_id
                    ON attachments(message_id);

                CREATE VIRTUAL TABLE IF NOT EXISTS messages_fts USING fts5(
                    subject,
                    sender,
                    sender_email,
                    body,
                    content='messages',
                    content_rowid='id'
                );

                CREATE TRIGGER IF NOT EXISTS messages_ai AFTER INSERT ON messages BEGIN
                    INSERT INTO messages_fts(rowid, subject, sender, sender_email, body)
                    VALUES (new.id, new.subject, new.sender, new.sender_email, new.body);
                END;

                CREATE TRIGGER IF NOT EXISTS messages_ad AFTER DELETE ON messages BEGIN
                    INSERT INTO messages_fts(messages_fts, rowid, subject, sender, sender_email, body)
                    VALUES ('delete', old.id, old.subject, old.sender, old.sender_email, old.body);
                END;

                CREATE TRIGGER IF NOT EXISTS messages_au AFTER UPDATE ON messages BEGIN
                    INSERT INTO messages_fts(messages_fts, rowid, subject, sender, sender_email, body)
                    VALUES ('delete', old.id, old.subject, old.sender, old.sender_email, old.body);
                    INSERT INTO messages_fts(rowid, subject, sender, sender_email, body)
                    VALUES (new.id, new.subject, new.sender, new.sender_email, new.body);
                END;
                """
            )

            # Safe in-place schema migration for existing SQLite caches
            migrated = False
            msg_cols = {
                str(row["name"])
                for row in cur.execute("PRAGMA table_info(messages)").fetchall()
            }
            if "html_body" not in msg_cols:
                cur.execute(
                    "ALTER TABLE messages ADD COLUMN html_body TEXT NOT NULL DEFAULT ''"
                )
                migrated = True

            att_cols = {
                str(row["name"])
                for row in cur.execute("PRAGMA table_info(attachments)").fetchall()
            }
            if "content_id" not in att_cols:
                cur.execute(
                    "ALTER TABLE attachments ADD COLUMN content_id TEXT NOT NULL DEFAULT ''"
                )
                migrated = True

            if migrated:
                cur.execute("INSERT INTO messages_fts(messages_fts) VALUES('rebuild')")

            self._conn.commit()

    def _seed_welcome_messages_if_empty(self) -> None:
        """Populate initial local notes on a brand-new database so first launch is immediately usable."""
        with self._lock:
            row = self._conn.execute("SELECT COUNT(*) AS cnt FROM messages").fetchone()
            if row and row["cnt"] > 0:
                return
            if self.get_setting("initialized") == "1":
                return

            now = int(time.time())
            samples = [
                (
                    "local-welcome-1",
                    "INBOX",
                    "VibeMail",
                    "system@vibemail.local",
                    "you@localhost",
                    "",
                    "Zero-chrome workspace ready",
                    (
                        "Welcome to VibeMail on KDE Plasma.\n\n"
                        "Every pixel of this window is pure matte charcoal (#141414). "
                        "Navigate entirely from the keyboard:\n\n"
                        "  F1                    Open keyboard & mouse command menu\n"
                        "  j / k or Up / Down    Move message selection\n"
                        "  c / r / f             Compose, Reply, Forward inline\n"
                        "  Ctrl+Shift+H          Toggle HTML / Plain Text view\n"
                        "  Ctrl+Shift+P          Load / block remote pictures\n"
                        "  Ctrl+Shift+A          Save attachments to ~/Downloads\n"
                        "  Ctrl+F / Ctrl+H       Inline search and replace\n"
                        "  Ctrl+Shift+D          Toggle dark / light palette\n"
                        "  Ctrl+M                Toggle Monospace / Sans font\n"
                        "  Ctrl+= / - / 0        Zoom typography (8pt–48pt)\n"
                        "  F11 / Ctrl+Shift+F    Toggle frameless window mode\n"
                        "  Ctrl+,                Configure IMAP / SMTP account\n"
                        "  Ctrl+Q                Wipe memory buffers and exit\n\n"
                        "Press Ctrl+, whenever you are ready to connect your IMAP and SMTP servers. "
                        "Passwords are stored exclusively in KDE KWallet / system keyring."
                    ),
                    "",
                    "Welcome to VibeMail on KDE Plasma. Navigate entirely from the keyboard...",
                    now - 120,
                    "09:00",
                    0,
                    1,
                    "<welcome-1@vibemail.local>",
                    "",
                    "[]",
                ),
                (
                    "local-welcome-2",
                    "INBOX",
                    "KDE Wayland Notes",
                    "wayland@vibemail.local",
                    "you@localhost",
                    "",
                    "Frameless window gestures and edge resizing",
                    (
                        "VibeMail uses native QWindow.startSystemMove() and startSystemResize() "
                        "for zero-jitter window control under KWin Wayland and X11.\n\n"
                        "- Hold Alt + Left Click anywhere on the canvas to drag the window.\n"
                        "- When frameless (F11), drag inside the 24px outer margin to move.\n"
                        "- Hover any 8px outer edge or corner to resize diagonally or orthogonally.\n\n"
                        "Press Escape to dismiss any active search bar, composer, or overlay."
                    ),
                    "",
                    "VibeMail uses native startSystemMove and startSystemResize under KWin...",
                    now - 3600,
                    "08:01",
                    0,
                    0,
                    "<welcome-2@vibemail.local>",
                    "",
                    "[]",
                ),
            ]

            self._conn.executemany(
                """
                INSERT OR IGNORE INTO messages (
                    uid, folder, sender, sender_email, recipients, cc, subject, body,
                    html_body, snippet, timestamp, date_display, is_read, is_starred,
                    message_id, in_reply_to, attachments_json
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                samples,
            )
            self.set_setting("initialized", "1")
            self._conn.commit()

    def get_setting(self, key: str, default: str = "") -> str:
        with self._lock:
            if self._closed:
                return default
            row = self._conn.execute(
                "SELECT value FROM settings WHERE key = ?", (key,)
            ).fetchone()
            return str(row["value"]) if row else default

    def set_setting(self, key: str, value: str) -> None:
        with self._lock:
            if self._closed:
                return
            with self._conn:
                self._conn.execute(
                    "INSERT INTO settings(key, value) VALUES(?, ?) "
                    "ON CONFLICT(key) DO UPDATE SET value = excluded.value",
                    (key, value),
                )

    def load_account_config(self) -> AccountConfig:
        raw = self.get_setting("account_config", "")
        if not raw:
            return AccountConfig()
        try:
            data = json.loads(raw)
            return AccountConfig(
                provider=str(data.get("provider", "gmail")),
                email=str(data.get("email", "")),
                display_name=str(data.get("display_name", "")),
                imap_host=str(data.get("imap_host", "imap.gmail.com")),
                imap_port=int(data.get("imap_port", 993)),
                smtp_host=str(data.get("smtp_host", "smtp.gmail.com")),
                smtp_port=int(data.get("smtp_port", 465)),
                smtp_starttls=bool(data.get("smtp_starttls", False)),
                username=str(data.get("username", "")),
            )
        except (ValueError, TypeError):
            return AccountConfig()

    def save_account_config(self, cfg: AccountConfig) -> None:
        payload = json.dumps(
            {
                "provider": cfg.provider,
                "email": cfg.email,
                "display_name": cfg.display_name,
                "imap_host": cfg.imap_host,
                "imap_port": cfg.imap_port,
                "smtp_host": cfg.smtp_host,
                "smtp_port": cfg.smtp_port,
                "smtp_starttls": cfg.smtp_starttls,
                "username": cfg.username or cfg.email,
            }
        )
        self.set_setting("account_config", payload)

    def clear_cached_messages(self) -> int:
        """Delete cached messages and cascading attachments while preserving settings."""
        with self._lock:
            if self._closed:
                return 0
            with self._conn:
                cur = self._conn.execute("DELETE FROM messages")
                self._conn.execute("DELETE FROM attachments")
                self._conn.execute("INSERT INTO messages_fts(messages_fts) VALUES('rebuild')")
                return int(cur.rowcount or 0)

    def _row_to_message(self, row: sqlite3.Row) -> MailMessage:
        try:
            att_raw = json.loads(row["attachments_json"] or "[]")
            attachments = [
                AttachmentRecord(
                    filename=str(item.get("filename", "attachment")),
                    content_type=str(item.get("content_type", "application/octet-stream")),
                    size_bytes=int(item.get("size_bytes", 0)),
                    content_id=str(item.get("content_id", "")),
                )
                for item in att_raw
                if isinstance(item, dict)
            ]
        except (ValueError, TypeError):
            attachments = []

        keys = row.keys()
        html_body = str(row["html_body"] or "") if "html_body" in keys else ""

        return MailMessage(
            id=int(row["id"]),
            uid=str(row["uid"]),
            folder=str(row["folder"]),
            sender=str(row["sender"]),
            sender_email=str(row["sender_email"]),
            recipients=str(row["recipients"]),
            cc=str(row["cc"]),
            subject=str(row["subject"]),
            body=str(row["body"]),
            html_body=html_body,
            snippet=str(row["snippet"]),
            timestamp=int(row["timestamp"]),
            date_display=str(row["date_display"]),
            is_read=bool(row["is_read"]),
            is_starred=bool(row["is_starred"]),
            message_id=str(row["message_id"]),
            in_reply_to=str(row["in_reply_to"]),
            attachments=attachments,
        )

    def list_messages(self, folder: str, query: str = "", limit: int = 200) -> List[MailMessage]:
        cleaned = query.strip()
        with self._lock:
            if self._closed:
                return []
            if not cleaned:
                rows = self._conn.execute(
                    """
                    SELECT * FROM messages
                    WHERE folder = ?
                    ORDER BY timestamp DESC, id DESC
                    LIMIT ?
                    """,
                    (folder, limit),
                ).fetchall()
                return [self._row_to_message(r) for r in rows]

            fts_terms = " ".join(
                f'"{token.replace(chr(34), "")}"*'
                for token in cleaned.split()
                if token.strip()
            )
            try:
                rows = self._conn.execute(
                    """
                    SELECT m.* FROM messages m
                    JOIN messages_fts fts ON m.id = fts.rowid
                    WHERE m.folder = ? AND messages_fts MATCH ?
                    ORDER BY m.timestamp DESC, m.id DESC
                    LIMIT ?
                    """,
                    (folder, fts_terms, limit),
                ).fetchall()
            except sqlite3.OperationalError:
                like = f"%{cleaned}%"
                rows = self._conn.execute(
                    """
                    SELECT * FROM messages
                    WHERE folder = ?
                      AND (subject LIKE ? OR sender LIKE ? OR sender_email LIKE ? OR body LIKE ?)
                    ORDER BY timestamp DESC, id DESC
                    LIMIT ?
                    """,
                    (folder, like, like, like, like, limit),
                ).fetchall()

            return [self._row_to_message(r) for r in rows]

    def get_folder_uids(self, folder: str) -> Set[str]:
        """Return all cached UIDs for a folder so sync can skip existing full-body fetches."""
        with self._lock:
            if self._closed:
                return set()
            rows = self._conn.execute(
                "SELECT uid FROM messages WHERE folder = ?", (folder,)
            ).fetchall()
            return {str(r["uid"]) for r in rows}

    def update_flags_by_uid(
        self, folder: str, flag_updates: Sequence[Tuple[str, bool, bool]]
    ) -> int:
        """Update is_read and is_starred for existing cached UIDs without re-downloading bodies."""
        updated = 0
        with self._lock:
            if self._closed:
                return 0
            with self._conn:
                for uid, is_read, is_starred in flag_updates:
                    cur = self._conn.execute(
                        """
                        UPDATE messages
                        SET is_read = ?, is_starred = ?
                        WHERE folder = ? AND uid = ? AND (is_read != ? OR is_starred != ?)
                        """,
                        (
                            1 if is_read else 0,
                            1 if is_starred else 0,
                            folder,
                            uid,
                            1 if is_read else 0,
                            1 if is_starred else 0,
                        ),
                    )
                    if cur.rowcount:
                        updated += cur.rowcount
        return updated

    def get_attachments(self, message_id: int) -> List[AttachmentRecord]:
        """Return all stored attachment records including content_id and binary payloads."""
        with self._lock:
            if self._closed:
                return []
            rows = self._conn.execute(
                """
                SELECT filename, content_type, size_bytes, content_id, payload
                FROM attachments
                WHERE message_id = ?
                ORDER BY id ASC
                """,
                (message_id,),
            ).fetchall()
            return [
                AttachmentRecord(
                    filename=str(r["filename"]),
                    content_type=str(r["content_type"]),
                    size_bytes=int(r["size_bytes"]),
                    content_id=str(r["content_id"] or ""),
                    payload=bytes(r["payload"]) if r["payload"] is not None else b"",
                )
                for r in rows
            ]

    def unread_count(self, folder: str) -> int:
        with self._lock:
            if self._closed:
                return 0
            row = self._conn.execute(
                "SELECT COUNT(*) AS cnt FROM messages WHERE folder = ? AND is_read = 0",
                (folder,),
            ).fetchone()
            return int(row["cnt"]) if row else 0

    def folder_counts(self) -> Dict[str, Dict[str, int]]:
        result: Dict[str, Dict[str, int]] = {
            name: {"total": 0, "unread": 0} for name in DEFAULT_FOLDERS
        }
        with self._lock:
            if self._closed:
                return result
            rows = self._conn.execute(
                """
                SELECT folder,
                       COUNT(*) AS total,
                       SUM(CASE WHEN is_read = 0 THEN 1 ELSE 0 END) AS unread
                FROM messages
                GROUP BY folder
                """
            ).fetchall()
        for r in rows:
            name = str(r["folder"])
            result[name] = {
                "total": int(r["total"] or 0),
                "unread": int(r["unread"] or 0),
            }
        return result

    def upsert_messages(self, messages: Sequence[Dict[str, Any]]) -> int:
        inserted = 0
        with self._lock:
            if self._closed:
                return 0
            with self._conn:
                for msg in messages:
                    raw_atts = msg.get("attachments", [])
                    att_meta = [
                        {
                            "filename": str(a.get("filename", "attachment")),
                            "content_type": str(
                                a.get("content_type", "application/octet-stream")
                            ),
                            "size_bytes": int(a.get("size_bytes", 0)),
                            "content_id": str(a.get("content_id", "")).strip("<> "),
                        }
                        for a in raw_atts
                        if isinstance(a, dict)
                    ]
                    att_json = json.dumps(att_meta)
                    uid = str(msg["uid"])
                    folder = str(msg["folder"])
                    msg_id = str(msg.get("message_id", "")).strip()
                    if msg_id:
                        self._conn.execute(
                            """
                            DELETE FROM messages
                            WHERE folder = ?
                              AND (uid LIKE '%-moved-%' OR uid LIKE 'local-%')
                              AND uid != ?
                              AND message_id = ?
                            """,
                            (folder, uid, msg_id),
                        )
                    cur = self._conn.execute(
                        """
                        INSERT INTO messages (
                            uid, folder, sender, sender_email, recipients, cc,
                            subject, body, html_body, snippet, timestamp, date_display,
                            is_read, is_starred, message_id, in_reply_to, attachments_json
                        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                        ON CONFLICT(folder, uid) DO UPDATE SET
                            sender = excluded.sender,
                            sender_email = excluded.sender_email,
                            recipients = excluded.recipients,
                            cc = excluded.cc,
                            subject = excluded.subject,
                            body = excluded.body,
                            html_body = excluded.html_body,
                            snippet = excluded.snippet,
                            timestamp = excluded.timestamp,
                            date_display = excluded.date_display,
                            is_read = excluded.is_read,
                            is_starred = excluded.is_starred,
                            message_id = excluded.message_id,
                            in_reply_to = excluded.in_reply_to,
                            attachments_json = excluded.attachments_json
                        """,
                        (
                            uid,
                            folder,
                            str(msg["sender"]),
                            str(msg["sender_email"]),
                            str(msg.get("recipients", "")),
                            str(msg.get("cc", "")),
                            str(msg.get("subject", "(no subject)")),
                            str(msg.get("body", "")),
                            str(msg.get("html_body", "")),
                            str(msg.get("snippet", "")),
                            int(msg.get("timestamp", int(time.time()))),
                            str(msg.get("date_display", "")),
                            1 if msg.get("is_read") else 0,
                            1 if msg.get("is_starred") else 0,
                            msg_id,
                            str(msg.get("in_reply_to", "")),
                            att_json,
                        ),
                    )
                    if cur.rowcount:
                        inserted += 1

                    # Persist attachment binary payloads & inline content_id in attachments table
                    payload_rows = [
                        (
                            str(a.get("filename", "attachment")),
                            str(a.get("content_type", "application/octet-stream")),
                            int(a.get("size_bytes", len(a.get("payload") or b""))),
                            str(a.get("content_id", "")).strip("<> "),
                            sqlite3.Binary(bytes(a["payload"])),
                        )
                        for a in raw_atts
                        if isinstance(a, dict) and a.get("payload") is not None
                    ]
                    if payload_rows:
                        id_row = self._conn.execute(
                            "SELECT id FROM messages WHERE folder = ? AND uid = ?",
                            (folder, uid),
                        ).fetchone()
                        if id_row is not None:
                            db_msg_id = int(id_row["id"])
                            self._conn.execute(
                                "DELETE FROM attachments WHERE message_id = ?",
                                (db_msg_id,),
                            )
                            self._conn.executemany(
                                """
                                INSERT INTO attachments (
                                    message_id, filename, content_type, size_bytes, content_id, payload
                                ) VALUES (?, ?, ?, ?, ?, ?)
                                """,
                                [
                                    (db_msg_id, fname, ctype, size_b, cid, blob)
                                    for fname, ctype, size_b, cid, blob in payload_rows
                                ],
                            )
        return inserted

    def set_read(self, message_id: int, is_read: bool) -> Optional[Tuple[str, str]]:
        with self._lock:
            if self._closed:
                return None
            with self._conn:
                row = self._conn.execute(
                    "SELECT folder, uid FROM messages WHERE id = ?", (message_id,)
                ).fetchone()
                self._conn.execute(
                    "UPDATE messages SET is_read = ? WHERE id = ?",
                    (1 if is_read else 0, message_id),
                )
                return (str(row["folder"]), str(row["uid"])) if row else None

    def set_starred(self, message_id: int, is_starred: bool) -> Optional[Tuple[str, str]]:
        with self._lock:
            if self._closed:
                return None
            with self._conn:
                row = self._conn.execute(
                    "SELECT folder, uid FROM messages WHERE id = ?", (message_id,)
                ).fetchone()
                self._conn.execute(
                    "UPDATE messages SET is_starred = ? WHERE id = ?",
                    (1 if is_starred else 0, message_id),
                )
                return (str(row["folder"]), str(row["uid"])) if row else None

    def move_to_folder(
        self, message_id: int, target_folder: str
    ) -> Optional[Tuple[str, str]]:
        with self._lock:
            if self._closed:
                return None
            with self._conn:
                row = self._conn.execute(
                    "SELECT folder, uid FROM messages WHERE id = ?", (message_id,)
                ).fetchone()
                if not row:
                    return None
                source_folder = str(row["folder"])
                source_uid = str(row["uid"])
                new_uid = f"{source_uid}-moved-{int(time.time() * 1000)}"
                self._conn.execute(
                    "UPDATE messages SET folder = ?, uid = ? WHERE id = ?",
                    (target_folder, new_uid, message_id),
                )
                return (source_folder, source_uid)

    def update_moved_uid(
        self, target_folder: str, source_uid: str, real_uid: str
    ) -> bool:
        """Replace synthetic '<source_uid>-moved-*' UID with the real IMAP target UID."""
        if not target_folder or not source_uid or not real_uid:
            return False
        with self._lock:
            if self._closed:
                return False
            with self._conn:
                row = self._conn.execute(
                    """
                    SELECT id FROM messages
                    WHERE folder = ? AND uid LIKE ?
                    ORDER BY id DESC LIMIT 1
                    """,
                    (target_folder, f"{source_uid}-moved-%"),
                ).fetchone()
                if not row:
                    return False
                moved_id = int(row["id"])
                self._conn.execute(
                    "DELETE FROM messages WHERE folder = ? AND uid = ? AND id != ?",
                    (target_folder, real_uid, moved_id),
                )
                self._conn.execute(
                    "UPDATE messages SET uid = ? WHERE id = ?",
                    (real_uid, moved_id),
                )
                return True

    def delete_permanently(self, message_id: int) -> Optional[Tuple[str, str]]:
        with self._lock:
            if self._closed:
                return None
            with self._conn:
                row = self._conn.execute(
                    "SELECT folder, uid FROM messages WHERE id = ?", (message_id,)
                ).fetchone()
                self._conn.execute("DELETE FROM messages WHERE id = ?", (message_id,))
                return (str(row["folder"]), str(row["uid"])) if row else None

    def save_local_message(
        self,
        folder: str,
        sender: str,
        sender_email: str,
        recipients: str,
        cc: str,
        subject: str,
        body: str,
        is_read: bool = True,
        in_reply_to: str = "",
        html_body: str = "",
        message_id: str = "",
    ) -> int:
        now = int(time.time())
        date_display = time.strftime("%H:%M", time.localtime(now))
        snippet = " ".join(body.split())[:120]
        uid = f"local-{now}-{os.urandom(4).hex()}"
        resolved_msg_id = message_id.strip() or f"<{uid}@vibemail.local>"
        with self._lock:
            if self._closed:
                return 0
            with self._conn:
                cur = self._conn.execute(
                    """
                    INSERT INTO messages (
                        uid, folder, sender, sender_email, recipients, cc,
                        subject, body, html_body, snippet, timestamp, date_display,
                        is_read, is_starred, message_id, in_reply_to, attachments_json
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, ?, ?, '[]')
                    """,
                    (
                        uid,
                        folder,
                        sender,
                        sender_email,
                        recipients,
                        cc,
                        subject or "(no subject)",
                        body,
                        html_body,
                        snippet,
                        now,
                        date_display,
                        1 if is_read else 0,
                        resolved_msg_id,
                        in_reply_to,
                    ),
                )
                return int(cur.lastrowid)

    def close(self) -> None:
        with self._lock:
            if self._closed:
                return
            self._closed = True
            try:
                self._conn.commit()
                self._conn.close()
            except sqlite3.Error:
                pass
