#!/usr/bin/env python3
"""
ProDesk Relay Desktop Agent — zero-dependency Python 3 stdlib companion.

Runs on Linux (KDE Wayland / X11), macOS, and Windows with ZERO pip packages,
ZERO screen capture, ZERO input/keyboard control, and ZERO TCC/Accessibility
permissions. Strictly handles inbox sync, links, files, clipboard, native OS
notifications, and Wake-on-LAN.

CLI subcommands:
    relay_agent.py run
    relay_agent.py send <target> [text]
    relay_agent.py send-clipboard <target>
    relay_agent.py send-file <target> <path> [--note "..."]
    relay_agent.py inbox
    relay_agent.py done <item_id>
    relay_agent.py wake <device>
    relay_agent.py init-config
"""

from __future__ import annotations

import argparse
import hashlib
import json
import mimetypes
import os
import platform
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
import webbrowser
from dataclasses import asdict, dataclass, field
from datetime import date, datetime, timedelta
from pathlib import Path
from typing import Any, Callable

VERSION = "1.0.0"
DEFAULT_SERVER_URL = "http://192.168.2.66:8083"
SHARED_DEVICE_NAME = "Any / Shared"
MAX_NOTIFIED_IDS = 500
YOUTUBE_HOSTS = frozenset({
    "youtube.com",
    "www.youtube.com",
    "m.youtube.com",
    "music.youtube.com",
    "youtu.be",
})


# ---------------------------------------------------------------------------
# Platform paths & Config
# ---------------------------------------------------------------------------
def default_config_path() -> Path:
    system = platform.system()
    if system == "Windows":
        base = Path(os.environ.get("APPDATA") or (Path.home() / "AppData" / "Roaming"))
        return base / "ProDeskRelay" / "config.json"
    xdg = os.environ.get("XDG_CONFIG_HOME")
    if xdg:
        return Path(xdg) / "prodesk-relay-agent" / "config.json"
    return Path.home() / ".config" / "prodesk-relay-agent" / "config.json"


def default_state_path() -> Path:
    system = platform.system()
    if system == "Windows":
        base = Path(os.environ.get("APPDATA") or (Path.home() / "AppData" / "Roaming"))
        return base / "ProDeskRelay" / "state.json"
    if system == "Darwin":
        return Path.home() / "Library" / "Application Support" / "ProDeskRelay" / "state.json"
    xdg = os.environ.get("XDG_STATE_HOME")
    if xdg:
        return Path(xdg) / "prodesk-relay-agent" / "state.json"
    return Path.home() / ".local" / "state" / "prodesk-relay-agent" / "state.json"


def default_download_dir() -> str:
    return str(Path.home() / "Downloads" / "ProDeskRelay")


@dataclass
class AgentConfig:
    server_url: str = DEFAULT_SERVER_URL
    token: str = ""
    device_name: str = field(default_factory=lambda: socket.gethostname() or "desktop")
    include_shared: bool = True
    auto_copy_incoming: bool = False
    auto_push_clipboard: bool = False
    clipboard_poll_seconds: float = 2.0
    auto_download_files: bool = False
    download_dir: str = field(default_factory=default_download_dir)
    notify_on_startup_catchup: bool = True
    quiet_hours_start: int = 22
    quiet_hours_end: int = 6
    normal_backoff_max_seconds: float = 30.0
    quiet_backoff_max_seconds: float = 120.0
    screentime_enabled: bool = False
    screentime_source: str = "auto"
    screentime_sync_interval_minutes: int = 15
    screentime_lookback_days: int = 7
    vibewatch_db_path: str = "~/.local/share/vibewatch/activity.db"
    vibewatch_categories_path: str = "~/.config/vibewatch/categories.json"
    macos_poll_state_path: str = "~/Library/Application Support/ProDeskRelay/macos_poll.json"

    def normalized(self) -> "AgentConfig":
        url = (self.server_url or DEFAULT_SERVER_URL).strip().rstrip("/")
        if not url.startswith(("http://", "https://")):
            url = f"http://{url}"
        self.server_url = url
        self.token = (self.token or "").strip()
        self.device_name = (self.device_name or socket.gethostname() or "desktop").strip()
        self.include_shared = bool(self.include_shared)
        self.auto_copy_incoming = bool(self.auto_copy_incoming)
        self.auto_push_clipboard = bool(self.auto_push_clipboard)
        self.clipboard_poll_seconds = max(0.5, float(self.clipboard_poll_seconds or 2.0))
        self.auto_download_files = bool(self.auto_download_files)
        self.download_dir = str(Path(self.download_dir or default_download_dir()).expanduser())
        self.notify_on_startup_catchup = bool(self.notify_on_startup_catchup)
        self.quiet_hours_start = int(self.quiet_hours_start) % 24
        self.quiet_hours_end = int(self.quiet_hours_end) % 24
        self.normal_backoff_max_seconds = max(2.0, float(self.normal_backoff_max_seconds or 30.0))
        self.quiet_backoff_max_seconds = max(5.0, float(self.quiet_backoff_max_seconds or 120.0))
        self.screentime_enabled = bool(self.screentime_enabled)
        src = (self.screentime_source or "auto").strip().lower()
        self.screentime_source = src if src in ("auto", "vibewatch", "macos_knowledgec", "macos_poll") else "auto"
        self.screentime_sync_interval_minutes = max(1, min(1440, int(self.screentime_sync_interval_minutes or 15)))
        self.screentime_lookback_days = max(1, min(31, int(self.screentime_lookback_days or 7)))
        self.vibewatch_db_path = (self.vibewatch_db_path or "~/.local/share/vibewatch/activity.db").strip()
        self.vibewatch_categories_path = (self.vibewatch_categories_path or "~/.config/vibewatch/categories.json").strip()
        self.macos_poll_state_path = (self.macos_poll_state_path or "~/Library/Application Support/ProDeskRelay/macos_poll.json").strip()
        return self


def load_config(path: Path | None = None, create_if_missing: bool = True) -> AgentConfig:
    cfg_path = (path or default_config_path()).expanduser()
    if cfg_path.is_file():
        raw = json.loads(cfg_path.read_text(encoding="utf-8"))
        if not isinstance(raw, dict):
            raise ValueError(f"Config file must contain a JSON object: {cfg_path}")
        known = {f.name for f in AgentConfig.__dataclass_fields__.values()}
        filtered = {k: v for k, v in raw.items() if k in known}
        return AgentConfig(**filtered).normalized()

    cfg = AgentConfig().normalized()
    if create_if_missing:
        save_config(cfg, cfg_path)
    return cfg


def save_config(cfg: AgentConfig, path: Path | None = None) -> Path:
    cfg_path = (path or default_config_path()).expanduser()
    cfg_path.parent.mkdir(parents=True, exist_ok=True)
    tmp = cfg_path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(asdict(cfg.normalized()), indent=2) + "\n", encoding="utf-8")
    try:
        os.chmod(tmp, 0o600)
    except OSError:
        pass
    tmp.replace(cfg_path)
    return cfg_path


# ---------------------------------------------------------------------------
# Dedup state, quiet hours, backoff, URL helpers
# ---------------------------------------------------------------------------
def is_youtube_url(text: str) -> bool:
    raw = (text or "").strip()
    if not raw.startswith(("http://", "https://")):
        return False
    host = (urllib.parse.urlparse(raw).hostname or "").lower()
    return host in YOUTUBE_HOSTS


def is_http_url(text: str) -> bool:
    raw = (text or "").strip()
    if not re.match(r"^https?://[^\s<>]+$", raw, re.IGNORECASE):
        return False
    parsed = urllib.parse.urlparse(raw)
    return parsed.scheme.lower() in ("http", "https") and bool(parsed.netloc)


def is_in_quiet_hours(hour: int, start: int = 22, end: int = 6) -> bool:
    """Return True if `hour` (0-23) falls inside [start, end), supporting midnight wrap."""
    h = hour % 24
    s = start % 24
    e = end % 24
    if s == e:
        return False
    if s < e:
        return s <= h < e
    return h >= s or h < e


