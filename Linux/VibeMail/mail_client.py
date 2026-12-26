"""VibeMail IMAP/SMTP background sync engine & KDE KWallet keyring integration.

Runs all network operations off the Qt main thread so the matte canvas stays
at 60+ fps with zero blocking. Secrets are stored via `keyring` (KDE KWallet /
freedesktop SecretService on Kubuntu) and wiped from memory after each cycle.
Supports incremental UID syncing (FLAGS-only for cached UIDs, BODY.PEEK[] only
for new UIDs up to the latest 100), rich HTML + inline cid: image extraction,
and two-way IMAP flag/folder mutations.
"""

from __future__ import annotations

import base64
import email
import email.policy
import email.utils
import imaplib
import mimetypes
import re
import smtplib
import socket
import ssl
import sys
import threading
import time
from email.message import EmailMessage
from pathlib import Path
from typing import Any, Dict, List, Optional, Sequence, Tuple

from PyQt6.QtCore import QObject, QThread, pyqtSignal, pyqtSlot

from database import AccountConfig, MailDatabase, secure_wipe_bytearray

try:
    import keyring
except ImportError:  # pragma: no cover - optional runtime fallback
    keyring = None

try:
    import html2text
except ImportError:  # pragma: no cover
    html2text = None


KEYRING_SERVICE = "VibeMail"
MAX_SYNC_MESSAGES = 100
FLAGS_BATCH_SIZE = 50

FOLDER_MAP_REMOTE = {
    "INBOX": "INBOX",
    "Sent": "Sent",
    "Drafts": "Drafts",
    "Archive": "Archive",
    "Trash": "Trash",
}

FOLDER_MAP_GMAIL = {
    "INBOX": "INBOX",
    "Sent": "[Gmail]/Sent Mail",
    "Drafts": "[Gmail]/Drafts",
    "Archive": "[Gmail]/All Mail",
    "Trash": "[Gmail]/Trash",
}

_UID_RE = re.compile(rb"UID\s+(\d+)", re.IGNORECASE)
_FLAGS_RE = re.compile(rb"FLAGS\s*\(([^)]*)\)", re.IGNORECASE)


def is_gmail_account(cfg: AccountConfig) -> bool:
    return cfg.provider.lower() == "gmail" or "gmail.com" in cfg.imap_host.lower()


_REMOTE_FOLDER_CACHE: Dict[Tuple[str, str, str], str] = {}
_LIST_LINE_RE = re.compile(rb'^\(([^)]*)\)\s+(?:"[^"]*"|NIL)\s+(.+)$')
_SPECIAL_USE_MAP = {
    "Sent": (b"\\SENT",),
    "Drafts": (b"\\DRAFTS",),
    "Archive": (b"\\ALL", b"\\ARCHIVE"),
    "Trash": (b"\\TRASH",),
}


def resolve_remote_folder(cfg: AccountConfig, folder: str) -> str:
    table = FOLDER_MAP_GMAIL if is_gmail_account(cfg) else FOLDER_MAP_REMOTE
    return table.get(folder, folder)


def discover_remote_folder(
    imap_conn: imaplib.IMAP4_SSL, cfg: AccountConfig, folder: str
) -> str:
    if folder == "INBOX":
        return "INBOX"
    cache_key = (cfg.imap_host, cfg.email, folder)
    cached = _REMOTE_FOLDER_CACHE.get(cache_key)
    if cached:
        return cached

    targets = _SPECIAL_USE_MAP.get(folder)
    if targets:
        try:
            status, boxes = imap_conn.list()
            if status == "OK" and boxes:
                for raw_box in boxes:
                    if not isinstance(raw_box, bytes):
                        continue
                    m = _LIST_LINE_RE.match(raw_box)
                    if not m:
                        continue
                    attrs = m.group(1).upper()
                    if any(flag in attrs for flag in targets):
                        mailbox = m.group(2).strip()
                        if mailbox.startswith(b'"') and mailbox.endswith(b'"') and len(mailbox) >= 2:
                            mailbox = mailbox[1:-1]
                        resolved = mailbox.decode("utf-8", errors="ignore")
                        _REMOTE_FOLDER_CACHE[cache_key] = resolved
                        return resolved
        except Exception:
            pass

    fallback = resolve_remote_folder(cfg, folder)
    _REMOTE_FOLDER_CACHE[cache_key] = fallback
    return fallback


