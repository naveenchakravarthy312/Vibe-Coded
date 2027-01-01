#!/usr/bin/env python3
"""
ProDesk Relay — Headless zero-dependency LAN Relay / Inbox server.

A tiny Python stdlib companion to KDE Connect for devices that are not awake
at the same time: offline drop-box / device inbox, shared clipboard & snippet
history, Wake-on-LAN buttons, and real-time Server-Sent Events delivery.

Usage:
    python3 server.py                          # listens on 0.0.0.0:8083
    python3 server.py --data-dir /var/lib/prodesk-relay
    python3 server.py --port 8083 --token mysecret --ytdlp-url http://192.168.2.66:8082
"""

from __future__ import annotations

import argparse
import base64
import binascii
import hashlib
import hmac
import ipaddress
import json
import mimetypes
import os
import queue
import re
import secrets
import shutil
import signal
import socket
import sqlite3
import subprocess
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timedelta, timezone
from http import HTTPStatus
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from typing import Any, Callable

VERSION = "1.2.0"
BASE_DIR = Path(__file__).resolve().parent
STATIC_DIR = BASE_DIR / "static"
DEFAULT_DATA_DIR = Path("/var/lib/prodesk-relay")
DEFAULT_SYNC_DIR = Path("/home/prodesk/shared/sync")
DEFAULT_SYNC_POLL_SECONDS = 5.0
DEFAULT_PORT = 8083
DEFAULT_RETENTION_DAYS = 14
DEFAULT_DONE_RETENTION_HOURS = 24
DEFAULT_MAX_UPLOAD_MB = 50
DEFAULT_PROBE_INTERVAL_SECONDS = 45
DEFAULT_YTDLP_URL = "http://192.168.2.66:8082"

SYNC_JSON_MAX_BYTES = 2 * 1024 * 1024
SYNC_BINARY_MAX_BYTES = 100 * 1024 * 1024
SYNC_IMAGE_EXTS = frozenset({".jpg", ".jpeg", ".png", ".webp"})
SYNC_SNIPPET_EXTS = frozenset({".json", ".code-snippets"})
SYNC_IGNORED_NAMES = frozenset({"thumbs.db", "desktop.ini"})
SYNC_IGNORED_SUFFIXES = (".tmp", ".part", ".swp", ".bak")
SYNC_SAFE_NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]{0,120}$")

SHARED_DEVICE_ID = "shared"
SHARED_DEVICE_NAME = "Any / Shared"

DEFAULT_DEVICES: list[dict[str, Any]] = [
    {"id": SHARED_DEVICE_ID, "name": SHARED_DEVICE_NAME, "is_shared": 1, "sort_order": 0},
    {"id": "hphouse", "name": "hphouse", "is_shared": 0, "sort_order": 10},
    {"id": "macbook-air", "name": "MacBook Air", "is_shared": 0, "sort_order": 20},
    {"id": "redmi-note-13", "name": "Redmi Note 13", "is_shared": 0, "sort_order": 30},
    {"id": "moms-surface", "name": "Mom's Surface", "is_shared": 0, "sort_order": 40},
    {"id": "samsung-galaxy-a56", "name": "Samsung Galaxy A56", "is_shared": 0, "sort_order": 50},
]

SAFE_INLINE_IMAGE_MIMES = frozenset({
    "image/png",
    "image/jpeg",
    "image/gif",
    "image/webp",
})

HOSTNAME_RE = re.compile(r"^[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*$")
URL_ONLY_RE = re.compile(r"^https?://[^\s<>]+$", re.IGNORECASE)
YOUTUBE_HOSTS = frozenset({
    "youtube.com",
    "www.youtube.com",
    "m.youtube.com",
    "music.youtube.com",
    "youtu.be",
})
SAFE_EXT_RE = re.compile(r"^\.[a-zA-Z0-9]{1,10}$")
CLEANUP_THROTTLE_SECONDS = 300.0
IDLE_CLEANUP_INTERVAL_SECONDS = 6 * 3600.0


def utc_now() -> datetime:
    return datetime.now(timezone.utc)


def iso_utc(dt: datetime | None) -> str | None:
    if dt is None:
        return None
    return dt.astimezone(timezone.utc).replace(microsecond=0).isoformat().replace("+00:00", "Z")


def parse_iso(value: str | None) -> datetime | None:
    if not value:
        return None
    try:
        raw = value.strip()
        if raw.endswith("Z"):
            raw = raw[:-1] + "+00:00"
        dt = datetime.fromisoformat(raw)
        if dt.tzinfo is None:
            dt = dt.replace(tzinfo=timezone.utc)
        return dt.astimezone(timezone.utc)
    except ValueError:
        return None


def get_lan_addresses() -> list[str]:
    """Best-effort discovery of non-loopback IPv4 LAN addresses for startup hints."""
    addrs: list[str] = []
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


def slugify_device(name: str) -> str:
    slug = re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")
    return slug[:48] or f"dev-{secrets.token_hex(3)}"


def sanitize_filename(name: str) -> str:
    """Return a clean display basename without directory components or control chars."""
    raw = (name or "file").replace("\\", "/").split("/")[-1]
    raw = re.sub(r"[\x00-\x1f\x7f]+", "", raw).strip()
    raw = raw.strip(".")
    if not raw or raw in (".", ".."):
        return "file"
    if len(raw) > 180:
        stem, dot, ext = raw.rpartition(".")
        if dot and len(ext) <= 12:
            raw = f"{stem[:180 - len(ext) - 1]}.{ext}"
        else:
            raw = raw[:180]
    return raw


def is_http_url(text: str) -> bool:
    candidate = text.strip()
    if not URL_ONLY_RE.match(candidate):
        return False
    parsed = urllib.parse.urlparse(candidate)
    return parsed.scheme.lower() in ("http", "https") and bool(parsed.netloc)


def is_youtube_url(text: str) -> bool:
    if not is_http_url(text):
        return False
    parsed = urllib.parse.urlparse(text.strip())
    host = (parsed.hostname or "").lower()
    return host in YOUTUBE_HOSTS


def normalize_mac(mac: str) -> str:
    """Validate and format a MAC address as AA:BB:CC:DD:EE:FF."""
    cleaned = re.sub(r"[:\-\.\s]", "", (mac or "").strip())
    if len(cleaned) != 12 or not re.fullmatch(r"[0-9a-fA-F]{12}", cleaned):
        raise ValueError("Invalid MAC address. Expected 12 hex digits (e.g. AA:BB:CC:DD:EE:FF).")
    upper = cleaned.upper()
    return ":".join(upper[i : i + 2] for i in range(0, 12, 2))


def build_magic_packet(mac: str) -> bytes:
    """Build a 102-byte Wake-on-LAN magic packet."""
    normalized = normalize_mac(mac)
    mac_bytes = bytes.fromhex(normalized.replace(":", ""))
    return (b"\xff" * 6) + (mac_bytes * 16)


def validate_host_or_ip(value: str) -> str:
    raw = (value or "").strip()
    if not raw:
        return ""
    try:
        return str(ipaddress.ip_address(raw))
    except ValueError:
        pass
    if HOSTNAME_RE.match(raw):
        return raw
    raise ValueError(f"Invalid IP address or hostname: {raw}")


def validate_broadcast_ip(value: str) -> str:
    raw = (value or "").strip() or "255.255.255.255"
    try:
        addr = ipaddress.ip_address(raw)
        if not isinstance(addr, ipaddress.IPv4Address):
            raise ValueError("Broadcast address must be an IPv4 address.")
        return str(addr)
    except ValueError as e:
        raise ValueError(f"Invalid broadcast IPv4 address: {raw}") from e


def send_magic_packet(mac: str, broadcast: str = "255.255.255.255", port: int = 9) -> tuple[str, str]:
    """Send a Wake-on-LAN UDP magic packet using pure Python stdlib socket."""
    norm_mac = normalize_mac(mac)
    bcast = validate_broadcast_ip(broadcast)
    packet = build_magic_packet(norm_mac)
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
        sock.sendto(packet, (bcast, int(port)))
    return norm_mac, bcast


def parse_multipart_form(content_type: str, body: bytes) -> tuple[dict[str, str], dict[str, Any] | None]:
    """Parse multipart/form-data without deprecated cgi module (Python 3.13/3.14 safe)."""
    m = re.search(r'boundary=(?:"([^"]+)"|([^\s;]+))', content_type, re.IGNORECASE)
    if not m:
        raise ValueError("Missing multipart boundary.")
    boundary = (m.group(1) or m.group(2)).encode("latin-1")
    delimiter = b"--" + boundary

    fields: dict[str, str] = {}
    uploaded_file: dict[str, Any] | None = None

    parts = body.split(delimiter)
    for part in parts[1:]:
        if part.startswith(b"--"):
            break
        if part.startswith(b"\r\n"):
            part = part[2:]
        elif part.startswith(b"\n"):
            part = part[1:]
        if part.endswith(b"\r\n"):
            part = part[:-2]
        elif part.endswith(b"\n"):
            part = part[:-1]

        sep_idx = part.find(b"\r\n\r\n")
        sep_len = 4
        if sep_idx == -1:
            sep_idx = part.find(b"\n\n")
            sep_len = 2
        if sep_idx == -1:
            continue

        header_blob = part[:sep_idx].decode("utf-8", errors="replace")
        payload = part[sep_idx + sep_len :]

        headers: dict[str, str] = {}
        for line in re.split(r"\r?\n", header_blob):
            if ":" in line:
                k, v = line.split(":", 1)
                headers[k.strip().lower()] = v.strip()

        disp = headers.get("content-disposition", "")
        name_m = re.search(r'\bname="([^"]*)"', disp)
        if not name_m:
            continue
        field_name = name_m.group(1)
        filename_m = re.search(r'\bfilename\*=UTF-8\'\'([^\s;]+)', disp, re.IGNORECASE)
        if filename_m:
            filename = urllib.parse.unquote(filename_m.group(1))
        else:
            filename_m = re.search(r'\bfilename="([^"]*)"', disp)
            filename = filename_m.group(1) if filename_m else ""

        if filename or field_name == "file":
            if filename == "" and len(payload) == 0:
                continue
            mime = headers.get("content-type", "").split(";")[0].strip().lower()
            if not mime:
                mime = mimetypes.guess_type(filename)[0] or "application/octet-stream"
            uploaded_file = {
                "filename": sanitize_filename(filename or "upload"),
                "content_type": mime,
                "data": payload,
            }
        else:
            fields[field_name] = payload.decode("utf-8", errors="replace")

    return fields, uploaded_file


def probe_host_online(ip: str, probe_port: int = 0) -> bool | None:
    """Check host reachability via TCP port (if configured) or ICMP ping."""
    if not ip:
        return None
    try:
        target = validate_host_or_ip(ip)
    except ValueError:
        return None

    if probe_port and int(probe_port) > 0:
        try:
            with socket.create_connection((target, int(probe_port)), timeout=0.8):
                return True
        except OSError:
            return False

    ping_bin = shutil.which("ping")
    if not ping_bin:
        return None

    try:
        res = subprocess.run(
            [ping_bin, "-c", "1", "-W", "1", target],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            timeout=2.2,
            shell=False,
            check=False,
        )
        return res.returncode == 0
    except (OSError, subprocess.SubprocessError):
        return None


class PayloadTooLargeError(ValueError):
    """Raised when an upload or request body exceeds the configured size limit."""