def next_backoff_seconds(
    attempt: int,
    *,
    hour: int | None = None,
    quiet_start: int = 22,
    quiet_end: int = 6,
    normal_max: float = 30.0,
    quiet_max: float = 120.0,
) -> float:
    """Exponential reconnect backoff that stays calm during prodesk's 22:00-06:00 sleep."""
    cur_hour = datetime.now().hour if hour is None else hour
    quiet = is_in_quiet_hours(cur_hour, quiet_start, quiet_end)
    base = 5.0 if quiet else 1.5
    cap = quiet_max if quiet else normal_max
    delay = base * (1.8 ** max(0, min(attempt, 10)))
    return round(min(cap, delay), 2)


def sanitize_filename(name: str) -> str:
    raw = (name or "file").replace("\\", "/").split("/")[-1]
    raw = re.sub(r"[\x00-\x1f\x7f]+", "", raw).strip().strip(".")
    return raw if raw and raw not in (".", "..") else "file"


def unique_download_path(directory: Path, filename: str) -> Path:
    directory.mkdir(parents=True, exist_ok=True)
    clean = sanitize_filename(filename)
    candidate = directory / clean
    if not candidate.exists():
        return candidate
    stem, dot, ext = clean.rpartition(".")
    if not dot:
        stem, ext = clean, ""
    else:
        ext = f".{ext}"
    for i in range(1, 1000):
        alt = directory / f"{stem} ({i}){ext}"
        if not alt.exists():
            return alt
    return directory / f"{stem}-{secrets.token_hex(3)}{ext}"


def text_digest(text: str) -> str:
    return hashlib.sha256((text or "").encode("utf-8")).hexdigest()


def item_targets_device(item: dict[str, Any], device_name: str, include_shared: bool = True) -> bool:
    target = str(item.get("target_device") or "").strip().lower()
    me = (device_name or "").strip().lower()
    if not target:
        return include_shared
    if me and target == me:
        return True
    if include_shared and target == SHARED_DEVICE_NAME.lower():
        return True
    return False


def item_is_direct_target(item: dict[str, Any], device_name: str) -> bool:
    target = str(item.get("target_device") or "").strip().lower()
    me = (device_name or "").strip().lower()
    return bool(me) and target == me


def item_from_self(item: dict[str, Any], device_name: str) -> bool:
    sender = str(item.get("sender_device") or "").strip().lower()
    me = (device_name or "").strip().lower()
    return bool(me) and sender == me and me != SHARED_DEVICE_NAME.lower()


class NotifiedTracker:
    """Bounded, atomically persisted set of already-notified item IDs."""

    def __init__(self, path: Path | None = None, max_ids: int = MAX_NOTIFIED_IDS) -> None:
        self.path = (path or default_state_path()).expanduser()
        self.max_ids = max(1, int(max_ids))
        self._lock = threading.Lock()
        self._order: list[str] = []
        self._seen: set[str] = set()
        self._load()

    def _load(self) -> None:
        if not self.path.is_file():
            return
        try:
            data = json.loads(self.path.read_text(encoding="utf-8"))
            ids = data.get("notified_ids") if isinstance(data, dict) else None
            if isinstance(ids, list):
                for item_id in ids[-self.max_ids :]:
                    s = str(item_id).strip()
                    if s and s not in self._seen:
                        self._order.append(s)
                        self._seen.add(s)
        except (OSError, ValueError):
            pass

    def _save_locked(self) -> None:
        try:
            self.path.parent.mkdir(parents=True, exist_ok=True)
            tmp = self.path.with_suffix(".json.tmp")
            payload = {"notified_ids": self._order[-self.max_ids :]}
            tmp.write_text(json.dumps(payload), encoding="utf-8")
            tmp.replace(self.path)
        except OSError:
            pass

    def has(self, item_id: str) -> bool:
        with self._lock:
            return item_id in self._seen

    def mark(self, item_id: str, persist: bool = True) -> bool:
        """Mark item_id as seen. Returns True if it was newly added."""
        s = (item_id or "").strip()
        if not s:
            return False
        with self._lock:
            if s in self._seen:
                return False
            self._order.append(s)
            self._seen.add(s)
            while len(self._order) > self.max_ids:
                evicted = self._order.pop(0)
                self._seen.discard(evicted)
            if persist:
                self._save_locked()
            return True

    def mark_many(self, item_ids: list[str]) -> list[str]:
        newly: list[str] = []
        with self._lock:
            for item_id in item_ids:
                s = (item_id or "").strip()
                if not s or s in self._seen:
                    continue
                self._order.append(s)
                self._seen.add(s)
                newly.append(s)
            while len(self._order) > self.max_ids:
                evicted = self._order.pop(0)
                self._seen.discard(evicted)
            if newly:
                self._save_locked()
        return newly


class ClipboardWatcher:
    """Tracks clipboard hashes and suppresses echo loops for Relay-received content."""

    def __init__(self, initial_text: str | None = None) -> None:
        self._last_digest: str | None = text_digest(initial_text) if initial_text else None
        self._suppressed_digest: str | None = None

    def mark_received(self, text: str) -> None:
        """Record text that we just wrote to the OS clipboard so we never echo it back."""
        d = text_digest(text)
        self._suppressed_digest = d
        self._last_digest = d

    def check(self, current_text: str | None) -> str | None:
        """Return new clipboard text if it changed locally and is not an echoed Relay copy."""
        if current_text is None:
            return None
        cleaned = current_text.strip()
        if not cleaned:
            return None
        d = text_digest(cleaned)
        if d == self._last_digest:
            return None
        if self._suppressed_digest is not None and d == self._suppressed_digest:
            self._last_digest = d
            self._suppressed_digest = None
            return None
        self._last_digest = d
        self._suppressed_digest = None
        return cleaned


# ---------------------------------------------------------------------------
# OS Clipboard & Notification Adapters (Zero pip deps, zero TCC permissions)
# ---------------------------------------------------------------------------
def _run_cmd(
    args: list[str],
    *,
    input_bytes: bytes | None = None,
    timeout: float = 5.0,
) -> subprocess.CompletedProcess[bytes]:
    return subprocess.run(
        args,
        input=input_bytes,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        timeout=timeout,
        check=False,
    )


def get_clipboard_text() -> str | None:
    system = platform.system()
    try:
        if system == "Darwin":
            res = _run_cmd(["pbpaste"])
            return res.stdout.decode("utf-8", errors="replace") if res.returncode == 0 else None

        if system == "Windows":
            ps = shutil.which("powershell") or shutil.which("pwsh")
            if not ps:
                return None
            cmd = "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; Get-Clipboard -Raw"
            res = _run_cmd([ps, "-NoProfile", "-NonInteractive", "-Command", cmd])
            return res.stdout.decode("utf-8", errors="replace").rstrip("\r\n") if res.returncode == 0 else None

        # Linux (Wayland first, then X11 fallbacks)
        if os.environ.get("WAYLAND_DISPLAY") and shutil.which("wl-paste"):
            res = _run_cmd(["wl-paste", "--no-newline", "--type", "text"])
            if res.returncode == 0:
                return res.stdout.decode("utf-8", errors="replace")
        if shutil.which("xclip"):
            res = _run_cmd(["xclip", "-selection", "clipboard", "-o"])
            if res.returncode == 0:
                return res.stdout.decode("utf-8", errors="replace")
        if shutil.which("xsel"):
            res = _run_cmd(["xsel", "--clipboard", "--output"])
            if res.returncode == 0:
                return res.stdout.decode("utf-8", errors="replace")
        if shutil.which("wl-paste"):
            res = _run_cmd(["wl-paste", "--no-newline", "--type", "text"])
            if res.returncode == 0:
                return res.stdout.decode("utf-8", errors="replace")
    except (OSError, subprocess.SubprocessError):
        return None
    return None


