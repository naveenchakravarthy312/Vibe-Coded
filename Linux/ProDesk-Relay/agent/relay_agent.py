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

VERSION = "1.2.0"
DEFAULT_SERVER_URL = "http://192.168.2.66:8083"
SHARED_DEVICE_NAME = "Any / Shared"
MAX_NOTIFIED_IDS = 500
DEFAULT_VSCODE_IGNORED_SETTINGS: list[str] = [
    "terminal.integrated.defaultProfile.linux",
    "terminal.integrated.defaultProfile.osx",
    "python.defaultInterpreterPath",
]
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


def default_sync_state_path() -> Path:
    system = platform.system()
    if system == "Windows":
        base = Path(os.environ.get("APPDATA") or (Path.home() / "AppData" / "Roaming"))
        return base / "ProDeskRelay" / "sync_state.json"
    if system == "Darwin":
        return Path.home() / "Library" / "Application Support" / "ProDeskRelay" / "sync_state.json"
    xdg = os.environ.get("XDG_DATA_HOME")
    if xdg:
        return Path(xdg) / "prodesk-relay-agent" / "sync_state.json"
    return Path.home() / ".local" / "share" / "prodesk-relay-agent" / "sync_state.json"


def default_wallpaper_dir() -> str:
    system = platform.system()
    if system == "Darwin":
        return str(Path.home() / "Library" / "Application Support" / "ProDeskRelay" / "wallpaper")
    if system == "Windows":
        base = Path(os.environ.get("LOCALAPPDATA") or (Path.home() / "AppData" / "Local"))
        return str(base / "ProDeskRelay" / "wallpaper")
    return str(Path.home() / ".local" / "share" / "prodesk-relay-agent" / "wallpaper")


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
    desktop_sync_enabled: bool = False
    sync_wallpaper: bool = True
    sync_vscode_settings: bool = True
    sync_vscode_keybindings: bool = True
    sync_vscode_snippets: bool = True
    sync_vscode_extensions: bool = True
    sync_vscode_vsix: bool = True
    vscode_uninstall_removed: bool = False
    vscode_ignored_settings: list[str] = field(default_factory=lambda: list(DEFAULT_VSCODE_IGNORED_SETTINGS))
    vscode_bin: str = "auto"
    wallpaper_dir: str = field(default_factory=default_wallpaper_dir)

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
        self.desktop_sync_enabled = bool(self.desktop_sync_enabled)
        self.sync_wallpaper = bool(self.sync_wallpaper)
        self.sync_vscode_settings = bool(self.sync_vscode_settings)
        self.sync_vscode_keybindings = bool(self.sync_vscode_keybindings)
        self.sync_vscode_snippets = bool(self.sync_vscode_snippets)
        self.sync_vscode_extensions = bool(self.sync_vscode_extensions)
        self.sync_vscode_vsix = bool(self.sync_vscode_vsix)
        self.vscode_uninstall_removed = bool(self.vscode_uninstall_removed)
        if isinstance(self.vscode_ignored_settings, list):
            self.vscode_ignored_settings = [str(k).strip() for k in self.vscode_ignored_settings if str(k).strip()]
        else:
            self.vscode_ignored_settings = list(DEFAULT_VSCODE_IGNORED_SETTINGS)
        self.vscode_bin = (self.vscode_bin or "auto").strip()
        self.wallpaper_dir = str(Path(self.wallpaper_dir or default_wallpaper_dir()).expanduser())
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

    def get_sync_manifest(self) -> dict[str, Any]:
        return self._request_json("GET", "/api/sync/manifest")

    def download_sync_file(self, rel_path: str) -> bytes:
        encoded = "/".join(urllib.parse.quote(p) for p in rel_path.lstrip("/").split("/"))
        url = f"{self.server_url}/api/sync/file/{encoded}"
        req = urllib.request.Request(url, headers=self._headers(), method="GET")
        try:
            with urllib.request.urlopen(req, timeout=max(30.0, self.timeout)) as resp:
                return resp.read()
        except urllib.error.HTTPError as e:
            raw = e.read().decode("utf-8", errors="replace")
            try:
                msg = json.loads(raw).get("error") or raw
            except Exception:
                msg = raw or str(e)
            raise RuntimeError(f"HTTP {e.code}: {msg}") from e

    def upload_sync_file(self, rel_path: str, data: bytes, content_type: str | None = None) -> dict[str, Any]:
        fname = Path(rel_path).name
        ctype = content_type or mimetypes.guess_type(fname)[0] or "application/octet-stream"
        body, hdr_ctype = build_multipart_body({"path": rel_path}, "file", fname, data, ctype)
        url = f"{self.server_url}/api/sync/upload"
        req = urllib.request.Request(
            url,
            data=body,
            headers=self._headers({"Content-Type": hdr_ctype, "Content-Length": str(len(body))}),
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=max(60.0, self.timeout)) as resp:
                raw = resp.read().decode("utf-8", errors="replace")
                return json.loads(raw) if raw else {}
        except urllib.error.HTTPError as e:
            raw = e.read().decode("utf-8", errors="replace")
            try:
                msg = json.loads(raw).get("error") or raw
            except Exception:
                msg = raw or str(e)
            raise RuntimeError(f"HTTP {e.code}: {msg}") from e

    def open_sse(self, timeout: float = 45.0) -> Any:
        url = f"{self.server_url}/api/events"
        req = urllib.request.Request(url, headers=self._headers({"Accept": "text/event-stream"}))
        return urllib.request.urlopen(req, timeout=timeout)


# ---------------------------------------------------------------------------
# Screen Time Sync Engine (Privacy-first: NO raw window titles uploaded)
# ---------------------------------------------------------------------------
APPLE_COCOA_EPOCH_OFFSET = 978307200.0
DEFAULT_CATEGORY_COLOR = "#6C7086"