class RelayStore:
    """SQLite-backed store with in-memory SSE pub/sub, WoL, and cached reachability probes."""

    def __init__(
        self,
        data_dir: Path,
        retention_days: int = DEFAULT_RETENTION_DAYS,
        done_retention_hours: int = DEFAULT_DONE_RETENTION_HOURS,
        max_upload_mb: int = DEFAULT_MAX_UPLOAD_MB,
        ytdlp_url: str = DEFAULT_YTDLP_URL,
        ytdlp_token: str = "",
        probe_interval: float = DEFAULT_PROBE_INTERVAL_SECONDS,
        enable_background_threads: bool = True,
    ) -> None:
        self.data_dir = data_dir.expanduser().resolve()
        self.uploads_dir = (self.data_dir / "uploads").resolve()
        self.db_path = (self.data_dir / "relay.db").resolve()
        self.data_dir.mkdir(parents=True, exist_ok=True)
        self.uploads_dir.mkdir(parents=True, exist_ok=True)

        self.probe_interval = max(10.0, float(probe_interval))
        self._lock = threading.RLock()
        self._subs_lock = threading.Lock()
        self._subscribers: list[queue.Queue[tuple[str, dict[str, Any]]]] = []
        self._shutdown = threading.Event()

        # In-memory reachability cache (never written to SQLite / HDD)
        self._status_cache: dict[str, dict[str, Any]] = {}
        self._last_probe_monotonic: float = 0.0
        self._probe_in_flight = False
        self._last_cleanup_monotonic: float = 0.0

        self._conn = sqlite3.connect(str(self.db_path), check_same_thread=False)
        self._conn.row_factory = sqlite3.Row
        self._init_db(
            retention_days=retention_days,
            done_retention_hours=done_retention_hours,
            max_upload_mb=max_upload_mb,
            ytdlp_url=ytdlp_url,
            ytdlp_token=ytdlp_token,
        )

        # Single startup cleanup pass
        self.cleanup_expired(force=True)

        self._bg_threads: list[threading.Thread] = []
        if enable_background_threads:
            self._start_background_threads()

    # -------------------------------------------------------------------
    # Schema & Initialization
    # -------------------------------------------------------------------
    def _init_db(
        self,
        retention_days: int,
        done_retention_hours: int,
        max_upload_mb: int,
        ytdlp_url: str,
        ytdlp_token: str,
    ) -> None:
        with self._lock:
            self._conn.execute("PRAGMA journal_mode=WAL")
            self._conn.execute("PRAGMA synchronous=NORMAL")
            self._conn.execute("PRAGMA foreign_keys=ON")

            self._conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS devices (
                    id TEXT PRIMARY KEY,
                    name TEXT NOT NULL UNIQUE COLLATE NOCASE,
                    ip TEXT NOT NULL DEFAULT '',
                    mac TEXT NOT NULL DEFAULT '',
                    broadcast TEXT NOT NULL DEFAULT '255.255.255.255',
                    probe_port INTEGER NOT NULL DEFAULT 0,
                    is_shared INTEGER NOT NULL DEFAULT 0,
                    sort_order INTEGER NOT NULL DEFAULT 100,
                    created_at TEXT NOT NULL,
                    updated_at TEXT NOT NULL
                );

                CREATE TABLE IF NOT EXISTS items (
                    id TEXT PRIMARY KEY,
                    kind TEXT NOT NULL CHECK(kind IN ('text', 'url', 'file')),
                    content TEXT NOT NULL DEFAULT '',
                    sender_device TEXT NOT NULL DEFAULT 'Unknown',
                    target_device TEXT NOT NULL DEFAULT 'Any / Shared',
                    file_name TEXT NOT NULL DEFAULT '',
                    file_stored TEXT NOT NULL DEFAULT '',
                    file_mime TEXT NOT NULL DEFAULT '',
                    file_size INTEGER NOT NULL DEFAULT 0,
                    pinned INTEGER NOT NULL DEFAULT 0,
                    done INTEGER NOT NULL DEFAULT 0,
                    done_at TEXT,
                    created_at TEXT NOT NULL,
                    expires_at TEXT
                );

                CREATE INDEX IF NOT EXISTS idx_items_target_done
                    ON items(target_device, done, created_at DESC);
                CREATE INDEX IF NOT EXISTS idx_items_created
                    ON items(created_at DESC);
                CREATE INDEX IF NOT EXISTS idx_items_expires
                    ON items(pinned, expires_at);

                CREATE TABLE IF NOT EXISTS settings (
                    key TEXT PRIMARY KEY,
                    value TEXT NOT NULL
                );

                CREATE TABLE IF NOT EXISTS screentime_daily (
                    device_name TEXT NOT NULL,
                    date_iso TEXT NOT NULL,
                    total_seconds INTEGER NOT NULL DEFAULT 0,
                    afk_seconds INTEGER NOT NULL DEFAULT 0,
                    source TEXT NOT NULL DEFAULT '',
                    updated_at TEXT NOT NULL,
                    PRIMARY KEY (device_name, date_iso)
                );

                CREATE TABLE IF NOT EXISTS screentime_apps (
                    device_name TEXT NOT NULL,
                    date_iso TEXT NOT NULL,
                    app_id TEXT NOT NULL,
                    app_name TEXT NOT NULL,
                    category TEXT NOT NULL DEFAULT 'Uncategorized',
                    color TEXT NOT NULL DEFAULT '#6C7086',
                    seconds INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (device_name, date_iso, app_id)
                );

                CREATE TABLE IF NOT EXISTS screentime_hourly (
                    device_name TEXT NOT NULL,
                    date_iso TEXT NOT NULL,
                    hour INTEGER NOT NULL,
                    seconds INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (device_name, date_iso, hour)
                );

                CREATE INDEX IF NOT EXISTS idx_screentime_daily_date
                    ON screentime_daily(date_iso DESC);
                CREATE INDEX IF NOT EXISTS idx_screentime_apps_date
                    ON screentime_apps(date_iso DESC, device_name);
                """
            )

            now = iso_utc(utc_now()) or ""
            dev_count = self._conn.execute("SELECT COUNT(*) FROM devices").fetchone()[0]
            if dev_count == 0:
                for dev in DEFAULT_DEVICES:
                    self._conn.execute(
                        """
                        INSERT OR IGNORE INTO devices
                            (id, name, ip, mac, broadcast, probe_port, is_shared, sort_order, created_at, updated_at)
                        VALUES (?, ?, '', '', '255.255.255.255', 0, ?, ?, ?, ?)
                        """,
                        (dev["id"], dev["name"], dev["is_shared"], dev["sort_order"], now, now),
                    )
            else:
                # Ensure shared bucket always exists
                self._conn.execute(
                    """
                    INSERT OR IGNORE INTO devices
                        (id, name, ip, mac, broadcast, probe_port, is_shared, sort_order, created_at, updated_at)
                    VALUES (?, ?, '', '', '255.255.255.255', 0, 1, 0, ?, ?)
                    """,
                    (SHARED_DEVICE_ID, SHARED_DEVICE_NAME, now, now),
                )

            defaults = {
                "retention_days": str(max(1, int(retention_days))),
                "done_retention_hours": str(max(0, int(done_retention_hours))),
                "max_upload_mb": str(max(1, int(max_upload_mb))),
                "ytdlp_url": (ytdlp_url or "").strip().rstrip("/"),
                "ytdlp_token": (ytdlp_token or "").strip(),
            }
            for k, v in defaults.items():
                self._conn.execute(
                    "INSERT OR IGNORE INTO settings (key, value) VALUES (?, ?)",
                    (k, v),
                )
            # If operator explicitly passed a token via env/CLI and DB has none, pick it up
            if ytdlp_token:
                cur_tok = self._conn.execute("SELECT value FROM settings WHERE key='ytdlp_token'").fetchone()
                if not cur_tok or not cur_tok["value"]:
                    self._conn.execute(
                        "INSERT OR REPLACE INTO settings (key, value) VALUES ('ytdlp_token', ?)",
                        (ytdlp_token.strip(),),
                    )

            self._conn.commit()

    def _start_background_threads(self) -> None:
        probe_t = threading.Thread(target=self._probe_loop, name="relay-probe", daemon=True)
        cleanup_t = threading.Thread(target=self._cleanup_loop, name="relay-cleanup", daemon=True)
        probe_t.start()
        cleanup_t.start()
        self._bg_threads.extend([probe_t, cleanup_t])

    def shutdown(self) -> None:
        self._shutdown.set()
        with self._lock:
            try:
                self._conn.close()
            except sqlite3.Error:
                pass

    # -------------------------------------------------------------------
    # SSE Pub / Sub
    # -------------------------------------------------------------------
    def subscribe(self) -> queue.Queue[tuple[str, dict[str, Any]]]:
        q: queue.Queue[tuple[str, dict[str, Any]]] = queue.Queue(maxsize=128)
        with self._subs_lock:
            self._subscribers.append(q)
        return q

    def unsubscribe(self, q: queue.Queue[tuple[str, dict[str, Any]]]) -> None:
        with self._subs_lock:
            if q in self._subscribers:
                self._subscribers.remove(q)

    def subscriber_count(self) -> int:
        with self._subs_lock:
            return len(self._subscribers)

    def publish(self, event_name: str, payload: dict[str, Any]) -> None:
        with self._subs_lock:
            targets = list(self._subscribers)
        dead: list[queue.Queue[tuple[str, dict[str, Any]]]] = []
        for q in targets:
            try:
                q.put_nowait((event_name, payload))
            except queue.Full:
                dead.append(q)
        if dead:
            with self._subs_lock:
                for q in dead:
                    if q in self._subscribers:
                        self._subscribers.remove(q)

    # -------------------------------------------------------------------
    # Settings
    # -------------------------------------------------------------------
    def _get_raw_settings(self) -> dict[str, str]:
        with self._lock:
            rows = self._conn.execute("SELECT key, value FROM settings").fetchall()
        return {r["key"]: r["value"] for r in rows}

    def get_settings(self) -> dict[str, Any]:
        raw = self._get_raw_settings()
        return {
            "retention_days": max(1, int(raw.get("retention_days") or DEFAULT_RETENTION_DAYS)),
            "done_retention_hours": max(0, int(raw.get("done_retention_hours") or DEFAULT_DONE_RETENTION_HOURS)),
            "max_upload_mb": max(1, int(raw.get("max_upload_mb") or DEFAULT_MAX_UPLOAD_MB)),
            "ytdlp_url": (raw.get("ytdlp_url") or "").strip(),
            "ytdlp_has_token": bool((raw.get("ytdlp_token") or "").strip()),
        }

    def max_upload_bytes(self) -> int:
        return self.get_settings()["max_upload_mb"] * 1024 * 1024

    def update_settings(self, updates: dict[str, Any]) -> dict[str, Any]:
        to_save: dict[str, str] = {}
        if "retention_days" in updates and updates["retention_days"] is not None:
            val = int(updates["retention_days"])
            if not (1 <= val <= 3650):
                raise ValueError("retention_days must be between 1 and 3650.")
            to_save["retention_days"] = str(val)
        if "done_retention_hours" in updates and updates["done_retention_hours"] is not None:
            val = int(updates["done_retention_hours"])
            if not (0 <= val <= 24 * 365):
                raise ValueError("done_retention_hours must be between 0 and 8760.")
            to_save["done_retention_hours"] = str(val)
        if "max_upload_mb" in updates and updates["max_upload_mb"] is not None:
            val = int(updates["max_upload_mb"])
            if not (1 <= val <= 2048):
                raise ValueError("max_upload_mb must be between 1 and 2048.")
            to_save["max_upload_mb"] = str(val)
        if "ytdlp_url" in updates and updates["ytdlp_url"] is not None:
            url = str(updates["ytdlp_url"]).strip().rstrip("/")
            if url and not is_http_url(url):
                raise ValueError("ytdlp_url must start with http:// or https:// (or be empty).")
            to_save["ytdlp_url"] = url
        if "ytdlp_token" in updates and updates["ytdlp_token"] is not None:
            to_save["ytdlp_token"] = str(updates["ytdlp_token"]).strip()

        if to_save:
            with self._lock:
                for k, v in to_save.items():
                    self._conn.execute(
                        "INSERT OR REPLACE INTO settings (key, value) VALUES (?, ?)",
                        (k, v),
                    )
                self._conn.commit()
            public = self.get_settings()
            self.publish("settings_updated", {"settings": public})
            return public
        return self.get_settings()

    # -------------------------------------------------------------------
    # Devices & Reachability / WoL
    # -------------------------------------------------------------------
    def _row_to_device(self, row: sqlite3.Row, unread_map: dict[str, int] | None = None) -> dict[str, Any]:
        dev_id = row["id"]
        name = row["name"]
        status = self._status_cache.get(dev_id) or {}
        unread = 0
        if unread_map is not None:
            unread = unread_map.get(name.lower(), 0)
        return {
            "id": dev_id,
            "name": name,
            "ip": row["ip"],
            "mac": row["mac"],
            "broadcast": row["broadcast"],
            "probe_port": row["probe_port"],
            "is_shared": bool(row["is_shared"]),
            "sort_order": row["sort_order"],
            "can_wake": bool(row["mac"]),
            "online": status.get("online"),
            "checked_at": status.get("checked_at"),
            "unread_count": unread,
            "created_at": row["created_at"],
            "updated_at": row["updated_at"],
        }

    def _get_unread_counts(self) -> dict[str, int]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT LOWER(target_device) AS tgt, COUNT(*) AS cnt FROM items WHERE done = 0 GROUP BY LOWER(target_device)"
            ).fetchall()
        return {r["tgt"]: int(r["cnt"]) for r in rows}

    def list_devices(self, refresh: bool = False) -> list[dict[str, Any]]:
        if refresh:
            self.refresh_device_statuses(force=True)
        with self._lock:
            rows = self._conn.execute(
                "SELECT * FROM devices ORDER BY is_shared DESC, sort_order ASC, name COLLATE NOCASE ASC"
            ).fetchall()
        unread_map = self._get_unread_counts()
        return [self._row_to_device(r, unread_map) for r in rows]

    def get_device(self, device_id: str) -> dict[str, Any] | None:
        with self._lock:
            row = self._conn.execute("SELECT * FROM devices WHERE id = ?", (device_id,)).fetchone()
        if not row:
            return None
        return self._row_to_device(row, self._get_unread_counts())

    def resolve_target_name(self, raw_target: str | None) -> str:
        target = (raw_target or "").strip()
        if not target:
            return SHARED_DEVICE_NAME
        with self._lock:
            row = self._conn.execute(
                "SELECT name FROM devices WHERE id = ? OR LOWER(name) = LOWER(?)",
                (target, target),
            ).fetchone()
        if row:
            return str(row["name"])
        if target.lower() in ("any", "shared", "all", "any / shared"):
            return SHARED_DEVICE_NAME
        # Allow free-form future client hook names without requiring pre-registration
        return target[:80]

    def upsert_device(self, data: dict[str, Any], device_id: str | None = None) -> dict[str, Any]:
        target_id = (device_id or str(data.get("id") or "")).strip()
        name = str(data.get("name") or "").strip()
        ip_raw = data.get("ip")
        mac_raw = data.get("mac")
        bcast_raw = data.get("broadcast")
        port_raw = data.get("probe_port")

        now = iso_utc(utc_now()) or ""
        with self._lock:
            existing = None
            if target_id:
                existing = self._conn.execute("SELECT * FROM devices WHERE id = ?", (target_id,)).fetchone()
            if existing is None and device_id:
                raise KeyError(f"Device not found: {device_id}")

            if existing is not None:
                is_shared = bool(existing["is_shared"])
                new_name = existing["name"] if is_shared else (name or existing["name"])
                if not new_name:
                    raise ValueError("Device name is required.")
                new_ip = existing["ip"] if ip_raw is None else (validate_host_or_ip(str(ip_raw)) if str(ip_raw).strip() else "")
                new_mac = existing["mac"] if mac_raw is None else (normalize_mac(str(mac_raw)) if str(mac_raw).strip() else "")
                new_bcast = existing["broadcast"] if bcast_raw is None else validate_broadcast_ip(str(bcast_raw))
                new_port = existing["probe_port"] if port_raw is None else max(0, min(65535, int(port_raw or 0)))
                sort_order = int(data.get("sort_order", existing["sort_order"]))
                old_name = existing["name"]

                try:
                    self._conn.execute(
                        """
                        UPDATE devices
                        SET name = ?, ip = ?, mac = ?, broadcast = ?, probe_port = ?, sort_order = ?, updated_at = ?
                        WHERE id = ?
                        """,
                        (new_name, new_ip, new_mac, new_bcast, new_port, sort_order, now, existing["id"]),
                    )
                    if new_name != old_name:
                        self._conn.execute(
                            "UPDATE items SET target_device = ? WHERE LOWER(target_device) = LOWER(?)",
                            (new_name, old_name),
                        )
                    self._conn.commit()
                except sqlite3.IntegrityError as e:
                    self._conn.rollback()
                    raise ValueError(f"A device named '{new_name}' already exists.") from e

                # Invalidate cached status when address changes
                if new_ip != existing["ip"] or new_port != existing["probe_port"]:
                    self._status_cache.pop(existing["id"], None)

                saved = self._conn.execute("SELECT * FROM devices WHERE id = ?", (existing["id"],)).fetchone()
            else:
                if not name:
                    raise ValueError("Device name is required.")
                if len(name) > 80:
                    raise ValueError("Device name is too long (max 80 chars).")
                new_ip = validate_host_or_ip(str(ip_raw or "")) if str(ip_raw or "").strip() else ""
                new_mac = normalize_mac(str(mac_raw or "")) if str(mac_raw or "").strip() else ""
                new_bcast = validate_broadcast_ip(str(bcast_raw or ""))
                new_port = max(0, min(65535, int(port_raw or 0)))
                new_id = target_id or slugify_device(name)
                if self._conn.execute("SELECT 1 FROM devices WHERE id = ?", (new_id,)).fetchone():
                    new_id = f"{new_id}-{secrets.token_hex(2)}"
                sort_order = int(data.get("sort_order", 100))

                try:
                    self._conn.execute(
                        """
                        INSERT INTO devices
                            (id, name, ip, mac, broadcast, probe_port, is_shared, sort_order, created_at, updated_at)
                        VALUES (?, ?, ?, ?, ?, ?, 0, ?, ?, ?)
                        """,
                        (new_id, name, new_ip, new_mac, new_bcast, new_port, sort_order, now, now),
                    )
                    self._conn.commit()
                except sqlite3.IntegrityError as e:
                    self._conn.rollback()
                    raise ValueError(f"A device named '{name}' already exists.") from e

                saved = self._conn.execute("SELECT * FROM devices WHERE id = ?", (new_id,)).fetchone()

        self.publish("devices_updated", {"devices": self.list_devices()})
        return self._row_to_device(saved, self._get_unread_counts())

    def delete_device(self, device_id: str) -> bool:
        with self._lock:
            row = self._conn.execute("SELECT * FROM devices WHERE id = ?", (device_id,)).fetchone()
            if not row:
                return False
            if row["is_shared"]:
                raise ValueError("Cannot delete the built-in 'Any / Shared' bucket.")
            self._conn.execute("DELETE FROM devices WHERE id = ?", (device_id,))
            self._conn.commit()
        self._status_cache.pop(device_id, None)
        self.publish("devices_updated", {"devices": self.list_devices()})
        return True

    def wake_device(self, device_id: str) -> dict[str, Any]:
        with self._lock:
            row = self._conn.execute("SELECT * FROM devices WHERE id = ?", (device_id,)).fetchone()
        if not row:
            raise KeyError(f"Device not found: {device_id}")
        mac = (row["mac"] or "").strip()
        if not mac:
            raise ValueError(f"Device '{row['name']}' has no MAC address configured.")
        norm_mac, bcast = send_magic_packet(mac, row["broadcast"] or "255.255.255.255")
        return {
            "device_id": row["id"],
            "device_name": row["name"],
            "mac": norm_mac,
            "broadcast": bcast,
            "sent_at": iso_utc(utc_now()),
        }

    def refresh_device_statuses(self, force: bool = False) -> None:
        now_mono = time.monotonic()
        with self._lock:
            if self._probe_in_flight:
                return
            if not force and (now_mono - self._last_probe_monotonic) < self.probe_interval:
                return
            self._probe_in_flight = True
            rows = self._conn.execute("SELECT id, ip, probe_port FROM devices WHERE ip != ''").fetchall()

        try:
            checked_at = iso_utc(utc_now())
            new_statuses: dict[str, dict[str, Any]] = {}
            if rows:
                with ThreadPoolExecutor(max_workers=min(4, len(rows))) as pool:
                    futures = {
                        r["id"]: pool.submit(probe_host_online, r["ip"], int(r["probe_port"] or 0))
                        for r in rows
                    }
                    for dev_id, fut in futures.items():
                        try:
                            online = fut.result(timeout=3.0)
                        except Exception:
                            online = None
                        new_statuses[dev_id] = {"online": online, "checked_at": checked_at}

            changed = False
            with self._lock:
                for dev_id, info in new_statuses.items():
                    prev = self._status_cache.get(dev_id)
                    if not prev or prev.get("online") != info["online"]:
                        changed = True
                    self._status_cache[dev_id] = info
                self._last_probe_monotonic = time.monotonic()
        finally:
            with self._lock:
                self._probe_in_flight = False

        if changed or force:
            self.publish("devices_updated", {"devices": self.list_devices()})

    def _probe_loop(self) -> None:
        # Sleep first so startup stays quiet; only ping while a browser SSE stream is open.
        while not self._shutdown.wait(timeout=self.probe_interval):
            if self.subscriber_count() > 0:
                self.refresh_device_statuses(force=False)

    def _cleanup_loop(self) -> None:
        while not self._shutdown.wait(timeout=IDLE_CLEANUP_INTERVAL_SECONDS):
            self.cleanup_expired(force=True)

    # -------------------------------------------------------------------
    # Items & File Storage
    # -------------------------------------------------------------------
    def _compute_expiry(self, pinned: bool, done: bool, base_dt: datetime | None = None) -> str | None:
        if pinned:
            return None
        settings = self.get_settings()
        ref = base_dt or utc_now()
        if done:
            hours = settings["done_retention_hours"]
            return iso_utc(ref + timedelta(hours=hours))
        days = settings["retention_days"]
        return iso_utc(ref + timedelta(days=days))

    def _row_to_item(self, row: sqlite3.Row) -> dict[str, Any]:
        content = row["content"]
        kind = row["kind"]
        file_mime = row["file_mime"]
        return {
            "id": row["id"],
            "kind": kind,
            "content": content,
            "sender_device": row["sender_device"],
            "target_device": row["target_device"],
            "file_name": row["file_name"],
            "file_mime": file_mime,
            "file_size": int(row["file_size"] or 0),
            "has_file": bool(row["file_stored"]),
            "is_image": bool(row["file_stored"]) and file_mime in SAFE_INLINE_IMAGE_MIMES,
            "is_youtube": kind == "url" and is_youtube_url(content),
            "file_url": f"/api/files/{row['id']}" if row["file_stored"] else "",
            "pinned": bool(row["pinned"]),
            "done": bool(row["done"]),
            "done_at": row["done_at"],
            "created_at": row["created_at"],
            "expires_at": row["expires_at"],
        }

    def list_items(
        self,
        target: str = "",
        include_done: bool = True,
        include_shared: bool = False,
        kind: str = "",
        pinned_only: bool = False,
        query: str = "",
        limit: int = 200,
    ) -> list[dict[str, Any]]:
        clauses: list[str] = []
        params: list[Any] = []

        if target.strip():
            resolved = self.resolve_target_name(target)
            if include_shared and resolved.lower() != SHARED_DEVICE_NAME.lower():
                clauses.append("(LOWER(target_device) = LOWER(?) OR LOWER(target_device) = LOWER(?))")
                params.extend([resolved, SHARED_DEVICE_NAME])
            else:
                clauses.append("LOWER(target_device) = LOWER(?)")
                params.append(resolved)

        if not include_done:
            clauses.append("done = 0")

        if kind in ("text", "url", "file"):
            clauses.append("kind = ?")
            params.append(kind)

        if pinned_only:
            clauses.append("pinned = 1")

        q = query.strip()
        if q:
            like = f"%{q}%"
            clauses.append("(content LIKE ? OR file_name LIKE ? OR sender_device LIKE ? OR target_device LIKE ?)")
            params.extend([like, like, like, like])

        where = f"WHERE {' AND '.join(clauses)}" if clauses else ""
        lim = max(1, min(500, int(limit)))
        params.append(lim)

        with self._lock:
            rows = self._conn.execute(
                f"SELECT * FROM items {where} ORDER BY pinned DESC, created_at DESC LIMIT ?",
                params,
            ).fetchall()
        return [self._row_to_item(r) for r in rows]

    def get_item(self, item_id: str) -> dict[str, Any] | None:
        with self._lock:
            row = self._conn.execute("SELECT * FROM items WHERE id = ?", (item_id,)).fetchone()
        return self._row_to_item(row) if row else None

    def _store_upload_bytes(self, original_name: str, data: bytes, mime: str) -> tuple[str, str, str, int]:
        max_bytes = self.max_upload_bytes()
        if len(data) > max_bytes:
            raise PayloadTooLargeError(f"File exceeds max upload size ({max_bytes // (1024 * 1024)} MB).")

        clean_name = sanitize_filename(original_name)
        _, dot, ext_part = clean_name.rpartition(".")
        ext = f".{ext_part.lower()}" if dot and SAFE_EXT_RE.match(f".{ext_part}") else ""
        stored_name = f"{secrets.token_hex(16)}{ext}"
        dest = (self.uploads_dir / stored_name).resolve()
        if dest.parent != self.uploads_dir:
            raise ValueError("Invalid storage destination.")

        tmp = dest.with_suffix(dest.suffix + ".tmp")
        tmp.write_bytes(data)
        tmp.replace(dest)

        clean_mime = (mime or "").split(";")[0].strip().lower()
        if not clean_mime:
            clean_mime = mimetypes.guess_type(clean_name)[0] or "application/octet-stream"
        return clean_name, stored_name, clean_mime, len(data)

    def _remove_stored_file(self, stored_name: str) -> bool:
        if not stored_name:
            return False
        if "/" in stored_name or "\\" in stored_name or ".." in stored_name or "\x00" in stored_name:
            return False
        target = (self.uploads_dir / stored_name).resolve()
        if target.parent != self.uploads_dir:
            return False
        if target.is_file():
            try:
                target.unlink()
                return True
            except OSError:
                return False
        return False

    def create_item(
        self,
        content: str = "",
        sender_device: str = "",
        target_device: str = "",
        kind: str = "",
        pinned: bool = False,
        file_name: str = "",
        file_bytes: bytes | None = None,
        file_mime: str = "",
    ) -> dict[str, Any]:
        text = (content or "").strip()
        sender = (sender_device or "").strip()[:80] or "Unknown"
        target = self.resolve_target_name(target_device)

        stored_name = ""
        clean_name = ""
        clean_mime = ""
        file_size = 0

        if file_bytes is not None:
            clean_name, stored_name, clean_mime, file_size = self._store_upload_bytes(
                file_name or "upload", file_bytes, file_mime
            )
            item_kind = "file"
        else:
            if not text:
                raise ValueError("Item content or file is required.")
            if kind in ("text", "url"):
                item_kind = kind
            else:
                item_kind = "url" if is_http_url(text) else "text"

        now_dt = utc_now()
        now_str = iso_utc(now_dt) or ""
        expires_at = self._compute_expiry(pinned=bool(pinned), done=False, base_dt=now_dt)
        item_id = secrets.token_hex(6)

        try:
            with self._lock:
                self._conn.execute(
                    """
                    INSERT INTO items (
                        id, kind, content, sender_device, target_device,
                        file_name, file_stored, file_mime, file_size,
                        pinned, done, done_at, created_at, expires_at
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, NULL, ?, ?)
                    """,
                    (
                        item_id,
                        item_kind,
                        text,
                        sender,
                        target,
                        clean_name,
                        stored_name,
                        clean_mime,
                        file_size,
                        1 if pinned else 0,
                        now_str,
                        expires_at,
                    ),
                )
                self._conn.commit()
                row = self._conn.execute("SELECT * FROM items WHERE id = ?", (item_id,)).fetchone()
        except Exception:
            if stored_name:
                self._remove_stored_file(stored_name)
            raise

        item = self._row_to_item(row)
        self.publish("item_created", {"item": item, "devices": self.list_devices()})
        self.cleanup_expired(force=False)
        return item

    def set_item_done(self, item_id: str, done: bool | None = None) -> dict[str, Any]:
        with self._lock:
            row = self._conn.execute("SELECT * FROM items WHERE id = ?", (item_id,)).fetchone()
            if not row:
                raise KeyError(f"Item not found: {item_id}")
            new_done = True if done is None else bool(done)
            now_dt = utc_now()
            done_at = iso_utc(now_dt) if new_done else None
            expires_at = self._compute_expiry(pinned=bool(row["pinned"]), done=new_done, base_dt=now_dt)
            self._conn.execute(
                "UPDATE items SET done = ?, done_at = ?, expires_at = ? WHERE id = ?",
                (1 if new_done else 0, done_at, expires_at, item_id),
            )
            self._conn.commit()
            updated = self._conn.execute("SELECT * FROM items WHERE id = ?", (item_id,)).fetchone()
        item = self._row_to_item(updated)
        self.publish("item_updated", {"item": item, "devices": self.list_devices()})
        self.cleanup_expired(force=False)
        return item

    def set_item_pin(self, item_id: str, pinned: bool | None = None) -> dict[str, Any]:
        with self._lock:
            row = self._conn.execute("SELECT * FROM items WHERE id = ?", (item_id,)).fetchone()
            if not row:
                raise KeyError(f"Item not found: {item_id}")
            new_pinned = (not bool(row["pinned"])) if pinned is None else bool(pinned)
            base_dt = parse_iso(row["done_at"] if row["done"] else row["created_at"]) or utc_now()
            expires_at = self._compute_expiry(pinned=new_pinned, done=bool(row["done"]), base_dt=base_dt)
            self._conn.execute(
                "UPDATE items SET pinned = ?, expires_at = ? WHERE id = ?",
                (1 if new_pinned else 0, expires_at, item_id),
            )
            self._conn.commit()
            updated = self._conn.execute("SELECT * FROM items WHERE id = ?", (item_id,)).fetchone()
        item = self._row_to_item(updated)
        self.publish("item_updated", {"item": item, "devices": self.list_devices()})
        return item

    def delete_item(self, item_id: str) -> bool:
        with self._lock:
            row = self._conn.execute("SELECT id, file_stored FROM items WHERE id = ?", (item_id,)).fetchone()
            if not row:
                return False
            stored = row["file_stored"]
            self._conn.execute("DELETE FROM items WHERE id = ?", (item_id,))
            self._conn.commit()
        if stored:
            self._remove_stored_file(stored)
        self.publish("item_deleted", {"id": item_id, "devices": self.list_devices()})
        return True

    def resolve_item_file(self, item_id: str) -> tuple[Path, str, str]:
        with self._lock:
            row = self._conn.execute(
                "SELECT file_stored, file_name, file_mime FROM items WHERE id = ?",
                (item_id,),
            ).fetchone()
        if not row or not row["file_stored"]:
            raise FileNotFoundError("File not found.")
        stored = str(row["file_stored"])
        if "/" in stored or "\\" in stored or ".." in stored or "\x00" in stored:
            raise PermissionError("Forbidden file path.")

        candidate = self.uploads_dir / stored
        if candidate.is_symlink():
            raise PermissionError("Forbidden file path.")
        resolved = candidate.resolve()
        if resolved.parent != self.uploads_dir:
            raise PermissionError("Forbidden file path.")
        if not resolved.is_file():
            raise FileNotFoundError("File missing on disk.")
        return resolved, sanitize_filename(row["file_name"] or stored), str(row["file_mime"] or "application/octet-stream")

    def cleanup_expired(self, force: bool = False, now: datetime | None = None) -> dict[str, int]:
        now_mono = time.monotonic()
        if not force and (now_mono - self._last_cleanup_monotonic) < CLEANUP_THROTTLE_SECONDS:
            return {"removed_items": 0, "removed_files": 0}
        self._last_cleanup_monotonic = now_mono

        now_str = iso_utc(now or utc_now()) or ""
        removed_items = 0
        removed_files = 0
        files_to_remove: list[str] = []

        with self._lock:
            expired_rows = self._conn.execute(
                """
                SELECT id, file_stored FROM items
                WHERE pinned = 0 AND expires_at IS NOT NULL AND expires_at <= ?
                """,
                (now_str,),
            ).fetchall()
            if expired_rows:
                ids = [r["id"] for r in expired_rows]
                files_to_remove = [r["file_stored"] for r in expired_rows if r["file_stored"]]
                placeholders = ",".join("?" for _ in ids)
                self._conn.execute(f"DELETE FROM items WHERE id IN ({placeholders})", ids)
                self._conn.commit()
                removed_items = len(ids)

            # Check for orphaned files in uploads_dir not referenced in DB
            referenced = {
                r["file_stored"]
                for r in self._conn.execute("SELECT file_stored FROM items WHERE file_stored != ''").fetchall()
            }

        for stored in files_to_remove:
            if self._remove_stored_file(stored):
                removed_files += 1

        # Remove orphaned files older than 10 minutes (avoid racing an in-progress write)
        cutoff = time.time() - 600
        try:
            for entry in self.uploads_dir.iterdir():
                if not entry.is_file() or entry.is_symlink():
                    continue
                if entry.name not in referenced:
                    try:
                        if entry.stat().st_mtime < cutoff:
                            entry.unlink()
                            removed_files += 1
                    except OSError:
                        pass
        except OSError:
            pass

        if removed_items > 0:
            self.publish("cleanup", {"removed_items": removed_items, "removed_files": removed_files})
        return {"removed_items": removed_items, "removed_files": removed_files}

    # -------------------------------------------------------------------
    # YT-Downloader-Web Forwarding
    # -------------------------------------------------------------------
    def send_to_ytdlp(self, item_id: str) -> dict[str, Any]:
        item = self.get_item(item_id)
        if not item:
            raise KeyError(f"Item not found: {item_id}")
        url = (item.get("content") or "").strip()
        if not is_youtube_url(url):
            raise ValueError("Item is not a YouTube or YouTube Music URL.")

        raw_settings = self._get_raw_settings()
        base_url = (raw_settings.get("ytdlp_url") or "").strip().rstrip("/")
        if not base_url or not is_http_url(base_url):
            raise ValueError("YT-Downloader-Web URL is not configured in Settings.")

        token = (raw_settings.get("ytdlp_token") or "").strip()
        base_headers: dict[str, str] = {}
        if token:
            base_headers["Authorization"] = f"Bearer {token}"

        # YT-Downloader-Web requires a non-empty output_dir and valid format_choice;
        # pull its configured defaults from GET /api/state before forwarding.
        output_dir = ""
        format_choice = ""
        state_req = urllib.request.Request(f"{base_url}/api/state", headers=base_headers, method="GET")
        try:
            with urllib.request.urlopen(state_req, timeout=4.0) as sresp:
                sbody = sresp.read(262144).decode("utf-8", errors="replace")
                sdata = json.loads(sbody) if sbody else {}
                st = sdata.get("state") if isinstance(sdata.get("state"), dict) else {}
                sset = st.get("settings") if isinstance(st.get("settings"), dict) else {}
                output_dir = str(sset.get("default_dir") or st.get("last_output_dir") or "").strip()
                format_choice = str(sset.get("default_format") or st.get("last_format") or "").strip()
        except Exception as e:
            raise RuntimeError(f"Could not read defaults from YT-Downloader-Web at {base_url}: {e}") from e

        if not output_dir:
            raise RuntimeError("YT-Downloader-Web has no default destination folder configured.")

        endpoint = f"{base_url}/api/download"
        payload = {
            "url": url,
            "output_dir": output_dir,
            "format_choice": format_choice,
            "download_playlist": "list=" in url,
            "number_playlist": True,
            "sync_mode": True,
        }
        headers = {"Content-Type": "application/json", **base_headers}

        req = urllib.request.Request(
            endpoint,
            data=json.dumps(payload).encode("utf-8"),
            headers=headers,
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=6.0) as resp:
                resp_body = resp.read(65536).decode("utf-8", errors="replace")
                parsed = json.loads(resp_body) if resp_body else {}
                ok = bool(parsed.get("ok", 200 <= resp.status < 300))
                msg = str(parsed.get("message") or parsed.get("error") or "Sent to YT-Downloader-Web.")
                return {"ok": ok, "message": msg, "ytdlp_url": base_url}
        except urllib.error.HTTPError as e:
            err_body = e.read(16384).decode("utf-8", errors="replace")
            try:
                err_json = json.loads(err_body)
                msg = err_json.get("error") or err_json.get("message") or str(e)
            except Exception:
                msg = f"HTTP {e.code}: {e.reason}"
            raise RuntimeError(f"YT-Downloader-Web error: {msg}") from e
        except (urllib.error.URLError, OSError, ValueError) as e:
            raise RuntimeError(f"Could not reach YT-Downloader-Web at {base_url}: {e}") from e

    # -------------------------------------------------------------------
    # Screen Time Aggregation (Privacy-first: aggregated counts only)
    # -------------------------------------------------------------------
    @staticmethod
    def _validate_date_iso(raw: Any) -> str:
        s = str(raw or "").strip()
        if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", s):
            raise ValueError(f"Invalid date format '{s}'. Expected YYYY-MM-DD.")
        try:
            datetime.strptime(s, "%Y-%m-%d")
        except ValueError as e:
            raise ValueError(f"Invalid calendar date '{s}'.") from e
        return s

    @staticmethod
    def _validate_nonneg_int(raw: Any, field: str, max_val: int = 7 * 86400) -> int:
        if isinstance(raw, bool):
            raise ValueError(f"{field} must be a non-negative integer.")
        try:
            val = int(round(float(raw)))
        except (TypeError, ValueError) as e:
            raise ValueError(f"{field} must be a non-negative integer.") from e
        if val < 0 or val > max_val:
            raise ValueError(f"{field} out of bounds (0..{max_val}).")
        return val

    @staticmethod
    def _validate_hex_color(raw: Any) -> str:
        s = str(raw or "").strip()
        if re.fullmatch(r"#[0-9a-fA-F]{6}", s):
            return s
        return "#6C7086"

    def upsert_screentime(self, payload: dict[str, Any]) -> dict[str, Any]:
        device_name = str(payload.get("device_name") or "").strip()[:80]
        if not device_name:
            raise ValueError("device_name is required.")
        source = str(payload.get("source") or "").strip()[:48]
        days = payload.get("days")
        if not isinstance(days, list) or len(days) == 0:
            raise ValueError("days must be a non-empty list.")
        if len(days) > 31:
            raise ValueError("days cannot contain more than 31 entries per request.")

        now_str = iso_utc(utc_now()) or ""
        normalized_days: list[tuple[str, int, int, list[int], list[tuple[str, str, str, str, int]]]] = []

        for entry in days:
            if not isinstance(entry, dict):
                raise ValueError("Each entry in days must be an object.")
            date_iso = self._validate_date_iso(entry.get("date"))
            total_sec = self._validate_nonneg_int(entry.get("total_seconds", 0), "total_seconds", 24 * 3600 * 2)
            afk_sec = self._validate_nonneg_int(entry.get("afk_seconds", 0), "afk_seconds", 24 * 3600 * 2)

            hourly_raw = entry.get("hourly")
            if hourly_raw is None:
                hourly = [0] * 24
            else:
                if not isinstance(hourly_raw, list) or len(hourly_raw) != 24:
                    raise ValueError(f"hourly for {date_iso} must be a list of exactly 24 integers.")
                hourly = [self._validate_nonneg_int(h, "hourly[]", 3600 * 2) for h in hourly_raw]

            apps_raw = entry.get("apps") or []
            if not isinstance(apps_raw, list):
                raise ValueError(f"apps for {date_iso} must be a list.")
            if len(apps_raw) > 300:
                raise ValueError(f"apps for {date_iso} cannot exceed 300 entries.")

            apps_dedup: dict[str, tuple[str, str, str, str, int]] = {}
            for app in apps_raw:
                if not isinstance(app, dict):
                    raise ValueError("Each app entry must be an object.")
                app_id = str(app.get("app_id") or "").strip()[:160]
                if not app_id:
                    continue
                app_name = str(app.get("app_name") or app_id).strip()[:120]
                category = str(app.get("category") or "Uncategorized").strip()[:60] or "Uncategorized"
                color = self._validate_hex_color(app.get("color"))
                secs = self._validate_nonneg_int(app.get("seconds", 0), "apps[].seconds", 24 * 3600 * 2)
                if secs <= 0:
                    continue
                if app_id in apps_dedup:
                    prev = apps_dedup[app_id]
                    apps_dedup[app_id] = (app_id, prev[1], prev[2], prev[3], prev[4] + secs)
                else:
                    apps_dedup[app_id] = (app_id, app_name, category, color, secs)

            normalized_days.append((date_iso, total_sec, afk_sec, hourly, list(apps_dedup.values())))

        dates_updated: list[str] = []
        with self._lock:
            try:
                self._conn.execute("BEGIN")
                for date_iso, total_sec, afk_sec, hourly, apps in normalized_days:
                    self._conn.execute(
                        """
                        INSERT INTO screentime_daily (device_name, date_iso, total_seconds, afk_seconds, source, updated_at)
                        VALUES (?, ?, ?, ?, ?, ?)
                        ON CONFLICT(device_name, date_iso) DO UPDATE SET
                            total_seconds = excluded.total_seconds,
                            afk_seconds = excluded.afk_seconds,
                            source = excluded.source,
                            updated_at = excluded.updated_at
                        """,
                        (device_name, date_iso, total_sec, afk_sec, source, now_str),
                    )
                    self._conn.execute(
                        "DELETE FROM screentime_apps WHERE device_name = ? AND date_iso = ?",
                        (device_name, date_iso),
                    )
                    if apps:
                        self._conn.executemany(
                            """
                            INSERT INTO screentime_apps (device_name, date_iso, app_id, app_name, category, color, seconds)
                            VALUES (?, ?, ?, ?, ?, ?, ?)
                            """,
                            [(device_name, date_iso, a[0], a[1], a[2], a[3], a[4]) for a in apps],
                        )
                    self._conn.execute(
                        "DELETE FROM screentime_hourly WHERE device_name = ? AND date_iso = ?",
                        (device_name, date_iso),
                    )
                    hourly_rows = [(device_name, date_iso, hr, sec) for hr, sec in enumerate(hourly) if sec > 0]
                    if hourly_rows:
                        self._conn.executemany(
                            """
                            INSERT INTO screentime_hourly (device_name, date_iso, hour, seconds)
                            VALUES (?, ?, ?, ?)
                            """,
                            hourly_rows,
                        )
                    dates_updated.append(date_iso)
                self._conn.commit()
            except Exception:
                self._conn.rollback()
                raise

        self.publish("screentime_updated", {"device_name": device_name, "dates": dates_updated})
        return {"device_name": device_name, "source": source, "dates": dates_updated, "updated_at": now_str}

    def get_screentime(
        self,
        days: int = 7,
        anchor_date: str = "",
        device: str = "",
    ) -> dict[str, Any]:
        span = 1 if days <= 1 else (30 if days >= 15 else 7)
        if anchor_date.strip():
            end_str = self._validate_date_iso(anchor_date)
            end_dt = datetime.strptime(end_str, "%Y-%m-%d").date()
        else:
            # Default to server's local calendar date
            end_dt = datetime.now().date()
            end_str = end_dt.isoformat()
        start_dt = end_dt - timedelta(days=span - 1)
        start_str = start_dt.isoformat()
        all_dates = [(start_dt + timedelta(days=i)).isoformat() for i in range(span)]

        device_filter = device.strip()

        with self._lock:
            # Always gather known reporting devices + latest sync metadata across DB
            all_dev_rows = self._conn.execute(
                """
                SELECT device_name,
                       MAX(updated_at) AS last_synced,
                       (SELECT source FROM screentime_daily d2
                        WHERE d2.device_name = d1.device_name
                        ORDER BY d2.updated_at DESC LIMIT 1) AS source
                FROM screentime_daily d1
                GROUP BY device_name
                ORDER BY device_name COLLATE NOCASE ASC
                """
            ).fetchall()

            daily_rows = self._conn.execute(
                """
                SELECT device_name, date_iso, total_seconds, afk_seconds, source, updated_at
                FROM screentime_daily
                WHERE date_iso >= ? AND date_iso <= ?
                ORDER BY date_iso ASC
                """,
                (start_str, end_str),
            ).fetchall()

            if device_filter:
                app_rows = self._conn.execute(
                    """
                    SELECT device_name, app_id, app_name, category, color, seconds
                    FROM screentime_apps
                    WHERE date_iso >= ? AND date_iso <= ? AND LOWER(device_name) = LOWER(?)
                    """,
                    (start_str, end_str, device_filter),
                ).fetchall()
                hourly_rows = self._conn.execute(
                    """
                    SELECT hour, SUM(seconds) AS secs
                    FROM screentime_hourly
                    WHERE date_iso >= ? AND date_iso <= ? AND LOWER(device_name) = LOWER(?)
                    GROUP BY hour
                    """,
                    (start_str, end_str, device_filter),
                ).fetchall()
            else:
                app_rows = self._conn.execute(
                    """
                    SELECT device_name, app_id, app_name, category, color, seconds
                    FROM screentime_apps
                    WHERE date_iso >= ? AND date_iso <= ?
                    """,
                    (start_str, end_str),
                ).fetchall()
                hourly_rows = self._conn.execute(
                    """
                    SELECT hour, SUM(seconds) AS secs
                    FROM screentime_hourly
                    WHERE date_iso >= ? AND date_iso <= ?
                    GROUP BY hour
                    """,
                    (start_str, end_str),
                ).fetchall()

        # Build per-device summary (always unfiltered so UI pills show all reporting devices)
        dev_map: dict[str, dict[str, Any]] = {}
        for r in all_dev_rows:
            dname = str(r["device_name"])
            dev_map[dname.lower()] = {
                "device_name": dname,
                "total_seconds": 0,
                "afk_seconds": 0,
                "source": str(r["source"] or ""),
                "last_synced": str(r["last_synced"] or ""),
                "daily": {d: 0 for d in all_dates},
            }

        combined_daily: dict[str, dict[str, int]] = {d: {"total_seconds": 0, "afk_seconds": 0} for d in all_dates}
        total_seconds = 0
        afk_seconds = 0

        for r in daily_rows:
            dname = str(r["device_name"])
            d_iso = str(r["date_iso"])
            t_sec = int(r["total_seconds"] or 0)
            a_sec = int(r["afk_seconds"] or 0)
            key = dname.lower()
            if key in dev_map:
                dev_map[key]["total_seconds"] += t_sec
                dev_map[key]["afk_seconds"] += a_sec
                if d_iso in dev_map[key]["daily"]:
                    dev_map[key]["daily"][d_iso] += t_sec

            if not device_filter or key == device_filter.lower():
                total_seconds += t_sec
                afk_seconds += a_sec
                if d_iso in combined_daily:
                    combined_daily[d_iso]["total_seconds"] += t_sec
                    combined_daily[d_iso]["afk_seconds"] += a_sec

        devices_out = sorted(dev_map.values(), key=lambda x: (-x["total_seconds"], x["device_name"].lower()))
        daily_out = [
            {
                "date": d,
                "total_seconds": combined_daily[d]["total_seconds"],
                "afk_seconds": combined_daily[d]["afk_seconds"],
            }
            for d in all_dates
        ]

        hourly = [0] * 24
        for r in hourly_rows:
            hr = int(r["hour"])
            if 0 <= hr < 24:
                hourly[hr] = int(r["secs"] or 0)

        # Merge top apps across selected scope (normalize known IDs/aliases for legacy rows too)
        canonical_map: dict[str, tuple[str, str, str]] = {
            # Linux / Steam / Desktop
            "zen": ("Zen Browser", "Browsing", "#826cb6"),
            "zen-bin": ("Zen Browser", "Browsing", "#826cb6"),
            "chrome": ("Google Chrome", "Browsing", "#826cb6"),
            "google-chrome": ("Google Chrome", "Browsing", "#826cb6"),
            "firefox": ("Firefox", "Browsing", "#826cb6"),
            "antigravity": ("Antigravity", "Coding", "#88C0D0"),
            "code": ("VS Code", "Coding", "#88C0D0"),
            "github-desktop": ("GitHub Desktop", "Coding", "#88C0D0"),
            "tigerjython-core-tigerjython": ("TigerJython", "Coding", "#88C0D0"),
            "konsole": ("Konsole", "Terminal", "#98C379"),
            "aces": ("War Thunder", "Gaming", "#D08770"),
            "war thunder": ("War Thunder", "Gaming", "#D08770"),
            "steam_app_236390": ("War Thunder", "Gaming", "#D08770"),
            "steam_app_225540": ("Just Cause 3", "Gaming", "#D08770"),
            "steam_app_517630": ("Just Cause 4", "Gaming", "#D08770"),
            "steam_app_621830": ("WRC 7", "Gaming", "#D08770"),
            "wrc 7": ("WRC 7", "Gaming", "#D08770"),
            "steam_app_1172620": ("Sea of Thieves", "Gaming", "#D08770"),
            "steam_app_1222680": ("Need for Speed Heat", "Gaming", "#D08770"),
            "steam_app_1273400": ("ConSim", "Gaming", "#D08770"),
            "steam_app_2060160": ("The Farmer Was Replaced", "Gaming", "#D08770"),
            "steam_app_227300": ("Euro Truck Simulator 2", "Gaming", "#D08770"),
            "steam_app_2357570": ("Overwatch", "Gaming", "#D08770"),
            "steam_app_284160": ("BeamNG.drive", "Gaming", "#D08770"),
            "===>>> beamngma": ("BeamNG.drive", "Gaming", "#D08770"),
            "steam_app_3240220": ("GTA V", "Gaming", "#D08770"),
            "steam_app_3606890": ("Upload Labs", "Gaming", "#D08770"),
            "upload labs": ("Upload Labs", "Gaming", "#D08770"),
            "upload labs.x86": ("Upload Labs", "Gaming", "#D08770"),
            "steam": ("Steam", "Gaming", "#D08770"),
            "steamwebhelper": ("Steam", "Gaming", "#D08770"),
            "heroic": ("Heroic Games Launcher", "Gaming", "#D08770"),
            "prismrun": ("Prism Launcher", "Gaming", "#D08770"),
            "eaappofflineins": ("EA App Installer", "Gaming", "#D08770"),
            "eaappinstaller.": ("EA App Installer", "Gaming", "#D08770"),
            "obsidian": ("Obsidian", "Productivity", "#81A1C1"),
            "wordcraft": ("WordCraft", "Productivity", "#81A1C1"),
            "virtualbox": ("VirtualBox", "Productivity", "#81A1C1"),
            "virtualboxvm": ("VirtualBox", "Productivity", "#81A1C1"),
            "virtualbox machine": ("VirtualBox", "Productivity", "#81A1C1"),
            "virtualbox manager": ("VirtualBox", "Productivity", "#81A1C1"),
            "dolphin": ("Dolphin", "System", "#6C7086"),
            "okular": ("Okular", "Productivity", "#81A1C1"),
            "gwenview": ("Gwenview", "Media", "#EBCB8B"),
            "spectacle": ("Spectacle", "Media", "#EBCB8B"),
            "koko": ("Koko", "Media", "#EBCB8B"),
            "kfind": ("KFind", "System", "#6C7086"),
            "scrcpy": ("scrcpy", "System", "#6C7086"),
            "remmina": ("Remmina", "System", "#6C7086"),
            "kdeconnect-app": ("KDE Connect", "System", "#6C7086"),
            "systemsettings": ("System Settings", "System", "#6C7086"),
            "plasma-systemmo": ("System Monitor", "System", "#6C7086"),
            "plasmashell": ("KDE Plasma", "System", "#6C7086"),
            "krunner": ("KRunner", "System", "#6C7086"),
            "xdg-desktop-por": ("Desktop Portal", "System", "#6C7086"),
            "polkit-kde-auth": ("PolicyKit Prompt", "System", "#6C7086"),
            "gcr-prompter": ("Password Prompt", "System", "#6C7086"),
            "ksecretd": ("KDE Wallet", "System", "#6C7086"),
            "kiod6": ("KDE IO Daemon", "System", "#6C7086"),
            "composer@2.1-se": ("Waydroid", "System", "#6C7086"),
            "waydroid": ("Waydroid", "System", "#6C7086"),
            "python": ("Python", "Coding", "#88C0D0"),
            "python3": ("Python", "Coding", "#88C0D0"),
            "ksplashqml": ("KDE Splash", "System", "#6C7086"),
            "vc_redist.x64.e": ("Visual C++ Redistributable", "System", "#6C7086"),
            "vc_redist.x86.e": ("Visual C++ Redistributable", "System", "#6C7086"),
            "deckcraft": ("DeckCraft", "Productivity", "#81A1C1"),
            "emoji-selector": ("Emoji Selector", "System", "#6C7086"),
            "whatsie": ("Whatsie", "Social", "#B48EAD"),
            "thunderbird": ("Thunderbird", "Social", "#B48EAD"),
            # Android
            "com.zhiliaoapp.musically": ("TikTok", "Social", "#B48EAD"),
            "com.ss.android.ugc.trill": ("TikTok", "Social", "#B48EAD"),
            "com.whatsapp": ("WhatsApp", "Social", "#B48EAD"),
            "com.snapchat.android": ("Snapchat", "Social", "#B48EAD"),
            "com.instagram.android": ("Instagram", "Social", "#B48EAD"),
            "com.discord": ("Discord", "Social", "#B48EAD"),
            "com.google.android.gm": ("Gmail", "Social", "#B48EAD"),
            "com.google.android.youtube": ("YouTube", "Media", "#EBCB8B"),
            "app.revanced.android.youtube": ("YouTube ReVanced", "Media", "#EBCB8B"),
            "com.google.android.apps.youtube.music": ("YouTube Music", "Media", "#EBCB8B"),
            "app.revanced.android.apps.youtube.music": ("YT Music ReVanced", "Media", "#EBCB8B"),
            "eu.kanade.tachiyomi.sy": ("TachiyomiSY", "Media", "#EBCB8B"),
            "eu.kanade.tachiyomi": ("Tachiyomi", "Media", "#EBCB8B"),
            "org.mozilla.firefox": ("Firefox", "Browsing", "#826cb6"),
            "com.google.android.googlequicksearchbox": ("Google", "Browsing", "#826cb6"),
            "com.google.android.apps.maps": ("Google Maps", "Productivity", "#81A1C1"),
            "com.google.android.apps.photos": ("Google Photos", "Media", "#EBCB8B"),
            "com.google.android.apps.nbu.files": ("Files by Google", "System", "#6C7086"),
            "com.google.android.documentsui": ("Files", "System", "#6C7086"),
            "com.google.android.photopicker": ("Photo Picker", "Media", "#EBCB8B"),
            "com.sec.android.gallery3d": ("Gallery", "Media", "#EBCB8B"),
            "com.miui.gallery": ("Gallery", "Media", "#EBCB8B"),
            "com.sec.android.app.myfiles": ("My Files", "System", "#6C7086"),
            "com.sec.android.app.camera": ("Camera", "Media", "#EBCB8B"),
            "com.android.camera": ("Camera", "Media", "#EBCB8B"),
            "com.sec.android.app.shealth": ("Samsung Health", "Productivity", "#81A1C1"),
            "com.samsung.android.goodlock": ("Good Lock", "System", "#6C7086"),
            "com.samsung.android.calendar": ("Calendar", "Productivity", "#81A1C1"),
            "com.samsung.android.app.reminder": ("Reminder", "Productivity", "#81A1C1"),
            "com.samsung.android.app.sharelive": ("Quick Share", "System", "#6C7086"),
            "com.samsung.android.lool": ("Device Care", "System", "#6C7086"),
            "com.samsung.android.qstuner": ("QuickStar", "System", "#6C7086"),
            "com.samsung.android.game.gamehome": ("Gaming Hub", "Gaming", "#D08770"),
            "com.deepl.mobiletranslator": ("DeepL", "Productivity", "#81A1C1"),
            "com.fluidtouch.noteshelf3": ("Noteshelf 3", "Productivity", "#81A1C1"),
            "com.duolingo": ("Duolingo", "Productivity", "#81A1C1"),
            "com.chess": ("Chess.com", "Gaming", "#D08770"),
            "org.kde.kdeconnect_tp": ("KDE Connect", "System", "#6C7086"),
            "com.bshg.homeconnect.android.release": ("Home Connect", "System", "#6C7086"),
            "de.commerzbanking.mobil": ("Commerzbank", "Productivity", "#81A1C1"),
            "at.paysafecard.android": ("paysafecard", "Productivity", "#81A1C1"),
            "com.grupet.web.app": ("Grupet", "System", "#6C7086"),
            "com.wtmp.svdsoftware": ("WTMP", "System", "#6C7086"),
            "co.uk.mrwebb.wakeonlan": ("Wake On Lan", "System", "#6C7086"),
            "com.android.vending": ("Play Store", "System", "#6C7086"),
            "com.android.settings": ("Settings", "System", "#6C7086"),
            "com.miui.securitycenter": ("Security", "System", "#6C7086"),
            "com.vibecoding.musicplayer": ("Minimal Music Player", "Media", "#EBCB8B"),
            "com.vibecoding.ytdownloader": ("YT-Downloader", "Media", "#EBCB8B"),
            "com.vibecoding.vibestore": ("VibeStore", "System", "#6C7086"),
            "com.vibecoding.prodeskrelay": ("ProDesk Relay", "System", "#6C7086"),
            "com.aistudio.fx991dex.k7m4qr": ("fx-991DE X", "Productivity", "#81A1C1"),
            "com.aistudio.deskterm.qrvm": ("DeskTerm", "Terminal", "#98C379"),
            "com.aistudio.vibehabits.zrkpx": ("VibeHabits", "Productivity", "#81A1C1"),
            "com.aistudio.omnicalc.vxbqzn": ("OmniCalc", "Productivity", "#81A1C1"),
            "com.aistudio.wrc7timer.qvlmzk": ("Rally Timer", "Gaming", "#D08770"),
            "com.aistudio.scratchpad.nqzvbt": ("Scratchpad", "Productivity", "#81A1C1"),
        }

        apps_merged: dict[str, dict[str, Any]] = {}
        cat_totals: dict[str, dict[str, Any]] = {}
        for r in app_rows:
            dname = str(r["device_name"])
            raw_id = str(r["app_id"] or "")
            app_name = str(r["app_name"] or raw_id)
            category = str(r["category"] or "Uncategorized")
            color = str(r["color"] or "#6C7086")
            secs = int(r["seconds"] or 0)
            if secs <= 0:
                continue

            canon = canonical_map.get(raw_id.lower()) or canonical_map.get(app_name.lower())
            if canon is not None:
                app_name = canon[0]
                if category == "Uncategorized":
                    category = canon[1]
                    color = canon[2]

            merge_key = app_name.lower()
            entry = apps_merged.get(merge_key)
            if entry is None:
                entry = {
                    "app_id": raw_id,
                    "app_name": app_name,
                    "category": category,
                    "color": color,
                    "seconds": 0,
                    "by_device": {},
                }
                apps_merged[merge_key] = entry
            entry["seconds"] += secs
            entry["by_device"][dname] = entry["by_device"].get(dname, 0) + secs
            if entry["category"] == "Uncategorized" and category != "Uncategorized":
                entry["category"] = category
                entry["color"] = color

            cat_entry = cat_totals.get(category)
            if cat_entry is None:
                cat_entry = {"category": category, "color": color, "seconds": 0}
                cat_totals[category] = cat_entry
            cat_entry["seconds"] += secs

        apps_out = sorted(apps_merged.values(), key=lambda x: (-x["seconds"], x["app_name"].lower()))[:100]
        categories_out = sorted(cat_totals.values(), key=lambda x: (-x["seconds"], x["category"].lower()))

        return {
            "days": span,
            "date": end_str,
            "start_date": start_str,
            "end_date": end_str,
            "device": device_filter,
            "total_seconds": total_seconds,
            "afk_seconds": afk_seconds,
            "devices": devices_out,
            "daily": daily_out,
            "hourly": hourly,
            "categories": categories_out,
            "apps": apps_out,
        }

    def delete_screentime(self, device_name: str) -> dict[str, Any]:
        target = (device_name or "").strip()
        if not target:
            raise ValueError("device_name is required.")
        with self._lock:
            cur = self._conn.execute(
                "DELETE FROM screentime_daily WHERE LOWER(device_name) = LOWER(?)",
                (target,),
            )
            removed_days = cur.rowcount or 0
            self._conn.execute(
                "DELETE FROM screentime_apps WHERE LOWER(device_name) = LOWER(?)",
                (target,),
            )
            self._conn.execute(
                "DELETE FROM screentime_hourly WHERE LOWER(device_name) = LOWER(?)",
                (target,),
            )
            self._conn.commit()
        if removed_days > 0:
            self.publish("screentime_updated", {"device_name": target, "dates": [], "deleted": True})
        return {"device_name": target, "removed_days": removed_days}

    # -------------------------------------------------------------------
    # Snapshot
    # -------------------------------------------------------------------
    def get_snapshot(self) -> dict[str, Any]:
        return {
            "items": self.list_items(limit=250),
            "devices": self.list_devices(),
            "settings": self.get_settings(),
            "server": {
                "version": VERSION,
                "hostname": socket.gethostname(),
                "data_dir": str(self.data_dir),
            },
        }


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        while True:
            chunk = f.read(1024 * 1024)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()


def _sync_mime_for_path(path: Path) -> str:
    ext = path.suffix.lower()
    if ext == ".json" or ext == ".code-snippets":
        return "application/json; charset=utf-8"
    if ext == ".txt":
        return "text/plain; charset=utf-8"
    if ext == ".vsix":
        return "application/octet-stream"
    if ext in (".jpg", ".jpeg"):
        return "image/jpeg"
    if ext == ".png":
        return "image/png"
    if ext == ".webp":
        return "image/webp"
    mime, _ = mimetypes.guess_type(str(path))
    return mime or "application/octet-stream"


def _is_ignored_sync_name(name: str) -> bool:
    if not name or name.startswith("."):
        return True
    low = name.lower()
    if low in SYNC_IGNORED_NAMES:
        return True
    return low.endswith(SYNC_IGNORED_SUFFIXES)


def _sync_max_bytes_for_rel(rel_path: str) -> int:
    low = rel_path.lower()
    if low.startswith("wallpaper/") or low.startswith("vscode/vsix/"):
        return SYNC_BINARY_MAX_BYTES
    return SYNC_JSON_MAX_BYTES


def validate_sync_upload_path(rel_path: str) -> str:
    """Validate and normalize a whitelisted upload path relative to sync_root."""
    raw = (rel_path or "").strip().lstrip("/")
    if not raw or "\x00" in raw or "\\" in raw:
        raise ValueError("Invalid sync path.")
    parts = raw.split("/")
    if any(p in ("", ".", "..") or _is_ignored_sync_name(p) for p in parts):
        raise ValueError("Disallowed sync path segment.")

    # Wallpaper: wallpaper/<safe_name>.(jpg|jpeg|png|webp)
    if len(parts) == 2 and parts[0] == "wallpaper":
        fname = parts[1]
        if not SYNC_SAFE_NAME_RE.fullmatch(fname):
            raise ValueError("Invalid wallpaper filename.")
        if Path(fname).suffix.lower() not in SYNC_IMAGE_EXTS:
            raise ValueError("Wallpaper must be .jpg, .jpeg, .png, or .webp.")
        return f"wallpaper/{fname}"

    # VS Code root files
    if raw in ("vscode/settings.json", "vscode/keybindings.json", "vscode/extensions.txt"):
        return raw

    # VS Code snippets: vscode/snippets/<safe_name>.(json|code-snippets)
    if len(parts) == 3 and parts[0] == "vscode" and parts[1] == "snippets":
        fname = parts[2]
        if not SYNC_SAFE_NAME_RE.fullmatch(fname):
            raise ValueError("Invalid snippet filename.")
        if Path(fname).suffix.lower() not in SYNC_SNIPPET_EXTS:
            raise ValueError("Snippets must be .json or .code-snippets.")
        return f"vscode/snippets/{fname}"

    # VS Code local VSIX: vscode/vsix/<safe_name>.vsix
    if len(parts) == 3 and parts[0] == "vscode" and parts[1] == "vsix":
        fname = parts[2]
        if not SYNC_SAFE_NAME_RE.fullmatch(fname):
            raise ValueError("Invalid VSIX filename.")
        if Path(fname).suffix.lower() != ".vsix":
            raise ValueError("Extension package must be .vsix.")
        return f"vscode/vsix/{fname}"

    raise ValueError(f"Path not allowed for desktop sync upload: {raw}")


class DesktopSyncWatcher:
    """Spinning-HDD friendly watcher for server-authoritative VS Code & wallpaper sync."""

    def __init__(
        self,
        sync_dir: Path | None,
        poll_seconds: float = DEFAULT_SYNC_POLL_SECONDS,
        publish_fn: Callable[[str, dict[str, Any]], None] | None = None,
        enable_thread: bool = True,
    ) -> None:
        self.sync_dir = sync_dir.expanduser() if sync_dir else None
        self.poll_seconds = max(0.25, float(poll_seconds or DEFAULT_SYNC_POLL_SECONDS))
        self._publish_fn = publish_fn
        self._lock = threading.Lock()
        self._stop = threading.Event()
        self._thread: threading.Thread | None = None
        # rel_path -> (size, mtime_ns, sha256)
        self._stat_cache: dict[str, tuple[int, int, str]] = {}
        self._last_sig: dict[str, str] = {}
        self._revision = 0
        self._updated_at: str | None = None
        self._manifest: dict[str, Any] = self._empty_manifest()
        # Initial scan (quiet — no SSE clients yet)
        self.refresh(broadcast=False)
        if enable_thread and self.sync_dir is not None:
            self.start()

    def _empty_manifest(self) -> dict[str, Any]:
        return {
            "enabled": self.sync_dir is not None,
            "sync_dir_exists": False,
            "revision": self._revision,
            "updated_at": self._updated_at,
            "wallpaper": None,
            "vscode": {
                "settings": None,
                "keybindings": None,
                "snippets": [],
                "extensions_list": None,
                "vsix": [],
            },
        }

    def start(self) -> None:
        if self._thread is not None or self.sync_dir is None:
            return
        self._thread = threading.Thread(target=self._loop, name="relay-sync-watch", daemon=True)
        self._thread.start()

    def stop(self) -> None:
        self._stop.set()

    def _loop(self) -> None:
        while not self._stop.wait(timeout=self.poll_seconds):
            try:
                self.refresh(broadcast=True)
            except Exception as e:
                print(f"[sync] watch error: {e}", file=sys.stderr, flush=True)

    def _build_entry(self, root: Path, rel_path: str, candidate: Path, max_bytes: int) -> dict[str, Any] | None:
        try:
            resolved = candidate.resolve()
            if not resolved.is_relative_to(root):
                return None
            st = resolved.stat()
        except OSError:
            return None
        if not candidate.is_file() or not resolved.is_file():
            return None
        if st.st_size > max_bytes:
            return None
        cached = self._stat_cache.get(rel_path)
        if cached and cached[0] == st.st_size and cached[1] == st.st_mtime_ns:
            digest = cached[2]
        else:
            try:
                digest = _sha256_file(resolved)
            except OSError:
                return None
            self._stat_cache[rel_path] = (st.st_size, st.st_mtime_ns, digest)
        return {
            "path": rel_path,
            "sha256": digest,
            "size": st.st_size,
            "mtime_ns": st.st_mtime_ns,
        }

    def _scan_dir_files(self, subdir: Path) -> list[os.DirEntry[str]]:
        entries: list[os.DirEntry[str]] = []
        try:
            with os.scandir(subdir) as it:
                for entry in it:
                    if _is_ignored_sync_name(entry.name):
                        continue
                    try:
                        if entry.is_file(follow_symlinks=True):
                            entries.append(entry)
                    except OSError:
                        continue
        except OSError:
            return []
        entries.sort(key=lambda e: e.name.lower())
        return entries

    def refresh(self, *, broadcast: bool = True) -> dict[str, Any]:
        with self._lock:
            if self.sync_dir is None:
                self._manifest = self._empty_manifest()
                return self._copy_manifest()

            try:
                root = self.sync_dir.resolve()
                root_exists = root.is_dir()
            except OSError:
                root_exists = False
                root = self.sync_dir

            seen_rel_paths: set[str] = set()
            cur_sig: dict[str, str] = {}

            wallpaper_entry: dict[str, Any] | None = None
            settings_entry: dict[str, Any] | None = None
            keybindings_entry: dict[str, Any] | None = None
            extensions_entry: dict[str, Any] | None = None
            snippets_entries: list[dict[str, Any]] = []
            vsix_entries: list[dict[str, Any]] = []

            if root_exists:
                # 1. Wallpaper: prefer current.<ext>, else newest supported image
                wall_dir = root / "wallpaper"
                wall_candidates = [
                    e for e in self._scan_dir_files(wall_dir)
                    if Path(e.name).suffix.lower() in SYNC_IMAGE_EXTS
                ]
                chosen_wall: os.DirEntry[str] | None = None
                for e in wall_candidates:
                    if Path(e.name).stem.lower() == "current":
                        chosen_wall = e
                        break
                if chosen_wall is None and wall_candidates:
                    def _mtime_key(de: os.DirEntry[str]) -> int:
                        try:
                            return de.stat(follow_symlinks=True).st_mtime_ns
                        except OSError:
                            return 0
                    chosen_wall = max(wall_candidates, key=_mtime_key)
                if chosen_wall is not None:
                    rel = f"wallpaper/{chosen_wall.name}"
                    ent = self._build_entry(root, rel, Path(chosen_wall.path), SYNC_BINARY_MAX_BYTES)
                    if ent:
                        wallpaper_entry = ent
                        seen_rel_paths.add(rel)
                        cur_sig[rel] = ent["sha256"]

                # 2. VS Code root files
                vscode_dir = root / "vscode"
                for fname, target_slot in (
                    ("settings.json", "settings"),
                    ("keybindings.json", "keybindings"),
                    ("extensions.txt", "extensions"),
                ):
                    rel = f"vscode/{fname}"
                    ent = self._build_entry(root, rel, vscode_dir / fname, SYNC_JSON_MAX_BYTES)
                    if ent:
                        seen_rel_paths.add(rel)
                        cur_sig[rel] = ent["sha256"]
                        if target_slot == "settings":
                            settings_entry = ent
                        elif target_slot == "keybindings":
                            keybindings_entry = ent
                        else:
                            extensions_entry = ent

                # 3. VS Code snippets
                for e in self._scan_dir_files(vscode_dir / "snippets"):
                    if Path(e.name).suffix.lower() not in SYNC_SNIPPET_EXTS:
                        continue
                    rel = f"vscode/snippets/{e.name}"
                    ent = self._build_entry(root, rel, Path(e.path), SYNC_JSON_MAX_BYTES)
                    if ent:
                        snippets_entries.append(ent)
                        seen_rel_paths.add(rel)
                        cur_sig[rel] = ent["sha256"]

                # 4. VS Code local VSIX extensions
                for e in self._scan_dir_files(vscode_dir / "vsix"):
                    if Path(e.name).suffix.lower() != ".vsix":
                        continue
                    rel = f"vscode/vsix/{e.name}"
                    ent = self._build_entry(root, rel, Path(e.path), SYNC_BINARY_MAX_BYTES)
                    if ent:
                        vsix_entries.append(ent)
                        seen_rel_paths.add(rel)
                        cur_sig[rel] = ent["sha256"]

            # Prune removed paths from stat cache
            for stale in list(self._stat_cache.keys()):
                if stale not in seen_rel_paths:
                    self._stat_cache.pop(stale, None)

            changed_paths = sorted(
                {k for k in set(cur_sig) | set(self._last_sig) if cur_sig.get(k) != self._last_sig.get(k)}
            )
            if changed_paths:
                self._revision += 1
                self._updated_at = iso_utc(utc_now())
                self._last_sig = cur_sig

            self._manifest = {
                "enabled": True,
                "sync_dir_exists": root_exists,
                "revision": self._revision,
                "updated_at": self._updated_at,
                "wallpaper": wallpaper_entry,
                "vscode": {
                    "settings": settings_entry,
                    "keybindings": keybindings_entry,
                    "snippets": snippets_entries,
                    "extensions_list": extensions_entry,
                    "vsix": vsix_entries,
                },
            }
            event_payload = (
                {
                    "revision": self._revision,
                    "changed_paths": changed_paths,
                    "updated_at": self._updated_at,
                }
                if (broadcast and changed_paths and self._publish_fn is not None)
                else None
            )
            manifest_copy = self._copy_manifest()

        if event_payload is not None and self._publish_fn is not None:
            self._publish_fn("sync_updated", event_payload)
        return manifest_copy

    def _copy_manifest(self) -> dict[str, Any]:
        return json.loads(json.dumps(self._manifest))

    def get_manifest(self) -> dict[str, Any]:
        with self._lock:
            return self._copy_manifest()

    def resolve_file(self, rel_path: str) -> tuple[Path, str, int, str]:
        """Safely resolve a file inside sync_root. Returns (abs_path, sha256, size, content_type)."""
        if self.sync_dir is None:
            raise FileNotFoundError("Desktop sync is disabled.")
        raw = (rel_path or "").strip().lstrip("/")
        if not raw or "\x00" in raw or "\\" in raw:
            raise PermissionError("Invalid sync file path.")
        parts = raw.split("/")
        if any(p in ("", ".", "..") or _is_ignored_sync_name(p) for p in parts):
            raise PermissionError("Forbidden sync file path.")

        # Check confinement against resolved sync_root (blocks escaping symlinks too)
        root = self.sync_dir.resolve()
        if not root.is_dir():
            raise FileNotFoundError("Sync directory not found.")
        candidate = root.joinpath(*parts)
        try:
            resolved = candidate.resolve()
        except OSError as e:
            raise FileNotFoundError("File not found.") from e
        if not resolved.is_relative_to(root):
            raise PermissionError("Path traversal blocked.")
        if not resolved.is_file():
            raise FileNotFoundError("File not found.")

        max_bytes = _sync_max_bytes_for_rel(raw)
        st = resolved.stat()
        if st.st_size > max_bytes:
            raise PayloadTooLargeError("Sync file exceeds size limit.")

        with self._lock:
            cached = self._stat_cache.get(raw)
            if cached and cached[0] == st.st_size and cached[1] == st.st_mtime_ns:
                digest = cached[2]
            else:
                digest = _sha256_file(resolved)
                self._stat_cache[raw] = (st.st_size, st.st_mtime_ns, digest)

        return resolved, digest, st.st_size, _sync_mime_for_path(resolved)

    def save_upload(self, rel_path: str, data: bytes) -> dict[str, Any]:
        if self.sync_dir is None:
            raise PermissionError("Desktop sync is disabled on this server.")
        safe_rel = validate_sync_upload_path(rel_path)
        max_bytes = _sync_max_bytes_for_rel(safe_rel)
        if len(data) > max_bytes:
            raise PayloadTooLargeError(f"Upload exceeds limit of {max_bytes // (1024 * 1024)} MB.")

        # Validate JSON files early to prevent breaking clients with truncated/bad JSON
        if safe_rel in ("vscode/settings.json", "vscode/keybindings.json") or safe_rel.startswith("vscode/snippets/"):
            try:
                data.decode("utf-8")
            except UnicodeDecodeError as e:
                raise ValueError("JSON/snippet files must be valid UTF-8.") from e

        root = self.sync_dir.resolve()
        target = root.joinpath(*safe_rel.split("/"))
        if target.is_symlink():
            if not target.resolve().is_relative_to(root):
                raise PermissionError("Target symlink escapes sync directory.")

        try:
            target.parent.mkdir(parents=True, exist_ok=True)
            resolved_parent = target.parent.resolve()
            if not resolved_parent.is_relative_to(root):
                raise PermissionError("Target directory escapes sync directory.")
            tmp_path = resolved_parent / f".{target.name}.{secrets.token_hex(4)}.tmp"
            try:
                tmp_path.write_bytes(data)
                os.replace(tmp_path, target)
            except Exception:
                try:
                    tmp_path.unlink(missing_ok=True)
                except OSError:
                    pass
                raise
        except OSError as e:
            raise PermissionError(
                f"Sync directory is not writable ({e}). If using systemd, add {self.sync_dir} to ReadWritePaths=."
            ) from e

        manifest = self.refresh(broadcast=True)
        return {"path": safe_rel, "size": len(data), "revision": manifest["revision"], "updated_at": manifest["updated_at"]}


class RelayHTTPServer(ThreadingHTTPServer):
    daemon_threads = True
    allow_reuse_address = True

    def __init__(
        self,
        server_address: tuple[str, int],
        handler_cls: type[BaseHTTPRequestHandler],
        store: RelayStore,
        auth_token: str = "",
        sync_watcher: DesktopSyncWatcher | None = None,
    ) -> None:
        super().__init__(server_address, handler_cls)
        self.store = store
        self.auth_token = auth_token
        self.sync_watcher = sync_watcher

    def server_close(self) -> None:
        try:
            if self.sync_watcher is not None:
                self.sync_watcher.stop()
            self.store.shutdown()
        finally:
            super().server_close()


class RelayRequestHandler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, format: str, *args: Any) -> None:  # noqa: A002
        if args and len(args) >= 2 and str(args[1]).startswith(("4", "5")):
            sys.stderr.write(f"[http] {self.address_string()} - {format % args}\n")

    @property
    def store(self) -> RelayStore:
        return self.server.store  # type: ignore[attr-defined]

    @property
    def auth_token(self) -> str:
        return self.server.auth_token  # type: ignore[attr-defined]

    @property
    def sync_watcher(self) -> DesktopSyncWatcher | None:
        return self.server.sync_watcher  # type: ignore[attr-defined]

    # -------------------------------------------------------------------
    # Auth & IO Helpers
    # -------------------------------------------------------------------
    def _is_authorized(self, query: dict[str, list[str]]) -> bool:
        expected = self.auth_token
        if not expected:
            return True
        cand = ""
        auth_hdr = self.headers.get("Authorization", "")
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
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        self.wfile.write(body)

    def _send_bytes(self, status: int, body: bytes, content_type: str, cache: str = "no-cache") -> None:
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", cache)
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        self.wfile.write(body)

    def _read_body_bytes(self, max_bytes: int) -> bytes:
        try:
            length = int(self.headers.get("Content-Length") or "0")
        except ValueError:
            raise ValueError("Invalid Content-Length header.")
        if length < 0:
            raise ValueError("Invalid Content-Length header.")
        if length == 0:
            return b""
        if length > max_bytes:
            raise PayloadTooLargeError(f"Request body exceeds limit ({max_bytes // (1024 * 1024)} MB).")
        raw = self.rfile.read(length)
        if len(raw) > max_bytes:
            raise PayloadTooLargeError(f"Request body exceeds limit ({max_bytes // (1024 * 1024)} MB).")
        return raw

    def _read_json_body(self, max_bytes: int = 2 * 1024 * 1024) -> dict[str, Any]:
        raw = self._read_body_bytes(max_bytes)
        if not raw:
            return {}
        data = json.loads(raw.decode("utf-8"))
        if not isinstance(data, dict):
            raise ValueError("JSON body must be an object.")
        return data

    # -------------------------------------------------------------------
    # Static Serving
    # -------------------------------------------------------------------
    def _serve_static(self, rel_path: str) -> None:
        if rel_path in ("", "/"):
            rel_path = "index.html"
        if "\x00" in rel_path or "\\" in rel_path:
            self._send_json(HTTPStatus.FORBIDDEN, {"ok": False, "error": "Forbidden"})
            return
        static_root = STATIC_DIR.resolve()
        target = (static_root / rel_path.lstrip("/")).resolve()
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
        cache = "no-cache" if target.suffix in (".html", ".js", ".css") else "public, max-age=3600"
        self._send_bytes(HTTPStatus.OK, target.read_bytes(), ctype, cache=cache)

    # -------------------------------------------------------------------
    # SSE Event Stream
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

        sub_q = self.store.subscribe()
        try:
            write_event("snapshot", self.store.get_snapshot())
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
            self.store.unsubscribe(sub_q)

    # -------------------------------------------------------------------
    # File Download
    # -------------------------------------------------------------------
    def _handle_file_download(self, item_id: str, query: dict[str, list[str]]) -> None:
        try:
            file_path, display_name, file_mime = self.store.resolve_item_file(item_id)
        except PermissionError as e:
            self._send_json(HTTPStatus.FORBIDDEN, {"ok": False, "error": str(e)})
            return
        except FileNotFoundError as e:
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": str(e)})
            return

        inline_req = (query.get("inline") or ["0"])[0] == "1"
        allow_inline = inline_req and (file_mime in SAFE_INLINE_IMAGE_MIMES)
        disp_kind = "inline" if allow_inline else "attachment"
        encoded_name = urllib.parse.quote(display_name)
        file_size = file_path.stat().st_size

        self.send_response(HTTPStatus.OK)
        self.send_header("Content-Type", file_mime or "application/octet-stream")
        self.send_header("Content-Disposition", f"{disp_kind}; filename*=UTF-8''{encoded_name}")
        self.send_header("Content-Length", str(file_size))
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Cache-Control", "private, max-age=300")
        self.end_headers()

        try:
            with file_path.open("rb") as f:
                while True:
                    chunk = f.read(65536)
                    if not chunk:
                        break
                    self.wfile.write(chunk)
        except (BrokenPipeError, ConnectionResetError, ConnectionAbortedError, OSError):
            pass

    def _handle_sync_file_download(self, rel_path: str) -> None:
        if self.sync_watcher is None:
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Desktop sync is disabled."})
            return
        try:
            file_path, sha256, file_size, file_mime = self.sync_watcher.resolve_file(rel_path)
        except PermissionError as e:
            self._send_json(HTTPStatus.FORBIDDEN, {"ok": False, "error": str(e)})
            return
        except FileNotFoundError as e:
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": str(e)})
            return
        except PayloadTooLargeError as e:
            self._send_json(HTTPStatus.REQUEST_ENTITY_TOO_LARGE, {"ok": False, "error": str(e)})
            return

        etag = f'"{sha256}"'
        inm = (self.headers.get("If-None-Match") or "").strip()
        if inm and (inm == etag or inm == sha256):
            self.send_response(HTTPStatus.NOT_MODIFIED)
            self.send_header("ETag", etag)
            self.send_header("X-Content-Type-Options", "nosniff")
            self.end_headers()
            return

        self.send_response(HTTPStatus.OK)
        self.send_header("Content-Type", file_mime or "application/octet-stream")
        self.send_header("Content-Length", str(file_size))
        self.send_header("ETag", etag)
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Cache-Control", "no-cache")
        self.end_headers()

        try:
            with file_path.open("rb") as f:
                while True:
                    chunk = f.read(65536)
                    if not chunk:
                        break
                    self.wfile.write(chunk)
        except (BrokenPipeError, ConnectionResetError, ConnectionAbortedError, OSError):
            pass

    # -------------------------------------------------------------------
    # HTTP Routing
    # -------------------------------------------------------------------
    def do_GET(self) -> None:  # noqa: N802
        parsed = urllib.parse.urlparse(self.path)
        path = parsed.path
        query = urllib.parse.parse_qs(parsed.query)

        if path in ("/", "/index.html"):
            self._serve_static("index.html")
            return
        if path == "/favicon.ico":
            if (STATIC_DIR / "icon.svg").is_file():
                self._serve_static("icon.svg")
            else:
                self._send_bytes(HTTPStatus.NO_CONTENT, b"", "image/svg+xml")
            return
        if path.startswith("/static/"):
            self._serve_static(path[len("/static/"):])
            return

        if path == "/api/health":
            self._send_json(HTTPStatus.OK, {
                "ok": True,
                "version": VERSION,
                "auth_required": bool(self.auth_token),
            })
            return

        if not path.startswith("/api/"):
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})
            return

        if not self._is_authorized(query):
            self._send_json(HTTPStatus.UNAUTHORIZED, {"ok": False, "error": "Authentication token required."})
            return

        if path == "/api/state":
            self._send_json(HTTPStatus.OK, {"ok": True, **self.store.get_snapshot()})
            return

        if path == "/api/events":
            self._handle_sse()
            return

        if path == "/api/items":
            target = (query.get("target") or [""])[0]
            include_done_raw = (query.get("include_done") or ["1"])[0].lower()
            include_done = include_done_raw not in ("0", "false", "no")
            include_shared = (query.get("include_shared") or ["0"])[0].lower() in ("1", "true", "yes")
            pinned_only = (query.get("pinned") or ["0"])[0].lower() in ("1", "true", "yes")
            kind = (query.get("kind") or [""])[0].strip().lower()
            q = (query.get("q") or [""])[0]
            try:
                limit = int((query.get("limit") or ["200"])[0])
            except ValueError:
                limit = 200
            items = self.store.list_items(
                target=target,
                include_done=include_done,
                include_shared=include_shared,
                kind=kind,
                pinned_only=pinned_only,
                query=q,
                limit=limit,
            )
            self._send_json(HTTPStatus.OK, {"ok": True, "items": items})
            return

        if path.startswith("/api/files/"):
            item_id = urllib.parse.unquote(path[len("/api/files/"):]).strip()
            if not item_id or "/" in item_id or "\\" in item_id or ".." in item_id:
                self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": "Invalid file id."})
                return
            self._handle_file_download(item_id, query)
            return

        if path == "/api/devices":
            refresh = (query.get("refresh") or ["0"])[0].lower() in ("1", "true", "yes")
            self._send_json(HTTPStatus.OK, {"ok": True, "devices": self.store.list_devices(refresh=refresh)})
            return

        if path == "/api/settings":
            self._send_json(HTTPStatus.OK, {"ok": True, "settings": self.store.get_settings()})
            return

        if path == "/api/screentime":
            try:
                days = int((query.get("days") or ["7"])[0])
            except ValueError:
                days = 7
            anchor_date = (query.get("date") or [""])[0]
            device_filter = (query.get("device") or [""])[0]
            try:
                report = self.store.get_screentime(days=days, anchor_date=anchor_date, device=device_filter)
                self._send_json(HTTPStatus.OK, {"ok": True, **report})
            except ValueError as e:
                self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
            return

        if path == "/api/sync/manifest":
            if self.sync_watcher is None:
                self._send_json(HTTPStatus.OK, {
                    "ok": True,
                    "enabled": False,
                    "sync_dir_exists": False,
                    "revision": 0,
                    "updated_at": None,
                    "wallpaper": None,
                    "vscode": {"settings": None, "keybindings": None, "snippets": [], "extensions_list": None, "vsix": []},
                })
                return
            refresh = (query.get("refresh") or ["0"])[0].lower() in ("1", "true", "yes")
            manifest = self.sync_watcher.refresh(broadcast=True) if refresh else self.sync_watcher.get_manifest()
            self._send_json(HTTPStatus.OK, {"ok": True, **manifest})
            return

        if path.startswith("/api/sync/file/"):
            rel_raw = urllib.parse.unquote(path[len("/api/sync/file/"):])
            self._handle_sync_file_download(rel_raw)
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
            # POST /api/items (supports multipart/form-data OR JSON)
            if path == "/api/items":
                ctype = (self.headers.get("Content-Type") or "").strip()
                if ctype.lower().startswith("multipart/form-data"):
                    max_req = self.store.max_upload_bytes() + 1024 * 1024
                    raw = self._read_body_bytes(max_req)
                    fields, uploaded = parse_multipart_form(ctype, raw)
                    pinned_flag = str(fields.get("pinned") or "").lower() in ("1", "true", "yes", "on")
                    if uploaded is not None:
                        item = self.store.create_item(
                            content=fields.get("content", ""),
                            sender_device=fields.get("sender_device", ""),
                            target_device=fields.get("target_device", ""),
                            pinned=pinned_flag,
                            file_name=uploaded["filename"],
                            file_bytes=uploaded["data"],
                            file_mime=uploaded["content_type"],
                        )
                    else:
                        item = self.store.create_item(
                            content=fields.get("content", ""),
                            sender_device=fields.get("sender_device", ""),
                            target_device=fields.get("target_device", ""),
                            kind=fields.get("kind", ""),
                            pinned=pinned_flag,
                        )
                    self._send_json(HTTPStatus.CREATED, {"ok": True, "item": item})
                    return

                # JSON upload: allow base64 overhead (~1.37x) on top of max upload size
                max_json = int(self.store.max_upload_bytes() * 1.4) + 512 * 1024
                body = self._read_json_body(max_bytes=max_json)
                b64_data = body.get("file_data_base64")
                file_bytes: bytes | None = None
                if b64_data is not None and str(b64_data).strip() != "":
                    raw_b64 = str(b64_data).strip()
                    if raw_b64.startswith("data:") and "," in raw_b64:
                        raw_b64 = raw_b64.split(",", 1)[1]
                    try:
                        file_bytes = base64.b64decode(raw_b64, validate=True)
                    except (binascii.Error, ValueError) as e:
                        raise ValueError("Invalid base64 file data.") from e

                item = self.store.create_item(
                    content=str(body.get("content") or ""),
                    sender_device=str(body.get("sender_device") or body.get("sender") or ""),
                    target_device=str(body.get("target_device") or body.get("target") or ""),
                    kind=str(body.get("kind") or ""),
                    pinned=bool(body.get("pinned", False)),
                    file_name=str(body.get("file_name") or ""),
                    file_bytes=file_bytes,
                    file_mime=str(body.get("file_mime") or ""),
                )
                self._send_json(HTTPStatus.CREATED, {"ok": True, "item": item})
                return

            # Item actions: /api/items/<id>/{done,pin,ytdlp}
            m_item = re.fullmatch(r"/api/items/([^/]+)/(done|pin|ytdlp)", path)
            if m_item:
                item_id = urllib.parse.unquote(m_item.group(1))
                action = m_item.group(2)
                body = self._read_json_body()
                if action == "done":
                    done_val = body.get("done")
                    item = self.store.set_item_done(item_id, None if done_val is None else bool(done_val))
                    self._send_json(HTTPStatus.OK, {"ok": True, "item": item})
                    return
                if action == "pin":
                    pin_val = body.get("pinned")
                    item = self.store.set_item_pin(item_id, None if pin_val is None else bool(pin_val))
                    self._send_json(HTTPStatus.OK, {"ok": True, "item": item})
                    return
                if action == "ytdlp":
                    res = self.store.send_to_ytdlp(item_id)
                    self._send_json(HTTPStatus.OK if res["ok"] else HTTPStatus.BAD_GATEWAY, res)
                    return

            # Device wake: /api/devices/<id>/wake
            m_wake = re.fullmatch(r"/api/devices/([^/]+)/wake", path)
            if m_wake:
                dev_id = urllib.parse.unquote(m_wake.group(1))
                result = self.store.wake_device(dev_id)
                self._send_json(HTTPStatus.OK, {"ok": True, **result})
                return

            # Device create/upsert: /api/devices
            if path == "/api/devices":
                body = self._read_json_body()
                device = self.store.upsert_device(body)
                self._send_json(HTTPStatus.OK, {"ok": True, "device": device})
                return

            # Device update: /api/devices/<id>
            m_dev = re.fullmatch(r"/api/devices/([^/]+)", path)
            if m_dev:
                dev_id = urllib.parse.unquote(m_dev.group(1))
                body = self._read_json_body()
                device = self.store.upsert_device(body, device_id=dev_id)
                self._send_json(HTTPStatus.OK, {"ok": True, "device": device})
                return

            # Settings: /api/settings
            if path == "/api/settings":
                body = self._read_json_body()
                settings = self.store.update_settings(body)
                self._send_json(HTTPStatus.OK, {"ok": True, "settings": settings})
                return

            # Cleanup trigger: /api/cleanup
            if path == "/api/cleanup":
                stats = self.store.cleanup_expired(force=True)
                self._send_json(HTTPStatus.OK, {"ok": True, **stats})
                return

            # Screen Time idempotent upsert: /api/screentime
            if path == "/api/screentime":
                body = self._read_json_body(max_bytes=4 * 1024 * 1024)
                result = self.store.upsert_screentime(body)
                self._send_json(HTTPStatus.OK, {"ok": True, **result})
                return

            # Desktop Sync upload: /api/sync/upload (multipart or JSON)
            if path == "/api/sync/upload":
                if self.sync_watcher is None:
                    self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Desktop sync is disabled."})
                    return
                ctype = (self.headers.get("Content-Type") or "").strip()
                if ctype.lower().startswith("multipart/form-data"):
                    raw = self._read_body_bytes(SYNC_BINARY_MAX_BYTES + 1024 * 1024)
                    fields, uploaded = parse_multipart_form(ctype, raw)
                    rel_path = str(fields.get("path") or "").strip()
                    if uploaded is None:
                        raise ValueError("Missing uploaded file.")
                    result = self.sync_watcher.save_upload(rel_path, uploaded["data"])
                    self._send_json(HTTPStatus.OK, {"ok": True, **result})
                    return
                max_json = int(SYNC_BINARY_MAX_BYTES * 1.4) + 512 * 1024
                body = self._read_json_body(max_bytes=max_json)
                rel_path = str(body.get("path") or "").strip()
                b64_data = body.get("data_base64")
                if b64_data is not None:
                    raw_b64 = str(b64_data).strip()
                    try:
                        data_bytes = base64.b64decode(raw_b64, validate=True)
                    except (binascii.Error, ValueError) as e:
                        raise ValueError("Invalid base64 data.") from e
                elif "content" in body:
                    data_bytes = str(body.get("content") or "").encode("utf-8")
                else:
                    raise ValueError("Provide 'content' or 'data_base64'.")
                result = self.sync_watcher.save_upload(rel_path, data_bytes)
                self._send_json(HTTPStatus.OK, {"ok": True, **result})
                return

        except PayloadTooLargeError as e:
            self._send_json(HTTPStatus.REQUEST_ENTITY_TOO_LARGE, {"ok": False, "error": str(e)})
            return
        except PermissionError as e:
            self._send_json(HTTPStatus.FORBIDDEN, {"ok": False, "error": str(e)})
            return
        except KeyError as e:
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": str(e).strip("'")})
            return
        except ValueError as e:
            self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
            return
        except RuntimeError as e:
            self._send_json(HTTPStatus.BAD_GATEWAY, {"ok": False, "error": str(e)})
            return
        except Exception as e:
            self._send_json(HTTPStatus.INTERNAL_SERVER_ERROR, {"ok": False, "error": str(e)})
            return

        self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})

    def do_PUT(self) -> None:  # noqa: N802
        parsed = urllib.parse.urlparse(self.path)
        path = parsed.path
        query = urllib.parse.parse_qs(parsed.query)

        if not path.startswith("/api/"):
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})
            return

        if not self._is_authorized(query):
            self._send_json(HTTPStatus.UNAUTHORIZED, {"ok": False, "error": "Authentication token required."})
            return

        m_dev = re.fullmatch(r"/api/devices/([^/]+)", path)
        if m_dev:
            try:
                dev_id = urllib.parse.unquote(m_dev.group(1))
                body = self._read_json_body()
                device = self.store.upsert_device(body, device_id=dev_id)
                self._send_json(HTTPStatus.OK, {"ok": True, "device": device})
            except KeyError as e:
                self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": str(e).strip("'")})
            except ValueError as e:
                self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
            return

        self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})

    def do_DELETE(self) -> None:  # noqa: N802
        parsed = urllib.parse.urlparse(self.path)
        path = parsed.path
        query = urllib.parse.parse_qs(parsed.query)

        if not path.startswith("/api/"):
            self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})
            return

        if not self._is_authorized(query):
            self._send_json(HTTPStatus.UNAUTHORIZED, {"ok": False, "error": "Authentication token required."})
            return

        m_item = re.fullmatch(r"/api/items/([^/]+)", path)
        if m_item:
            item_id = urllib.parse.unquote(m_item.group(1))
            deleted = self.store.delete_item(item_id)
            if not deleted:
                self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Item not found."})
                return
            self._send_json(HTTPStatus.OK, {"ok": True, "id": item_id})
            return

        m_dev = re.fullmatch(r"/api/devices/([^/]+)", path)
        if m_dev:
            dev_id = urllib.parse.unquote(m_dev.group(1))
            try:
                deleted = self.store.delete_device(dev_id)
            except ValueError as e:
                self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
                return
            if not deleted:
                self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Device not found."})
                return
            self._send_json(HTTPStatus.OK, {"ok": True, "id": dev_id})
            return

        m_st = re.fullmatch(r"/api/screentime/([^/]+)", path)
        if m_st:
            dev_name = urllib.parse.unquote(m_st.group(1))
            try:
                res = self.store.delete_screentime(dev_name)
            except ValueError as e:
                self._send_json(HTTPStatus.BAD_REQUEST, {"ok": False, "error": str(e)})
                return
            self._send_json(HTTPStatus.OK, {"ok": True, **res})
            return

        self._send_json(HTTPStatus.NOT_FOUND, {"ok": False, "error": "Not found"})


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="ProDesk Relay — Headless zero-dependency LAN Relay / Inbox Server."
    )
    parser.add_argument(
        "--host",
        default=os.environ.get("RELAY_HOST", "0.0.0.0"),
        help="Bind interface (default: 0.0.0.0).",
    )
    parser.add_argument(
        "--port",
        type=int,
        default=int(os.environ.get("RELAY_PORT", str(DEFAULT_PORT))),
        help=f"TCP port to listen on (default: {DEFAULT_PORT}).",
    )
    parser.add_argument(
        "--data-dir",
        default=os.environ.get("RELAY_DATA_DIR", str(DEFAULT_DATA_DIR)),
        help=f"Directory for SQLite DB and uploaded files (default: {DEFAULT_DATA_DIR}).",
    )
    parser.add_argument(
        "--token",
        default=os.environ.get("RELAY_TOKEN", ""),
        help="Optional shared secret token for LAN access (disabled by default).",
    )
    parser.add_argument(
        "--retention-days",
        type=int,
        default=int(os.environ.get("RELAY_RETENTION_DAYS", str(DEFAULT_RETENTION_DAYS))),
        help=f"Default retention in days for unpinned items (default: {DEFAULT_RETENTION_DAYS}).",
    )
    parser.add_argument(
        "--done-retention-hours",
        type=int,
        default=int(os.environ.get("RELAY_DONE_RETENTION_HOURS", str(DEFAULT_DONE_RETENTION_HOURS))),
        help=f"Hours to retain unpinned done items before auto-cleanup (default: {DEFAULT_DONE_RETENTION_HOURS}).",
    )
    parser.add_argument(
        "--max-upload-mb",
        type=int,
        default=int(os.environ.get("RELAY_MAX_UPLOAD_MB", str(DEFAULT_MAX_UPLOAD_MB))),
        help=f"Maximum upload file size in MB (default: {DEFAULT_MAX_UPLOAD_MB}).",
    )
    parser.add_argument(
        "--ytdlp-url",
        default=os.environ.get("RELAY_YTDLP_URL", DEFAULT_YTDLP_URL),
        help=f"Optional YT-Downloader-Web base URL (default: {DEFAULT_YTDLP_URL}).",
    )
    parser.add_argument(
        "--ytdlp-token",
        default=os.environ.get("RELAY_YTDLP_TOKEN", ""),
        help="Optional bearer token for YT-Downloader-Web.",
    )
    parser.add_argument(
        "--probe-interval",
        type=float,
        default=float(os.environ.get("RELAY_PROBE_INTERVAL", str(DEFAULT_PROBE_INTERVAL_SECONDS))),
        help=f"Cached reachability probe interval in seconds (default: {DEFAULT_PROBE_INTERVAL_SECONDS}).",
    )
    parser.add_argument(
        "--sync-dir",
        default=os.environ.get("RELAY_SYNC_DIR", str(DEFAULT_SYNC_DIR)),
        help=f"Directory for Desktop Sync wallpaper & VS Code files (default: {DEFAULT_SYNC_DIR}; pass '' to disable).",
    )
    parser.add_argument(
        "--sync-poll-seconds",
        type=float,
        default=float(os.environ.get("RELAY_SYNC_POLL_SECONDS", str(DEFAULT_SYNC_POLL_SECONDS))),
        help=f"Desktop Sync stat-only poll interval in seconds (default: {DEFAULT_SYNC_POLL_SECONDS}).",
    )
    return parser.parse_args(argv)


def create_server(
    host: str = "0.0.0.0",
    port: int = DEFAULT_PORT,
    data_dir: Path | None = None,
    auth_token: str = "",
    retention_days: int = DEFAULT_RETENTION_DAYS,
    done_retention_hours: int = DEFAULT_DONE_RETENTION_HOURS,
    max_upload_mb: int = DEFAULT_MAX_UPLOAD_MB,
    ytdlp_url: str = DEFAULT_YTDLP_URL,
    ytdlp_token: str = "",
    probe_interval: float = DEFAULT_PROBE_INTERVAL_SECONDS,
    sync_dir: Path | None = DEFAULT_SYNC_DIR,
    sync_poll_seconds: float = DEFAULT_SYNC_POLL_SECONDS,
    enable_background_threads: bool = True,
) -> RelayHTTPServer:
    store = RelayStore(
        data_dir=data_dir or DEFAULT_DATA_DIR,
        retention_days=retention_days,
        done_retention_hours=done_retention_hours,
        max_upload_mb=max_upload_mb,
        ytdlp_url=ytdlp_url,
        ytdlp_token=ytdlp_token,
        probe_interval=probe_interval,
        enable_background_threads=enable_background_threads,
    )
    sync_watcher = DesktopSyncWatcher(
        sync_dir=sync_dir,
        poll_seconds=sync_poll_seconds,
        publish_fn=store.publish,
        enable_thread=enable_background_threads,
    )
    return RelayHTTPServer(
        (host, port),
        RelayRequestHandler,
        store,
        auth_token=auth_token,
        sync_watcher=sync_watcher,
    )


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)
    sync_dir_arg = (args.sync_dir or "").strip()
    server = create_server(
        host=args.host,
        port=args.port,
        data_dir=Path(args.data_dir),
        auth_token=args.token,
        retention_days=args.retention_days,
        done_retention_hours=args.done_retention_hours,
        max_upload_mb=args.max_upload_mb,
        ytdlp_url=args.ytdlp_url,
        ytdlp_token=args.ytdlp_token,
        probe_interval=args.probe_interval,
        sync_dir=Path(sync_dir_arg) if sync_dir_arg else None,
        sync_poll_seconds=args.sync_poll_seconds,
    )

    def _shutdown_handler(signum: int, _frame: Any) -> None:
        print(f"\nReceived signal {signum}, shutting down…", flush=True)
        threading.Thread(target=server.shutdown, daemon=True).start()

    signal.signal(signal.SIGINT, _shutdown_handler)
    signal.signal(signal.SIGTERM, _shutdown_handler)

    actual_port = server.server_address[1]
    print(f"ProDesk Relay v{VERSION} listening on {args.host}:{actual_port}", flush=True)
    print(f"  Local:    http://localhost:{actual_port}", flush=True)
    if args.host in ("0.0.0.0", "::", ""):
        for ip in get_lan_addresses():
            print(f"  Network:  http://{ip}:{actual_port}", flush=True)
    print(f"  Data dir: {server.store.data_dir}", flush=True)
    if sync_dir_arg:
        print(f"  Sync dir: {sync_dir_arg} (poll {args.sync_poll_seconds:g}s)", flush=True)
    if args.ytdlp_url:
        print(f"  YT-DLP:   {args.ytdlp_url}", flush=True)
    if args.token:
        print("  Auth:     token required", flush=True)

    try:
        server.serve_forever()
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
