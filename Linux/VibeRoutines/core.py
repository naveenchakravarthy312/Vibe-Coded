#!/usr/bin/env python3
"""
VibeRoutines Core — Stateful Linux automation engine (If -> Then -> When Routine Ends)
engineered for Kubuntu / KDE Plasma 6 (Wayland).

Shared by `daemon.py` (background engine) and `ui.py` (native PyQt6 dashboard).
"""

from __future__ import annotations

import copy
import datetime as _dt
import json
import os
import re
import shlex
import shutil
import signal
import subprocess
import sys
import tempfile
import threading
import time
import uuid
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Callable, Dict, List, Optional, Sequence, Tuple

try:
    import psutil  # type: ignore
except ImportError:  # pragma: no cover
    psutil = None

try:
    import pyudev  # type: ignore
except ImportError:  # pragma: no cover
    pyudev = None


# ---------------------------------------------------------------------------
# Paths & Constants
# ---------------------------------------------------------------------------
APP_NAME = "VibeRoutines"
APP_DIR = Path(__file__).resolve().parent
CONFIG_DIR = Path(os.environ.get("XDG_CONFIG_HOME", Path.home() / ".config")) / "viberoutines"
DATA_DIR = Path(os.environ.get("XDG_DATA_HOME", Path.home() / ".local" / "share")) / "viberoutines"

DEFAULT_ROUTINES_PATH = CONFIG_DIR / "routines.json"
DEFAULT_HISTORY_LOG_PATH = DATA_DIR / "history.log"
DEFAULT_STATE_PATH = DATA_DIR / "state.json"
DEFAULT_CMD_QUEUE_PATH = DATA_DIR / "commands.jsonl"

SYSTEMD_USER_DIR = Path.home() / ".config" / "systemd" / "user"
APPLICATIONS_DIR = Path.home() / ".local" / "share" / "applications"
SERVICE_FILE = SYSTEMD_USER_DIR / "viberoutines.service"
DESKTOP_FILE = APPLICATIONS_DIR / "viberoutines.desktop"

POLL_INTERVAL_SECONDS = 2.0
DAYS_OF_WEEK = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
WEEKDAY_TO_NAME = {idx: name for idx, name in enumerate(DAYS_OF_WEEK)}

TRIGGER_TYPES = [
    ("time_period", "Time Period"),
    ("app_state", "App Running / Focused"),
    ("usb_device", "USB / External Drive"),
    ("network_bluetooth", "Network / Bluetooth"),
    ("system_event", "System Event / Idle"),
]

ACTION_TYPES = [
    ("ddcutil_brightness", "External Monitor Brightness"),
    ("keep_awake", "Keep Screen / System Awake"),
    ("audio_volume", "Audio Volume & Mute"),
    ("plasma_state", "KDE Plasma DND / Power Profile"),
    ("run_command", "Launch App / Shell Command"),
]

ON_EXIT_MODES = [
    ("revert", "Revert changes automatically"),
    ("custom", "Run custom exit actions"),
    ("revert_and_custom", "Revert + custom exit actions"),
    ("none", "Keep changes (release locks only)"),
]


# ---------------------------------------------------------------------------
# Self-Healing Local .venv Re-execution
# ---------------------------------------------------------------------------
def ensure_venv(script_path: Optional[Path] = None) -> None:
    """
    Self-healing .venv check: if a local `.venv/bin/python` exists alongside
    VibeRoutines and the current interpreter is outside that virtual environment,
    seamlessly re-exec into the local venv Python.
    """
    if os.environ.get("VIBEROUTINES_SKIP_VENV") == "1":
        return

    base_dir = Path(script_path).resolve().parent if script_path else APP_DIR
    venv_dir = base_dir / ".venv"
    venv_python = venv_dir / "bin" / "python"
    if not venv_python.exists():
        venv_python = venv_dir / "bin" / "python3"
    if not venv_python.exists():
        return

    try:
        current_prefix = Path(sys.prefix).resolve()
        target_venv = venv_dir.resolve()
    except OSError:
        return

    if current_prefix != target_venv:
        if not sys.argv or sys.argv[0] in ("", "-c", "-m") or " " in sys.argv[0] or not Path(sys.argv[0]).is_file():
            return
        os.execv(str(venv_python), [str(venv_python), *sys.argv])


# ---------------------------------------------------------------------------
# System Integration (--install / --uninstall)
# ---------------------------------------------------------------------------
def _quote_desktop_exec_arg(path_str: str) -> str:
    escaped = (
        path_str.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("$", "\\$")
        .replace("`", "\\`")
    )
    return f'"{escaped}"'


def render_systemd_unit(app_dir: Path = APP_DIR, python_exec: Optional[Path] = None) -> str:
    py = python_exec or (app_dir / ".venv" / "bin" / "python")
    daemon = app_dir / "daemon.py"
    return (
        "[Unit]\n"
        "Description=VibeRoutines Stateful Linux Automation Daemon (KDE Plasma 6 Wayland)\n"
        "PartOf=graphical-session.target\n"
        "After=graphical-session.target plasma-kwin_wayland.service\n"
        "\n"
        "[Service]\n"
        "Type=simple\n"
        f"WorkingDirectory={app_dir}\n"
        f"ExecStart={shlex.quote(str(py))} {shlex.quote(str(daemon))}\n"
        "Restart=on-failure\n"
        "RestartSec=3\n"
        "Environment=PYTHONUNBUFFERED=1\n"
        "Nice=5\n"
        "\n"
        "[Install]\n"
        "WantedBy=graphical-session.target\n"
    )


def render_desktop_entry(app_dir: Path = APP_DIR, python_exec: Optional[Path] = None) -> str:
    py = python_exec or (app_dir / ".venv" / "bin" / "python")
    ui_script = app_dir / "ui.py"
    icon_path = app_dir / "icon.svg"
    icon_value = str(icon_path) if icon_path.exists() else "preferences-system-time"
    return (
        "[Desktop Entry]\n"
        "Type=Application\n"
        "Version=1.0\n"
        "Name=VibeRoutines\n"
        "GenericName=Stateful Automation & Routines\n"
        "Comment=Native If -> Then -> Revert automation engine for KDE Plasma 6\n"
        f"Exec={_quote_desktop_exec_arg(str(py))} {_quote_desktop_exec_arg(str(ui_script))}\n"
        f"Path={app_dir}\n"
        f"Icon={icon_value}\n"
        "Terminal=false\n"
        "Categories=Utility;Settings;Qt;\n"
        "Keywords=routines;modes;automation;ddcutil;brightness;inhibit;kde;wayland;\n"
        "StartupWMClass=VibeRoutines\n"
        "StartupNotify=false\n"
    )


def ensure_virtualenv(app_dir: Path = APP_DIR, dry_run: bool = False) -> Path:
    venv_dir = app_dir / ".venv"
    venv_python = venv_dir / "bin" / "python"
    req_file = app_dir / "requirements.txt"

    if not venv_python.exists():
        print(f"[install] Creating virtual environment at {venv_dir}...")
        if not dry_run:
            subprocess.run([sys.executable, "-m", "venv", str(venv_dir)], check=True)

    if req_file.exists():
        print(f"[install] Installing dependencies from {req_file.name}...")
        if not dry_run:
            subprocess.run([str(venv_python), "-m", "pip", "install", "-q", "--upgrade", "pip"], check=False)
            subprocess.run([str(venv_python), "-m", "pip", "install", "-r", str(req_file)], check=True)
    return venv_python


def install_system_integration(
    app_dir: Path = APP_DIR,
    dry_run: bool = False,
    skip_venv: bool = False,
) -> None:
    packaged = str(app_dir.resolve()).startswith("/opt/vibestore/")
    if packaged:
        # Packaged .deb installs system unit under /usr/lib/systemd/user and desktop entry
        # under /usr/share/applications; remove stale user overrides and enable the system unit.
        if dry_run:
            print("[dry-run] Enable packaged system unit viberoutines.service and keep ~/.config clean.")
            return
        for stale in (SERVICE_FILE, DESKTOP_FILE):
            if stale.exists():
                stale.unlink()
        RoutineStore().load()
        if shutil.which("systemctl"):
            subprocess.run(["systemctl", "--user", "daemon-reload"], check=False)
            res = subprocess.run(
                ["systemctl", "--user", "enable", "--now", "viberoutines.service"],
                check=False,
            )
            if res.returncode == 0:
                subprocess.run(["systemctl", "--user", "restart", "viberoutines.service"], check=False)
        return

    venv_python = app_dir / ".venv" / "bin" / "python"
    if not skip_venv:
        venv_python = ensure_virtualenv(app_dir=app_dir, dry_run=dry_run)
    elif not venv_python.exists():
        venv_python = Path(sys.executable)

    unit_text = render_systemd_unit(app_dir=app_dir, python_exec=venv_python)
    desktop_text = render_desktop_entry(app_dir=app_dir, python_exec=venv_python)

    if dry_run:
        print(f"\n--- {SERVICE_FILE} ---\n{unit_text}")
        print(f"--- {DESKTOP_FILE} ---\n{desktop_text}")
        return

    SYSTEMD_USER_DIR.mkdir(parents=True, exist_ok=True)
    SERVICE_FILE.write_text(unit_text, encoding="utf-8")
    print(f"[install] Wrote {SERVICE_FILE}")

    APPLICATIONS_DIR.mkdir(parents=True, exist_ok=True)
    DESKTOP_FILE.write_text(desktop_text, encoding="utf-8")
    os.chmod(DESKTOP_FILE, 0o755)
    print(f"[install] Wrote {DESKTOP_FILE}")

    # Seed starter routines.json if missing
    store = RoutineStore()
    store.load()

    if shutil.which("systemctl"):
        subprocess.run(["systemctl", "--user", "daemon-reload"], check=False)
        res = subprocess.run(
            ["systemctl", "--user", "enable", "--now", "viberoutines.service"],
            check=False,
        )
        if res.returncode == 0:
            subprocess.run(["systemctl", "--user", "restart", "viberoutines.service"], check=False)
            print("[install] Enabled and started systemd --user service: viberoutines.service")
        else:
            print(
                "[install] Note: systemctl --user returned non-zero. "
                "Run `systemctl --user enable --now viberoutines.service` inside your Plasma session."
            )

    if shutil.which("update-desktop-database"):
        subprocess.run(["update-desktop-database", str(APPLICATIONS_DIR)], check=False)
    if shutil.which("kbuildsycoca6"):
        subprocess.run(["kbuildsycoca6", "--noincremental"], check=False)

    print("[install] VibeRoutines installed. Launch via KRunner (Alt+Space) -> 'VibeRoutines'.")