# Comprehensive friendly display names (also augmented dynamically from Steam appmanifests & .desktop files)
VIBEWATCH_FRIENDLY_ALIASES: dict[str, str] = {
    # Steam games & Proton launchers
    "aces": "War Thunder",
    "dagor": "War Thunder",
    "steam_app_236390": "War Thunder",
    "steam_app_225540": "Just Cause 3",
    "steam_app_517630": "Just Cause 4",
    "steam_app_621830": "WRC 7",
    "steam_app_1172620": "Sea of Thieves",
    "steam_app_1222680": "Need for Speed Heat",
    "steam_app_1273400": "ConSim",
    "steam_app_2060160": "The Farmer Was Replaced",
    "steam_app_227300": "Euro Truck Simulator 2",
    "steam_app_2357570": "Overwatch",
    "steam_app_284160": "BeamNG.drive",
    "steam_app_3240220": "GTA V",
    "steam_app_3606890": "Upload Labs",
    "steam_app_0": "Steam Game",
    "steam": "Steam",
    "steamwebhelper": "Steam",
    "heroic": "Heroic Games Launcher",
    "===>>> beamngma": "BeamNG.drive",
    "beamng.drive": "BeamNG.drive",
    "upload labs": "Upload Labs",
    "upload labs.x86": "Upload Labs",
    "prismrun": "Prism Launcher",
    "prismlauncher": "Prism Launcher",
    "eaappofflineins": "EA App Installer",
    "eaappinstaller.": "EA App Installer",
    "eaappinstaller": "EA App Installer",
    # Browsers & Communication
    "zen": "Zen Browser",
    "zen-bin": "Zen Browser",
    "firefox": "Firefox",
    "chrome": "Google Chrome",
    "google-chrome": "Google Chrome",
    "chromium": "Chromium",
    "brave": "Brave",
    "brave-browser": "Brave",
    "whatsie": "Whatsie",
    "thunderbird": "Thunderbird",
    "discord": "Discord",
    # Coding & Terminals
    "antigravity": "Antigravity",
    "agy": "Antigravity",
    "code": "VS Code",
    "cursor": "Cursor",
    "konsole": "Konsole",
    "ghostty": "Ghostty",
    "kitty": "Kitty",
    "alacritty": "Alacritty",
    "github-desktop": "GitHub Desktop",
    "tigerjython-core-tigerjython": "TigerJython",
    # Productivity & Utilities
    "obsidian": "Obsidian",
    "wordcraft": "WordCraft",
    "virtualbox": "VirtualBox",
    "virtualboxvm": "VirtualBox",
    "virtualbox machine": "VirtualBox",
    "virtualbox manager": "VirtualBox",
    "scrcpy": "scrcpy",
    "remmina": "Remmina",
    "dolphin": "Dolphin",
    "okular": "Okular",
    "gwenview": "Gwenview",
    "spectacle": "Spectacle",
    "koko": "Koko",
    "kfind": "KFind",
    "kdeconnect-app": "KDE Connect",
    "systemsettings": "System Settings",
    "plasma-systemmo": "System Monitor",
    "plasma-systemmonitor": "System Monitor",
    "plasmashell": "KDE Plasma",
    "krunner": "KRunner",
    "albert": "Albert",
    "ksystemlog": "KSystemLog",
    "xdg-desktop-por": "Desktop Portal",
    "polkit-kde-auth": "PolicyKit Prompt",
    "gcr-prompter": "Password Prompt",
    "ksecretd": "KDE Wallet",
    "kiod6": "KDE IO Daemon",
    "composer@2.1-se": "Waydroid",
    "waydroid": "Waydroid",
    "emulator": "Android Emulator",
    "minimal-music-player": "Minimal Music Player",
    "vibemail": "VibeMail",
    "vibewatch": "VibeWatch",
    "viberoutines": "VibeRoutines",
    "vibe-store": "VibeStore",
    "vibe-rally-sync": "Rally Sync",
    "omnicalc": "OmniCalc",
    "megapad": "MegaPad",
    "ephemeral_pad": "Scratchpad",
    "prodesk-relay": "ProDesk Relay",
    "python": "Python",
    "python3": "Python",
    "ksplashqml": "KDE Splash",
    "vc_redist.x64.e": "Visual C++ Redistributable",
    "vc_redist.x86.e": "Visual C++ Redistributable",
    "deckcraft": "DeckCraft",
    "emoji-selector": "Emoji Selector",
}

FALLBACK_CATEGORY_MAP: list[tuple[str, str, re.Pattern[str]]] = [
    ("Gaming", "#D08770", re.compile(r"wrc 7|just cause|need for speed|farmer was replaced|upload labs|euro truck|overwatch|sea of thieves|beamng|war thunder|gta v|minecraft|prism launcher|consim|steam|ea app|heroic|gaming|chess\.com", re.IGNORECASE)),
    ("Coding", "#88C0D0", re.compile(r"antigravity|vs code|github desktop|tigerjython|cursor|pycharm|android studio|qtcreator|nvim|\bpython\b", re.IGNORECASE)),
    ("Browsing", "#826cb6", re.compile(r"zen browser|firefox|google chrome|chromium|brave|safari", re.IGNORECASE)),
    ("Terminal", "#98C379", re.compile(r"konsole|ghostty|kitty|alacritty|terminal|iterm|deskterm", re.IGNORECASE)),
    ("Social", "#B48EAD", re.compile(r"whatsie|whatsapp|tiktok|snapchat|instagram|discord|thunderbird|gmail|signal|telegram", re.IGNORECASE)),
    ("Media", "#EBCB8B", re.compile(r"vlc|mpv|elisa|spotify|youtube|minimal music player|yt-downloader|gallery|photos|camera|gwenview|koko|spectacle|tachiyomi", re.IGNORECASE)),
    ("Productivity", "#81A1C1", re.compile(r"obsidian|wordcraft|deckcraft|virtualbox|okular|deepl|noteshelf|calendar|reminder|duolingo|calculator|omnicalc|fx-991|vibehabits|scratchpad|megapad|vibenote|libreoffice", re.IGNORECASE)),
    ("System", "#6C7086", re.compile(r"dolphin|system settings|system monitor|kde plasma|kde splash|krunner|kfind|emoji selector|visual c\+\+|albert|ksystemlog|desktop portal|policykit|password prompt|kde wallet|kde io|kde connect|scrcpy|remmina|waydroid|emulator|vibestore|viberoutines|vibewatch|rally sync|prodesk relay|files|settings|security", re.IGNORECASE)),
]