def build_xoauth2_string(username: str, access_token: str) -> bytes:
    return f"user={username}\x01auth=Bearer {access_token}\x01\x01".encode("utf-8")


def is_remote_uid(uid: str) -> bool:
    """Return True only for numeric IMAP UIDs (excludes synthetic local-* UIDs)."""
    return bool(uid) and uid.isdigit()


_COPYUID_RE = re.compile(
    rb"COPYUID\s+\d+\s+([0-9,:]+)\s+([0-9,:]+)", re.IGNORECASE
)


def parse_imap_flag_entry(raw_entry: bytes) -> Optional[Tuple[str, bool, bool]]:
    """Extract (uid, is_read, is_starred) from a FLAGS-only IMAP FETCH response line."""
    uid_match = _UID_RE.search(raw_entry)
    flags_match = _FLAGS_RE.search(raw_entry)
    if not uid_match or not flags_match:
        return None
    uid_str = uid_match.group(1).decode("ascii", errors="ignore")
    flags_upper = flags_match.group(1).upper()
    is_read = b"\\SEEN" in flags_upper
    is_starred = b"\\FLAGGED" in flags_upper
    return (uid_str, is_read, is_starred)


def extract_fetch_body_and_flags(
    msg_data: Sequence[Any],
) -> Optional[Tuple[bytes, bytes]]:
    """Extract (body_bytes, flags_bytes) from an IMAP FETCH (FLAGS BODY.PEEK[]) response.

    Collects all non-body bytes elements across ``msg_data`` so servers that emit
    ``FLAGS (\\Seen)`` *after* the literal body are parsed accurately.
    """
    body_bytes: Optional[bytes] = None
    meta_parts: List[bytes] = []
    for item in msg_data:
        if isinstance(item, tuple) and len(item) >= 2:
            if isinstance(item[0], bytes):
                meta_parts.append(item[0])
            if body_bytes is None and isinstance(item[1], bytes):
                body_bytes = item[1]
        elif isinstance(item, bytes):
            meta_parts.append(item)
    if body_bytes is None:
        return None
    return body_bytes, b" ".join(meta_parts)


def parse_copyuid_target(
    copy_data: Any, untagged_copyuid: Any = None
) -> Optional[str]:
    """Parse destination UID from RFC 4315 COPYUID response data if present."""
    candidates: List[bytes] = []
    for source in (untagged_copyuid, copy_data):
        if isinstance(source, (list, tuple)):
            for elem in source:
                if isinstance(elem, bytes):
                    candidates.append(elem)
                elif isinstance(elem, str):
                    candidates.append(elem.encode("ascii", errors="ignore"))
                elif isinstance(elem, tuple):
                    for sub in elem:
                        if isinstance(sub, bytes):
                            candidates.append(sub)
        elif isinstance(source, bytes):
            candidates.append(source)
        elif isinstance(source, str):
            candidates.append(source.encode("ascii", errors="ignore"))

    for raw in candidates:
        m = _COPYUID_RE.search(raw)
        if m:
            dest_set = m.group(2).decode("ascii", errors="ignore").strip()
            first_uid = dest_set.split(",")[0].split(":")[0].strip()
            if first_uid.isdigit():
                return first_uid
    return None


def store_password(account_email: str, password: str) -> Tuple[bool, str]:
    """Persist password in KDE KWallet / SecretService via keyring and verify read-back."""
    if not account_email:
        return (False, "email address required")
    if keyring is None:
        return (False, "python-keyring unavailable")
    try:
        backend = keyring.get_keyring()
        backend_id = f"{type(backend).__module__}.{type(backend).__name__}".lower()
        if "fail" in backend_id or "null" in backend_id:
            return (False, f"non-persistent backend ({type(backend).__name__})")
        keyring.set_password(KEYRING_SERVICE, account_email, password)
        verified = keyring.get_password(KEYRING_SERVICE, account_email)
        if verified != password:
            return (False, "password not persisted by keyring")
        return (True, "")
    except Exception as exc:
        reason = str(exc).strip() or type(exc).__name__
        return (False, reason)