def set_clipboard_text(text: str) -> bool:
    system = platform.system()
    data = (text or "").encode("utf-8")
    try:
        if system == "Darwin":
            res = _run_cmd(["pbcopy"], input_bytes=data)
            return res.returncode == 0

        if system == "Windows":
            ps = shutil.which("powershell") or shutil.which("pwsh")
            if not ps:
                return False
            cmd = "[Console]::InputEncoding = [System.Text.Encoding]::UTF8; Set-Clipboard -Value ([Console]::In.ReadToEnd())"
            res = _run_cmd([ps, "-NoProfile", "-NonInteractive", "-Command", cmd], input_bytes=data)
            return res.returncode == 0

        # Linux (Wayland first, then X11 fallbacks)
        if os.environ.get("WAYLAND_DISPLAY") and shutil.which("wl-copy"):
            res = _run_cmd(["wl-copy"], input_bytes=data)
            if res.returncode == 0:
                return True
        if shutil.which("xclip"):
            res = _run_cmd(["xclip", "-selection", "clipboard"], input_bytes=data)
            if res.returncode == 0:
                return True
        if shutil.which("xsel"):
            res = _run_cmd(["xsel", "--clipboard", "--input"], input_bytes=data)
            if res.returncode == 0:
                return True
        if shutil.which("wl-copy"):
            res = _run_cmd(["wl-copy"], input_bytes=data)
            return res.returncode == 0
    except (OSError, subprocess.SubprocessError):
        return False
    return False


def _notify_linux(
    title: str,
    body: str,
    actions: list[tuple[str, str]] | None = None,
    on_action: Callable[[str], None] | None = None,
) -> None:
    ns = shutil.which("notify-send")
    if not ns:
        print(f"[notify] {title}: {body}", file=sys.stderr, flush=True)
        return

    if actions and on_action:
        def _worker() -> None:
            cmd = [ns, "-a", "ProDesk Relay", "--wait"]
            for key, label in actions:
                cmd.extend(["--action", f"{key}={label}"])
            cmd.extend([title, body])
            try:
                res = _run_cmd(cmd, timeout=90.0)
                if res.returncode == 0:
                    chosen = res.stdout.decode("utf-8", errors="replace").strip()
                    if chosen:
                        on_action(chosen)
                    return
                # Older notify-send without --action/--wait: fall back cleanly
                _run_cmd([ns, "-a", "ProDesk Relay", title, body], timeout=5.0)
            except (OSError, subprocess.SubprocessError):
                pass

        threading.Thread(target=_worker, daemon=True).start()
        return

    try:
        _run_cmd([ns, "-a", "ProDesk Relay", title, body], timeout=5.0)
    except (OSError, subprocess.SubprocessError):
        pass


def _notify_macos(title: str, body: str) -> None:
    osa = shutil.which("osascript")
    if not osa:
        print(f"[notify] {title}: {body}", file=sys.stderr, flush=True)
        return
    # Parameterized AppleScript avoids any string-escaping bugs and requires zero TCC perms.
    script = (
        "on run argv\n"
        "  display notification (item 2 of argv) with title (item 1 of argv)\n"
        "end run\n"
    )
    try:
        _run_cmd([osa, "-e", script, title, body], timeout=5.0)
    except (OSError, subprocess.SubprocessError):
        pass