DEFAULT_VIBEWATCH_CATEGORIES: list[tuple[str, str, re.Pattern[str]]] = [
    ("Coding", "#88C0D0", re.compile(r"code|antigravity|agy|cursor|nvim|lazygit|pycharm|android-studio|qtcreator", re.IGNORECASE)),
    ("Browsing", "#826cb6", re.compile(r"zen|firefox|brave|chromium|chrome|safari", re.IGNORECASE)),
    ("Gaming", "#D08770", re.compile(r"steam_app_|war thunder|aces|beamng|ksp|minecraft|heroic|prism", re.IGNORECASE)),
    ("Terminal", "#98C379", re.compile(r"konsole|ghostty|kitty|alacritty|zsh|bash|terminal|iterm", re.IGNORECASE)),
    ("Media", "#EBCB8B", re.compile(r"vlc|elisa|mpv|spotify|youtube|music_player", re.IGNORECASE)),
    ("Uncategorized", DEFAULT_CATEGORY_COLOR, re.compile(r".*", re.IGNORECASE)),
]

_macos_fda_warned = False
_discovered_steam_cache: dict[str, str] | None = None
_discovered_desktop_cache: dict[str, str] | None = None


def discover_steam_app_names() -> dict[str, str]:
    """Scan installed Steam library folders for appmanifest_*.acf to map steam_app_<id> -> game title."""
    global _discovered_steam_cache
    if _discovered_steam_cache is not None:
        return _discovered_steam_cache
    mapping: dict[str, str] = {}
    roots: list[Path] = [
        Path.home() / ".local" / "share" / "Steam" / "steamapps",
        Path.home() / ".steam" / "steam" / "steamapps",
        Path("/mnt/512GB/SteamLibrary/steamapps"),
    ]
    for vdf in (
        Path.home() / ".local" / "share" / "Steam" / "steamapps" / "libraryfolders.vdf",
        Path.home() / ".steam" / "steam" / "steamapps" / "libraryfolders.vdf",
    ):
        if vdf.is_file():
            try:
                for m in re.findall(r'"path"\s+"([^"]+)"', vdf.read_text(encoding="utf-8", errors="ignore")):
                    roots.append(Path(m) / "steamapps")
            except OSError:
                pass
    seen_dirs: set[Path] = set()
    for root in roots:
        if not root.is_dir() or root in seen_dirs:
            continue
        seen_dirs.add(root)
        for mf in root.glob("appmanifest_*.acf"):
            try:
                txt = mf.read_text(encoding="utf-8", errors="ignore")
                aid = re.search(r'"appid"\s+"(\d+)"', txt)
                nm = re.search(r'"name"\s+"([^"]+)"', txt)
                if aid and nm:
                    clean_name = nm.group(1).strip().rstrip("™®").replace("™", "").replace("®", "").strip()
                    if clean_name:
                        mapping[f"steam_app_{aid.group(1)}"] = clean_name
            except OSError:
                continue
    _discovered_steam_cache = mapping
    return mapping


def discover_desktop_app_names() -> dict[str, str]:
    """Scan Linux .desktop entries to resolve binary / StartupWMClass -> display Name."""
    global _discovered_desktop_cache
    if _discovered_desktop_cache is not None:
        return _discovered_desktop_cache
    mapping: dict[str, str] = {}
    if platform.system() != "Linux":
        _discovered_desktop_cache = mapping
        return mapping
    dirs = [
        Path.home() / ".local" / "share" / "applications",
        Path("/usr/share/applications"),
        Path("/var/lib/flatpak/exports/share/applications"),
        Path.home() / ".local" / "share" / "flatpak" / "exports" / "share" / "applications",
    ]
    for d in dirs:
        if not d.is_dir():
            continue
        for df in d.glob("*.desktop"):
            try:
                txt = df.read_text(encoding="utf-8", errors="ignore")
            except OSError:
                continue
            in_entry = False
            name = ""
            wm = ""
            exec_bin = ""
            for line in txt.splitlines():
                s = line.strip()
                if s.startswith("["):
                    in_entry = (s == "[Desktop Entry]")
                    continue
                if not in_entry:
                    continue
                if s.startswith("Name=") and not name:
                    name = s[5:].strip()
                elif s.startswith("StartupWMClass=") and not wm:
                    wm = s[15:].strip()
                elif s.startswith("Exec=") and not exec_bin:
                    raw_exec = s[5:].strip().split()
                    if raw_exec:
                        tok = raw_exec[0].strip('"').strip("'")
                        if tok == "env" and len(raw_exec) > 1:
                            for part in raw_exec[1:]:
                                if "=" not in part and not part.startswith("-"):
                                    tok = part
                                    break
                        exec_bin = Path(tok).name
            if not name:
                continue
            if wm:
                mapping.setdefault(wm.lower(), name)
                if "." in wm:
                    mapping.setdefault(wm.split(".")[-1].lower(), name)
            if exec_bin and exec_bin.lower() not in {"python", "python3", "sh", "bash", "env", "flatpak"}:
                mapping.setdefault(exec_bin.lower(), name)
            stem = df.stem.lower()
            mapping.setdefault(stem, name)
            if "." in stem:
                mapping.setdefault(stem.split(".")[-1], name)
    _discovered_desktop_cache = mapping
    return mapping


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
        if name.lower() == "uncategorized":
            continue
        if pat.search(hay):
            return name, color
    for name, color, pat in FALLBACK_CATEGORY_MAP:
        if pat.search(hay):
            return name, color
    return "Uncategorized", DEFAULT_CATEGORY_COLOR