def load_password_buffer(account_email: str) -> Optional[bytearray]:
    """Retrieve password into a mutable bytearray so it can be zeroed after use."""
    if not keyring or not account_email:
        return None
    try:
        secret = keyring.get_password(KEYRING_SERVICE, account_email)
        if secret is None:
            return None
        return bytearray(secret.encode("utf-8"))
    except Exception:
        return None


def html_to_plain(html_content: str) -> str:
    """Convert HTML emails into clean, distraction-free plain text."""
    if html2text is not None:
        converter = html2text.HTML2Text()
        converter.ignore_images = True
        converter.body_width = 0
        converter.ignore_emphasis = False
        return converter.handle(html_content).replace("\r\n", "\n").replace("\r", "\n").strip()

    stripped = re.sub(r"(?is)<(script|style).*?>.*?</\1>", "", html_content)
    stripped = re.sub(r"(?i)<br\s*/?>", "\n", stripped)
    stripped = re.sub(r"(?i)</p\s*>", "\n\n", stripped)
    stripped = re.sub(r"<[^>]+>", "", stripped)
    stripped = re.sub(r"\n{3,}", "\n\n", stripped)
    return stripped.replace("\r", "").strip()


def parse_rfc822_message(raw_bytes: bytes, uid: str, folder: str, flags: bytes) -> Dict[str, Any]:
    """Decode raw RFC 822 email bytes into a VibeMail SQLite record (with HTML & inline cid: images)."""
    msg = email.message_from_bytes(raw_bytes, policy=email.policy.default)

    from_header = str(msg.get("From", "Unknown"))
    display_name, sender_email = email.utils.parseaddr(from_header)
    sender = display_name.strip() or sender_email or "Unknown"

    recipients = str(msg.get("To", ""))
    cc = str(msg.get("Cc", ""))
    subject = str(msg.get("Subject", "(no subject)")).strip() or "(no subject)"
    message_id = str(msg.get("Message-ID", "")).strip()
    in_reply_to = str(msg.get("In-Reply-To", "")).strip()

    date_hdr = msg.get("Date")
    timestamp = int(time.time())
    if date_hdr:
        try:
            parsed_dt = email.utils.parsedate_to_datetime(date_hdr)
            if parsed_dt is not None:
                timestamp = int(parsed_dt.timestamp())
        except (TypeError, ValueError):
            pass

    now_local = time.localtime()
    msg_local = time.localtime(timestamp)
    if (msg_local.tm_year, msg_local.tm_yday) == (now_local.tm_year, now_local.tm_yday):
        date_display = time.strftime("%H:%M", msg_local)
    elif msg_local.tm_year == now_local.tm_year:
        date_display = time.strftime("%b %d", msg_local)
    else:
        date_display = time.strftime("%Y-%m-%d", msg_local)

    plain_parts: List[str] = []
    html_parts: List[str] = []
    attachments: List[Dict[str, Any]] = []

    if msg.is_multipart():
        for part in msg.walk():
            if part.is_multipart():
                continue
            disposition = str(part.get_content_disposition() or "").lower()
            content_type = part.get_content_type()
            maintype = part.get_content_maintype()
            filename = part.get_filename()
            content_id = str(part.get("Content-ID", "")).strip("<> ")

            if disposition == "attachment" or filename or maintype == "image":
                payload = part.get_payload(decode=True) or b""
                subtype = part.get_content_subtype() or "bin"
                if filename:
                    resolved_name = filename
                elif maintype == "image":
                    resolved_name = (
                        f"{content_id}.{subtype}"
                        if content_id
                        else f"inline_{len(attachments) + 1}.{subtype}"
                    )
                else:
                    resolved_name = "attachment"
                attachments.append(
                    {
                        "filename": resolved_name,
                        "content_type": content_type,
                        "size_bytes": len(payload),
                        "content_id": content_id,
                        "payload": payload,
                    }
                )
                continue

            if content_type == "text/plain":
                try:
                    plain_parts.append(part.get_content())
                except Exception:
                    raw_p = part.get_payload(decode=True) or b""
                    plain_parts.append(raw_p.decode("utf-8", errors="replace"))
            elif content_type == "text/html":
                try:
                    html_parts.append(part.get_content())
                except Exception:
                    raw_h = part.get_payload(decode=True) or b""
                    html_parts.append(raw_h.decode("utf-8", errors="replace"))
    else:
        content_type = msg.get_content_type()
        maintype = msg.get_content_maintype()
        filename = msg.get_filename()
        content_id = str(msg.get("Content-ID", "")).strip("<> ")
        if maintype == "image" or filename:
            payload = msg.get_payload(decode=True) or b""
            subtype = msg.get_content_subtype() or "bin"
            attachments.append(
                {
                    "filename": filename or f"inline_1.{subtype}",
                    "content_type": content_type,
                    "size_bytes": len(payload),
                    "content_id": content_id,
                    "payload": payload,
                }
            )
        else:
            try:
                content = msg.get_content()
            except Exception:
                raw_b = msg.get_payload(decode=True) or b""
                content = raw_b.decode("utf-8", errors="replace")
            if content_type == "text/html":
                html_parts.append(str(content))
            else:
                plain_parts.append(str(content))

    html_body = "\n".join(html_parts).strip()

    if plain_parts:
        body = "\n".join(plain_parts).replace("\r\n", "\n").replace("\r", "\n").strip()
    elif html_parts:
        body = html_to_plain(html_body)
    else:
        body = ""

    snippet = " ".join(body.split())[:120]
    flags_upper = flags.upper()
    is_read = b"\\SEEN" in flags_upper
    is_starred = b"\\FLAGGED" in flags_upper

    return {
        "uid": uid,
        "folder": folder,
        "sender": sender,
        "sender_email": sender_email or sender,
        "recipients": recipients,
        "cc": cc,
        "subject": subject,
        "body": body,
        "html_body": html_body,
        "snippet": snippet,
        "timestamp": timestamp,
        "date_display": date_display,
        "is_read": is_read,
        "is_starred": is_starred,
        "message_id": message_id,
        "in_reply_to": in_reply_to,
        "attachments": attachments,
    }