def _notify_windows(title: str, body: str) -> None:
    ps = shutil.which("powershell") or shutil.which("pwsh")
    if not ps:
        print(f"[notify] {title}: {body}", file=sys.stderr, flush=True)
        return
    # Escape XML safely before embedding into ToastNotification template
    def _xml_esc(s: str) -> str:
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace('"', "&quot;").replace("'", "&apos;")

    safe_title = _xml_esc(title)
    safe_body = _xml_esc(body)
    script = (
        "$ErrorActionPreference = 'Stop'; "
        "try { "
        "[Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] > $null; "
        "$tpl = [Windows.UI.Notifications.ToastNotificationManager]::GetTemplateContent([Windows.UI.Notifications.ToastTemplateType]::ToastText02); "
        "$nodes = $tpl.GetElementsByTagName('text'); "
        f"$nodes.Item(0).AppendChild($tpl.CreateTextNode('{safe_title}')) > $null; "
        f"$nodes.Item(1).AppendChild($tpl.CreateTextNode('{safe_body}')) > $null; "
        "$toast = [Windows.UI.Notifications.ToastNotification]::new($tpl); "
        "[Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier('ProDesk Relay').Show($toast); "
        "} catch { "
        "Add-Type -AssemblyName System.Windows.Forms; "
        "$n = New-Object System.Windows.Forms.NotifyIcon; "
        "$n.Icon = [System.Drawing.SystemIcons]::Information; "
        "$n.Visible = $true; "
        f"$n.ShowBalloonTip(4000, '{safe_title}', '{safe_body}', [System.Windows.Forms.ToolTipIcon]::Info); "
        "Start-Sleep -Seconds 5; $n.Dispose(); "
        "}"
    )
    try:
        subprocess.Popen(
            [ps, "-NoProfile", "-NonInteractive", "-WindowStyle", "Hidden", "-Command", script],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
    except OSError:
        pass


def send_os_notification(
    title: str,
    body: str,
    actions: list[tuple[str, str]] | None = None,
    on_action: Callable[[str], None] | None = None,
) -> None:
    clean_title = (title or "ProDesk Relay").strip()[:100]
    clean_body = (body or "").strip().replace("\r", " ")[:240]
    system = platform.system()
    if system == "Darwin":
        _notify_macos(clean_title, clean_body)
    elif system == "Windows":
        _notify_windows(clean_title, clean_body)
    else:
        _notify_linux(clean_title, clean_body, actions=actions, on_action=on_action)


# ---------------------------------------------------------------------------
# Multipart helper & Relay HTTP Client
# ---------------------------------------------------------------------------
def build_multipart_body(
    fields: dict[str, str],
    file_path: Path,
    field_name: str = "file",
) -> tuple[str, bytes]:
    boundary = f"----ProDeskRelayAgent{secrets.token_hex(12)}"
    chunks: list[bytes] = []
    for k, v in fields.items():
        chunks.append(
            f"--{boundary}\r\n"
            f'Content-Disposition: form-data; name="{k}"\r\n\r\n'
            f"{v}\r\n".encode("utf-8")
        )
    mime = mimetypes.guess_type(file_path.name)[0] or "application/octet-stream"
    safe_name = sanitize_filename(file_path.name).replace('"', "_")
    encoded_name = urllib.parse.quote(safe_name)
    file_bytes = file_path.read_bytes()
    chunks.append(
        f"--{boundary}\r\n"
        f'Content-Disposition: form-data; name="{field_name}"; filename="{safe_name}"; filename*=UTF-8\'\'{encoded_name}\r\n'
        f"Content-Type: {mime}\r\n\r\n".encode("utf-8")
        + file_bytes
        + b"\r\n"
    )
    chunks.append(f"--{boundary}--\r\n".encode("utf-8"))
    return f"multipart/form-data; boundary={boundary}", b"".join(chunks)


class RelayClient:
    def __init__(self, server_url: str, token: str = "", timeout: float = 10.0) -> None:
        self.server_url = server_url.rstrip("/")
        self.token = (token or "").strip()
        self.timeout = timeout

    def _headers(self, extra: dict[str, str] | None = None) -> dict[str, str]:
        hdrs: dict[str, str] = {}
        if self.token:
            hdrs["Authorization"] = f"Bearer {self.token}"
        if extra:
            hdrs.update(extra)
        return hdrs

    def _request_json(
        self,
        method: str,
        path: str,
        payload: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        hdrs = self._headers()
        data = None
        if payload is not None:
            data = json.dumps(payload).encode("utf-8")
            hdrs["Content-Type"] = "application/json"
        req = urllib.request.Request(f"{self.server_url}{path}", data=data, headers=hdrs, method=method)
        try:
            with urllib.request.urlopen(req, timeout=self.timeout) as resp:
                raw = resp.read().decode("utf-8", errors="replace")
                return json.loads(raw) if raw else {"ok": True}
        except urllib.error.HTTPError as e:
            raw = e.read().decode("utf-8", errors="replace")
            try:
                msg = json.loads(raw).get("error") or json.loads(raw).get("message") or raw
            except Exception:
                msg = raw or str(e)
            raise RuntimeError(f"HTTP {e.code}: {msg}") from e

    def list_unread(self, device_name: str, include_shared: bool = True) -> list[dict[str, Any]]:
        q = urllib.parse.urlencode({
            "target": device_name,
            "include_done": "0",
            "include_shared": "1" if include_shared else "0",
        })
        data = self._request_json("GET", f"/api/items?{q}")
        return list(data.get("items") or [])

    def send_text(self, target: str, content: str, sender: str, pinned: bool = False) -> dict[str, Any]:
        data = self._request_json("POST", "/api/items", {
            "content": content,
            "sender_device": sender,
            "target_device": target,
            "pinned": pinned,
        })
        return dict(data.get("item") or {})

    def send_file(self, target: str, file_path: Path, sender: str, note: str = "", pinned: bool = False) -> dict[str, Any]:
        if not file_path.is_file():
            raise FileNotFoundError(f"File not found: {file_path}")
        fields = {
            "content": note,
            "sender_device": sender,
            "target_device": target,
            "pinned": "1" if pinned else "0",
        }
        ctype, body = build_multipart_body(fields, file_path)
        hdrs = self._headers({"Content-Type": ctype})
        req = urllib.request.Request(f"{self.server_url}/api/items", data=body, headers=hdrs, method="POST")
        try:
            with urllib.request.urlopen(req, timeout=max(30.0, self.timeout)) as resp:
                data = json.loads(resp.read().decode("utf-8", errors="replace"))
                return dict(data.get("item") or {})
        except urllib.error.HTTPError as e:
            raw = e.read().decode("utf-8", errors="replace")
            try:
                msg = json.loads(raw).get("error") or raw
            except Exception:
                msg = raw or str(e)
            raise RuntimeError(f"HTTP {e.code}: {msg}") from e

    def mark_done(self, item_id: str, done: bool = True) -> dict[str, Any]:
        data = self._request_json("POST", f"/api/items/{urllib.parse.quote(item_id)}/done", {"done": done})
        return dict(data.get("item") or {})

    def send_to_ytdlp(self, item_id: str) -> dict[str, Any]:
        return self._request_json("POST", f"/api/items/{urllib.parse.quote(item_id)}/ytdlp", {})

    def list_devices(self) -> list[dict[str, Any]]:
        data = self._request_json("GET", "/api/devices")
        return list(data.get("devices") or [])

    def wake_device(self, identifier: str) -> dict[str, Any]:
        target = identifier.strip()
        dev_id = target
        try:
            for d in self.list_devices():
                if d.get("id", "").lower() == target.lower() or d.get("name", "").lower() == target.lower():
                    dev_id = d["id"]
                    break
        except Exception:
            pass
        return self._request_json("POST", f"/api/devices/{urllib.parse.quote(dev_id)}/wake", {})

    def download_file(self, item: dict[str, Any], dest_dir: Path) -> Path:
        item_id = str(item.get("id") or "")
        file_url = str(item.get("file_url") or f"/api/files/{item_id}")
        full_url = f"{self.server_url}{file_url}"
        req = urllib.request.Request(full_url, headers=self._headers(), method="GET")
        dest_path = unique_download_path(dest_dir, str(item.get("file_name") or f"relay-{item_id}"))
        tmp = dest_path.with_suffix(dest_path.suffix + ".part")
        with urllib.request.urlopen(req, timeout=max(30.0, self.timeout)) as resp:
            with tmp.open("wb") as out:
                while True:
                    chunk = resp.read(65536)
                    if not chunk:
                        break
                    out.write(chunk)
        tmp.replace(dest_path)
        return dest_path

    def post_screentime(self, payload: dict[str, Any]) -> dict[str, Any]:
        return self._request_json("POST", "/api/screentime", payload)

    def open_sse(self, timeout: float = 45.0) -> Any:
        url = f"{self.server_url}/api/events"
        req = urllib.request.Request(url, headers=self._headers({"Accept": "text/event-stream"}))
        return urllib.request.urlopen(req, timeout=timeout)


# ---------------------------------------------------------------------------
# Screen Time Sync Engine (Privacy-first: NO raw window titles uploaded)
# ---------------------------------------------------------------------------
APPLE_COCOA_EPOCH_OFFSET = 978307200.0
DEFAULT_CATEGORY_COLOR = "#6C7086"

# Matches Linux/VibeWatch/vibewatch_core.py FRIENDLY_APP_ALIASES
VIBEWATCH_FRIENDLY_ALIASES: dict[str, str] = {
    "aces": "War Thunder",
    "steam_app_236390": "War Thunder",
    "steam_app_1172620": "Sea of Thieves",
    "steam_app_517630": "Just Cause 4",
    "steam_app_621830": "WRC 7",
    "steam_app_2357570": "Overwatch",
    "steam_app_1273400": "ConSim",
    "steam_app_3240220": "GTA V",
}

DEFAULT_VIBEWATCH_CATEGORIES: list[tuple[str, str, re.Pattern[str]]] = [
    ("Coding", "#88C0D0", re.compile(r"code|antigravity|agy|cursor|nvim|lazygit|pycharm|android-studio|qtcreator", re.IGNORECASE)),
    ("Browsing", "#826cb6", re.compile(r"zen|firefox|brave|chromium|chrome|safari", re.IGNORECASE)),
    ("Gaming", "#D08770", re.compile(r"steam_app_|war thunder|aces|beamng|ksp|minecraft|heroic|prism", re.IGNORECASE)),
    ("Terminal", "#98C379", re.compile(r"konsole|ghostty|kitty|alacritty|zsh|bash|terminal|iterm", re.IGNORECASE)),
    ("Media", "#EBCB8B", re.compile(r"vlc|elisa|mpv|spotify|youtube|music_player", re.IGNORECASE)),
    ("Uncategorized", DEFAULT_CATEGORY_COLOR, re.compile(r".*", re.IGNORECASE)),
]

_macos_fda_warned = False


def load_category_rules(categories_path: Path | None) -> list[tuple[str, str, re.Pattern[str]]]:
    """Load VibeWatch categories.json regex rules (first match wins)."""
    if not categories_path:
        return list(DEFAULT_VIBEWATCH_CATEGORIES)
    p = categories_path.expanduser()
    if not p.is_file():
        return list(DEFAULT_VIBEWATCH_CATEGORIES)
    try:
        raw = json.loads(p.read_text(encoding="utf-8"))
        entries = raw.get("categories") if isinstance(raw, dict) else None
        if not isinstance(entries, list):
            return list(DEFAULT_VIBEWATCH_CATEGORIES)
        rules: list[tuple[str, str, re.Pattern[str]]] = []
        for entry in entries:
            if not isinstance(entry, dict):
                continue
            name = str(entry.get("name") or "").strip()
            color = str(entry.get("color") or DEFAULT_CATEGORY_COLOR).strip()
            if not re.fullmatch(r"#[0-9a-fA-F]{6}", color):
                color = DEFAULT_CATEGORY_COLOR
            pattern = str(entry.get("pattern") or "").strip()
            if not name or not pattern:
                continue
            try:
                compiled = re.compile(pattern, re.IGNORECASE)
            except re.error:
                compiled = re.compile(re.escape(pattern), re.IGNORECASE)
            rules.append((name, color, compiled))
        return rules or list(DEFAULT_VIBEWATCH_CATEGORIES)
    except (OSError, ValueError):
        return list(DEFAULT_VIBEWATCH_CATEGORIES)


def categorize_app(
    app_id: str,
    app_name: str,
    rules: list[tuple[str, str, re.Pattern[str]]],
) -> tuple[str, str]:
    hay = f"{app_id} {app_name}"
    for name, color, pat in rules:
        if pat.search(hay):
            return name, color
    return "Uncategorized", DEFAULT_CATEGORY_COLOR


def normalize_vibewatch_app(app_binary: str, wm_class: str = "") -> tuple[str, str]:
    """Normalize VibeWatch binary/wm_class into (app_id, friendly_app_name) without reading window_title."""
    raw = (app_binary or "").strip() or (wm_class or "").strip() or "desktop"
    app_id = raw

    if not raw.lower().endswith(".exe") and not raw.startswith("steam_app_"):
        parts = raw.split(".")
        if len(parts) >= 3 or (
            len(parts) == 2 and parts[0].lower() in {"org", "com", "net", "io", "dev", "app", "de", "uk", "fr", "me"}
        ):
            tail = parts[-1]
            if len(tail) >= 2:
                raw = tail

    lower = raw.lower()
    if lower in VIBEWATCH_FRIENDLY_ALIASES:
        return app_id, VIBEWATCH_FRIENDLY_ALIASES[lower]
    if lower.endswith(".exe"):
        stem = raw[:-4]
        return app_id, VIBEWATCH_FRIENDLY_ALIASES.get(stem.lower(), stem)
    if lower in {"aces", "dagor"} or "war thunder" in lower:
        return app_id, "War Thunder"
    return app_id, raw


def _local_midnight_ts(d: date) -> float:
    return datetime(d.year, d.month, d.day, 0, 0, 0).timestamp()


def split_event_by_local_day_hour(
    start_ts: float,
    end_ts: float,
    window_start_ts: float,
    window_end_ts: float,
) -> list[tuple[str, int, float]]:
    """Clip [start_ts, end_ts] to [window_start_ts, window_end_ts] and split into (date_iso, hour, seconds)."""
    s = max(float(start_ts), float(window_start_ts))
    e = min(float(end_ts), float(window_end_ts))
    if e <= s:
        return []

    out: list[tuple[str, int, float]] = []
    cur = s
    while cur < e:
        dt = datetime.fromtimestamp(cur)
        next_hour = datetime(dt.year, dt.month, dt.day, dt.hour, 0, 0) + timedelta(hours=1)
        nxt = min(e, next_hour.timestamp())
        if nxt <= cur:
            # Guard against rare DST backward transitions
            nxt = min(e, cur + 3600.0)
        out.append((dt.date().isoformat(), dt.hour, nxt - cur))
        cur = nxt
    return out


def _finalize_day_buckets(
    all_dates: list[str],
    day_totals: dict[str, float],
    day_afk: dict[str, float],
    day_hourly: dict[str, list[float]],
    day_apps: dict[str, dict[str, dict[str, Any]]],
) -> list[dict[str, Any]]:
    days_out: list[dict[str, Any]] = []
    for d_iso in all_dates:
        hourly_int = [int(round(x)) for x in day_hourly[d_iso]]
        apps_list: list[dict[str, Any]] = []
        for entry in day_apps[d_iso].values():
            secs = int(round(entry["seconds"]))
            if secs <= 0:
                continue
            apps_list.append({
                "app_id": entry["app_id"],
                "app_name": entry["app_name"],
                "category": entry["category"],
                "color": entry["color"],
                "seconds": secs,
            })
        apps_list.sort(key=lambda x: (-x["seconds"], x["app_name"].lower()))
        days_out.append({
            "date": d_iso,
            "total_seconds": int(round(day_totals[d_iso])),
            "afk_seconds": int(round(day_afk[d_iso])),
            "hourly": hourly_int,
            "apps": apps_list[:300],
        })
    return days_out


def collect_vibewatch_days(
    db_path: Path,
    categories_path: Path | None = None,
    *,
    lookback_days: int = 7,
    end_date: date | None = None,
) -> list[dict[str, Any]]:
    """Read VibeWatch SQLite WAL DB strictly read-only and aggregate per-app/hour totals without window_title."""
    resolved = db_path.expanduser()
    if not resolved.is_file():
        raise FileNotFoundError(f"VibeWatch DB not found: {resolved}")

    span = max(1, min(31, int(lookback_days)))
    end_d = end_date or date.today()
    start_d = end_d - timedelta(days=span - 1)
    all_dates = [(start_d + timedelta(days=i)).isoformat() for i in range(span)]
    win_start = _local_midnight_ts(start_d)
    win_end = _local_midnight_ts(end_d + timedelta(days=1))

    rules = load_category_rules(categories_path)
    day_totals = {d: 0.0 for d in all_dates}
    day_afk = {d: 0.0 for d in all_dates}
    day_hourly = {d: [0.0] * 24 for d in all_dates}
    day_apps: dict[str, dict[str, dict[str, Any]]] = {d: {} for d in all_dates}

    # Strictly read-only URI connection — never locks or mutates VibeWatch WAL
    uri = f"file:{urllib.parse.quote(str(resolved))}?mode=ro"
    conn = sqlite3.connect(uri, uri=True, timeout=5.0)
    try:
        # Privacy: explicitly NEVER select window_title
        rows = conn.execute(
            """
            SELECT start_ts, end_ts, app_binary, wm_class, is_afk
            FROM events
            WHERE end_ts >= ? AND start_ts <= ?
            """,
            (win_start, win_end),
        ).fetchall()
    finally:
        conn.close()

    for start_ts, end_ts, app_binary, wm_class, is_afk in rows:
        if start_ts is None or end_ts is None or end_ts <= start_ts:
            continue
        slices = split_event_by_local_day_hour(start_ts, end_ts, win_start, win_end)
        if not slices:
            continue
        if int(is_afk or 0) == 1:
            for d_iso, _hr, dur in slices:
                if d_iso in day_afk:
                    day_afk[d_iso] += dur
            continue

        app_id, app_name = normalize_vibewatch_app(str(app_binary or ""), str(wm_class or ""))
        category, color = categorize_app(app_id, app_name, rules)
        for d_iso, hr, dur in slices:
            if d_iso not in day_totals:
                continue
            day_totals[d_iso] += dur
            if 0 <= hr < 24:
                day_hourly[d_iso][hr] += dur
            bucket = day_apps[d_iso].get(app_id)
            if bucket is None:
                bucket = {
                    "app_id": app_id,
                    "app_name": app_name,
                    "category": category,
                    "color": color,
                    "seconds": 0.0,
                }
                day_apps[d_iso][app_id] = bucket
            bucket["seconds"] += dur

    return _finalize_day_buckets(all_dates, day_totals, day_afk, day_hourly, day_apps)


def collect_macos_knowledgec_days(
    *,
    lookback_days: int = 7,
    end_date: date | None = None,
    db_path: Path | None = None,
    categories_path: Path | None = None,
) -> list[dict[str, Any]]:
    """Read-only attempt on macOS knowledgeC.db (/app/usage), filtering to local device rows only."""
    global _macos_fda_warned
    target_db = (db_path or (Path.home() / "Library" / "Application Support" / "Knowledge" / "knowledgeC.db")).expanduser()
    if not target_db.is_file():
        if not _macos_fda_warned:
            print(
                f"[screentime] macOS knowledgeC.db not found at {target_db}. "
                "Consider using screentime_source='macos_poll'.",
                file=sys.stderr,
                flush=True,
            )
            _macos_fda_warned = True
        return []

    span = max(1, min(31, int(lookback_days)))
    end_d = end_date or date.today()
    start_d = end_d - timedelta(days=span - 1)
    all_dates = [(start_d + timedelta(days=i)).isoformat() for i in range(span)]
    win_start = _local_midnight_ts(start_d)
    win_end = _local_midnight_ts(end_d + timedelta(days=1))
    cocoa_start = win_start - APPLE_COCOA_EPOCH_OFFSET
    cocoa_end = win_end - APPLE_COCOA_EPOCH_OFFSET

    try:
        uri = f"file:{urllib.parse.quote(str(target_db))}?mode=ro"
        conn = sqlite3.connect(uri, uri=True, timeout=5.0)
    except (OSError, sqlite3.Error) as e:
        if not _macos_fda_warned:
            print(
                f"[screentime] Cannot read knowledgeC.db ({e}). Grant Full Disk Access to Python/Terminal "
                "or switch to screentime_source='macos_poll' (zero TCC permissions).",
                file=sys.stderr,
                flush=True,
            )
            _macos_fda_warned = True
        return []

    try:
        # Filter to local device when ZSOURCE.ZDEVICEID column exists so iCloud Screen Time isn't double-counted
        cols = {str(r[1]) for r in conn.execute("PRAGMA table_info(ZSOURCE)").fetchall()}
        local_filter = "AND (s.ZDEVICEID IS NULL OR s.ZDEVICEID = '')" if "ZDEVICEID" in cols else ""
        rows = conn.execute(
            f"""
            SELECT o.ZSTARTDATE, o.ZENDDATE, o.ZVALUESTRING
            FROM ZOBJECT o
            LEFT JOIN ZSOURCE s ON o.ZSOURCE = s.Z_PK
            WHERE o.ZSTREAMNAME = '/app/usage'
              AND o.ZENDDATE >= ? AND o.ZSTARTDATE <= ?
              {local_filter}
            """,
            (cocoa_start, cocoa_end),
        ).fetchall()
    except (OSError, sqlite3.Error) as e:
        if not _macos_fda_warned:
            print(
                f"[screentime] Failed querying knowledgeC.db ({e}). "
                "Grant Full Disk Access or switch to screentime_source='macos_poll'.",
                file=sys.stderr,
                flush=True,
            )
            _macos_fda_warned = True
        return []
    finally:
        conn.close()

    rules = load_category_rules(categories_path)
    day_totals = {d: 0.0 for d in all_dates}
    day_afk = {d: 0.0 for d in all_dates}
    day_hourly = {d: [0.0] * 24 for d in all_dates}
    day_apps: dict[str, dict[str, dict[str, Any]]] = {d: {} for d in all_dates}

    for zstart, zend, bundle_id in rows:
        if zstart is None or zend is None or zend <= zstart or not bundle_id:
            continue
        start_ts = float(zstart) + APPLE_COCOA_EPOCH_OFFSET
        end_ts = float(zend) + APPLE_COCOA_EPOCH_OFFSET
        slices = split_event_by_local_day_hour(start_ts, end_ts, win_start, win_end)
        if not slices:
            continue
        app_id, app_name = normalize_vibewatch_app(str(bundle_id), "")
        category, color = categorize_app(app_id, app_name, rules)
        for d_iso, hr, dur in slices:
            if d_iso not in day_totals:
                continue
            day_totals[d_iso] += dur
            if 0 <= hr < 24:
                day_hourly[d_iso][hr] += dur
            bucket = day_apps[d_iso].get(app_id)
            if bucket is None:
                bucket = {
                    "app_id": app_id,
                    "app_name": app_name,
                    "category": category,
                    "color": color,
                    "seconds": 0.0,
                }
                day_apps[d_iso][app_id] = bucket
            bucket["seconds"] += dur

    return _finalize_day_buckets(all_dates, day_totals, day_afk, day_hourly, day_apps)


def collect_macos_poll_days(
    poll_path: Path,
    *,
    lookback_days: int = 7,
    end_date: date | None = None,
) -> list[dict[str, Any]]:
    """Read optional zero-TCC macos_poll JSON rollup file."""
    p = poll_path.expanduser()
    if not p.is_file():
        return []
    try:
        raw = json.loads(p.read_text(encoding="utf-8"))
        days_map = raw.get("days") if isinstance(raw, dict) else None
        if not isinstance(days_map, dict):
            return []
    except (OSError, ValueError):
        return []

    span = max(1, min(31, int(lookback_days)))
    end_d = end_date or date.today()
    start_d = end_d - timedelta(days=span - 1)
    all_dates = [(start_d + timedelta(days=i)).isoformat() for i in range(span)]
    out: list[dict[str, Any]] = []
    for d_iso in all_dates:
        rec = days_map.get(d_iso)
        if not isinstance(rec, dict):
            continue
        hourly = rec.get("hourly")
        if not isinstance(hourly, list) or len(hourly) != 24:
            hourly = [0] * 24
        apps = rec.get("apps") if isinstance(rec.get("apps"), list) else []
        out.append({
            "date": d_iso,
            "total_seconds": int(round(float(rec.get("total_seconds") or 0))),
            "afk_seconds": int(round(float(rec.get("afk_seconds") or 0))),
            "hourly": [int(round(float(x or 0))) for x in hourly],
            "apps": apps[:300],
        })
    return out


class ScreenTimeHashTracker:
    """Tracks per-day SHA-256 hashes so unchanged snapshots are never re-uploaded."""

    def __init__(self, path: Path | None = None) -> None:
        self.path = (path or (default_state_path().parent / "screentime_hashes.json")).expanduser()
        self._hashes: dict[str, str] = {}
        self._load()

    def _load(self) -> None:
        if not self.path.is_file():
            return
        try:
            data = json.loads(self.path.read_text(encoding="utf-8"))
            if isinstance(data, dict):
                self._hashes = {str(k): str(v) for k, v in data.items()}
        except (OSError, ValueError):
            pass

    def _save(self) -> None:
        try:
            self.path.parent.mkdir(parents=True, exist_ok=True)
            # Keep last 60 days to stay tiny
            keys = sorted(self._hashes.keys())[-60:]
            trimmed = {k: self._hashes[k] for k in keys}
            tmp = self.path.with_suffix(".json.tmp")
            tmp.write_text(json.dumps(trimmed), encoding="utf-8")
            tmp.replace(self.path)
        except OSError:
            pass

    @staticmethod
    def compute_day_hash(day_obj: dict[str, Any]) -> str:
        blob = json.dumps(day_obj, sort_keys=True, separators=(",", ":")).encode("utf-8")
        return hashlib.sha256(blob).hexdigest()

    def filter_changed(self, days: list[dict[str, Any]]) -> tuple[list[dict[str, Any]], dict[str, str]]:
        changed: list[dict[str, Any]] = []
        pending_hashes: dict[str, str] = {}
        for d in days:
            d_iso = str(d.get("date") or "")
            if not d_iso:
                continue
            digest = self.compute_day_hash(d)
            if self._hashes.get(d_iso) != digest:
                changed.append(d)
                pending_hashes[d_iso] = digest
        return changed, pending_hashes

    def commit(self, pending_hashes: dict[str, str]) -> None:
        if pending_hashes:
            self._hashes.update(pending_hashes)
            self._save()


def collect_screentime_payload(
    cfg: AgentConfig,
    *,
    days_override: int | None = None,
    end_date: date | None = None,
) -> dict[str, Any]:
    lookback = max(1, min(31, int(days_override or cfg.screentime_lookback_days)))
    source = cfg.screentime_source
    if source == "auto":
        source = "macos_knowledgec" if platform.system() == "Darwin" else "vibewatch"

    if source == "vibewatch":
        days = collect_vibewatch_days(
            Path(cfg.vibewatch_db_path),
            Path(cfg.vibewatch_categories_path),
            lookback_days=lookback,
            end_date=end_date,
        )
    elif source == "macos_knowledgec":
        days = collect_macos_knowledgec_days(
            lookback_days=lookback,
            end_date=end_date,
            categories_path=Path(cfg.vibewatch_categories_path),
        )
    elif source == "macos_poll":
        days = collect_macos_poll_days(
            Path(cfg.macos_poll_state_path),
            lookback_days=lookback,
            end_date=end_date,
        )
    else:
        raise ValueError(f"Unsupported screentime_source: {source}")

    return {
        "device_name": cfg.device_name,
        "source": source,
        "days": days,
    }


def sync_screentime_once(
    cfg: AgentConfig,
    client: RelayClient,
    *,
    days_override: int | None = None,
    dry_run: bool = False,
    hashes_path: Path | None = None,
) -> dict[str, Any]:
    payload = collect_screentime_payload(cfg, days_override=days_override)
    days = payload.get("days") or []
    if dry_run:
        return {"dry_run": True, "payload": payload, "uploaded_dates": []}
    if not days:
        return {"dry_run": False, "skipped": True, "reason": "no_data", "uploaded_dates": []}

    tracker = ScreenTimeHashTracker(hashes_path)
    changed_days, pending_hashes = tracker.filter_changed(days)
    if not changed_days:
        return {"dry_run": False, "skipped": True, "reason": "unchanged", "uploaded_dates": []}

    upload_payload = {
        "device_name": payload["device_name"],
        "source": payload["source"],
        "days": changed_days,
    }
    resp = client.post_screentime(upload_payload)
    tracker.commit(pending_hashes)
    return {
        "dry_run": False,
        "skipped": False,
        "source": payload["source"],
        "uploaded_dates": list(resp.get("dates") or [d["date"] for d in changed_days]),
    }


def iter_sse_events(stream: Any) -> Any:
    """Yield (event_name, parsed_json_dict) tuples from an SSE HTTP response stream."""
    event_name = "message"
    data_lines: list[str] = []
    while True:
        raw_line = stream.readline()
        if not raw_line:
            break
        line = raw_line.decode("utf-8", errors="replace").rstrip("\r\n")
        if line == "":
            if data_lines:
                raw_data = "\n".join(data_lines)
                try:
                    payload = json.loads(raw_data)
                except ValueError:
                    payload = {"raw": raw_data}
                yield event_name, payload
            event_name = "message"
            data_lines = []
            continue
        if line.startswith(":"):
            continue
        if line.startswith("event:"):
            event_name = line[6:].strip() or "message"
        elif line.startswith("data:"):
            data_lines.append(line[5:].lstrip(" "))


# ---------------------------------------------------------------------------
# Daemon
# ---------------------------------------------------------------------------
class RelayAgent:
    def __init__(
        self,
        config: AgentConfig,
        state_path: Path | None = None,
        client: RelayClient | None = None,
        notifier: Callable[..., None] = send_os_notification,
        clipboard_getter: Callable[[], str | None] = get_clipboard_text,
        clipboard_setter: Callable[[str], bool] = set_clipboard_text,
    ) -> None:
        self.cfg = config.normalized()
        self.tracker = NotifiedTracker(state_path)
        self.client = client or RelayClient(self.cfg.server_url, self.cfg.token)
        self.notifier = notifier
        self.clipboard_getter = clipboard_getter
        self.clipboard_setter = clipboard_setter
        self.clipboard_watcher = ClipboardWatcher(
            clipboard_getter() if self.cfg.auto_push_clipboard else None
        )
        self._stop = threading.Event()
        self._did_startup_catchup = False

    def stop(self) -> None:
        self._stop.set()

    def _build_actions(self, item: dict[str, Any]) -> tuple[list[tuple[str, str]], Callable[[str], None]]:
        kind = str(item.get("kind") or "text")
        content = str(item.get("content") or "")
        item_id = str(item.get("id") or "")
        actions: list[tuple[str, str]] = []
        if content:
            actions.append(("copy", "Copy"))
        if kind == "url" and is_http_url(content):
            actions.append(("open", "Open"))
            if is_youtube_url(content):
                actions.append(("ytdlp", "YT-DLP"))
        elif kind == "file":
            actions.append(("open", "Save"))
        actions.append(("done", "Done"))

        def handle_action(chosen: str) -> None:
            try:
                if chosen == "copy" and content:
                    self.clipboard_watcher.mark_received(content)
                    self.clipboard_setter(content)
                elif chosen == "open":
                    if kind == "url" and is_http_url(content):
                        webbrowser.open(content)
                    elif kind == "file":
                        saved = self.client.download_file(item, Path(self.cfg.download_dir))
                        self.notifier("Saved file", str(saved))
                elif chosen == "ytdlp":
                    self.client.send_to_ytdlp(item_id)
                    self.notifier("ProDesk Relay", "Sent to YT-Downloader-Web")
                elif chosen == "done" and item_id:
                    self.client.mark_done(item_id, True)
            except Exception as e:
                print(f"[action] {chosen} failed: {e}", file=sys.stderr, flush=True)

        return actions, handle_action

    def handle_incoming_item(self, item: dict[str, Any], *, silent: bool = False) -> bool:
        """Process an incoming item. Returns True if newly handled & notified."""
        item_id = str(item.get("id") or "").strip()
        if not item_id or item.get("done"):
            return False
        if not item_targets_device(item, self.cfg.device_name, self.cfg.include_shared):
            return False
        if item_from_self(item, self.cfg.device_name):
            return False
        if not self.tracker.mark(item_id):
            return False

        kind = str(item.get("kind") or "text")
        content = str(item.get("content") or "")
        sender = str(item.get("sender_device") or "Unknown")

        # Auto-copy only when explicitly enabled AND targeted directly at this device
        if self.cfg.auto_copy_incoming and item_is_direct_target(item, self.cfg.device_name) and content:
            self.clipboard_watcher.mark_received(content)
            self.clipboard_setter(content)

        # Auto-download files only when explicitly enabled
        saved_note = ""
        if self.cfg.auto_download_files and kind == "file":
            try:
                saved_path = self.client.download_file(item, Path(self.cfg.download_dir))
                saved_note = f" (saved to {saved_path.name})"
            except Exception as e:
                print(f"[download] failed for {item_id}: {e}", file=sys.stderr, flush=True)

        if silent:
            return True

        title = f"Relay from {sender}"
        if kind == "file":
            fname = str(item.get("file_name") or "file")
            body = f"File: {fname}{saved_note}"
            if content:
                body = f"{body} — {content}"
        else:
            body = content

        actions, handler = self._build_actions(item)
        self.notifier(title, body, actions=actions, on_action=handler)
        return True

    def catchup_unread(self, *, is_startup: bool = False) -> int:
        items = self.client.list_unread(self.cfg.device_name, self.cfg.include_shared)
        relevant = [
            it for it in items
            if it.get("id")
            and not it.get("done")
            and item_targets_device(it, self.cfg.device_name, self.cfg.include_shared)
            and not item_from_self(it, self.cfg.device_name)
            and not self.tracker.has(str(it.get("id")))
        ]
        if not relevant:
            return 0

        if is_startup and not self.cfg.notify_on_startup_catchup:
            self.tracker.mark_many([str(it["id"]) for it in relevant])
            return 0

        if len(relevant) == 1:
            return 1 if self.handle_incoming_item(relevant[0], silent=False) else 0

        if is_startup or len(relevant) > 3:
            # Show one clean summary notification instead of spamming the user on wake
            for it in relevant:
                self.handle_incoming_item(it, silent=True)
            senders = sorted({str(it.get("sender_device") or "Unknown") for it in relevant})
            label = "queued while offline" if is_startup else "arrived while disconnected"
            self.notifier(
                f"ProDesk Relay — {len(relevant)} unread",
                f"{len(relevant)} items {label} (from {', '.join(senders[:3])}).",
            )
            return len(relevant)

        count = 0
        for it in reversed(relevant):
            if self.handle_incoming_item(it, silent=False):
                count += 1
        return count

    def _clipboard_loop(self) -> None:
        while not self._stop.wait(timeout=self.cfg.clipboard_poll_seconds):
            cur = self.clipboard_getter()
            changed = self.clipboard_watcher.check(cur)
            if not changed:
                continue
            try:
                self.client.send_text(SHARED_DEVICE_NAME, changed, self.cfg.device_name)
            except Exception as e:
                print(f"[clipboard] push failed: {e}", file=sys.stderr, flush=True)

    def _screentime_loop(self) -> None:
        interval = max(60.0, float(self.cfg.screentime_sync_interval_minutes) * 60.0)
        last_err_log = 0.0
        while not self._stop.is_set():
            try:
                res = sync_screentime_once(self.cfg, self.client)
                if not res.get("skipped") and res.get("uploaded_dates"):
                    print(
                        f"[screentime] synced {len(res['uploaded_dates'])} day(s) ({res.get('source')})",
                        flush=True,
                    )
            except Exception as e:
                now = time.monotonic()
                quiet = is_in_quiet_hours(datetime.now().hour, self.cfg.quiet_hours_start, self.cfg.quiet_hours_end)
                if not quiet and (now - last_err_log) > 300.0:
                    print(f"[screentime] sync deferred ({e})", file=sys.stderr, flush=True)
                    last_err_log = now
            self._stop.wait(timeout=interval)

    def run_forever(self) -> int:
        print(
            f"ProDesk Relay Agent v{VERSION} ({self.cfg.device_name}) -> {self.cfg.server_url}",
            flush=True,
        )
        if self.cfg.auto_push_clipboard:
            print("  Clipboard auto-push: ENABLED -> Any / Shared", flush=True)
            threading.Thread(target=self._clipboard_loop, name="relay-clipboard", daemon=True).start()
        if self.cfg.screentime_enabled:
            print(
                f"  Screen Time sync:    ENABLED ({self.cfg.screentime_source}, every {self.cfg.screentime_sync_interval_minutes}m)",
                flush=True,
            )
            threading.Thread(target=self._screentime_loop, name="relay-screentime", daemon=True).start()

        attempt = 0
        last_err_log = 0.0
        while not self._stop.is_set():
            try:
                with self.client.open_sse(timeout=45.0) as stream:
                    attempt = 0
                    is_startup = not self._did_startup_catchup
                    self._did_startup_catchup = True
                    try:
                        self.catchup_unread(is_startup=is_startup)
                    except Exception as e:
                        print(f"[catchup] {e}", file=sys.stderr, flush=True)

                    for ev_name, payload in iter_sse_events(stream):
                        if self._stop.is_set():
                            break
                        if ev_name == "item_created" and isinstance(payload, dict):
                            item = payload.get("item")
                            if isinstance(item, dict):
                                self.handle_incoming_item(item, silent=False)
            except Exception as e:
                if self._stop.is_set():
                    break
                delay = next_backoff_seconds(
                    attempt,
                    quiet_start=self.cfg.quiet_hours_start,
                    quiet_end=self.cfg.quiet_hours_end,
                    normal_max=self.cfg.normal_backoff_max_seconds,
                    quiet_max=self.cfg.quiet_backoff_max_seconds,
                )
                attempt += 1
                now = time.monotonic()
                quiet = is_in_quiet_hours(datetime.now().hour, self.cfg.quiet_hours_start, self.cfg.quiet_hours_end)
                # Keep logs quiet during prodesk's nightly 22:00-06:00 shutdown
                if not quiet and (now - last_err_log) > 60.0:
                    print(f"[sse] disconnected ({e}); retrying in {delay:.0f}s", file=sys.stderr, flush=True)
                    last_err_log = now
                self._stop.wait(timeout=delay)
        return 0


# ---------------------------------------------------------------------------
# CLI Entrypoint
# ---------------------------------------------------------------------------
def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="ProDesk Relay cross-platform desktop companion agent."
    )
    parser.add_argument(
        "--config",
        type=Path,
        default=None,
        help=f"Path to config.json (default: {default_config_path()}).",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    sub.add_parser("run", help="Run the background SSE listener daemon.")
    sub.add_parser("init-config", help="Create default config.json and print its path.")

    p_send = sub.add_parser("send", help="Send text or URL to a target device (reads stdin if omitted).")
    p_send.add_argument("target", help="Target device name or 'Any / Shared'.")
    p_send.add_argument("text", nargs="*", help="Text or URL to send.")
    p_send.add_argument("--pin", action="store_true", help="Pin item (exempt from expiry).")

    p_clip = sub.add_parser("send-clipboard", help="Send current OS clipboard to a target device.")
    p_clip.add_argument("target", help="Target device name or 'Any / Shared'.")
    p_clip.add_argument("--pin", action="store_true", help="Pin item.")

    p_file = sub.add_parser("send-file", help="Upload a file to a target device.")
    p_file.add_argument("target", help="Target device name or 'Any / Shared'.")
    p_file.add_argument("path", type=Path, help="File path to upload.")
    p_file.add_argument("--note", default="", help="Optional caption/note.")
    p_file.add_argument("--pin", action="store_true", help="Pin item.")

    sub.add_parser("inbox", help="Print unread items for this device.")

    p_done = sub.add_parser("done", help="Mark an item done.")
    p_done.add_argument("item_id", help="Item ID to mark done.")

    p_wake = sub.add_parser("wake", help="Trigger Wake-on-LAN for a device.")
    p_wake.add_argument("device", help="Device name or ID (e.g. hphouse).")

    p_st = sub.add_parser("sync-screentime", help="Aggregate and upload Screen Time snapshots.")
    p_st.add_argument("--days", type=int, default=None, help="Lookback days (default: config screentime_lookback_days).")
    p_st.add_argument("--dry-run", action="store_true", help="Print JSON payload without uploading.")

    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    cfg_path = args.config or default_config_path()

    if args.command == "init-config":
        cfg = load_config(cfg_path, create_if_missing=True)
        print(f"Config ready at {cfg_path}")
        print(json.dumps(asdict(cfg), indent=2))
        return 0

    cfg = load_config(cfg_path, create_if_missing=True)
    client = RelayClient(cfg.server_url, cfg.token)

    if args.command == "run":
        agent = RelayAgent(cfg, client=client)

        def _handle_sig(_signum: int, _frame: Any) -> None:
            agent.stop()

        signal.signal(signal.SIGINT, _handle_sig)
        if hasattr(signal, "SIGTERM"):
            signal.signal(signal.SIGTERM, _handle_sig)
        return agent.run_forever()

    if args.command == "send":
        content = " ".join(args.text).strip() if args.text else sys.stdin.read().strip()
        if not content:
            print("Error: no text provided (pass argument or pipe stdin).", file=sys.stderr)
            return 2
        item = client.send_text(args.target, content, cfg.device_name, pinned=args.pin)
        print(f"Sent {item.get('kind', 'text')} [{item.get('id')}] -> {item.get('target_device')}")
        return 0

    if args.command == "send-clipboard":
        clip = get_clipboard_text()
        if not clip or not clip.strip():
            print("Error: clipboard is empty or unreadable.", file=sys.stderr)
            return 2
        item = client.send_text(args.target, clip.strip(), cfg.device_name, pinned=args.pin)
        msg = f"Sent clipboard [{item.get('id')}] -> {item.get('target_device')}"
        print(msg)
        send_os_notification("ProDesk Relay", msg)
        return 0

    if args.command == "send-file":
        item = client.send_file(args.target, args.path.expanduser(), cfg.device_name, note=args.note, pinned=args.pin)
        print(f"Uploaded {item.get('file_name')} [{item.get('id')}] -> {item.get('target_device')}")
        return 0

    if args.command == "inbox":
        items = client.list_unread(cfg.device_name, cfg.include_shared)
        if not items:
            print(f"No unread items for {cfg.device_name}.")
            return 0
        for it in items:
            kind = str(it.get("kind") or "text").upper()
            sender = it.get("sender_device") or "Unknown"
            target = it.get("target_device") or SHARED_DEVICE_NAME
            ts = it.get("created_at") or ""
            summary = it.get("file_name") if kind == "FILE" else str(it.get("content") or "").replace("\n", " ")
            print(f"[{it.get('id')}] {kind} {sender} -> {target} ({ts})\n  {summary}")
        return 0

    if args.command == "done":
        item = client.mark_done(args.item_id, True)
        print(f"Marked done: {item.get('id')}")
        return 0

    if args.command == "wake":
        res = client.wake_device(args.device)
        print(f"Wake packet sent to {res.get('device_name', args.device)} ({res.get('mac', '')})")
        return 0

    if args.command == "sync-screentime":
        res = sync_screentime_once(cfg, client, days_override=args.days, dry_run=args.dry_run)
        if args.dry_run:
            print(json.dumps(res["payload"], indent=2))
            return 0
        if res.get("skipped"):
            print(f"Screen Time sync skipped ({res.get('reason')}).")
            return 0
        print(f"Synced {len(res['uploaded_dates'])} day(s) via {res['source']}: {', '.join(res['uploaded_dates'])}")
        return 0

    return 1


if __name__ == "__main__":
    raise SystemExit(main())