def normalize_vibewatch_app(app_binary: str, wm_class: str = "") -> tuple[str, str]:
    """Normalize VibeWatch binary/wm_class into canonical (app_id, friendly_app_name) without reading window_title."""
    raw_bin = (app_binary or "").strip()
    raw_wm = (wm_class or "").strip()
    steam_map = discover_steam_app_names()
    desktop_map = discover_desktop_app_names()

    # Check if binary OR wm_class references a Steam game ID first
    for candidate in (raw_bin, raw_wm):
        m = re.search(r"(steam_app_\d+)", candidate, re.IGNORECASE)
        if m:
            sid = m.group(1).lower()
            name = VIBEWATCH_FRIENDLY_ALIASES.get(sid) or steam_map.get(sid)
            if name:
                return re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-") or sid, name

    # Unwrap generic interpreters/launchers using wm_class (e.g., python3 + minimal-music-player, java + PrismLauncher)
    if raw_bin.lower() in {"python", "python3", "java", "composer@2.1-se", "wayland-app", ""} and raw_wm:
        wm_low = raw_wm.lower()
        if "minecraft" in wm_low:
            return "minecraft", "Minecraft"
        if wm_low.startswith("waydroid."):
            return "waydroid", "Waydroid"
        if "prism" in wm_low:
            return "prism-launcher", "Prism Launcher"
        if wm_low in VIBEWATCH_FRIENDLY_ALIASES:
            nm = VIBEWATCH_FRIENDLY_ALIASES[wm_low]
            return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-"), nm
        if wm_low in desktop_map:
            nm = desktop_map[wm_low]
            return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-"), nm
        tail = raw_wm.split(".")[-1].strip() if "." in raw_wm else raw_wm
        if tail.lower() in VIBEWATCH_FRIENDLY_ALIASES:
            nm = VIBEWATCH_FRIENDLY_ALIASES[tail.lower()]
            return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-"), nm

    raw = raw_bin or raw_wm or "desktop"
    if raw.lower().startswith("minecraft"):
        return "minecraft", "Minecraft"
    if "war thunder" in raw.lower() or "war thunder" in raw_wm.lower():
        return "war-thunder", "War Thunder"
    if "beamng" in raw.lower() or "beamng" in raw_wm.lower():
        return "beamng-drive", "BeamNG.drive"

    if not raw.lower().endswith(".exe") and not raw.lower().startswith("steam_app_"):
        parts = raw.split(".")
        if len(parts) >= 3 or (
            len(parts) == 2 and parts[0].lower() in {"org", "com", "net", "io", "dev", "app", "de", "uk", "fr", "me"}
        ):
            tail = parts[-1]
            if len(tail) >= 2:
                raw = tail

    lower = raw.lower()
    if lower in VIBEWATCH_FRIENDLY_ALIASES:
        nm = VIBEWATCH_FRIENDLY_ALIASES[lower]
        return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-") or lower, nm
    if lower.endswith(".exe"):
        stem = raw[:-4]
        nm = VIBEWATCH_FRIENDLY_ALIASES.get(stem.lower(), stem)
        return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-") or lower, nm
    if lower in steam_map:
        nm = steam_map[lower]
        return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-") or lower, nm
    if lower in desktop_map:
        nm = desktop_map[lower]
        return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-") or lower, nm
    if raw_wm and raw_wm.lower() in desktop_map:
        nm = desktop_map[raw_wm.lower()]
        return re.sub(r"[^a-z0-9]+", "-", nm.lower()).strip("-") or lower, nm
    return lower, raw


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
# Desktop Sync Engine (Server-authoritative Wallpaper & VS Code Sync)
# ---------------------------------------------------------------------------
class SyncStateTracker:
    """Persist applied SHA-256 digests so unchanged files are never re-downloaded or re-applied."""

    def __init__(self, path: Path | None = None) -> None:
        self.path = (path or default_sync_state_path()).expanduser()
        self._lock = threading.Lock()
        self.applied: dict[str, str] = {}
        self._load()

    def _load(self) -> None:
        if not self.path.is_file():
            return
        try:
            raw = json.loads(self.path.read_text(encoding="utf-8"))
            if isinstance(raw, dict) and isinstance(raw.get("applied"), dict):
                self.applied = {str(k): str(v) for k, v in raw["applied"].items()}
        except (OSError, ValueError):
            self.applied = {}

    def get(self, key: str) -> str:
        with self._lock:
            return self.applied.get(key, "")

    def set(self, key: str, sha256: str) -> None:
        with self._lock:
            self.applied[key] = sha256
            self._save_locked()

    def set_many(self, updates: dict[str, str]) -> None:
        if not updates:
            return
        with self._lock:
            self.applied.update(updates)
            self._save_locked()

    def _save_locked(self) -> None:
        try:
            self.path.parent.mkdir(parents=True, exist_ok=True)
            tmp = self.path.with_suffix(".json.tmp")
            tmp.write_text(json.dumps({"applied": self.applied}, indent=2, sort_keys=True) + "\n", encoding="utf-8")
            tmp.replace(self.path)
        except OSError:
            pass