class MailSyncWorker(QObject):
    """Background IMAP sync, two-way flag/folder mutation, and SMTP worker on a QThread."""

    sync_started = pyqtSignal(str)
    sync_finished = pyqtSignal(str, int)
    sync_failed = pyqtSignal(str)
    mutation_finished = pyqtSignal(str)
    mutation_failed = pyqtSignal(str)
    send_finished = pyqtSignal(str)
    send_failed = pyqtSignal(str)

    def __init__(self, db: MailDatabase) -> None:
        super().__init__()
        self.db = db
        self._cancel_event = threading.Event()
        self._conn_lock = threading.Lock()
        self._active_imap: Optional[imaplib.IMAP4_SSL] = None
        self._active_smtp: Optional[smtplib.SMTP] = None

    def cancel(self) -> None:
        """Signal active sync/mutation/send loops to stop and abort live sockets."""
        self._cancel_event.set()
        with self._conn_lock:
            imap_conn = self._active_imap
            smtp_conn = self._active_smtp
        if imap_conn is not None:
            try:
                sock = getattr(imap_conn, "sock", None)
                if sock is not None:
                    try:
                        sock.shutdown(socket.SHUT_RDWR)
                    except OSError:
                        pass
                    sock.close()
            except Exception:
                pass
        if smtp_conn is not None:
            try:
                sock = getattr(smtp_conn, "sock", None)
                if sock is not None:
                    try:
                        sock.shutdown(socket.SHUT_RDWR)
                    except OSError:
                        pass
                    sock.close()
            except Exception:
                pass

    def _set_active_imap(self, conn: Optional[imaplib.IMAP4_SSL]) -> None:
        with self._conn_lock:
            self._active_imap = conn

    def _set_active_smtp(self, conn: Optional[smtplib.SMTP]) -> None:
        with self._conn_lock:
            self._active_smtp = conn

    def _resolve_credentials(self) -> Tuple[AccountConfig, Optional[bytearray]]:
        cfg = self.db.load_account_config()
        pwd_buf = load_password_buffer(cfg.email) if cfg.email else None
        return cfg, pwd_buf

    def _connect_imap(
        self, cfg: AccountConfig, pwd_buf: bytearray
    ) -> imaplib.IMAP4_SSL:
        ctx = ssl.create_default_context()
        imap_conn = imaplib.IMAP4_SSL(cfg.imap_host, cfg.imap_port, ssl_context=ctx, timeout=20)
        self._set_active_imap(imap_conn)
        username = cfg.username or cfg.email
        secret = pwd_buf.decode("utf-8")
        if secret.startswith("ya29."):
            xoauth = build_xoauth2_string(username, secret)
            imap_conn.authenticate("XOAUTH2", lambda _challenge: xoauth)
        else:
            imap_conn.login(username, secret)
        return imap_conn

    @staticmethod
    def _authenticate_smtp(smtp: smtplib.SMTP, username: str, secret: str) -> None:
        if secret.startswith("ya29."):
            xoauth_b64 = base64.b64encode(
                build_xoauth2_string(username, secret)
            ).decode("ascii")
            code, resp = smtp.docmd("AUTH", f"XOAUTH2 {xoauth_b64}")
            if code != 235:
                raise smtplib.SMTPAuthenticationError(code, resp)
        else:
            smtp.login(username, secret)

    @pyqtSlot(str)
    def sync_folder(self, folder: str) -> None:
        if self._cancel_event.is_set():
            return
        pwd_buf: Optional[bytearray] = None
        imap_conn: Optional[imaplib.IMAP4_SSL] = None
        try:
            cfg, pwd_buf = self._resolve_credentials()
            if self._cancel_event.is_set():
                return
            if not cfg.imap_host or not cfg.email:
                self.sync_finished.emit(folder, 0)
                return

            if not pwd_buf:
                self.sync_failed.emit("keyring password missing (Ctrl+,)")
                return

            self.sync_started.emit(folder)
            imap_conn = self._connect_imap(cfg, pwd_buf)
            if self._cancel_event.is_set():
                return

            remote_box = discover_remote_folder(imap_conn, cfg, folder)
            status, _ = imap_conn.select(f'"{remote_box}"', readonly=True)
            if status != "OK" or self._cancel_event.is_set():
                if not self._cancel_event.is_set():
                    self.sync_finished.emit(folder, 0)
                return

            if is_gmail_account(cfg) and folder == "Archive":
                try:
                    status, data = imap_conn.uid(
                        "search",
                        None,
                        'X-GM-RAW "-in:inbox -in:sent -in:drafts -in:trash"',
                    )
                except imaplib.IMAP4.error:
                    status, data = "NO", []
                if status != "OK":
                    status, data = imap_conn.uid("search", None, "ALL")
            else:
                status, data = imap_conn.uid("search", None, "ALL")
            if self._cancel_event.is_set():
                return
            if status != "OK" or not data or not data[0]:
                self.sync_finished.emit(folder, 0)
                return

            all_uids = data[0].split()
            recent_uids = all_uids[-MAX_SYNC_MESSAGES:]

            existing_uids = self.db.get_folder_uids(folder)
            known_uids: List[bytes] = []
            new_uids: List[bytes] = []

            for raw_uid in recent_uids:
                uid_str = raw_uid.decode("ascii", errors="ignore")
                if uid_str in existing_uids:
                    known_uids.append(raw_uid)
                else:
                    new_uids.append(raw_uid)

            # 1. Fetch only FLAGS for UIDs already present in SQLite (skip BODY.PEEK[])
            flag_updates: List[Tuple[str, bool, bool]] = []
            for start in range(0, len(known_uids), FLAGS_BATCH_SIZE):
                if self._cancel_event.is_set():
                    return
                chunk = known_uids[start : start + FLAGS_BATCH_SIZE]
                uid_set = b",".join(chunk)
                f_status, flag_data = imap_conn.uid("fetch", uid_set, "(FLAGS)")
                if f_status != "OK" or not flag_data:
                    continue
                for item in flag_data:
                    raw_line = item[0] if isinstance(item, tuple) else item
                    if isinstance(raw_line, bytes):
                        parsed = parse_imap_flag_entry(raw_line)
                        if parsed is not None:
                            flag_updates.append(parsed)

            if self._cancel_event.is_set():
                return

            updated_flags = (
                self.db.update_flags_by_uid(folder, flag_updates)
                if flag_updates
                else 0
            )

            # 2. Download full BODY.PEEK[] only for new UIDs (up to latest 100)
            parsed_records: List[Dict[str, Any]] = []
            for raw_uid in reversed(new_uids):
                if self._cancel_event.is_set():
                    return
                uid_str = raw_uid.decode("ascii", errors="ignore")
                f_status, msg_data = imap_conn.uid(
                    "fetch", raw_uid, "(FLAGS BODY.PEEK[])"
                )
                if f_status != "OK" or not msg_data:
                    continue
                extracted = extract_fetch_body_and_flags(msg_data)
                if extracted is not None:
                    body_bytes, flags_bytes = extracted
                    parsed_records.append(
                        parse_rfc822_message(body_bytes, uid_str, folder, flags_bytes)
                    )

            if self._cancel_event.is_set():
                return

            inserted = self.db.upsert_messages(parsed_records) if parsed_records else 0
            if not self._cancel_event.is_set():
                self.sync_finished.emit(folder, inserted + updated_flags)
        except Exception as exc:
            if not self._cancel_event.is_set():
                self.sync_failed.emit(str(exc)[:80])
        finally:
            self._set_active_imap(None)
            secure_wipe_bytearray(pwd_buf)
            if imap_conn is not None:
                try:
                    imap_conn.logout()
                except Exception:
                    pass

    @pyqtSlot(str, str, str, bool)
    def update_flag(self, folder: str, uid: str, flag: str, enabled: bool) -> None:
        """Persist \\Seen or \\Flagged changes back to the IMAP server via UID STORE."""
        if not is_remote_uid(uid) or self._cancel_event.is_set():
            return
        pwd_buf: Optional[bytearray] = None
        imap_conn: Optional[imaplib.IMAP4_SSL] = None
        try:
            cfg, pwd_buf = self._resolve_credentials()
            if self._cancel_event.is_set() or not cfg.imap_host or not cfg.email or not pwd_buf:
                return

            imap_conn = self._connect_imap(cfg, pwd_buf)
            if self._cancel_event.is_set():
                return
            remote_box = discover_remote_folder(imap_conn, cfg, folder)
            status, _ = imap_conn.select(f'"{remote_box}"', readonly=False)
            if status != "OK":
                if not self._cancel_event.is_set():
                    self.mutation_failed.emit(f"select {remote_box} failed")
                return
            op = "+FLAGS.SILENT" if enabled else "-FLAGS.SILENT"
            s_status, _ = imap_conn.uid("store", uid, op, f"({flag})")
            if s_status != "OK":
                if not self._cancel_event.is_set():
                    self.mutation_failed.emit(f"flag {flag} failed")
                return
            if not self._cancel_event.is_set():
                self.mutation_finished.emit("synced")
        except Exception as exc:
            if not self._cancel_event.is_set():
                self.mutation_failed.emit(str(exc)[:80])
        finally:
            self._set_active_imap(None)
            secure_wipe_bytearray(pwd_buf)
            if imap_conn is not None:
                try:
                    imap_conn.logout()
                except Exception:
                    pass

    @pyqtSlot(str, str, str)
    def move_message(self, source_folder: str, uid: str, target_folder: str) -> None:
        """Persist Archive / Trash / Delete via UID COPY + \\Deleted + EXPUNGE."""
        if not is_remote_uid(uid) or self._cancel_event.is_set():
            return
        pwd_buf: Optional[bytearray] = None
        imap_conn: Optional[imaplib.IMAP4_SSL] = None
        needs_target_sync = False
        try:
            cfg, pwd_buf = self._resolve_credentials()
            if self._cancel_event.is_set() or not cfg.imap_host or not cfg.email or not pwd_buf:
                return

            imap_conn = self._connect_imap(cfg, pwd_buf)
            if self._cancel_event.is_set():
                return
            src_remote = discover_remote_folder(imap_conn, cfg, source_folder)
            status, _ = imap_conn.select(f'"{src_remote}"', readonly=False)
            if status != "OK":
                if not self._cancel_event.is_set():
                    self.mutation_failed.emit(f"select {src_remote} failed")
                return

            if target_folder:
                dst_remote = discover_remote_folder(imap_conn, cfg, target_folder)
                if dst_remote != src_remote:
                    c_status, c_data = imap_conn.uid("copy", uid, f'"{dst_remote}"')
                    if c_status != "OK":
                        if not self._cancel_event.is_set():
                            self.mutation_failed.emit(f"copy to {dst_remote} failed")
                        return
                    untagged_copyuid = None
                    try:
                        _, untagged_copyuid = imap_conn.response("COPYUID")
                    except Exception:
                        untagged_copyuid = None
                    new_target_uid = parse_copyuid_target(c_data, untagged_copyuid)
                    if new_target_uid:
                        self.db.update_moved_uid(target_folder, uid, new_target_uid)
                    else:
                        needs_target_sync = True

            d_status, _ = imap_conn.uid("store", uid, "+FLAGS.SILENT", r"(\Deleted)")
            if d_status != "OK":
                if not self._cancel_event.is_set():
                    self.mutation_failed.emit("delete flag failed")
                return
            imap_conn.expunge()
            if not self._cancel_event.is_set():
                self.mutation_finished.emit(
                    target_folder.lower() if target_folder else "deleted"
                )
        except Exception as exc:
            if not self._cancel_event.is_set():
                self.mutation_failed.emit(str(exc)[:80])
        finally:
            self._set_active_imap(None)
            secure_wipe_bytearray(pwd_buf)
            if imap_conn is not None:
                try:
                    imap_conn.logout()
                except Exception:
                    pass

        if needs_target_sync and target_folder and not self._cancel_event.is_set():
            self.sync_folder(target_folder)

    @pyqtSlot(str, str, str, str, str, list)
    def send_email(
        self,
        to_addr: str,
        cc_addr: str,
        subject: str,
        body: str,
        in_reply_to: str,
        attachments: Optional[List[str]] = None,
    ) -> None:
        if self._cancel_event.is_set():
            return
        pwd_buf: Optional[bytearray] = None
        try:
            cfg, pwd_buf = self._resolve_credentials()
            if self._cancel_event.is_set():
                return
            sender_email = cfg.email or "you@localhost"
            sender_name = cfg.display_name or sender_email

            # Always save locally to Sent immediately for instant UX
            if not cfg.smtp_host or not cfg.email:
                self.db.save_local_message(
                    folder="Sent",
                    sender=sender_name,
                    sender_email=sender_email,
                    recipients=to_addr,
                    cc=cc_addr,
                    subject=subject,
                    body=body,
                    is_read=True,
                    in_reply_to=in_reply_to,
                )
                self.send_finished.emit("saved to Sent (offline mode)")
                return

            if not pwd_buf:
                self.send_failed.emit("keyring password missing (Ctrl+,)")
                return

            msg = EmailMessage()
            msg["From"] = email.utils.formataddr((sender_name, sender_email))
            msg["To"] = to_addr
            if cc_addr.strip():
                msg["Cc"] = cc_addr.strip()
            msg["Subject"] = subject or "(no subject)"
            domain = sender_email.split("@")[-1] if "@" in sender_email else "localhost"
            msg["Message-ID"] = email.utils.make_msgid(domain=domain)
            msg["Date"] = email.utils.formatdate(localtime=True)
            if in_reply_to.strip():
                msg["In-Reply-To"] = in_reply_to.strip()
                msg["References"] = in_reply_to.strip()
            msg.set_content(body)
            for file_path_str in attachments or []:
                fpath = Path(file_path_str)
                if not fpath.is_file():
                    raise FileNotFoundError(f"Attachment missing: {fpath.name}")
                if fpath.stat().st_size > 25 * 1024 * 1024:
                    raise ValueError(f"{fpath.name} exceeds 25 MB limit")
                ctype, encoding = mimetypes.guess_type(str(fpath))
                if ctype is None or encoding is not None:
                    ctype = "application/octet-stream"
                maintype, subtype = ctype.split("/", 1)
                msg.add_attachment(
                    fpath.read_bytes(),
                    maintype=maintype,
                    subtype=subtype,
                    filename=fpath.name,
                )

            ctx = ssl.create_default_context()
            username = cfg.username or cfg.email
            secret = pwd_buf.decode("utf-8")
            if cfg.smtp_starttls or cfg.smtp_port == 587:
                with smtplib.SMTP(cfg.smtp_host, cfg.smtp_port, timeout=20) as smtp:
                    self._set_active_smtp(smtp)
                    smtp.ehlo()
                    smtp.starttls(context=ctx)
                    smtp.ehlo()
                    self._authenticate_smtp(smtp, username, secret)
                    smtp.send_message(msg)
            else:
                with smtplib.SMTP_SSL(
                    cfg.smtp_host, cfg.smtp_port, context=ctx, timeout=20
                ) as smtp:
                    self._set_active_smtp(smtp)
                    self._authenticate_smtp(smtp, username, secret)
                    smtp.send_message(msg)

            self.db.save_local_message(
                folder="Sent",
                sender=sender_name,
                sender_email=sender_email,
                recipients=to_addr,
                cc=cc_addr,
                subject=subject,
                body=body,
                is_read=True,
                in_reply_to=in_reply_to,
                message_id=str(msg["Message-ID"]),
            )
            print(f"[VibeMail SMTP] Delivered to {to_addr} via {cfg.smtp_host}:{cfg.smtp_port}", file=sys.stderr)
            if not self._cancel_event.is_set():
                self.send_finished.emit("sent")
        except Exception as exc:
            print(f"[VibeMail SMTP error] {exc}", file=sys.stderr)
            if not self._cancel_event.is_set():
                self.send_failed.emit(str(exc)[:80])
        finally:
            self._set_active_smtp(None)
            secure_wipe_bytearray(pwd_buf)