def uninstall_system_integration() -> None:
    if shutil.which("systemctl"):
        subprocess.run(["systemctl", "--user", "disable", "--now", "viberoutines.service"], check=False)
    if SERVICE_FILE.exists():
        SERVICE_FILE.unlink()
        print(f"[uninstall] Removed {SERVICE_FILE}")
    if DESKTOP_FILE.exists():
        DESKTOP_FILE.unlink()
        print(f"[uninstall] Removed {DESKTOP_FILE}")
    if shutil.which("systemctl"):
        subprocess.run(["systemctl", "--user", "daemon-reload"], check=False)
    print("[uninstall] VibeRoutines service and launcher removed (routines.json preserved).")


# ---------------------------------------------------------------------------
# Starter Templates & Schema Normalization
# ---------------------------------------------------------------------------
def _default_autoclicker_command() -> Tuple[str, str]:
    deb_bin = shutil.which("vibe-autoclicker")
    if deb_bin:
        return deb_bin, str(Path.home())
    sibling_dir = APP_DIR.parent / "Auto-Clicker"
    script = sibling_dir / "autoclicker.py"
    if script.exists():
        return f"python3 {shlex.quote(str(script))}", str(sibling_dir)
    return "vibe-autoclicker", str(Path.home())


def default_starter_routines() -> List[Dict[str, Any]]:
    """Pre-built starter templates auto-seeded on first run."""
    ac_cmd, ac_cwd = _default_autoclicker_command()
    return [
        {
            "id": "winter-daylight-brightness",
            "name": "Winter Daylight Monitor Brightness",
            "enabled": True,
            "match_mode": "ALL",
            "triggers": [
                {
                    "type": "time_period",
                    "start_time": "00:00",
                    "end_time": "23:59",
                    "days_of_week": list(DAYS_OF_WEEK),
                }
            ],
            "actions": [
                {
                    "type": "ddcutil_brightness",
                    "mode": "schedule",
                    "brightness": 50,
                    "bus": None,
                    "schedule": [
                        {"start_time": "06:00", "end_time": "08:00", "brightness": 10},
                        {"start_time": "08:00", "end_time": "10:00", "brightness": 25},
                        {"start_time": "10:00", "end_time": "15:30", "brightness": 50},
                        {"start_time": "15:30", "end_time": "16:30", "brightness": 30},
                        {"start_time": "16:30", "end_time": "20:30", "brightness": 15},
                        {"start_time": "20:30", "end_time": "06:00", "brightness": 5},
                    ],
                }
            ],
            "on_exit": {
                "mode": "revert",
                "actions": [],
            },
        },
        {
            "id": "scrcpy-tablet-session",
            "name": "scrcpy Tablet Session",
            "enabled": False,
            "match_mode": "ALL",
            "triggers": [
                {
                    "type": "app_state",
                    "match_type": "running",
                    "app_name": "scrcpy",
                    "window_title": "",
                }
            ],
            "actions": [
                {
                    "type": "keep_awake",
                    "what": "idle:sleep",
                    "why": "scrcpy Tablet Session active",
                },
                {
                    "type": "run_command",
                    "command": ac_cmd,
                    "working_dir": ac_cwd,
                    "kill_on_exit": True,
                },
            ],
            "on_exit": {
                "mode": "revert",
                "actions": [],
            },
        },
        {
            "id": "portable-usb-workspace",
            "name": "PORTABLE USB Workspace",
            "enabled": False,
            "match_mode": "ALL",
            "triggers": [
                {
                    "type": "usb_device",
                    "match_type": "volume",
                    "value": "PORTABLE",
                }
            ],
            "actions": [
                {
                    "type": "run_command",
                    "command": (
                        "notify-send -a VibeRoutines -i drive-removable-media "
                        "'PORTABLE USB Connected' "
                        "'External workspace mounted at /run/media/$USER/PORTABLE'"
                    ),
                    "working_dir": "",
                    "kill_on_exit": False,
                },
                {
                    "type": "run_command",
                    "command": 'dolphin "/run/media/$USER/PORTABLE"',
                    "working_dir": "",
                    "kill_on_exit": False,
                },
            ],
            "on_exit": {
                "mode": "none",
                "actions": [],
            },
        },
    ]


def default_trigger(trigger_type: str = "time_period") -> Dict[str, Any]:
    if trigger_type == "time_period":
        return {
            "type": "time_period",
            "start_time": "09:00",
            "end_time": "17:00",
            "days_of_week": list(DAYS_OF_WEEK),
        }
    if trigger_type == "app_state":
        return {
            "type": "app_state",
            "match_type": "running",  # "running" | "focused"
            "app_name": "",
            "window_title": "",
        }
    if trigger_type == "usb_device":
        return {
            "type": "usb_device",
            "match_type": "volume",  # "volume" | "usb_hardware" | "any"
            "value": "PORTABLE",
        }
    if trigger_type == "network_bluetooth":
        return {
            "type": "network_bluetooth",
            "kind": "wifi_ssid",  # "wifi_ssid" | "tailscale" | "bluetooth"
            "value": "",
        }
    if trigger_type == "system_event":
        return {
            "type": "system_event",
            "event": "idle",  # "startup" | "wake" | "idle"
            "idle_minutes": 10,
        }
    return {"type": trigger_type}


def default_action(action_type: str = "ddcutil_brightness") -> Dict[str, Any]:
    if action_type == "ddcutil_brightness":
        return {
            "type": "ddcutil_brightness",
            "mode": "fixed",  # "fixed" | "schedule"
            "brightness": 50,
            "bus": None,
            "schedule": [
                {"start_time": "08:00", "end_time": "18:00", "brightness": 50},
                {"start_time": "18:00", "end_time": "08:00", "brightness": 15},
            ],
        }
    if action_type == "keep_awake":
        return {
            "type": "keep_awake",
            "what": "idle:sleep",  # "idle" | "sleep" | "idle:sleep"
            "why": "VibeRoutines keep-awake active",
        }
    if action_type == "audio_volume":
        return {
            "type": "audio_volume",
            "sink": "@DEFAULT_AUDIO_SINK@",
            "set_volume": True,
            "volume": 50,
            "mute": "unchanged",  # "unchanged" | "mute" | "unmute"
        }
    if action_type == "plasma_state":
        return {
            "type": "plasma_state",
            "dnd": "unchanged",  # "unchanged" | "on" | "off"
            "power_profile": "unchanged",  # "unchanged" | "power-saver" | "balanced" | "performance"
        }
    if action_type == "run_command":
        return {
            "type": "run_command",
            "command": "",
            "working_dir": "",
            "kill_on_exit": False,
        }
    return {"type": action_type}


def new_empty_routine(name: str = "New Routine") -> Dict[str, Any]:
    return {
        "id": f"routine-{uuid.uuid4().hex[:8]}",
        "name": name,
        "enabled": False,
        "match_mode": "ALL",
        "triggers": [default_trigger("time_period")],
        "actions": [default_action("ddcutil_brightness")],
        "on_exit": {"mode": "revert", "actions": []},
    }


def normalize_routine(raw: Dict[str, Any]) -> Dict[str, Any]:
    """Normalize routine JSON (tolerating string on_exit='revert' and partial keys)."""
    r = copy.deepcopy(raw)
    r.setdefault("id", f"routine-{uuid.uuid4().hex[:8]}")
    r["name"] = str(r.get("name") or "Untitled Routine")
    r["enabled"] = bool(r.get("enabled", False))
    mm = str(r.get("match_mode") or "ALL").upper()
    r["match_mode"] = mm if mm in ("ALL", "ANY") else "ALL"
    r["triggers"] = [dict(t) for t in (r.get("triggers") or []) if isinstance(t, dict)]
    r["actions"] = [dict(a) for a in (r.get("actions") or []) if isinstance(a, dict)]

    on_exit = r.get("on_exit")
    if isinstance(on_exit, str):
        mode = on_exit if on_exit in ("revert", "custom", "revert_and_custom", "none") else "revert"
        r["on_exit"] = {"mode": mode, "actions": []}
    elif isinstance(on_exit, dict):
        mode = str(on_exit.get("mode") or "revert")
        if mode not in ("revert", "custom", "revert_and_custom", "none"):
            mode = "revert"
        r["on_exit"] = {
            "mode": mode,
            "actions": [dict(a) for a in (on_exit.get("actions") or []) if isinstance(a, dict)],
        }
    else:
        r["on_exit"] = {"mode": "revert", "actions": []}
    return r