def strip_jsonc_comments(text: str) -> str:
    """Strip // and /* */ comments and trailing commas from JSONC without corrupting strings."""
    out: list[str] = []
    i = 0
    n = len(text)
    in_str = False
    escaped = False
    while i < n:
        ch = text[i]
        if in_str:
            out.append(ch)
            if escaped:
                escaped = False
            elif ch == "\\":
                escaped = True
            elif ch == '"':
                in_str = False
            i += 1
            continue
        if ch == '"':
            in_str = True
            out.append(ch)
            i += 1
            continue
        if ch == "/" and i + 1 < n and text[i + 1] == "/":
            i += 2
            while i < n and text[i] != "\n":
                i += 1
            continue
        if ch == "/" and i + 1 < n and text[i + 1] == "*":
            i += 2
            while i + 1 < n and not (text[i] == "*" and text[i + 1] == "/"):
                i += 1
            i += 2
            continue
        out.append(ch)
        i += 1
    cleaned = "".join(out)
    # Remove trailing commas before } or ] outside strings
    res: list[str] = []
    i = 0
    m = len(cleaned)
    in_str = False
    escaped = False
    while i < m:
        ch = cleaned[i]
        if in_str:
            res.append(ch)
            if escaped:
                escaped = False
            elif ch == "\\":
                escaped = True
            elif ch == '"':
                in_str = False
            i += 1
            continue
        if ch == '"':
            in_str = True
            res.append(ch)
            i += 1
            continue
        if ch == ",":
            j = i + 1
            while j < m and cleaned[j] in " \t\r\n":
                j += 1
            if j < m and cleaned[j] in "}]":
                i += 1
                continue
        res.append(ch)
        i += 1
    return "".join(res)


def parse_jsonc_object(text: str) -> dict[str, Any]:
    raw = text.strip()
    if not raw:
        return {}
    data = json.loads(strip_jsonc_comments(raw))
    if not isinstance(data, dict):
        raise ValueError("VS Code settings.json must be a JSON object.")
    return data


def merge_vscode_settings(local_text: str | None, remote_text: str, ignored_keys: list[str]) -> str:
    """Merge server settings while preserving local values for `ignored_keys`."""
    ignored_set = {k.strip() for k in (ignored_keys or []) if k and k.strip()}
    remote_obj = parse_jsonc_object(remote_text)
    if not ignored_set:
        return remote_text

    local_obj: dict[str, Any] = {}
    if local_text and local_text.strip():
        try:
            local_obj = parse_jsonc_object(local_text)
        except Exception:
            local_obj = {}

    has_ignored_in_either = any(k in remote_obj or k in local_obj for k in ignored_set)
    if not has_ignored_in_either:
        return remote_text

    merged: dict[str, Any] = {}
    for k, v in remote_obj.items():
        if k in ignored_set:
            continue
        merged[k] = v
    for k in ignored_set:
        if k in local_obj:
            merged[k] = local_obj[k]
    return json.dumps(merged, indent=2, ensure_ascii=False) + "\n"


def strip_ignored_settings(local_text: str, ignored_keys: list[str]) -> str:
    """Strip machine-specific keys before uploading settings.json via seed-vscode."""
    ignored_set = {k.strip() for k in (ignored_keys or []) if k and k.strip()}
    obj = parse_jsonc_object(local_text)
    filtered = {k: v for k, v in obj.items() if k not in ignored_set}
    return json.dumps(filtered, indent=2, ensure_ascii=False) + "\n"


def parse_extensions_list(text: str) -> list[str]:
    seen: set[str] = set()
    out: list[str] = []
    for line in (text or "").splitlines():
        stripped = line.split("#", 1)[0].strip()
        if not stripped:
            continue
        low = stripped.lower()
        if low in seen:
            continue
        seen.add(low)
        out.append(stripped)
    return out


def write_file_atomic_with_backup(dest: Path, data: bytes, *, backup_once: bool = True) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.is_file():
        bak = dest.with_name(dest.name + ".bak")
        if not backup_once or not bak.exists():
            try:
                shutil.copy2(dest, bak)
            except OSError:
                pass
    tmp = dest.with_name(f".{dest.name}.{secrets.token_hex(4)}.tmp")
    try:
        tmp.write_bytes(data)
        os.replace(tmp, dest)
    except Exception:
        try:
            tmp.unlink(missing_ok=True)
        except OSError:
            pass
        raise


def detect_vscode_user_dir() -> Path:
    system = platform.system()
    if system == "Darwin":
        return Path.home() / "Library" / "Application Support" / "Code" / "User"
    if system == "Windows":
        base = Path(os.environ.get("APPDATA") or (Path.home() / "AppData" / "Roaming"))
        return base / "Code" / "User"
    xdg = os.environ.get("XDG_CONFIG_HOME")
    if xdg:
        return Path(xdg) / "Code" / "User"
    return Path.home() / ".config" / "Code" / "User"


def detect_vscode_bin(configured: str = "auto") -> str | None:
    val = (configured or "auto").strip()
    if val and val.lower() != "auto":
        found = shutil.which(val)
        return found or (val if Path(val).is_file() else None)
    found = shutil.which("code")
    if found:
        return found
    if platform.system() == "Darwin":
        mac_bin = Path("/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")
        if mac_bin.is_file():
            return str(mac_bin)
    return None