class MailClientController(QObject):
    """Owns the background QThread and queues sync/mutation/send requests safely."""

    request_sync = pyqtSignal(str)
    request_flag_update = pyqtSignal(str, str, str, bool)
    request_move_message = pyqtSignal(str, str, str)
    request_send = pyqtSignal(str, str, str, str, str, list)

    def __init__(self, db: MailDatabase) -> None:
        super().__init__()
        self.thread = QThread()
        self.worker = MailSyncWorker(db)
        self.worker.moveToThread(self.thread)

        self.request_sync.connect(self.worker.sync_folder)
        self.request_flag_update.connect(self.worker.update_flag)
        self.request_move_message.connect(self.worker.move_message)
        self.request_send.connect(self.worker.send_email)
        self.thread.start()

    def sync_folder(self, folder: str) -> None:
        self.request_sync.emit(folder)

    def update_flag(self, folder: str, uid: str, flag: str, enabled: bool) -> None:
        self.request_flag_update.emit(folder, uid, flag, enabled)

    def move_message(self, source_folder: str, uid: str, target_folder: str) -> None:
        self.request_move_message.emit(source_folder, uid, target_folder)

    def send_email(
        self,
        to_addr: str,
        cc_addr: str,
        subject: str,
        body: str,
        in_reply_to: str = "",
        attachments: Optional[List[str]] = None,
    ) -> None:
        self.request_send.emit(
            to_addr, cc_addr, subject, body, in_reply_to, list(attachments or [])
        )

    def shutdown(self) -> None:
        self.worker.cancel()
        self.thread.quit()
        self.thread.wait(5000)