# ---------------------------------------------------------------------------
# RoutineStore (JSON persistence + mtime auto-reload)
# ---------------------------------------------------------------------------
def _atomic_write_text(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp_name = tempfile.mkstemp(dir=str(path.parent), prefix=f".{path.name}.", suffix=".tmp")
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as fh:
            fh.write(text)
            fh.flush()
            os.fsync(fh.fileno())
        os.replace(tmp_name, path)
    except Exception:
        try:
            os.unlink(tmp_name)
        except OSError:
            pass
        raise


class RoutineStore:
    """Manages `~/.config/viberoutines/routines.json` with first-run seeding and mtime hot-reload."""

    def __init__(self, path: Path = DEFAULT_ROUTINES_PATH) -> None:
        self.path = Path(path)
        self._last_mtime: float = 0.0
        self._routines: List[Dict[str, Any]] = []

    @property
    def routines(self) -> List[Dict[str, Any]]:
        return self._routines

    def ensure_seeded(self) -> bool:
        if self.path.exists():
            return False
        self.save(default_starter_routines())
        return True

    def load(self) -> List[Dict[str, Any]]:
        self.ensure_seeded()
        try:
            stat = self.path.stat()
            raw_text = self.path.read_text(encoding="utf-8")
            parsed = json.loads(raw_text)
            if isinstance(parsed, dict) and "routines" in parsed:
                items = parsed["routines"]
            elif isinstance(parsed, list):
                items = parsed
            else:
                items = []
            self._routines = [normalize_routine(item) for item in items if isinstance(item, dict)]
            self._last_mtime = stat.st_mtime
        except (OSError, json.JSONDecodeError):
            # Keep previous valid routines if file is momentarily invalid
            if not self._routines:
                self._routines = default_starter_routines()
        return self._routines

    def save(self, routines: List[Dict[str, Any]]) -> None:
        normalized = [normalize_routine(r) for r in routines]
        payload = {
            "version": 1,
            "updated_at": _dt.datetime.now().isoformat(timespec="seconds"),
            "routines": normalized,
        }
        _atomic_write_text(self.path, json.dumps(payload, indent=2) + "\n")
        self._routines = normalized
        try:
            self._last_mtime = self.path.stat().st_mtime
        except OSError:
            pass

    def reload_if_changed(self) -> bool:
        if not self.path.exists():
            self.ensure_seeded()
            self.load()
            return True
        try:
            mtime = self.path.stat().st_mtime
        except OSError:
            return False
        if mtime != self._last_mtime:
            self.load()
            return True
        return False


# ---------------------------------------------------------------------------
# History Logger (`~/.local/share/viberoutines/history.log`)
# ---------------------------------------------------------------------------
class HistoryLogger:
    MAX_BYTES = 2 * 1024 * 1024  # 2 MB
    KEEP_LINES = 2000

    def __init__(self, path: Path = DEFAULT_HISTORY_LOG_PATH) -> None:
        self.path = Path(path)
        self._lock = threading.Lock()

    def log(self, level: str, routine_name: str, message: str) -> str:
        ts = _dt.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        line = f"[{ts}] [{level.upper()}] {routine_name} — {message}"
        with self._lock:
            self.path.parent.mkdir(parents=True, exist_ok=True)
            with self.path.open("a", encoding="utf-8") as fh:
                fh.write(line + "\n")
            try:
                if self.path.stat().st_size > self.MAX_BYTES:
                    lines = self.path.read_text(encoding="utf-8", errors="replace").splitlines()
                    trimmed = "\n".join(lines[-self.KEEP_LINES :]) + "\n"
                    _atomic_write_text(self.path, trimmed)
            except OSError:
                pass
        return line

    def read_recent(self, limit: int = 200) -> List[str]:
        if not self.path.exists():
            return []
        try:
            lines = self.path.read_text(encoding="utf-8", errors="replace").splitlines()
            return lines[-limit:]
        except OSError:
            return []

    def clear(self) -> None:
        with self._lock:
            self.path.parent.mkdir(parents=True, exist_ok=True)
            _atomic_write_text(self.path, "")


# ---------------------------------------------------------------------------
# Daemon State & UI Command Queue Bridge
# ---------------------------------------------------------------------------
def is_pid_alive(pid: int) -> bool:
    if pid <= 0:
        return False
    try:
        os.kill(pid, 0)
        return True
    except OSError:
        return False


def write_daemon_state(state: Dict[str, Any], path: Path = DEFAULT_STATE_PATH) -> None:
    payload = dict(state)
    payload["pid"] = os.getpid()
    payload["updated_ts"] = time.time()
    payload["updated_iso"] = _dt.datetime.now().isoformat(timespec="seconds")
    try:
        _atomic_write_text(path, json.dumps(payload, indent=2) + "\n")
    except OSError:
        pass


def read_daemon_state(path: Path = DEFAULT_STATE_PATH) -> Dict[str, Any]:
    default_state: Dict[str, Any] = {
        "running": False,
        "pid": 0,
        "updated_ts": 0.0,
        "active_routines": {},
        "active_count": 0,
    }
    if not path.exists():
        return default_state
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
        pid = int(data.get("pid") or 0)
        updated_ts = float(data.get("updated_ts") or 0.0)
        fresh = (time.time() - updated_ts) < 12.0
        alive = is_pid_alive(pid) and fresh
        data["running"] = alive
        if not alive:
            data["active_routines"] = {}
            data["active_count"] = 0
        else:
            active_map = data.get("active_routines") or {}
            data["active_routines"] = active_map
            data["active_count"] = len(active_map)
        return data
    except (OSError, ValueError, json.JSONDecodeError):
        return default_state


def enqueue_daemon_command(
    command: str,
    routine_id: str = "",
    path: Path = DEFAULT_CMD_QUEUE_PATH,
) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    record = {
        "ts": time.time(),
        "command": command,
        "routine_id": routine_id,
    }
    with path.open("a", encoding="utf-8") as fh:
        fh.write(json.dumps(record) + "\n")


def pop_daemon_commands(path: Path = DEFAULT_CMD_QUEUE_PATH) -> List[Dict[str, Any]]:
    if not path.exists():
        return []
    tmp_consume = path.with_suffix(".processing")
    try:
        os.replace(path, tmp_consume)
    except OSError:
        return []
    commands: List[Dict[str, Any]] = []
    try:
        for line in tmp_consume.read_text(encoding="utf-8", errors="replace").splitlines():
            line = line.strip()
            if not line:
                continue
            try:
                commands.append(json.loads(line))
            except json.JSONDecodeError:
                continue
    finally:
        try:
            tmp_consume.unlink()
        except OSError:
            pass
    return commands


# ---------------------------------------------------------------------------
# Time Window Helpers
# ---------------------------------------------------------------------------
def parse_hhmm(value: str) -> Optional[int]:
    """Parse 'HH:MM' into minutes since midnight [0..1439]."""
    m = re.match(r"^\s*(\d{1,2}):(\d{2})\s*$", str(value or ""))
    if not m:
        return None
    hour, minute = int(m.group(1)), int(m.group(2))
    if 0 <= hour <= 23 and 0 <= minute <= 59:
        return hour * 60 + minute
    return None


def time_in_window(
    now: _dt.datetime,
    start_hhmm: str,
    end_hhmm: str,
    days_of_week: Optional[Sequence[str]] = None,
) -> bool:
    """
    Continuous time-window evaluation supporting normal ranges (`08:00-10:00`),
    overnight wrap-around (`20:30-06:00`), and full-day windows (`00:00-23:59`).
    """
    start_m = parse_hhmm(start_hhmm)
    end_m = parse_hhmm(end_hhmm)
    if start_m is None or end_m is None:
        return False

    now_m = now.hour * 60 + now.minute
    allowed_days = set(days_of_week) if days_of_week is not None else set(DAYS_OF_WEEK)
    today_name = WEEKDAY_TO_NAME[now.weekday()]
    yesterday_name = WEEKDAY_TO_NAME[(now.weekday() - 1) % 7]

    # Single-minute exact check when start == end
    if start_m == end_m:
        return (today_name in allowed_days) and (now_m == start_m)

    if start_m < end_m:
        # Normal same-day window [start, end), inclusive at 23:59 so 09:00-23:59 covers the full minute
        if end_m == 23 * 60 + 59:
            return (today_name in allowed_days) and (start_m <= now_m <= end_m)
        return (today_name in allowed_days) and (start_m <= now_m < end_m)
    else:
        # Overnight wrap-around window: [start, 24:00) today OR [00:00, end) carrying over from yesterday
        if now_m >= start_m:
            return today_name in allowed_days
        if now_m < end_m:
            return yesterday_name in allowed_days
        return False


def active_schedule_slot(
    schedule: Sequence[Dict[str, Any]],
    now: Optional[_dt.datetime] = None,
) -> Optional[Dict[str, Any]]:
    """Return the first schedule entry whose [start_time, end_time) matches `now`."""
    current = now or _dt.datetime.now()
    for slot in schedule:
        start_t = str(slot.get("start_time") or "")
        end_t = str(slot.get("end_time") or "")
        if time_in_window(current, start_t, end_t, DAYS_OF_WEEK):
            return slot
    return None


# ---------------------------------------------------------------------------
# Subprocess Helper
# ---------------------------------------------------------------------------
def _run_capture(args: Sequence[str], timeout: float = 3.0) -> Tuple[int, str, str]:
    try:
        res = subprocess.run(
            list(args),
            capture_output=True,
            text=True,
            timeout=timeout,
            check=False,
        )
        return res.returncode, res.stdout.strip(), res.stderr.strip()
    except (OSError, subprocess.SubprocessError) as exc:
        return 127, "", str(exc)


# ---------------------------------------------------------------------------
# System Probes (Triggers)
# ---------------------------------------------------------------------------
class SystemProbe:
    """
    Collects system state for all 5 VibeRoutines trigger categories.
    Caches expensive probes within a single evaluation tick so multiple routines
    don't repeatedly spawn subprocesses.
    """

    def __init__(self) -> None:
        self._tick_cache: Dict[str, Any] = {}
        self._own_pid = os.getpid()
        self._idle_provider: Optional[Callable[[], Optional[int]]] = None

    def set_idle_provider(self, provider: Optional[Callable[[], Optional[int]]]) -> None:
        self._idle_provider = provider

    def begin_tick(self) -> None:
        self._tick_cache.clear()

    # -- 1. Time Period --
    def eval_time_period(self, trigger: Dict[str, Any], now: _dt.datetime) -> Tuple[bool, str]:
        start_t = str(trigger.get("start_time") or "00:00")
        end_t = str(trigger.get("end_time") or "23:59")
        days = (
            trigger["days_of_week"]
            if "days_of_week" in trigger and trigger["days_of_week"] is not None
            else DAYS_OF_WEEK
        )
        matched = time_in_window(now, start_t, end_t, days)
        return matched, f"{start_t}–{end_t}"

    # -- 2. App Running / Focused --
    def list_running_processes(self) -> List[Tuple[int, str, str]]:
        cached = self._tick_cache.get("processes")
        if cached is not None:
            return cached

        procs: List[Tuple[int, str, str]] = []
        proc_root = Path("/proc")
        if proc_root.exists():
            for entry in proc_root.iterdir():
                if not entry.name.isdigit():
                    continue
                pid = int(entry.name)
                if pid == self._own_pid:
                    continue
                try:
                    comm = (entry / "comm").read_text(encoding="utf-8", errors="ignore").strip()
                    raw_cmd = (entry / "cmdline").read_bytes()
                    cmdline = " ".join(p.decode("utf-8", errors="ignore") for p in raw_cmd.split(b"\x00") if p)
                    procs.append((pid, comm, cmdline))
                except OSError:
                    continue
        elif psutil is not None:
            for p in psutil.process_iter(["pid", "name", "cmdline"]):
                try:
                    if p.info["pid"] == self._own_pid:
                        continue
                    procs.append(
                        (
                            int(p.info["pid"]),
                            str(p.info.get("name") or ""),
                            " ".join(p.info.get("cmdline") or []),
                        )
                    )
                except Exception:
                    continue

        self._tick_cache["processes"] = procs
        return procs

    def get_focused_window(self) -> Tuple[str, str]:
        """
        Return `(resource_class, caption)` of the active KDE Plasma 6 Wayland window.
        Tier 1: `kdotool` (fast, zero-script).
        Tier 2: KWin D-Bus `org.kde.KWin.activeWindow` / KWin Scripting fallback.
        """
        cached = self._tick_cache.get("focused_window")
        if cached is not None:
            return cached

        res_class = ""
        caption = ""

        # Tier 1: kdotool
        if shutil.which("kdotool"):
            rc, win_id, _ = _run_capture(["kdotool", "getactivewindow"], timeout=1.5)
            if rc == 0 and win_id:
                _, cls_out, _ = _run_capture(["kdotool", "getwindowclassname", win_id], timeout=1.5)
                _, cap_out, _ = _run_capture(["kdotool", "getwindowname", win_id], timeout=1.5)
                res_class = cls_out.strip()
                caption = cap_out.strip()
                self._tick_cache["focused_window"] = (res_class, caption)
                return res_class, caption

        # Tier 2: KWin D-Bus scripting probe (lightweight journal/stdout-free or supportInformation fallback)
        # Note: KDE Plasma 6 exposes active window info cleanly via KWin Scripting or kdotool.
        # Check VibeWatch daemon status if present as a zero-overhead bonus source on the same machine,
        # otherwise fall back to KWin D-Bus query if available.
        qdbus = shutil.which("qdbus6") or shutil.which("qdbus")
        if qdbus:
            # Try reading supportInformation or activeWindow only if lightweight; avoid blocking.
            # Check if VibeWatch's live daemon status file has a fresh active window (< 6s old).
            vw_status = Path(os.environ.get("XDG_DATA_HOME", Path.home() / ".local" / "share")) / "vibewatch" / "daemon_status.json"
            if vw_status.exists():
                try:
                    data = json.loads(vw_status.read_text(encoding="utf-8"))
                    if (time.time() - float(data.get("updated_ts", 0))) < 6.0:
                        res_class = str(data.get("active_app") or "")
                        caption = str(data.get("window_title") or "")
                        if res_class or caption:
                            self._tick_cache["focused_window"] = (res_class, caption)
                            return res_class, caption
                except (OSError, ValueError, json.JSONDecodeError):
                    pass

        self._tick_cache["focused_window"] = (res_class, caption)
        return res_class, caption

    def eval_app_state(self, trigger: Dict[str, Any]) -> Tuple[bool, str]:
        match_type = str(trigger.get("match_type") or "running").lower()
        app_query = str(trigger.get("app_name") or "").strip().lower()
        title_query = str(trigger.get("window_title") or "").strip().lower()
        if not app_query and not title_query:
            return False, "empty app filter"

        if match_type == "focused":
            res_class, caption = self.get_focused_window()
            cls_ok = (not app_query) or (app_query in res_class.lower())
            cap_ok = (not title_query) or (title_query in caption.lower())
            matched = bool((res_class or caption) and cls_ok and cap_ok)
            return matched, f"focused={res_class or 'none'}"

        # Default: running process check (/proc/<pid>/comm & cmdline)
        for pid, comm, cmdline in self.list_running_processes():
            comm_l = comm.lower()
            cmd_l = cmdline.lower()
            if app_query and (app_query == comm_l or app_query in comm_l or re.search(rf"(?:^|/|\s){re.escape(app_query)}(?:\s|$)", cmd_l)):
                return True, f"running:{comm} (pid {pid})"
        return False, f"not running:{app_query}"

    # -- 3. USB / External Drive Connected --
    def list_mounted_volumes(self) -> List[str]:
        cached = self._tick_cache.get("volumes")
        if cached is not None:
            return cached

        volumes: List[str] = []
        user = os.environ.get("USER") or Path.home().name
        for base in (Path(f"/run/media/{user}"), Path(f"/media/{user}"), Path("/media")):
            if base.exists() and base.is_dir():
                try:
                    for child in base.iterdir():
                        if child.is_dir():
                            volumes.append(child.name)
                except OSError:
                    pass
        # Also inspect /proc/mounts for /run/media/ or /media/
        try:
            for line in Path("/proc/mounts").read_text(encoding="utf-8", errors="ignore").splitlines():
                parts = line.split()
                if len(parts) >= 2:
                    mnt = parts[1].replace("\\040", " ")
                    if "/run/media/" in mnt or "/media/" in mnt:
                        name = Path(mnt).name
                        if name and name not in volumes:
                            volumes.append(name)
        except OSError:
            pass

        self._tick_cache["volumes"] = volumes
        return volumes

    def list_usb_hardware(self) -> List[str]:
        cached = self._tick_cache.get("usb_hardware")
        if cached is not None:
            return cached

        entries: List[str] = []
        if pyudev is not None:
            try:
                ctx = pyudev.Context()
                for dev in ctx.list_devices(subsystem="usb"):
                    parts = [
                        dev.get("ID_VENDOR_FROM_DATABASE", ""),
                        dev.get("ID_MODEL_FROM_DATABASE", ""),
                        dev.get("ID_VENDOR", ""),
                        dev.get("ID_MODEL", ""),
                        dev.get("ID_SERIAL", ""),
                    ]
                    desc = " ".join(p for p in parts if p).strip()
                    if desc and desc not in entries:
                        entries.append(desc)
            except Exception:
                pass

        if not entries and shutil.which("lsusb"):
            rc, out, _ = _run_capture(["lsusb"], timeout=2.0)
            if rc == 0 and out:
                entries.extend(line.strip() for line in out.splitlines() if line.strip())

        self._tick_cache["usb_hardware"] = entries
        return entries

    def eval_usb_device(self, trigger: Dict[str, Any]) -> Tuple[bool, str]:
        match_type = str(trigger.get("match_type") or "volume").lower()
        query = str(trigger.get("value") or "").strip()
        if not query:
            return False, "empty USB query"
        q_lower = query.lower()

        if match_type in ("volume", "any"):
            for vol in self.list_mounted_volumes():
                if q_lower == vol.lower() or q_lower in vol.lower():
                    return True, f"volume:{vol}"

        if match_type in ("usb_hardware", "any"):
            for dev in self.list_usb_hardware():
                if q_lower in dev.lower():
                    return True, f"usb:{dev[:48]}"

        return False, f"not connected:{query}"

    # -- 4. Network / Bluetooth State --
    def get_active_wifi_ssid(self) -> str:
        cached = self._tick_cache.get("wifi_ssid")
        if cached is not None:
            return cached

        ssid = ""
        if shutil.which("nmcli"):
            rc, out, _ = _run_capture(["nmcli", "-t", "-f", "ACTIVE,SSID", "dev", "wifi"], timeout=2.5)
            if rc == 0:
                for line in out.splitlines():
                    if line.startswith("yes:"):
                        ssid = line.split(":", 1)[1].strip()
                        break
        self._tick_cache["wifi_ssid"] = ssid
        return ssid

    def get_tailscale_status(self) -> Tuple[bool, str]:
        cached = self._tick_cache.get("tailscale")
        if cached is not None:
            return cached

        running = False
        detail = "stopped"
        if shutil.which("tailscale"):
            rc, out, _ = _run_capture(["tailscale", "status", "--json"], timeout=2.5)
            if rc == 0 and out:
                try:
                    data = json.loads(out)
                    backend = str(data.get("BackendState") or "")
                    running = backend == "Running"
                    detail = backend.lower() or "unknown"
                except json.JSONDecodeError:
                    pass
        else:
            # Lightweight kernel interface fallback
            if Path("/sys/class/net/tailscale0").exists():
                running = True
                detail = "tailscale0"

        self._tick_cache["tailscale"] = (running, detail)
        return running, detail

    def list_connected_bluetooth(self) -> List[str]:
        cached = self._tick_cache.get("bluetooth")
        if cached is not None:
            return cached

        devices: List[str] = []
        if shutil.which("bluetoothctl"):
            rc, out, _ = _run_capture(["bluetoothctl", "devices", "Connected"], timeout=2.5)
            if rc == 0 and out:
                for line in out.splitlines():
                    # Format: Device AA:BB:CC:DD:EE:FF Device Name
                    m = re.match(r"^Device\s+([0-9A-Fa-f:]+)\s*(.*)$", line.strip())
                    if m:
                        mac, name = m.group(1), m.group(2).strip()
                        devices.append(f"{name} ({mac})" if name else mac)
            else:
                # Fallback to `bluetoothctl info` for currently connected primary device
                rc2, out2, _ = _run_capture(["bluetoothctl", "info"], timeout=2.5)
                if rc2 == 0 and "Connected: yes" in out2:
                    name_m = re.search(r"Name:\s*(.+)", out2)
                    if name_m:
                        devices.append(name_m.group(1).strip())

        self._tick_cache["bluetooth"] = devices
        return devices

    def eval_network_bluetooth(self, trigger: Dict[str, Any]) -> Tuple[bool, str]:
        kind = str(trigger.get("kind") or "wifi_ssid").lower()
        query = str(trigger.get("value") or "").strip().lower()

        if kind == "wifi_ssid":
            ssid = self.get_active_wifi_ssid()
            if not ssid:
                return False, "wifi:disconnected"
            if not query or query == ssid.lower() or query in ssid.lower():
                return True, f"wifi:{ssid}"
            return False, f"wifi:{ssid}"

        if kind == "tailscale":
            running, detail = self.get_tailscale_status()
            if not running:
                return False, f"tailscale:{detail}"
            return True, f"tailscale:{detail}"

        if kind == "bluetooth":
            connected = self.list_connected_bluetooth()
            if not connected:
                return False, "bt:none"
            if not query:
                return True, f"bt:{connected[0]}"
            for dev in connected:
                if query in dev.lower():
                    return True, f"bt:{dev}"
            return False, "bt:unmatched"

        return False, f"unknown kind:{kind}"

    # -- 5. System Event / Idle --
    def get_session_idle_ms(self) -> int:
        cached = self._tick_cache.get("idle_ms")
        if cached is not None:
            return cached

        if self._idle_provider is not None:
            provided = self._idle_provider()
            if provided is not None:
                idle_ms = max(0, int(provided))
                self._tick_cache["idle_ms"] = idle_ms
                return idle_ms

        idle_ms = 0
        qdbus = shutil.which("qdbus6") or shutil.which("qdbus")
        if qdbus:
            rc, out, _ = _run_capture(
                [qdbus, "org.freedesktop.ScreenSaver", "/ScreenSaver", "org.freedesktop.ScreenSaver.GetSessionIdleTime"],
                timeout=1.5,
            )
            if rc == 0 and out.strip().isdigit():
                idle_ms = int(out.strip())
        elif shutil.which("gdbus"):
            rc, out, _ = _run_capture(
                [
                    "gdbus", "call", "--session",
                    "--dest", "org.freedesktop.ScreenSaver",
                    "--object-path", "/ScreenSaver",
                    "--method", "org.freedesktop.ScreenSaver.GetSessionIdleTime",
                ],
                timeout=1.5,
            )
            m = re.search(r"(\d+)", out)
            if rc == 0 and m:
                idle_ms = int(m.group(1))

        # Fallback: systemd-logind session IdleHint / IdleSinceHintMonotonic
        if idle_ms == 0 and shutil.which("loginctl"):
            rc, out, _ = _run_capture(
                ["loginctl", "show-session", "auto", "-p", "IdleHint", "-p", "IdleSinceHintMonotonic"],
                timeout=1.5,
            )
            if rc == 0 and out:
                kv: Dict[str, str] = {}
                for line in out.splitlines():
                    if "=" in line:
                        k, v = line.split("=", 1)
                        kv[k.strip()] = v.strip()
                if kv.get("IdleHint", "").lower() == "yes":
                    since_us_str = kv.get("IdleSinceHintMonotonic", "0")
                    if since_us_str.isdigit() and int(since_us_str) > 0:
                        now_us = time.monotonic() * 1_000_000.0
                        idle_ms = max(0, int((now_us - int(since_us_str)) / 1000.0))

        self._tick_cache["idle_ms"] = idle_ms
        return idle_ms

    def eval_system_event(
        self,
        trigger: Dict[str, Any],
        event_flags: Optional[Dict[str, bool]] = None,
    ) -> Tuple[bool, str]:
        event = str(trigger.get("event") or "idle").lower()
        flags = event_flags or {}

        if event == "startup":
            matched = bool(flags.get("startup", False))
            return matched, "event:startup"

        if event == "wake":
            matched = bool(flags.get("wake", False))
            return matched, "event:wake"

        if event == "idle":
            threshold_min = max(1, int(trigger.get("idle_minutes") or 5))
            idle_ms = self.get_session_idle_ms()
            idle_sec = idle_ms / 1000.0
            matched = idle_sec >= (threshold_min * 60)
            return matched, f"idle:{int(idle_sec)}s/{threshold_min}m"

        return False, f"unknown event:{event}"

    def evaluate_trigger(
        self,
        trigger: Dict[str, Any],
        now: _dt.datetime,
        event_flags: Optional[Dict[str, bool]] = None,
    ) -> Tuple[bool, str]:
        ttype = str(trigger.get("type") or "")
        if ttype == "time_period":
            return self.eval_time_period(trigger, now)
        if ttype == "app_state":
            return self.eval_app_state(trigger)
        if ttype == "usb_device":
            return self.eval_usb_device(trigger)
        if ttype == "network_bluetooth":
            return self.eval_network_bluetooth(trigger)
        if ttype == "system_event":
            return self.eval_system_event(trigger, event_flags=event_flags)
        return False, f"unsupported:{ttype}"


# ---------------------------------------------------------------------------
# Action Executor (Effects + State Capture + Revert)
# ---------------------------------------------------------------------------
_DND_HELPER_SCRIPT = """
import signal, sys, time
try:
    from PyQt6.QtCore import QCoreApplication
    from PyQt6.QtDBus import QDBusConnection, QDBusMessage
    app = QCoreApplication([])
    bus = QDBusConnection.sessionBus()
    msg = QDBusMessage.createMethodCall(
        "org.freedesktop.Notifications",
        "/org/freedesktop/Notifications",
        "org.freedesktop.Notifications",
        "Inhibit",
    )
    msg.setArguments(["viberoutines", sys.argv[1] if len(sys.argv) > 1 else "VibeRoutines DND", {}])
    reply = bus.call(msg)
    if reply.type() == QDBusMessage.MessageType.ErrorMessage:
        sys.exit(1)
    args = reply.arguments()
    if not args or not isinstance(args[0], int) or isinstance(args[0], bool) or args[0] <= 0:
        sys.exit(1)
    cookie = args[0]
    def _cleanup(*_args):
        if cookie:
            un = QDBusMessage.createMethodCall(
                "org.freedesktop.Notifications",
                "/org/freedesktop/Notifications",
                "org.freedesktop.Notifications",
                "UnInhibit",
            )
            un.setArguments([cookie])
            bus.call(un)
        sys.exit(0)
    signal.signal(signal.SIGTERM, _cleanup)
    signal.signal(signal.SIGINT, _cleanup)
    while True:
        time.sleep(1.0)
except Exception:
    sys.exit(1)
"""


class ActionExecutor:
    """Executes VibeRoutines actions and captures/restores system state."""

    # -- 1. External Monitor Brightness (ddcutil) --
    def get_monitor_brightness(self, bus: Optional[int] = None) -> Optional[int]:
        if not shutil.which("ddcutil"):
            return None
        cmd = ["ddcutil", "getvcp", "10", "-t"]
        if bus is not None:
            cmd.extend(["--bus", str(int(bus))])
        rc, out, _ = _run_capture(cmd, timeout=5.0)
        if rc != 0 or not out:
            return None
        # Terse output: "VCP 10 C 50 100"
        m = re.search(r"VCP\s+10\s+\w+\s+(\d+)\s+(\d+)", out)
        if m:
            cur, max_val = int(m.group(1)), int(m.group(2))
            if max_val > 0 and max_val != 100:
                return round((cur / max_val) * 100)
            return cur
        return None

    def set_monitor_brightness(self, brightness: int, bus: Optional[int] = None) -> Tuple[bool, str]:
        target = max(0, min(100, int(brightness)))
        if not shutil.which("ddcutil"):
            return False, "ddcutil not installed"
        cmd = ["ddcutil", "setvcp", "10", str(target)]
        if bus is not None:
            cmd.extend(["--bus", str(int(bus))])
        rc, out, err = _run_capture(cmd, timeout=6.0)
        if rc == 0:
            bus_tag = f" --bus {bus}" if bus is not None else ""
            return True, f"ddcutil setvcp 10 {target}{bus_tag}"
        return False, f"ddcutil failed ({rc}): {err or out}"

    # -- 2. Keep Screen / System Awake (systemd-inhibit) --
    def start_keep_awake(self, what: str = "idle:sleep", why: str = "VibeRoutines") -> Tuple[Optional[subprocess.Popen], str]:
        if not shutil.which("systemd-inhibit"):
            return None, "systemd-inhibit not found"
        safe_what = what if what in ("idle", "sleep", "idle:sleep", "handle-lid-switch") else "idle:sleep"
        cmd = [
            "systemd-inhibit",
            f"--what={safe_what}",
            "--who=VibeRoutines",
            f"--why={why or 'VibeRoutines routine active'}",
            "--mode=block",
            "sleep",
            "infinity",
        ]
        try:
            proc = subprocess.Popen(
                cmd,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                start_new_session=True,
            )
            return proc, f"systemd-inhibit --what={safe_what} (pid {proc.pid})"
        except OSError as exc:
            return None, f"systemd-inhibit error: {exc}"

    # -- 3. Audio Volume & Mute (wpctl / pactl) --
    def get_audio_state(self, sink: str = "@DEFAULT_AUDIO_SINK@") -> Optional[Dict[str, Any]]:
        if shutil.which("wpctl"):
            rc, out, _ = _run_capture(["wpctl", "get-volume", sink], timeout=2.0)
            if rc == 0 and out:
                m = re.search(r"Volume:\s*([0-9.]+)", out)
                if m:
                    pct = round(float(m.group(1)) * 100)
                    muted = "[MUTED]" in out.upper()
                    return {"backend": "wpctl", "sink": sink, "volume": pct, "muted": muted}
        if shutil.which("pactl"):
            pa_sink = "@DEFAULT_SINK@" if sink == "@DEFAULT_AUDIO_SINK@" else sink
            rc1, out1, _ = _run_capture(["pactl", "get-sink-volume", pa_sink], timeout=2.0)
            rc2, out2, _ = _run_capture(["pactl", "get-sink-mute", pa_sink], timeout=2.0)
            m = re.search(r"(\d+)%", out1)
            if rc1 == 0 and m:
                muted = "yes" in out2.lower() if rc2 == 0 else False
                return {"backend": "pactl", "sink": pa_sink, "volume": int(m.group(1)), "muted": muted}
        return None

    def set_audio_state(
        self,
        volume: Optional[int] = None,
        mute: str = "unchanged",
        sink: str = "@DEFAULT_AUDIO_SINK@",
    ) -> Tuple[bool, str]:
        notes: List[str] = []
        if shutil.which("wpctl"):
            if volume is not None:
                v = max(0, min(150, int(volume)))
                rc, _, err = _run_capture(["wpctl", "set-volume", sink, f"{v}%"], timeout=2.0)
                if rc != 0:
                    return False, f"wpctl set-volume failed: {err}"
                notes.append(f"vol={v}%")
            if mute in ("mute", "unmute"):
                flag = "1" if mute == "mute" else "0"
                rc, _, err = _run_capture(["wpctl", "set-mute", sink, flag], timeout=2.0)
                if rc != 0:
                    return False, f"wpctl set-mute failed: {err}"
                notes.append(mute)
            return True, "wpctl " + ", ".join(notes or ["no-op"])

        if shutil.which("pactl"):
            pa_sink = "@DEFAULT_SINK@" if sink == "@DEFAULT_AUDIO_SINK@" else sink
            if volume is not None:
                v = max(0, min(150, int(volume)))
                rc, _, err = _run_capture(["pactl", "set-sink-volume", pa_sink, f"{v}%"], timeout=2.0)
                if rc != 0:
                    return False, f"pactl set-sink-volume failed: {err}"
                notes.append(f"vol={v}%")
            if mute in ("mute", "unmute"):
                flag = "1" if mute == "mute" else "0"
                rc, _, err = _run_capture(["pactl", "set-sink-mute", pa_sink, flag], timeout=2.0)
                if rc != 0:
                    return False, f"pactl set-sink-mute failed: {err}"
                notes.append(mute)
            return True, "pactl " + ", ".join(notes or ["no-op"])

        return False, "neither wpctl nor pactl installed"

    # -- 4. KDE Plasma Do Not Disturb & Power Profile --
    def get_power_profile(self) -> Optional[str]:
        if not shutil.which("powerprofilesctl"):
            return None
        rc, out, _ = _run_capture(["powerprofilesctl", "get"], timeout=2.0)
        return out.strip() if rc == 0 and out.strip() else None

    def set_power_profile(self, profile: str) -> Tuple[bool, str]:
        if profile not in ("power-saver", "balanced", "performance"):
            return False, f"invalid power profile: {profile}"
        if not shutil.which("powerprofilesctl"):
            return False, "powerprofilesctl not installed"
        rc, out, err = _run_capture(["powerprofilesctl", "set", profile], timeout=2.0)
        if rc == 0:
            return True, f"powerprofilesctl set {profile}"
        return False, f"powerprofilesctl failed: {err or out}"

    def get_plasma_dnd(self) -> Optional[bool]:
        qdbus = shutil.which("qdbus6") or shutil.which("qdbus")
        if qdbus:
            rc, out, _ = _run_capture(
                [qdbus, "org.freedesktop.Notifications", "/org/freedesktop/Notifications", "org.freedesktop.Notifications.Inhibited"],
                timeout=1.5,
            )
            if rc == 0:
                return out.strip().lower() == "true"
        return None

    def start_plasma_dnd(self, reason: str = "VibeRoutines Do Not Disturb") -> Tuple[Optional[subprocess.Popen], str]:
        """Hold KDE Plasma 6 DND via persistent D-Bus org.freedesktop.Notifications.Inhibit."""
        try:
            proc = subprocess.Popen(
                [sys.executable, "-c", _DND_HELPER_SCRIPT, reason],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                start_new_session=True,
            )
            return proc, f"Plasma DND inhibited (pid {proc.pid})"
        except OSError as exc:
            return None, f"Plasma DND helper failed: {exc}"

    # -- 5. Launch App / Run Shell Command --
    def run_shell_command(
        self,
        command: str,
        working_dir: str = "",
        reap: bool = True,
    ) -> Tuple[Optional[subprocess.Popen], str]:
        cmd = str(command or "").strip()
        if not cmd:
            return None, "empty command"
        expanded_cwd: Optional[str] = None
        if working_dir:
            cwd_path = Path(os.path.expandvars(os.path.expanduser(working_dir)))
            if cwd_path.exists() and cwd_path.is_dir():
                expanded_cwd = str(cwd_path)
        try:
            proc = subprocess.Popen(
                cmd,
                shell=True,
                cwd=expanded_cwd,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                start_new_session=True,
            )
            if reap:
                threading.Thread(
                    target=proc.wait,
                    name="viberoutines-reaper",
                    daemon=True,
                ).start()
            return proc, f"launched `{cmd}` (pid {proc.pid})"
        except OSError as exc:
            return None, f"command failed `{cmd}`: {exc}"

    # -- Clean Process / Process-Group Termination --
    def terminate_process(self, proc: subprocess.Popen, kill_group: bool = True) -> None:
        if proc.poll() is not None:
            return
        try:
            if kill_group:
                pgid = os.getpgid(proc.pid)
                os.killpg(pgid, signal.SIGTERM)
            else:
                proc.terminate()
        except OSError:
            return
        try:
            proc.wait(timeout=2.5)
        except subprocess.TimeoutExpired:
            try:
                if kill_group:
                    os.killpg(os.getpgid(proc.pid), signal.SIGKILL)
                else:
                    proc.kill()
            except OSError:
                pass
            try:
                proc.wait(timeout=1.0)
            except (subprocess.TimeoutExpired, OSError):
                pass


# ---------------------------------------------------------------------------
# Runtime State & Stateful Routine Engine
# ---------------------------------------------------------------------------
@dataclass
class RoutineRuntime:
    active: bool = False
    active_since: Optional[float] = None
    active_slot_key: Optional[str] = None
    matched_summary: str = ""
    saved_state: Dict[str, Any] = field(default_factory=dict)
    inhibit_procs: List[subprocess.Popen] = field(default_factory=list)
    dnd_procs: List[subprocess.Popen] = field(default_factory=list)
    spawned_procs: List[subprocess.Popen] = field(default_factory=list)
    last_error: str = ""


class RoutineEngine:
    """
    Stateful evaluation engine implementing:
      If (triggers) -> Then (actions + schedule steps) -> When Routine Ends (revert / custom).
    """

    def __init__(
        self,
        store: Optional[RoutineStore] = None,
        logger: Optional[HistoryLogger] = None,
        probe: Optional[SystemProbe] = None,
        executor: Optional[ActionExecutor] = None,
        state_path: Path = DEFAULT_STATE_PATH,
    ) -> None:
        self.store = store or RoutineStore()
        self.logger = logger or HistoryLogger()
        self.probe = probe or SystemProbe()
        self.executor = executor or ActionExecutor()
        self.state_path = Path(state_path)
        self.runtimes: Dict[str, RoutineRuntime] = {}
        self._last_written_snapshot: Optional[Dict[str, Any]] = None
        self._last_state_write_mono: float = 0.0
        self._state_heartbeat_interval: float = 8.0
        self.store.load()

    def _runtime(self, routine_id: str) -> RoutineRuntime:
        if routine_id not in self.runtimes:
            self.runtimes[routine_id] = RoutineRuntime()
        return self.runtimes[routine_id]

    def evaluate_triggers(
        self,
        routine: Dict[str, Any],
        now: _dt.datetime,
        event_flags: Optional[Dict[str, bool]] = None,
    ) -> Tuple[bool, str]:
        triggers = routine.get("triggers") or []
        if not triggers:
            return False, "no triggers"
        results: List[Tuple[bool, str]] = [
            self.probe.evaluate_trigger(t, now, event_flags=event_flags) for t in triggers
        ]
        match_mode = str(routine.get("match_mode") or "ALL").upper()
        if match_mode == "ANY":
            matched = any(ok for ok, _ in results)
            matched_notes = [note for ok, note in results if ok]
        else:
            matched = all(ok for ok, _ in results)
            matched_notes = [note for ok, note in results if ok]
        return matched, ", ".join(matched_notes)

    def _compute_schedule_signature(
        self,
        routine: Dict[str, Any],
        now: _dt.datetime,
    ) -> Optional[str]:
        parts: List[str] = []
        for idx, action in enumerate(routine.get("actions") or []):
            if action.get("type") == "ddcutil_brightness" and action.get("mode") == "schedule":
                slot = active_schedule_slot(action.get("schedule") or [], now=now)
                if slot:
                    parts.append(f"{idx}:{slot.get('start_time')}-{slot.get('end_time')}={slot.get('brightness')}")
                else:
                    parts.append(f"{idx}:none")
        return "|".join(parts) if parts else None

    @staticmethod
    def _is_oneshot_only_routine(routine: Dict[str, Any]) -> bool:
        """Return True if all triggers are one-shot system events (startup / wake)."""
        triggers = routine.get("triggers") or []
        if not triggers:
            return False
        return all(
            str(t.get("type") or "") == "system_event"
            and str(t.get("event") or "").lower() in ("startup", "wake")
            for t in triggers
        )

    def _execute_action(
        self,
        routine: Dict[str, Any],
        action: Dict[str, Any],
        rt: RoutineRuntime,
        now: _dt.datetime,
        capture_state: bool = True,
        test_mode: bool = False,
        allow_persistent: bool = True,
    ) -> str:
        atype = str(action.get("type") or "")

        if atype == "ddcutil_brightness":
            bus = action.get("bus")
            bus_int = int(bus) if bus not in (None, "") else None
            if action.get("mode") == "schedule":
                slot = active_schedule_slot(action.get("schedule") or [], now=now)
                if not slot:
                    return "brightness schedule: no active window"
                target = int(slot.get("brightness", 50))
                slot_label = f" (window {slot.get('start_time')}–{slot.get('end_time')})"
            else:
                target = int(action.get("brightness", 50))
                slot_label = ""

            key = f"brightness_bus_{bus_int}"
            if capture_state and key not in rt.saved_state:
                prev = self.executor.get_monitor_brightness(bus=bus_int)
                if prev is not None:
                    rt.saved_state[key] = {"bus": bus_int, "brightness": prev}

            ok, msg = self.executor.set_monitor_brightness(target, bus=bus_int)
            if not ok:
                rt.last_error = msg
            return f"{msg}{slot_label}"

        if atype == "keep_awake":
            what = str(action.get("what") or "idle:sleep")
            why = str(action.get("why") or f"{routine['name']} active")
            if test_mode:
                return f"keep_awake verified ({what})"
            if not allow_persistent:
                return f"keep_awake skipped on exit ({what})"
            proc, msg = self.executor.start_keep_awake(what=what, why=why)
            if proc is not None:
                rt.inhibit_procs.append(proc)
            else:
                rt.last_error = msg
            return msg

        if atype == "audio_volume":
            sink = str(action.get("sink") or "@DEFAULT_AUDIO_SINK@")
            key = f"audio_{sink}"
            if capture_state and key not in rt.saved_state:
                prev_audio = self.executor.get_audio_state(sink=sink)
                if prev_audio is not None:
                    rt.saved_state[key] = prev_audio
            vol = int(action.get("volume", 50)) if action.get("set_volume", True) else None
            mute = str(action.get("mute") or "unchanged")
            ok, msg = self.executor.set_audio_state(volume=vol, mute=mute, sink=sink)
            if not ok:
                rt.last_error = msg
            return msg

        if atype == "plasma_state":
            notes: List[str] = []
            profile = str(action.get("power_profile") or "unchanged")
            if profile != "unchanged":
                if capture_state and "power_profile" not in rt.saved_state:
                    prev_prof = self.executor.get_power_profile()
                    if prev_prof:
                        rt.saved_state["power_profile"] = prev_prof
                ok, msg = self.executor.set_power_profile(profile)
                if not ok:
                    rt.last_error = msg
                notes.append(msg)

            dnd = str(action.get("dnd") or "unchanged")
            if dnd == "on":
                if test_mode:
                    notes.append("Plasma DND verified (on)")
                elif not allow_persistent:
                    notes.append("Plasma DND on skipped on exit")
                else:
                    proc, msg = self.executor.start_plasma_dnd(reason=f"{routine['name']} active")
                    if proc is not None:
                        rt.dnd_procs.append(proc)
                    else:
                        rt.last_error = msg
                    notes.append(msg)
            elif dnd == "off":
                for p in rt.dnd_procs:
                    self.executor.terminate_process(p, kill_group=True)
                rt.dnd_procs.clear()
                notes.append("Plasma DND released")
            return "; ".join(notes) if notes else "plasma_state no-op"

        if atype == "run_command":
            cmd = str(action.get("command") or "")
            cwd = str(action.get("working_dir") or "")
            should_track = (
                bool(action.get("kill_on_exit", False))
                and not test_mode
                and allow_persistent
            )
            proc, msg = self.executor.run_shell_command(
                cmd,
                working_dir=cwd,
                reap=not should_track,
            )
            if proc is not None and should_track:
                rt.spawned_procs.append(proc)
            elif proc is None:
                rt.last_error = msg
            return msg

        return f"unknown action:{atype}"

    def _activate_routine(
        self,
        routine: Dict[str, Any],
        now: _dt.datetime,
        matched_summary: str,
    ) -> None:
        rt = self._runtime(routine["id"])
        rt.active = True
        rt.active_since = time.time()
        rt.matched_summary = matched_summary
        rt.last_error = ""
        rt.saved_state.clear()
        rt.active_slot_key = self._compute_schedule_signature(routine, now)

        action_notes: List[str] = []
        for action in routine.get("actions") or []:
            note = self._execute_action(routine, action, rt, now, capture_state=True, test_mode=False)
            action_notes.append(note)

        summary = "; ".join(action_notes) if action_notes else "no actions"
        self.logger.log("ACTIVATED", routine["name"], f"If({matched_summary}) -> {summary}")

    def _apply_schedule_step_change(
        self,
        routine: Dict[str, Any],
        now: _dt.datetime,
        new_sig: str,
    ) -> None:
        rt = self._runtime(routine["id"])
        rt.active_slot_key = new_sig
        step_notes: List[str] = []
        for action in routine.get("actions") or []:
            if action.get("type") == "ddcutil_brightness" and action.get("mode") == "schedule":
                note = self._execute_action(routine, action, rt, now, capture_state=False, test_mode=False)
                step_notes.append(note)
        if step_notes:
            self.logger.log("STEP", routine["name"], "; ".join(step_notes))

    def _deactivate_routine(
        self,
        routine: Dict[str, Any],
        now: _dt.datetime,
        reason: str = "conditions cleared",
    ) -> None:
        rt = self._runtime(routine["id"])
        if not rt.active:
            return

        notes: List[str] = []

        # Always release systemd-inhibit locks, DND holds, and kill_on_exit children
        if rt.inhibit_procs:
            for proc in rt.inhibit_procs:
                self.executor.terminate_process(proc, kill_group=True)
            notes.append(f"released {len(rt.inhibit_procs)} awake lock(s)")
            rt.inhibit_procs.clear()

        if rt.dnd_procs:
            for proc in rt.dnd_procs:
                self.executor.terminate_process(proc, kill_group=True)
            notes.append("released Plasma DND")
            rt.dnd_procs.clear()

        if rt.spawned_procs:
            for proc in rt.spawned_procs:
                self.executor.terminate_process(proc, kill_group=True)
            notes.append(f"stopped {len(rt.spawned_procs)} spawned process(es)")
            rt.spawned_procs.clear()

        on_exit = routine.get("on_exit") or {"mode": "revert", "actions": []}
        exit_mode = str(on_exit.get("mode") or "revert")

        if exit_mode in ("revert", "revert_and_custom"):
            for key, val in list(rt.saved_state.items()):
                if key.startswith("brightness_bus_") and isinstance(val, dict):
                    ok, msg = self.executor.set_monitor_brightness(val["brightness"], bus=val.get("bus"))
                    notes.append(f"reverted {msg}" if ok else f"revert failed: {msg}")
                elif key.startswith("audio_") and isinstance(val, dict):
                    mute_str = "mute" if val.get("muted") else "unmute"
                    ok, msg = self.executor.set_audio_state(
                        volume=val.get("volume"),
                        mute=mute_str,
                        sink=val.get("sink", "@DEFAULT_AUDIO_SINK@"),
                    )
                    notes.append(f"reverted {msg}" if ok else f"revert failed: {msg}")
                elif key == "power_profile" and isinstance(val, str):
                    ok, msg = self.executor.set_power_profile(val)
                    notes.append(f"reverted {msg}" if ok else f"revert failed: {msg}")

        if exit_mode in ("custom", "revert_and_custom"):
            for exit_action in on_exit.get("actions") or []:
                note = self._execute_action(
                    routine,
                    exit_action,
                    rt,
                    now,
                    capture_state=False,
                    test_mode=False,
                    allow_persistent=False,
                )
                notes.append(f"exit: {note}")

        rt.saved_state.clear()
        rt.active = False
        rt.active_since = None
        rt.active_slot_key = None
        rt.matched_summary = ""

        level = "REVERTED" if exit_mode in ("revert", "revert_and_custom") else "DEACTIVATED"
        detail = "; ".join(notes) if notes else reason
        self.logger.log(level, routine["name"], f"({reason}) -> {detail}")

    def trigger_routine_once(self, routine_id: str, now: Optional[_dt.datetime] = None) -> Tuple[bool, str]:
        """Manual 'Run Now / Test Once' execution without leaking persistent locks."""
        current = now or _dt.datetime.now()
        target = next((r for r in self.store.routines if r["id"] == routine_id), None)
        if target is None:
            return False, f"routine '{routine_id}' not found"
        temp_rt = RoutineRuntime()
        notes: List[str] = []
        for action in target.get("actions") or []:
            note = self._execute_action(target, action, temp_rt, current, capture_state=False, test_mode=True)
            notes.append(note)
        summary = "; ".join(notes) if notes else "no actions"
        self.logger.log("MANUAL", target["name"], f"Run Now -> {summary}")
        return True, summary

    def evaluate_once(
        self,
        now: Optional[_dt.datetime] = None,
        event_flags: Optional[Dict[str, bool]] = None,
        write_state: bool = True,
    ) -> Dict[str, Any]:
        """Run one full evaluation cycle across all routines."""
        current = now or _dt.datetime.now()
        self.store.reload_if_changed()
        self.probe.begin_tick()

        known_ids = {r["id"] for r in self.store.routines}
        # Cleanly deactivate any previously active routine that was removed from routines.json
        for rid, rt in list(self.runtimes.items()):
            if rid not in known_ids and rt.active:
                self._deactivate_routine(
                    {"id": rid, "name": rid, "on_exit": {"mode": "revert", "actions": []}},
                    current,
                    reason="routine deleted",
                )
                del self.runtimes[rid]

        for routine in self.store.routines:
            rid = routine["id"]
            rt = self._runtime(rid)
            if not routine.get("enabled", False):
                if rt.active:
                    self._deactivate_routine(routine, current, reason="routine disabled")
                continue

            matched, matched_summary = self.evaluate_triggers(routine, current, event_flags=event_flags)
            if matched and not rt.active:
                self._activate_routine(routine, current, matched_summary)
            elif matched and rt.active:
                rt.matched_summary = matched_summary
                new_sig = self._compute_schedule_signature(routine, current)
                if new_sig is not None and new_sig != rt.active_slot_key:
                    self._apply_schedule_step_change(routine, current, new_sig)
            elif not matched and rt.active:
                if self._is_oneshot_only_routine(routine):
                    new_sig = self._compute_schedule_signature(routine, current)
                    if new_sig is not None and new_sig != rt.active_slot_key:
                        self._apply_schedule_step_change(routine, current, new_sig)
                else:
                    self._deactivate_routine(routine, current, reason="trigger ended")

        active_map: Dict[str, Dict[str, Any]] = {}
        for routine in self.store.routines:
            rid = routine["id"]
            rt = self.runtimes.get(rid)
            if rt and rt.active:
                active_map[rid] = {
                    "name": routine["name"],
                    "active_since": rt.active_since,
                    "matched": rt.matched_summary,
                    "slot": rt.active_slot_key or "",
                    "last_error": rt.last_error,
                }

        snapshot = {
            "active_routines": active_map,
            "active_count": len(active_map),
            "routine_count": len(self.store.routines),
        }
        if write_state:
            now_mono = time.monotonic()
            state_changed = snapshot != self._last_written_snapshot
            heartbeat_due = (now_mono - self._last_state_write_mono) >= self._state_heartbeat_interval
            if state_changed or heartbeat_due or not self.state_path.exists():
                write_daemon_state(snapshot, path=self.state_path)
                self._last_written_snapshot = copy.deepcopy(snapshot)
                self._last_state_write_mono = now_mono
        return snapshot

    def shutdown(self) -> None:
        now = _dt.datetime.now()
        for rt in self.runtimes.values():
            # Release locks and kill_on_exit children across all runtimes regardless of rt.active
            for proc in rt.inhibit_procs:
                self.executor.terminate_process(proc, kill_group=True)
            rt.inhibit_procs.clear()
            for proc in rt.dnd_procs:
                self.executor.terminate_process(proc, kill_group=True)
            rt.dnd_procs.clear()
            for proc in rt.spawned_procs:
                self.executor.terminate_process(proc, kill_group=True)
            rt.spawned_procs.clear()
            rt.active = False
        self.logger.log("SYSTEM", APP_NAME, f"Daemon stopped cleanly at {now.strftime('%H:%M:%S')}")


# ---------------------------------------------------------------------------
# Human-Readable Summary Helpers (for UI Cards & CLI)
# ---------------------------------------------------------------------------
def summarize_trigger(trigger: Dict[str, Any]) -> str:
    ttype = trigger.get("type")
    if ttype == "time_period":
        s = trigger.get("start_time", "00:00")
        e = trigger.get("end_time", "23:59")
        days = (
            trigger["days_of_week"]
            if "days_of_week" in trigger and trigger["days_of_week"] is not None
            else DAYS_OF_WEEK
        )
        if len(days) == 7:
            day_lbl = "Daily"
        elif not days:
            day_lbl = "Never"
        else:
            day_lbl = ",".join(days[:3]) + ("…" if len(days) > 3 else "")
        return f"{s}–{e} · {day_lbl}"
    if ttype == "app_state":
        mode = "Focused" if trigger.get("match_type") == "focused" else "Running"
        name = trigger.get("app_name") or trigger.get("window_title") or "app"
        return f"{mode}: {name}"
    if ttype == "usb_device":
        kind = "Vol" if trigger.get("match_type") == "volume" else "USB"
        return f"{kind}: {trigger.get('value') or '?'}"
    if ttype == "network_bluetooth":
        kind = trigger.get("kind", "wifi_ssid")
        val = trigger.get("value") or "any"
        labels = {"wifi_ssid": "Wi-Fi", "tailscale": "Tailscale", "bluetooth": "BT"}
        return f"{labels.get(kind, kind)}: {val}"
    if ttype == "system_event":
        ev = trigger.get("event", "idle")
        if ev == "idle":
            return f"Idle ≥ {trigger.get('idle_minutes', 5)}m"
        return f"On {ev}"
    return str(ttype or "Condition")


def summarize_action(action: Dict[str, Any], now: Optional[_dt.datetime] = None) -> str:
    atype = action.get("type")
    if atype == "ddcutil_brightness":
        if action.get("mode") == "schedule":
            sched = action.get("schedule") or []
            slot = active_schedule_slot(sched, now=now)
            cur = f" · now {slot['brightness']}%" if slot else ""
            return f"Brightness ({len(sched)} steps{cur})"
        return f"Brightness {action.get('brightness', 50)}%"
    if atype == "keep_awake":
        return f"Keep Awake ({action.get('what', 'idle:sleep')})"
    if atype == "audio_volume":
        parts = []
        if action.get("set_volume", True):
            parts.append(f"Vol {action.get('volume', 50)}%")
        if action.get("mute") in ("mute", "unmute"):
            parts.append(str(action.get("mute")).title())
        return "Audio " + (" · ".join(parts) if parts else "Unchanged")
    if atype == "plasma_state":
        parts = []
        if action.get("dnd") in ("on", "off"):
            parts.append(f"DND {action['dnd'].upper()}")
        if action.get("power_profile") not in (None, "", "unchanged"):
            parts.append(str(action["power_profile"]))
        return " · ".join(parts) if parts else "Plasma State"
    if atype == "run_command":
        cmd = str(action.get("command") or "").strip()
        if not cmd:
            return "Run Command"
        short = cmd.split()[0]
        if short == "notify-send":
            return "Desktop Notification"
        if "autoclicker" in cmd.lower():
            return "Auto-Clicker"
        if short == "dolphin":
            return "Open Dolphin"
        return short[:24]
    return str(atype or "Action")