def apply_wallpaper(
    abs_path: Path,
    *,
    system_name: str | None = None,
    runner: Callable[..., Any] = subprocess.run,
    which_fn: Callable[[str], str | None] = shutil.which,
) -> tuple[bool, str]:
    sys_name = system_name or platform.system()
    path_str = str(abs_path.resolve())
    if sys_name == "Linux":
        tool = which_fn("plasma-apply-wallpaperimage")
        if not tool:
            return False, "plasma-apply-wallpaperimage not found on PATH"
        res = runner([tool, path_str], check=False, capture_output=True, text=True, timeout=15)
        if res.returncode != 0:
            err = (res.stderr or res.stdout or "").strip()
            return False, f"plasma-apply-wallpaperimage failed: {err or res.returncode}"
        return True, f"applied via plasma-apply-wallpaperimage"
    if sys_name == "Darwin":
        escaped = path_str.replace("\\", "\\\\").replace('"', '\\"')
        script = f'tell application "System Events" to tell every desktop to set picture to POSIX file "{escaped}"'
        res = runner(["osascript", "-e", script], check=False, capture_output=True, text=True, timeout=15)
        if res.returncode != 0:
            err = (res.stderr or res.stdout or "").strip()
            return False, f"osascript wallpaper failed: {err or res.returncode}"
        return True, "applied via osascript"
    return False, f"unsupported OS for wallpaper apply: {sys_name}"


def sync_desktop_once(
    cfg: AgentConfig,
    client: RelayClient,
    *,
    state_tracker: SyncStateTracker | None = None,
    vscode_user_dir: Path | None = None,
    vsix_cache_dir: Path | None = None,
    vscode_bin_override: str | None = None,
    dry_run: bool = False,
    runner: Callable[..., Any] = subprocess.run,
    which_fn: Callable[[str], str | None] = shutil.which,
    system_name: str | None = None,
) -> dict[str, Any]:
    """Compare server sync manifest against local applied hashes and apply only changes."""
    tracker = state_tracker or SyncStateTracker()
    user_dir = (vscode_user_dir or detect_vscode_user_dir()).expanduser()
    wall_dir = Path(cfg.wallpaper_dir or default_wallpaper_dir()).expanduser()
    cache_dir = (vsix_cache_dir or (default_sync_state_path().parent / "vsix-cache")).expanduser()

    manifest = client.get_sync_manifest()
    applied: list[str] = []
    skipped: list[str] = []
    errors: list[str] = []
    state_updates: dict[str, str] = {}

    if not manifest.get("enabled", True):
        return {
            "revision": manifest.get("revision", 0),
            "applied": applied,
            "skipped": ["desktop sync disabled on server"],
            "errors": errors,
        }

    # 1. Wallpaper
    wall = manifest.get("wallpaper")
    if cfg.sync_wallpaper and isinstance(wall, dict) and wall.get("path") and wall.get("sha256"):
        rel = str(wall["path"])
        sha = str(wall["sha256"])
        if tracker.get("wallpaper") == sha:
            skipped.append(rel)
        elif dry_run:
            applied.append(f"would apply wallpaper ({Path(rel).name})")
        else:
            try:
                data = client.download_sync_file(rel)
                dest = wall_dir / Path(rel).name
                wall_dir.mkdir(parents=True, exist_ok=True)
                tmp = dest.with_name(f".{dest.name}.{secrets.token_hex(4)}.tmp")
                tmp.write_bytes(data)
                os.replace(tmp, dest)
                ok, msg = apply_wallpaper(dest, system_name=system_name, runner=runner, which_fn=which_fn)
                if ok:
                    applied.append("wallpaper")
                    state_updates["wallpaper"] = sha
                else:
                    errors.append(f"wallpaper: {msg}")
            except Exception as e:
                errors.append(f"wallpaper: {e}")

    vs = manifest.get("vscode") or {}

    # 2. VS Code settings.json
    settings_ent = vs.get("settings")
    if cfg.sync_vscode_settings and isinstance(settings_ent, dict) and settings_ent.get("path") and settings_ent.get("sha256"):
        rel = str(settings_ent["path"])
        sha = str(settings_ent["sha256"])
        if tracker.get(rel) == sha:
            skipped.append(rel)
        elif dry_run:
            applied.append("would update settings.json")
        else:
            try:
                remote_text = client.download_sync_file(rel).decode("utf-8")
                dest = user_dir / "settings.json"
                local_text = dest.read_text(encoding="utf-8") if dest.is_file() else None
                merged = merge_vscode_settings(local_text, remote_text, cfg.vscode_ignored_settings)
                write_file_atomic_with_backup(dest, merged.encode("utf-8"))
                applied.append("settings.json")
                state_updates[rel] = sha
            except Exception as e:
                errors.append(f"settings.json: {e}")

    # 3. VS Code keybindings.json
    kb_ent = vs.get("keybindings")
    if cfg.sync_vscode_keybindings and isinstance(kb_ent, dict) and kb_ent.get("path") and kb_ent.get("sha256"):
        rel = str(kb_ent["path"])
        sha = str(kb_ent["sha256"])
        if tracker.get(rel) == sha:
            skipped.append(rel)
        elif dry_run:
            applied.append("would update keybindings.json")
        else:
            try:
                data = client.download_sync_file(rel)
                parse_jsonc_object(data.decode("utf-8")) if data.strip().startswith(b"{") else json.loads(strip_jsonc_comments(data.decode("utf-8")))
                write_file_atomic_with_backup(user_dir / "keybindings.json", data)
                applied.append("keybindings.json")
                state_updates[rel] = sha
            except Exception as e:
                errors.append(f"keybindings.json: {e}")

    # 4. VS Code snippets/
    if cfg.sync_vscode_snippets:
        for snip in list(vs.get("snippets") or []):
            if not isinstance(snip, dict) or not snip.get("path") or not snip.get("sha256"):
                continue
            rel = str(snip["path"])
            sha = str(snip["sha256"])
            fname = Path(rel).name
            if tracker.get(rel) == sha:
                skipped.append(rel)
            elif dry_run:
                applied.append(f"would update snippet {fname}")
            else:
                try:
                    data = client.download_sync_file(rel)
                    write_file_atomic_with_backup(user_dir / "snippets" / fname, data)
                    applied.append(f"snippet {fname}")
                    state_updates[rel] = sha
                except Exception as e:
                    errors.append(f"snippet {fname}: {e}")

    # Locate `code` CLI only if needed for extensions or VSIX
    need_code = (
        (cfg.sync_vscode_extensions and isinstance(vs.get("extensions_list"), dict))
        or (cfg.sync_vscode_vsix and bool(vs.get("vsix")))
    )
    code_bin: str | None = None
    if need_code:
        code_bin = vscode_bin_override if vscode_bin_override is not None else detect_vscode_bin(cfg.vscode_bin)

    # 5. VS Code Marketplace extensions
    ext_ent = vs.get("extensions_list")
    if cfg.sync_vscode_extensions and isinstance(ext_ent, dict) and ext_ent.get("path") and ext_ent.get("sha256"):
        rel = str(ext_ent["path"])
        sha = str(ext_ent["sha256"])
        if tracker.get(rel) == sha:
            skipped.append(rel)
        elif not code_bin:
            errors.append("extensions.txt: VS Code `code` CLI not found")
        else:
            try:
                text = client.download_sync_file(rel).decode("utf-8")
                desired = parse_extensions_list(text)
                desired_low = {e.lower(): e for e in desired}
                ls_res = runner([code_bin, "--list-extensions"], check=False, capture_output=True, text=True, timeout=30)
                if ls_res.returncode != 0:
                    raise RuntimeError((ls_res.stderr or ls_res.stdout or "list-extensions failed").strip())
                installed = parse_extensions_list(ls_res.stdout or "")
                installed_low = {e.lower(): e for e in installed}

                to_install = [orig for low, orig in desired_low.items() if low not in installed_low]
                to_uninstall = (
                    [orig for low, orig in installed_low.items() if low not in desired_low]
                    if cfg.vscode_uninstall_removed
                    else []
                )

                if dry_run:
                    if to_install:
                        applied.append(f"would install {len(to_install)} extension(s): {', '.join(to_install)}")
                    if to_uninstall:
                        applied.append(f"would uninstall {len(to_uninstall)} extension(s): {', '.join(to_uninstall)}")
                    if not to_install and not to_uninstall:
                        skipped.append(rel)
                else:
                    ext_errors = 0
                    for ext_id in to_install:
                        r = runner([code_bin, "--install-extension", ext_id], check=False, capture_output=True, text=True, timeout=180)
                        if r.returncode != 0:
                            ext_errors += 1
                            errors.append(f"install {ext_id}: {(r.stderr or r.stdout or r.returncode).strip() if isinstance(r.stderr or r.stdout, str) else r.returncode}")
                    for ext_id in to_uninstall:
                        r = runner([code_bin, "--uninstall-extension", ext_id], check=False, capture_output=True, text=True, timeout=60)
                        if r.returncode != 0:
                            ext_errors += 1
                            errors.append(f"uninstall {ext_id}: {(r.stderr or r.stdout or r.returncode).strip() if isinstance(r.stderr or r.stdout, str) else r.returncode}")
                    if to_install:
                        applied.append(f"{len(to_install)} extension{'s' if len(to_install) != 1 else ''}")
                    if to_uninstall:
                        applied.append(f"removed {len(to_uninstall)} extension{'s' if len(to_uninstall) != 1 else ''}")
                    if ext_errors == 0:
                        state_updates[rel] = sha
            except Exception as e:
                errors.append(f"extensions.txt: {e}")

    # 6. VS Code local VSIX extensions
    if cfg.sync_vscode_vsix:
        for vsix in list(vs.get("vsix") or []):
            if not isinstance(vsix, dict) or not vsix.get("path") or not vsix.get("sha256"):
                continue
            rel = str(vsix["path"])
            sha = str(vsix["sha256"])
            fname = Path(rel).name
            if tracker.get(rel) == sha:
                skipped.append(rel)
            elif dry_run:
                applied.append(f"would install vsix {fname} (--force)")
            elif not code_bin:
                errors.append(f"vsix {fname}: VS Code `code` CLI not found")
            else:
                try:
                    data = client.download_sync_file(rel)
                    cache_dir.mkdir(parents=True, exist_ok=True)
                    dest = cache_dir / fname
                    tmp = dest.with_name(f".{dest.name}.{secrets.token_hex(4)}.tmp")
                    tmp.write_bytes(data)
                    os.replace(tmp, dest)
                    r = runner(
                        [code_bin, "--install-extension", str(dest.resolve()), "--force"],
                        check=False,
                        capture_output=True,
                        text=True,
                        timeout=120,
                    )
                    if r.returncode != 0:
                        raise RuntimeError(str(r.stderr or r.stdout or r.returncode).strip())
                    applied.append(f"vsix {fname}")
                    state_updates[rel] = sha
                except Exception as e:
                    errors.append(f"vsix {fname}: {e}")

    if not dry_run and state_updates:
        tracker.set_many(state_updates)

    return {
        "revision": manifest.get("revision", 0),
        "applied": applied,
        "skipped": skipped,
        "errors": errors,
    }


def seed_vscode(
    cfg: AgentConfig,
    client: RelayClient,
    *,
    vscode_user_dir: Path | None = None,
    vscode_bin_override: str | None = None,
    dry_run: bool = False,
    runner: Callable[..., Any] = subprocess.run,
) -> dict[str, Any]:
    """Snapshot local VS Code config & extensions and upload them to /api/sync/upload."""
    user_dir = (vscode_user_dir or detect_vscode_user_dir()).expanduser()
    code_bin = vscode_bin_override if vscode_bin_override is not None else detect_vscode_bin(cfg.vscode_bin)

    uploads: list[tuple[str, bytes, str]] = []
    settings_path = user_dir / "settings.json"
    if settings_path.is_file():
        cleaned = strip_ignored_settings(settings_path.read_text(encoding="utf-8"), cfg.vscode_ignored_settings)
        uploads.append(("vscode/settings.json", cleaned.encode("utf-8"), "application/json"))

    kb_path = user_dir / "keybindings.json"
    if kb_path.is_file():
        uploads.append(("vscode/keybindings.json", kb_path.read_bytes(), "application/json"))

    snippets_dir = user_dir / "snippets"
    if snippets_dir.is_dir():
        for p in sorted(snippets_dir.iterdir(), key=lambda x: x.name.lower()):
            if p.is_file() and p.suffix.lower() in (".json", ".code-snippets") and not p.name.startswith("."):
                uploads.append((f"vscode/snippets/{p.name}", p.read_bytes(), "application/json"))

    if code_bin:
        res = runner([code_bin, "--list-extensions"], check=False, capture_output=True, text=True, timeout=30)
        if res.returncode == 0 and (res.stdout or "").strip():
            exts = parse_extensions_list(res.stdout)
            ext_text = "\n".join(sorted(exts, key=str.lower)) + "\n"
            uploads.append(("vscode/extensions.txt", ext_text.encode("utf-8"), "text/plain"))

    if dry_run:
        return {"uploaded": [u[0] for u in uploads], "dry_run": True, "errors": []}

    uploaded: list[str] = []
    errors: list[str] = []
    for rel, data, ctype in uploads:
        try:
            client.upload_sync_file(rel, data, ctype)
            uploaded.append(rel)
        except Exception as e:
            errors.append(f"{rel}: {e}")
    return {"uploaded": uploaded, "dry_run": False, "errors": errors}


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

    def _desktop_sync_loop(self) -> None:
        while not self._stop.is_set():
            triggered = self._desktop_sync_event.wait(timeout=5.0)
            if not triggered or self._stop.is_set():
                continue
            self._desktop_sync_event.clear()
            try:
                res = sync_desktop_once(self.cfg, self.client)
                applied = res.get("applied") or []
                errs = res.get("errors") or []
                if applied:
                    summary = f"Synced {', '.join(applied[:5])}"
                    if len(applied) > 5:
                        summary += f" (+{len(applied) - 5} more)"
                    print(f"[sync] {summary}", flush=True)
                    self.notifier("ProDesk Relay", summary)
                for err in errs:
                    print(f"[sync] {err}", file=sys.stderr, flush=True)
            except Exception as e:
                print(f"[sync] desktop sync failed: {e}", file=sys.stderr, flush=True)

    def run_forever(self) -> int:
        print(
            f"ProDesk Relay Agent v{VERSION} ({self.cfg.device_name}) -> {self.cfg.server_url}",
            flush=True,
        )
        self._desktop_sync_event = threading.Event()
        if self.cfg.auto_push_clipboard:
            print("  Clipboard auto-push: ENABLED -> Any / Shared", flush=True)
            threading.Thread(target=self._clipboard_loop, name="relay-clipboard", daemon=True).start()
        if self.cfg.screentime_enabled:
            print(
                f"  Screen Time sync:    ENABLED ({self.cfg.screentime_source}, every {self.cfg.screentime_sync_interval_minutes}m)",
                flush=True,
            )
            threading.Thread(target=self._screentime_loop, name="relay-screentime", daemon=True).start()
        if self.cfg.desktop_sync_enabled:
            print("  Desktop sync:        ENABLED (wallpaper + VS Code)", flush=True)
            threading.Thread(target=self._desktop_sync_loop, name="relay-desktop-sync", daemon=True).start()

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
                    if self.cfg.desktop_sync_enabled:
                        self._desktop_sync_event.set()

                    for ev_name, payload in iter_sse_events(stream):
                        if self._stop.is_set():
                            break
                        if ev_name == "item_created" and isinstance(payload, dict):
                            item = payload.get("item")
                            if isinstance(item, dict):
                                self.handle_incoming_item(item, silent=False)
                        elif ev_name == "sync_updated" and self.cfg.desktop_sync_enabled:
                            self._desktop_sync_event.set()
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

    p_ds = sub.add_parser("sync-desktop", help="Apply pending wallpaper & VS Code changes from the server.")
    p_ds.add_argument("--dry-run", action="store_true", help="Preview changes without modifying local files or running VS Code.")

    p_seed = sub.add_parser("seed-vscode", help="Upload this machine's VS Code settings, snippets, and extension list to the server.")
    p_seed.add_argument("--dry-run", action="store_true", help="List files that would be uploaded without modifying the server.")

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

    if args.command == "sync-desktop":
        res = sync_desktop_once(cfg, client, dry_run=args.dry_run)
        applied = res.get("applied") or []
        skipped = res.get("skipped") or []
        errors = res.get("errors") or []
        print(f"Desktop sync (rev {res.get('revision', 0)}):")
        if applied:
            for a in applied:
                print(f"  + {a}")
        else:
            print("  (up to date)")
        if skipped and args.dry_run:
            for s in skipped:
                print(f"  = {s}")
        for err in errors:
            print(f"  ! {err}", file=sys.stderr)
        return 1 if errors else 0

    if args.command == "seed-vscode":
        res = seed_vscode(cfg, client, dry_run=args.dry_run)
        uploaded = res.get("uploaded") or []
        errors = res.get("errors") or []
        prefix = "Would upload" if res.get("dry_run") else "Uploaded"
        if uploaded:
            for u in uploaded:
                print(f"  {prefix}: {u}")
        else:
            print("  No VS Code files found to upload.")
        for err in errors:
            print(f"  ! {err}", file=sys.stderr)
        return 1 if errors else 0

    return 1


if __name__ == "__main__":
    raise SystemExit(main())
