#!/usr/bin/env python3
"""
Scratchpad (Windows 11) — Ultra-minimalist, zero-chrome text & markdown scratchpad.

Design Aesthetic (matching the Linux, macOS, and Android Scratchpad suite):
- 100% Full-Bleed Matte Dark Canvas (#141414) or Soft Light Paper (#f2f2f0)
- Zero permanent toolbars, buttons, borders, or dividers
- Windows 11 DWM immersive dark/light title bar & matched caption color (#141414 / #f2f2f0)
- Soft Off-White Foreground (#e0e0e0) and Muted Slate Selection (#323842 with #ffffff text)
- Whisper-Quiet Metadata (#585858) in the bottom-right corner using middle-dot (·) separators
- 24px Viewport Padding around all four edges for maximum distraction-free writing space
- Crisp 2px-wide blinking cursor (1000ms cycle) and plain-text-only paste
- Pre-warmed loopback daemon (~15ms window launches), lazy secondary views, deferred fonts,
  and full $EDITOR / CLI file-argument (+LINE[,COL]) support with Ctrl+S-only saves.
"""

from __future__ import annotations

import os
import sys


def _get_app_data_dir() -> str:
    if sys.platform == "win32":
        base = os.environ.get("LOCALAPPDATA") or os.path.join(
            os.path.expanduser("~"), "AppData", "Local"
        )
    else:
        base = os.environ.get("XDG_DATA_HOME") or os.path.join(
            os.path.expanduser("~"), ".local", "share"
        )
    return os.path.join(base, "ephemeral-scratchpad")


def _get_daemon_state_path() -> str:
    data_dir = _get_app_data_dir()
    os.makedirs(data_dir, exist_ok=True)
    return os.path.join(data_dir, "daemon.json")


def _pick_windows_python_executable(script_path: str) -> str:
    """Prefer pythonw.exe so background daemon processes never flash a console window."""
    script_dir = os.path.dirname(script_path)
    candidates = [
        os.path.join(script_dir, ".venv", "Scripts", "pythonw.exe"),
        os.path.join(script_dir, ".venv", "Scripts", "python.exe"),
        os.path.join(os.path.dirname(sys.executable), "pythonw.exe"),
        os.path.join(script_dir, ".venv", "bin", "python3"),
    ]
    for cand in candidates:
        if os.path.isfile(cand):
            return cand
    return sys.executable


def _try_fast_daemon_dispatch() -> int | None:
    """Connect to a pre-warmed Scratchpad loopback daemon before importing PyQt6."""
    if __name__ != "__main__":
        return None
    argv = sys.argv[1:]
    if "--daemon" in argv or "--no-daemon" in argv:
        return None
    if os.environ.get("QT_QPA_PLATFORM") == "offscreen":
        return None
    if sys.platform == "win32":
        if os.environ.get("SSH_TTY"):
            return None
    elif not (os.environ.get("WAYLAND_DISPLAY") or os.environ.get("DISPLAY")):
        return None

    import json
    import socket
    import subprocess
    import time

    state_path = _get_daemon_state_path()

    def _is_pid_running(pid: int) -> bool:
        if pid <= 0:
            return False
        if sys.platform == "win32":
            try:
                import ctypes
                from ctypes import wintypes

                kernel32 = ctypes.windll.kernel32  # type: ignore[attr-defined]
                kernel32.OpenProcess.argtypes = [
                    wintypes.DWORD,
                    wintypes.BOOL,
                    wintypes.DWORD,
                ]
                kernel32.OpenProcess.restype = wintypes.HANDLE
                kernel32.GetExitCodeProcess.argtypes = [
                    wintypes.HANDLE,
                    ctypes.POINTER(wintypes.DWORD),
                ]
                kernel32.GetExitCodeProcess.restype = wintypes.BOOL
                kernel32.CloseHandle.argtypes = [wintypes.HANDLE]
                kernel32.CloseHandle.restype = wintypes.BOOL

                handle = kernel32.OpenProcess(0x1000, False, int(pid))
                if not handle:
                    return False
                try:
                    exit_code = wintypes.DWORD(0)
                    if kernel32.GetExitCodeProcess(handle, ctypes.byref(exit_code)):
                        return int(exit_code.value) == 259  # STILL_ACTIVE
                    return False
                finally:
                    kernel32.CloseHandle(handle)
            except Exception:
                return False
        try:
            os.kill(int(pid), 0)
            return True
        except ProcessLookupError:
            return False
        except PermissionError:
            return True
        except OSError:
            return False

    def _read_state() -> tuple[int, str] | None:
        try:
            with open(state_path, "r", encoding="utf-8") as fh:
                data = json.load(fh)
            port = int(data["port"])
            token = str(data["token"])
            raw_pid = data.get("pid")
            if raw_pid is not None and not _is_pid_running(int(raw_pid)):
                try:
                    os.unlink(state_path)
                except OSError:
                    pass
                return None
            if 1 <= port <= 65535 and token:
                return port, token
        except Exception:
            return None
        return None

    def _argv_expects_wait(args: list[str]) -> bool:
        skip_next = False
        _valued_nano_flags = {"-T", "-r", "-C", "-s", "-o", "-Q", "-X", "-Y"}
        for arg in args:
            if skip_next:
                skip_next = False
                continue
            if arg in ("--editor", "-e", "--wait"):
                return True
            if arg in _valued_nano_flags:
                skip_next = True
                continue
            if arg and not arg.startswith("-") and not arg.startswith("+"):
                return True
        return False

    def _send_command(cmd_name: str) -> int | None:
        state = _read_state()
        if state is None:
            raise OSError("daemon state unavailable")
        port, token = state
        wait_for_close = cmd_name == "open" and _argv_expects_wait(argv)
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            s.settimeout(2.0)
            try:
                s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
            except OSError:
                pass
            s.connect(("127.0.0.1", port))
            s.settimeout(None if wait_for_close else 3.0)
            payload = (
                json.dumps(
                    {"cmd": cmd_name, "token": token, "argv": argv, "cwd": os.getcwd()}
                )
                + "\n"
            )
            s.sendall(payload.encode("utf-8"))
            data = s.recv(64)
            if not data:
                return 0
            try:
                return int(data.decode("utf-8", errors="ignore").strip().splitlines()[0])
            except (ValueError, IndexError):
                return 0

    if "--stop-daemon" in argv:
        try:
            _send_command("stop")
        except OSError:
            pass
        try:
            os.unlink(state_path)
        except OSError:
            pass
        return 0

    try:
        return _send_command("open")
    except OSError:
        script_path = os.path.realpath(__file__)
        py_bin = _pick_windows_python_executable(script_path)
        popen_kwargs: dict[str, object] = {
            "stdin": subprocess.DEVNULL,
            "stdout": subprocess.DEVNULL,
            "stderr": subprocess.DEVNULL,
            "close_fds": True,
        }
        if sys.platform == "win32":
            detached = getattr(subprocess, "DETACHED_PROCESS", 0x00000008)
            new_group = getattr(subprocess, "CREATE_NEW_PROCESS_GROUP", 0x00000200)
            no_window = getattr(subprocess, "CREATE_NO_WINDOW", 0x08000000)
            popen_kwargs["creationflags"] = detached | new_group | no_window
        else:
            popen_kwargs["start_new_session"] = True

        try:
            daemon_cmd = (
                [sys.executable, "--daemon"]
                if getattr(sys, "frozen", False)
                else [py_bin, script_path, "--daemon"]
            )
            subprocess.Popen(daemon_cmd, **popen_kwargs)  # type: ignore[arg-type]
        except OSError:
            return None

        deadline = time.monotonic() + 3.0
        while time.monotonic() < deadline:
            try:
                return _send_command("open")
            except OSError:
                time.sleep(0.015)
        return None


_fast_rc = _try_fast_daemon_dispatch()
if _fast_rc is not None:
    sys.exit(_fast_rc)

import ctypes
import datetime
import gc
import hmac
import json
from pathlib import Path
import re
import secrets
import socket
import sqlite3
from dataclasses import dataclass
from typing import Any

try:
    from PyQt6.QtCore import (  # type: ignore[import-not-found,reportMissingImports]
        QEvent,
        QMimeData,
        QObject,
        QPoint,
        QRect,
        QSocketNotifier,
        Qt,
        QTimer,
        pyqtSignal,
    )
except ModuleNotFoundError:
    _base_dir = Path(__file__).resolve().parent
    _venv_dir = _base_dir / ".venv"
    _candidates = (
        _venv_dir / "Scripts" / "pythonw.exe",
        _venv_dir / "Scripts" / "python.exe",
        _venv_dir / "bin" / "python3",
    )
    if Path(sys.prefix).resolve() != _venv_dir.resolve():
        for _cand in _candidates:
            if _cand.exists():
                if sys.platform == "win32":
                    import subprocess

                    raise SystemExit(subprocess.call([str(_cand), *sys.argv]))
                os.execv(str(_cand), [str(_cand), *sys.argv])
    raise

from PyQt6.QtGui import (  # type: ignore[import-not-found,reportMissingImports]
    QColor,
    QFont,
    QFontDatabase,
    QFontMetricsF,
    QIcon,
    QKeySequence,
    QShortcut,
    QTextCharFormat,
    QTextCursor,
    QTextDocument,
    QTextOption,
)
from PyQt6.QtWidgets import (  # type: ignore[import-not-found,reportMissingImports]
    QApplication,
    QFileDialog,
    QFrame,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QMainWindow,
    QPlainTextEdit,
    QScrollArea,
    QStackedWidget,
    QTextEdit,
    QVBoxLayout,
    QWidget,
)


# ---------------------------------------------------------------------------
# Color Palettes (Exact match with DESKTOP-STYLE.md & Linux/macOS/Android)
# ---------------------------------------------------------------------------
PALETTE_DARK = {
    "canvas": "#141414",       # Matte Dark Canvas (100% flat charcoal, zero bevels/borders)
    "fg": "#e0e0e0",           # Soft Off-White Foreground
    "sel_bg": "#323842",       # Muted Slate Selection background
    "sel_fg": "#ffffff",       # Muted Slate Selection text
    "meta": "#585858",         # Whisper-Quiet Metadata (bottom-right counter & subtle labels)
    "active": "#e0e0e0",       # Crisp high-legibility active state
    "match_bg": "#242932",     # Subtle inactive find match highlight
}

PALETTE_LIGHT = {
    "canvas": "#f2f2f0",
    "fg": "#1e1e1e",
    "sel_bg": "#323842",
    "sel_fg": "#ffffff",
    "meta": "#888888",
    "active": "#141414",
    "match_bg": "#dcdcdc",
}


# ---------------------------------------------------------------------------
# Typography & Layout Constants (Windows 11 Native Paths & Font Stacks)
# ---------------------------------------------------------------------------
IS_WINDOWS = sys.platform == "win32"
APP_DIR = Path(__file__).resolve().parent
DATA_DIR = Path(_get_app_data_dir())
DB_PATH = DATA_DIR / "scratchpad.db"
ICON_CANDIDATES = ("icon.ico", "icon.png", "icon.svg")

PREFERRED_MONO_FONTS = [
    "JetBrains Mono",
    "Cascadia Mono",
    "Cascadia Code",
    "Consolas",
    "Fira Code",
    "Source Code Pro",
    "Courier New",
    "Monospace",
]

PREFERRED_SANS_FONTS = [
    "Roboto",
    "Segoe UI Variable Text",
    "Segoe UI Variable",
    "Segoe UI",
    "Inter",
    "Arial",
    "Sans Serif",
]

DEFAULT_FONT_SIZE = 13
MIN_FONT_SIZE = 8
MAX_FONT_SIZE = 48
PADDING_PX = 24
RESIZE_MARGIN_PX = 8


# ---------------------------------------------------------------------------
# Windows 11 DWM Integration (Seamless Flush Title Bar & Border Colors)
# ---------------------------------------------------------------------------
def _hex_to_colorref(hex_color: str) -> int:
    """Convert '#RRGGBB' into a Win32 COLORREF (0x00BBGGRR)."""
    h = hex_color.lstrip("#")
    if len(h) != 6:
        return 0x00141414
    r = int(h[0:2], 16)
    g = int(h[2:4], 16)
    b = int(h[4:6], 16)
    return (b << 16) | (g << 8) | r


def apply_win11_dwm_theme(hwnd: int, is_dark: bool, palette: dict[str, str]) -> bool:
    """Apply Windows 11 DWM immersive dark mode and matched caption/border color."""
    if not IS_WINDOWS or not hwnd:
        return False
    try:
        dwmapi = ctypes.windll.dwmapi  # type: ignore[attr-defined]
        DWMWA_USE_IMMERSIVE_DARK_MODE = 20
        DWMWA_BORDER_COLOR = 34
        DWMWA_CAPTION_COLOR = 35
        DWMWA_TEXT_COLOR = 36

        dark_val = ctypes.c_int(1 if is_dark else 0)
        rc = dwmapi.DwmSetWindowAttribute(
            ctypes.c_void_p(hwnd),
            ctypes.c_uint(DWMWA_USE_IMMERSIVE_DARK_MODE),
            ctypes.byref(dark_val),
            ctypes.sizeof(dark_val),
        )
        if rc != 0:
            dwmapi.DwmSetWindowAttribute(
                ctypes.c_void_p(hwnd),
                ctypes.c_uint(19),
                ctypes.byref(dark_val),
                ctypes.sizeof(dark_val),
            )

        canvas_ref = ctypes.c_uint32(_hex_to_colorref(palette["canvas"]))
        meta_ref = ctypes.c_uint32(_hex_to_colorref(palette["meta"]))
        for attr, val in (
            (DWMWA_CAPTION_COLOR, canvas_ref),
            (DWMWA_BORDER_COLOR, canvas_ref),
            (DWMWA_TEXT_COLOR, meta_ref),
        ):
            dwmapi.DwmSetWindowAttribute(
                ctypes.c_void_p(hwnd),
                ctypes.c_uint(attr),
                ctypes.byref(val),
                ctypes.sizeof(val),
            )
        return True
    except Exception:
        return False


# ---------------------------------------------------------------------------
# Data Model & SQLite Repository (Saved Notes Library & Preferences)
# ---------------------------------------------------------------------------
@dataclass
class SavedNote:
    id: int
    title: str
    content: str
    created_at: int  # epoch ms
    updated_at: int  # epoch ms
    is_pinned: bool
    word_count: int
    char_count: int


class ScratchpadRepository:
    """SQLite persistence for Saved Notes Library and typography preferences."""

    def __init__(self, db_path: Path | None = None) -> None:
        self.db_path = db_path if db_path is not None else DB_PATH
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        self._conn = sqlite3.connect(str(self.db_path), check_same_thread=False)
        self._conn.row_factory = sqlite3.Row
        self._conn.execute("PRAGMA journal_mode=WAL;")
        self._conn.execute("PRAGMA synchronous=NORMAL;")
        self._init_db()

    def _init_db(self) -> None:
        with self._conn:
            self._conn.execute(
                """
                CREATE TABLE IF NOT EXISTS notes (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    title TEXT NOT NULL,
                    content TEXT NOT NULL,
                    created_at INTEGER NOT NULL,
                    updated_at INTEGER NOT NULL,
                    is_pinned INTEGER NOT NULL DEFAULT 0,
                    word_count INTEGER NOT NULL DEFAULT 0,
                    char_count INTEGER NOT NULL DEFAULT 0
                )
                """
            )
            self._conn.execute(
                """
                CREATE TABLE IF NOT EXISTS preferences (
                    key TEXT PRIMARY KEY,
                    value TEXT NOT NULL
                )
                """
            )

    def get_pref(self, key: str, default: str = "") -> str:
        row = self._conn.execute(
            "SELECT value FROM preferences WHERE key = ?", (key,)
        ).fetchone()
        return str(row["value"]) if row else default

    def set_pref(self, key: str, value: str) -> None:
        with self._conn:
            self._conn.execute(
                "INSERT OR REPLACE INTO preferences (key, value) VALUES (?, ?)",
                (key, str(value)),
            )

    def set_prefs(self, mapping: dict[str, str]) -> None:
        """Batch update preferences in a single transaction."""
        with self._conn:
            self._conn.executemany(
                "INSERT OR REPLACE INTO preferences (key, value) VALUES (?, ?)",
                mapping.items(),
            )

    def list_notes(self, search_query: str = "") -> list[SavedNote]:
        query = search_query.strip()
        if query:
            like = f"%{query}%"
            rows = self._conn.execute(
                """
                SELECT * FROM notes
                WHERE title LIKE ? OR content LIKE ?
                ORDER BY is_pinned DESC, updated_at DESC
                """,
                (like, like),
            ).fetchall()
        else:
            rows = self._conn.execute(
                "SELECT * FROM notes ORDER BY is_pinned DESC, updated_at DESC"
            ).fetchall()
        return [
            SavedNote(
                id=int(r["id"]),
                title=str(r["title"]),
                content=str(r["content"]),
                created_at=int(r["created_at"]),
                updated_at=int(r["updated_at"]),
                is_pinned=bool(r["is_pinned"]),
                word_count=int(r["word_count"]),
                char_count=int(r["char_count"]),
            )
            for r in rows
        ]

    def upsert_note(
        self, title: str, content: str, note_id: int | None = None
    ) -> int:
        now_ms = int(datetime.datetime.now().timestamp() * 1000)
        words = len(content.split()) if content.strip() else 0
        chars = len(content)
        clean_title = title.strip() or "Untitled"

        with self._conn:
            if note_id is not None:
                cur = self._conn.execute(
                    """
                    UPDATE notes
                    SET title = ?, content = ?, updated_at = ?, word_count = ?, char_count = ?
                    WHERE id = ?
                    """,
                    (clean_title, content, now_ms, words, chars, note_id),
                )
                if cur.rowcount > 0:
                    return note_id

            cur = self._conn.execute(
                """
                INSERT INTO notes (title, content, created_at, updated_at, is_pinned, word_count, char_count)
                VALUES (?, ?, ?, ?, 0, ?, ?)
                """,
                (clean_title, content, now_ms, now_ms, words, chars),
            )
            return int(cur.lastrowid or 0)

    def restore_note(self, note: SavedNote) -> int:
        """Restore a previously deleted note (preserving id, timestamps, and pin state)."""
        with self._conn:
            cur = self._conn.execute(
                """
                INSERT OR REPLACE INTO notes (id, title, content, created_at, updated_at, is_pinned, word_count, char_count)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    note.id,
                    note.title,
                    note.content,
                    note.created_at,
                    note.updated_at,
                    int(note.is_pinned),
                    note.word_count,
                    note.char_count,
                ),
            )
            return int(cur.lastrowid or note.id)

    def toggle_pin(self, note: SavedNote) -> None:
        with self._conn:
            self._conn.execute(
                "UPDATE notes SET is_pinned = ? WHERE id = ?",
                (0 if note.is_pinned else 1, note.id),
            )

    def delete_note(self, note_id: int) -> None:
        with self._conn:
            self._conn.execute("DELETE FROM notes WHERE id = ?", (note_id,))


# ---------------------------------------------------------------------------
# App Icon & Font Helpers
# ---------------------------------------------------------------------------
def load_app_icon() -> QIcon:
    """Load custom icon from Notepad/icon.{ico,png,svg}."""
    for filename in ICON_CANDIDATES:
        icon_path = APP_DIR / filename
        if icon_path.is_file():
            icon = QIcon(str(icon_path))
            if not icon.isNull():
                return icon
    return QIcon()


_fonts_loaded = False
_extra_fonts_loaded = False
_FONT_DIRS = (
    APP_DIR / "fonts",
    APP_DIR.parent.parent / "Android" / "scratchpad" / "app" / "src" / "main" / "res" / "font",
)


def _iter_bundled_ttfs() -> list[Path]:
    ttfs: list[Path] = []
    for folder in _FONT_DIRS:
        if folder.is_dir():
            ttfs.extend(sorted(folder.glob("*.ttf")))
    return ttfs


def load_remaining_bundled_fonts() -> None:
    """Load remaining bundled font weights/families after the first window paint."""
    global _extra_fonts_loaded
    if _extra_fonts_loaded or QApplication.instance() is None:
        return
    _extra_fonts_loaded = True
    for ttf in _iter_bundled_ttfs():
        if ttf.name not in ("jetbrains_mono_regular.ttf", "roboto_regular.ttf"):
            QFontDatabase.addApplicationFont(str(ttf))


def load_bundled_fonts(is_monospace: bool = True, load_all: bool = False) -> None:
    """Load only the active primary TTF synchronously; defer extra weights after show()."""
    global _fonts_loaded
    if QApplication.instance() is None:
        return
    if not _fonts_loaded:
        _fonts_loaded = True
        primary_name = "jetbrains_mono_regular.ttf" if is_monospace else "roboto_regular.ttf"
        fallback_name = "roboto_regular.ttf" if is_monospace else "jetbrains_mono_regular.ttf"
        ttfs = _iter_bundled_ttfs()
        loaded_primary = False
        for ttf in ttfs:
            if ttf.name == primary_name:
                QFontDatabase.addApplicationFont(str(ttf))
                loaded_primary = True
        if not loaded_primary:
            for ttf in ttfs:
                if ttf.name == fallback_name:
                    QFontDatabase.addApplicationFont(str(ttf))
                    break
    if load_all:
        load_remaining_bundled_fonts()


def select_font(size: int = DEFAULT_FONT_SIZE, is_monospace: bool = True) -> QFont:
    """Pick the best modern monospace or sans-serif font stack on Windows 11."""
    candidates = PREFERRED_MONO_FONTS if is_monospace else PREFERRED_SANS_FONTS
    font = QFont()
    font.setPointSize(size)
    font.setFamilies(candidates)
    if is_monospace:
        font.setStyleHint(QFont.StyleHint.Monospace)
        font.setFixedPitch(True)
    else:
        font.setStyleHint(QFont.StyleHint.SansSerif)
    return font


def format_timestamp(epoch_ms: int) -> str:
    dt = datetime.datetime.fromtimestamp(epoch_ms / 1000.0)
    return f"{dt.strftime('%b')} {dt.day}, {dt.strftime('%H:%M')}"


def auto_generate_title(text: str) -> str:
    for line in text.splitlines():
        cleaned = line.strip().lstrip("#").strip()
        if cleaned:
            return cleaned[:30] + ("…" if len(cleaned) > 30 else "")
    dt = datetime.datetime.now()
    return f"Scratchpad {dt.strftime('%b')} {dt.day}, {dt.strftime('%H:%M')}"


# ---------------------------------------------------------------------------
# Full-Bleed Minimalist Editor (100% Canvas, Zero Chrome)
# ---------------------------------------------------------------------------
class EphemeralEditor(QPlainTextEdit):
    """Full-canvas distraction-free plain text editor with 24px viewport margins."""

    fileDropped = pyqtSignal(str)

    def __init__(self, parent: QWidget | None = None) -> None:
        super().__init__(parent)
        self._pinch_zoom_acc: float = 0.0

        self.setFrameShape(QFrame.Shape.NoFrame)
        self.setVerticalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)

        self.setLineWrapMode(QPlainTextEdit.LineWrapMode.WidgetWidth)
        self.setWordWrapMode(QTextOption.WrapMode.WrapAtWordBoundaryOrAnywhere)

        self.setViewportMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        doc = self.document()
        if doc is not None:
            doc.setDocumentMargin(0)

        self.setCursorWidth(2)
        self.setTabStopDistance(32.0)
        self.setAcceptDrops(True)

    def update_tab_stop(self) -> None:
        metrics = QFontMetricsF(self.font())
        self.setTabStopDistance(metrics.horizontalAdvance(" ") * 4.0)

    def insertFromMimeData(self, source: QMimeData | None) -> None:
        """Always paste strictly as plain text (or open a dropped .txt/.md file)."""
        if source is None:
            return
        if source.hasUrls():
            for url in source.urls():
                if url.isLocalFile():
                    local_path = url.toLocalFile()
                    if Path(local_path).is_file():
                        self.fileDropped.emit(local_path)
                        return
        if source.hasText():
            self.insertPlainText(source.text())
        else:
            super().insertFromMimeData(source)

    def wheelEvent(self, e: Any) -> None:
        """Support Ctrl + Mouse Wheel / Precision Touchpad zoom for dynamic font scaling."""
        if e.modifiers() & Qt.KeyboardModifier.ControlModifier:
            delta = e.angleDelta().y()
            window = self.window()
            adjust = getattr(window, "adjust_font_size", None)
            if callable(adjust):
                if delta > 0:
                    adjust(1)
                elif delta < 0:
                    adjust(-1)
            e.accept()
            return
        super().wheelEvent(e)

    def event(self, e: QEvent | None) -> bool:
        """Support Windows precision touchpad ZoomNativeGesture when provided."""
        if e is not None and e.type() == QEvent.Type.NativeGesture:
            gesture_type = getattr(e, "gestureType", lambda: None)()
            if gesture_type == Qt.NativeGestureType.ZoomNativeGesture:
                val = float(getattr(e, "value", lambda: 0.0)())
                self._pinch_zoom_acc += val
                window = self.window()
                adjust = getattr(window, "adjust_font_size", None)
                if callable(adjust):
                    if self._pinch_zoom_acc >= 0.12:
                        adjust(1)
                        self._pinch_zoom_acc = 0.0
                    elif self._pinch_zoom_acc <= -0.12:
                        adjust(-1)
                        self._pinch_zoom_acc = 0.0
                e.accept()
                return True
        return super().event(e)


class ClickableLabel(QLabel):
    """QLabel subclass that emits a clicked signal on left mouse press."""

    clicked = pyqtSignal()

    def mousePressEvent(self, ev: Any) -> None:
        if ev is not None and ev.button() == Qt.MouseButton.LeftButton:
            self.clicked.emit()
            ev.accept()
            return
        super().mousePressEvent(ev)


# ---------------------------------------------------------------------------
# Zero-Chrome Saved Notes Library & Shortcut Reference Views
# ---------------------------------------------------------------------------
class SavedNotesView(QWidget):
    """
    Zero-chrome Saved Notes Library:
    - 100% flat #141414 canvas, 24px margins, zero borders/buttons
    - Whisper-quiet #585858 labels and #e0e0e0 values
    - Keyboard driven: Type to search, Up/Down to navigate, Enter to load,
      Ctrl+P to pin, Ctrl+E to export .txt/.md, Del/Ctrl+D to delete,
      Ctrl+Z to undo, Esc to exit.
    """

    def __init__(
        self,
        repo: ScratchpadRepository,
        on_select_note,
        on_export_note,
        on_delete_note,
        on_close,
        on_undo_delete=None,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self.repo = repo
        self._on_select_note = on_select_note
        self._on_export_note = on_export_note
        self._on_delete_note = on_delete_note
        self._on_close = on_close
        self._on_undo_delete = on_undo_delete

        self._notes: list[SavedNote] = []
        self._selected_idx: int = 0
        self._active_note_id: int | None = None
        self._row_labels: list[ClickableLabel] = []

        layout = QVBoxLayout(self)
        layout.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        layout.setSpacing(6)

        search_row = QHBoxLayout()
        search_row.setContentsMargins(0, 0, 0, 6)
        search_row.setSpacing(0)

        self.lbl_search_key = QLabel(f"{'search':<15}")
        search_row.addWidget(self.lbl_search_key)

        self.search_input = QLineEdit()
        self.search_input.setFrame(False)
        self.search_input.setPlaceholderText("type to filter notes…")
        self.search_input.textChanged.connect(self._on_search_changed)
        self.search_input.installEventFilter(self)
        search_row.addWidget(self.search_input, 1)
        layout.addLayout(search_row)

        self.scroll_area = QScrollArea()
        self.scroll_area.setWidgetResizable(True)
        self.scroll_area.setFrameShape(QFrame.Shape.NoFrame)
        self.scroll_area.setVerticalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.scroll_area.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)

        self.rows_widget = QWidget()
        self.rows_layout = QVBoxLayout(self.rows_widget)
        self.rows_layout.setContentsMargins(0, 0, 0, 0)
        self.rows_layout.setSpacing(4)
        self.scroll_area.setWidget(self.rows_widget)
        layout.addWidget(self.scroll_area, 1)

        self.hint_label = QLabel(
            "↑↓ select · enter load · ctrl+p pin · ctrl+e export · del remove · esc back"
        )
        self.hint_label.setAlignment(
            Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter
        )
        layout.addWidget(self.hint_label)

    def open_view(self, active_note_id: int | None) -> None:
        self._active_note_id = active_note_id
        self.search_input.clear()
        self.refresh_list()
        self.search_input.setFocus()

    def _on_search_changed(self) -> None:
        self._selected_idx = 0
        self.refresh_list()

    def _activate_row(self, index: int) -> None:
        if 0 <= index < len(self._notes):
            self._on_select_note(self._notes[index])

    def refresh_list(self) -> None:
        self._notes = self.repo.list_notes(self.search_input.text())

        if not self._notes:
            self._selected_idx = 0
            for lbl in self._row_labels:
                lbl.hide()
            if not hasattr(self, "_empty_lbl"):
                self._empty_lbl = QLabel("no saved notes", self.rows_widget)
                self._empty_lbl.setObjectName("metaLabel")
                self.rows_layout.addWidget(self._empty_lbl)
                self.rows_layout.addStretch()
            self._empty_lbl.setFont(self.search_input.font())
            self._empty_lbl.show()
            return

        if hasattr(self, "_empty_lbl"):
            self._empty_lbl.hide()

        self._selected_idx = max(0, min(self._selected_idx, len(self._notes) - 1))
        font = self.search_input.font()
        bold_font = QFont(font)
        bold_font.setBold(True)

        while len(self._row_labels) < len(self._notes):
            row_idx = len(self._row_labels)
            lbl = ClickableLabel(self.rows_widget)
            lbl.setCursor(Qt.CursorShape.PointingHandCursor)
            lbl.clicked.connect(lambda i=row_idx: self._activate_row(i))
            last_item = (
                self.rows_layout.itemAt(self.rows_layout.count() - 1)
                if self.rows_layout.count() > 0
                else None
            )
            if last_item is not None and last_item.spacerItem() is not None:
                self.rows_layout.insertWidget(self.rows_layout.count() - 1, lbl)
            else:
                self.rows_layout.addWidget(lbl)
            self._row_labels.append(lbl)

        for idx, note in enumerate(self._notes):
            is_sel = idx == self._selected_idx
            row_lbl = self._row_labels[idx]
            row_lbl.setFont(bold_font if is_sel else font)
            row_lbl.setObjectName("activeRow" if is_sel else "metaRow")
            lbl_style = row_lbl.style()
            if lbl_style is not None:
                lbl_style.unpolish(row_lbl)
                lbl_style.polish(row_lbl)

            marker = "› " if is_sel else "  "
            pin_tag = "* " if note.is_pinned else ""
            title_col = f"{marker}{pin_tag}{note.title[:22]:<24}"
            preview = " ".join(note.content.strip().splitlines()[:1]).strip() or "empty"
            if len(preview) > 36:
                preview = preview[:36] + "…"
            meta_str = f"{note.word_count}w · {format_timestamp(note.updated_at)}"
            row_lbl.setText(f"{title_col}  {preview:<38}  {meta_str}")
            row_lbl.show()

        for idx in range(len(self._notes), len(self._row_labels)):
            self._row_labels[idx].hide()

        last_item = (
            self.rows_layout.itemAt(self.rows_layout.count() - 1)
            if self.rows_layout.count() > 0
            else None
        )
        if self.rows_layout.count() == 0 or (
            last_item is not None and last_item.spacerItem() is None
        ):
            self.rows_layout.addStretch()

    def apply_theme_and_font(
        self, palette: dict[str, str], font: QFont, meta_font: QFont
    ) -> None:
        self.lbl_search_key.setFont(font)
        self.search_input.setFont(font)
        self.hint_label.setFont(meta_font)
        self.setStyleSheet(
            f"""
            QWidget {{
                background-color: {palette['canvas']};
                color: {palette['fg']};
                border: none;
            }}
            QLabel {{
                color: {palette['meta']};
            }}
            QLabel#activeRow {{
                color: {palette['fg']};
            }}
            QLabel#metaRow {{
                color: {palette['meta']};
            }}
            QLineEdit {{
                background-color: {palette['canvas']};
                color: {palette['fg']};
                selection-background-color: {palette['sel_bg']};
                selection-color: {palette['sel_fg']};
                border: none;
            }}
            """
        )
        self.refresh_list()

    def eventFilter(self, a0: Any, a1: Any) -> bool:
        watched, event = a0, a1
        if watched is self.search_input and event.type() == QEvent.Type.KeyPress:
            key = event.key()
            mods = event.modifiers()
            has_ctrl = bool(mods & Qt.KeyboardModifier.ControlModifier)

            if key == Qt.Key.Key_Down:
                if self._notes:
                    self._selected_idx = (self._selected_idx + 1) % len(self._notes)
                    self.refresh_list()
                return True
            if key == Qt.Key.Key_Up:
                if self._notes:
                    self._selected_idx = (self._selected_idx - 1) % len(self._notes)
                    self.refresh_list()
                return True
            if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                if self._notes:
                    self._on_select_note(self._notes[self._selected_idx])
                return True
            if key == Qt.Key.Key_Escape:
                self._on_close()
                return True
            if has_ctrl and key == Qt.Key.Key_P:
                if self._notes:
                    self.repo.toggle_pin(self._notes[self._selected_idx])
                    self.refresh_list()
                return True
            if has_ctrl and key == Qt.Key.Key_E:
                if self._notes:
                    self._on_export_note(self._notes[self._selected_idx])
                return True
            if key == Qt.Key.Key_Delete or (
                has_ctrl and key in (Qt.Key.Key_D, Qt.Key.Key_Backspace)
            ):
                if self._notes:
                    self._on_delete_note(self._notes[self._selected_idx])
                    self.refresh_list()
                return True
            if has_ctrl and key == Qt.Key.Key_Z:
                if self._on_undo_delete is not None and self._on_undo_delete():
                    return True
        return super().eventFilter(watched, event)


class ShortcutsHelpView(QWidget):
    """Zero-chrome Keyboard Shortcuts reference rendered in two-column key-value style."""

    SHORTCUT_ROWS = [
        ("new pad", "ctrl+n"),
        ("open .txt/.md", "ctrl+o"),
        ("save note/file", "ctrl+s"),
        ("save as file", "ctrl+shift+s"),
        ("saved library", "ctrl+l"),
        ("find & replace", "ctrl+f / ctrl+h"),
        ("wipe buffer", "ctrl+w / ctrl+shift+backspace"),
        ("copy all", "ctrl+shift+c"),
        ("timestamp", "ctrl+t"),
        ("checklist", "ctrl+shift+l"),
        ("bullet", "ctrl+shift+b"),
        ("font size", "ctrl+= / ctrl+- / ctrl+0"),
        ("font family", "ctrl+m (mono / sans)"),
        ("surface theme", "ctrl+shift+d (dark / light)"),
        ("cycle stats", "ctrl+i / click counter"),
        ("frameless", "ctrl+shift+f / f11"),
        ("quit / back", "esc / ctrl+q"),
    ]

    def __init__(self, parent: QWidget | None = None) -> None:
        super().__init__(parent)
        layout = QVBoxLayout(self)
        layout.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        layout.setSpacing(3)

        self.key_labels: list[QLabel] = []
        self.val_labels: list[QLabel] = []

        for key_text, val_text in self.SHORTCUT_ROWS:
            row = QHBoxLayout()
            row.setContentsMargins(0, 0, 0, 0)
            row.setSpacing(0)
            k_lbl = QLabel(f"{key_text:<18}")
            k_lbl.setObjectName("helpKey")
            v_lbl = QLabel(val_text)
            v_lbl.setObjectName("helpVal")
            row.addWidget(k_lbl)
            row.addWidget(v_lbl, 1)
            layout.addLayout(row)
            self.key_labels.append(k_lbl)
            self.val_labels.append(v_lbl)

        layout.addStretch()

        self.hint_label = QLabel("shortcuts · press esc, ctrl+/, or f1 to return")
        self.hint_label.setObjectName("helpKey")
        self.hint_label.setAlignment(
            Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter
        )
        layout.addWidget(self.hint_label)

    def apply_theme_and_font(
        self, palette: dict[str, str], font: QFont, meta_font: QFont
    ) -> None:
        for k_lbl in self.key_labels:
            k_lbl.setFont(font)
        for v_lbl in self.val_labels:
            v_lbl.setFont(font)
        self.hint_label.setFont(meta_font)
        self.setStyleSheet(
            f"""
            QWidget {{ background-color: {palette['canvas']}; border: none; }}
            QLabel#helpKey {{ color: {palette['meta']}; background: transparent; }}
            QLabel#helpVal {{ color: {palette['fg']}; background: transparent; }}
            """
        )


# ---------------------------------------------------------------------------
# Main Scratchpad Window (100% Writing Space, Zero Permanent Chrome)
# ---------------------------------------------------------------------------
class EphemeralPadWindow(QMainWindow):
    """Main window hosting the full-bleed editor and subtle bottom-right metadata."""

    def __init__(
        self,
        initial_file: str | Path | None = None,
        start_frameless: bool = False,
        editor_mode: bool = False,
        jump_line: int | None = None,
        jump_col: int | None = None,
        daemon_mode: bool = False,
        owns_draft: bool = True,
        on_closed: Any = None,
    ) -> None:
        super().__init__()
        self.repo = ScratchpadRepository()

        saved_size = self.repo.get_pref("font_size", str(DEFAULT_FONT_SIZE))
        try:
            self._font_size = max(MIN_FONT_SIZE, min(MAX_FONT_SIZE, int(saved_size)))
        except ValueError:
            self._font_size = DEFAULT_FONT_SIZE

        self._is_monospace = self.repo.get_pref("is_monospace", "1") != "0"
        self._is_dark = self.repo.get_pref("is_dark", "1") != "0"
        load_bundled_fonts(is_monospace=self._is_monospace)
        self._frameless = start_frameless
        self._editor_mode: bool = editor_mode or (initial_file is not None)
        self._daemon_mode: bool = daemon_mode
        self._owns_draft: bool = owns_draft
        self._on_closed = on_closed
        self._stat_display_mode = 0

        self._active_note_id: int | None = None
        self._active_note_title: str = "Untitled"
        self._active_file_path: Path | None = None
        self._is_modified: bool = False
        self._suppress_modified: bool = False
        self._last_deleted_note: SavedNote | None = None
        self._transient_status: str = ""

        self._show_find_bar: bool = False
        self._find_matches: list[tuple[int, int]] = []
        self._current_match_idx: int = -1
        self._suppress_find_recompute: bool = False
        self._has_closed: bool = False
        self._manual_drag_offset: QPoint | None = None
        self._manual_resize_edges: Qt.Edge = Qt.Edge(0)
        self._manual_resize_origin_pos: QPoint | None = None
        self._manual_resize_origin_geom: QRect | None = None

        self._show_save_prompt: bool = False

        self._find_bar: QWidget | None = None
        self._lbl_find_key: QLabel | None = None
        self._find_input: QLineEdit | None = None
        self._match_count_lbl: QLabel | None = None
        self._lbl_replace_key: QLabel | None = None
        self._replace_input: QLineEdit | None = None
        self._save_bar: QWidget | None = None
        self._lbl_save_key: QLabel | None = None
        self._save_title_input: QLineEdit | None = None
        self._library_view: SavedNotesView | None = None
        self._help_view: ShortcutsHelpView | None = None

        self.setWindowTitle("Scratchpad")
        app_icon = QApplication.windowIcon()
        self.setWindowIcon(app_icon if not app_icon.isNull() else load_app_icon())
        self.resize(760, 520)
        self.setMinimumSize(320, 200)

        if self._frameless:
            self.setWindowFlags(
                Qt.WindowType.Window | Qt.WindowType.FramelessWindowHint
            )

        self._build_ui()
        self._apply_theme_and_typography(persist=False)
        self._setup_shortcuts()

        self.setMouseTracking(True)
        self.editor.setMouseTracking(True)
        self.installEventFilter(self)
        self.editor.installEventFilter(self)
        viewport = self.editor.viewport()
        if viewport is not None:
            viewport.setMouseTracking(True)
            viewport.installEventFilter(self)

        if initial_file is not None:
            target_path = Path(initial_file).expanduser()
            if target_path.exists():
                self.load_file_from_path(target_path)
            else:
                self._init_new_file_path(target_path)
            if jump_line is not None:
                self._jump_to_line_col(jump_line, jump_col or 1)
        elif self._owns_draft and not self._editor_mode:
            draft_text = self.repo.get_pref("draft_text", "")
            draft_title = self.repo.get_pref("draft_title", "Untitled")
            draft_id_str = self.repo.get_pref("draft_note_id", "")
            if draft_text:
                self._suppress_modified = True
                self.editor.setPlainText(draft_text)
                self._suppress_modified = False
                self._active_note_title = draft_title or "Untitled"
                self._active_note_id = int(draft_id_str) if draft_id_str.isdigit() else None
                self._is_modified = self.repo.get_pref("draft_modified", "0") == "1"

        self._update_word_count()
        self.editor.setFocus(Qt.FocusReason.OtherFocusReason)

    def _build_ui(self) -> None:
        central = QWidget(self)
        layout = QVBoxLayout(central)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(0)

        self.stack = QStackedWidget(central)

        self.editor_page = QWidget()
        self._ed_layout = QVBoxLayout(self.editor_page)
        self._ed_layout.setContentsMargins(0, 0, 0, 0)
        self._ed_layout.setSpacing(0)

        self.editor = EphemeralEditor(self.editor_page)
        self.editor.textChanged.connect(self._on_editor_text_changed)
        self.editor.fileDropped.connect(lambda p: self.load_file_from_path(Path(p)))
        self._ed_layout.addWidget(self.editor, 1)

        self.word_count_label = ClickableLabel("0 words", self.editor)
        self.word_count_label.setCursor(Qt.CursorShape.PointingHandCursor)
        self.word_count_label.setAlignment(
            Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter
        )
        self.word_count_label.clicked.connect(self.cycle_stat_display_mode)

        self.stack.addWidget(self.editor_page)
        layout.addWidget(self.stack)
        self.setCentralWidget(central)

        self._status_timer = QTimer(self)
        self._status_timer.setSingleShot(True)
        self._status_timer.timeout.connect(self._clear_transient_status)

        self._draft_timer = QTimer(self)
        self._draft_timer.setSingleShot(True)
        self._draft_timer.timeout.connect(self._flush_draft_state)

        self._stats_timer = QTimer(self)
        self._stats_timer.setSingleShot(True)
        self._stats_timer.timeout.connect(self._update_word_count)

    def _ensure_find_bar(self) -> QWidget:
        if self._find_bar is None:
            self._find_bar = QWidget(self.editor_page)
            self._find_bar.setVisible(False)
            find_layout = QHBoxLayout(self._find_bar)
            find_layout.setContentsMargins(PADDING_PX, 4, PADDING_PX, 10)
            find_layout.setSpacing(8)

            self._lbl_find_key = QLabel("find", self._find_bar)
            find_layout.addWidget(self._lbl_find_key)

            self._find_input = QLineEdit(self._find_bar)
            self._find_input.setFrame(False)
            self._find_input.setPlaceholderText("text…")
            self._find_input.textChanged.connect(lambda _text: self._recompute_find_matches())
            self._find_input.installEventFilter(self)
            find_layout.addWidget(self._find_input, 1)

            self._match_count_lbl = QLabel("0/0", self._find_bar)
            find_layout.addWidget(self._match_count_lbl)

            self._lbl_replace_key = QLabel("  replace", self._find_bar)
            find_layout.addWidget(self._lbl_replace_key)

            self._replace_input = QLineEdit(self._find_bar)
            self._replace_input.setFrame(False)
            self._replace_input.setPlaceholderText("with… (ctrl+enter / ctrl+alt+enter all)")
            self._replace_input.installEventFilter(self)
            find_layout.addWidget(self._replace_input, 1)

            for w in (
                self._lbl_find_key,
                self._find_input,
                self._match_count_lbl,
                self._lbl_replace_key,
                self._replace_input,
            ):
                w.setFont(self._meta_font)

            self._ed_layout.addWidget(self._find_bar)
        return self._find_bar

    def _ensure_save_bar(self) -> QWidget:
        if self._save_bar is None:
            self._save_bar = QWidget(self.editor_page)
            self._save_bar.setVisible(False)
            save_layout = QHBoxLayout(self._save_bar)
            save_layout.setContentsMargins(PADDING_PX, 4, PADDING_PX, 10)
            save_layout.setSpacing(8)

            self._lbl_save_key = QLabel("save as", self._save_bar)
            save_layout.addWidget(self._lbl_save_key)

            self._save_title_input = QLineEdit(self._save_bar)
            self._save_title_input.setFrame(False)
            self._save_title_input.setPlaceholderText(
                "note title (leave blank to auto-name · enter to save · esc cancel)"
            )
            self._save_title_input.installEventFilter(self)
            save_layout.addWidget(self._save_title_input, 1)

            self._lbl_save_key.setFont(self._meta_font)
            self._save_title_input.setFont(self._meta_font)
            self._ed_layout.addWidget(self._save_bar)
        return self._save_bar

    def _ensure_library_view(self) -> SavedNotesView:
        if self._library_view is None:
            load_bundled_fonts(is_monospace=self._is_monospace, load_all=True)
            self._library_view = SavedNotesView(
                repo=self.repo,
                on_select_note=self._on_note_selected_from_library,
                on_export_note=self.export_saved_note_to_file,
                on_delete_note=self.delete_saved_note,
                on_close=self._return_to_editor,
                on_undo_delete=self.undo_delete_note,
                parent=self.stack,
            )
            self._library_view.apply_theme_and_font(self.palette_dict, self._font, self._meta_font)
            self.stack.addWidget(self._library_view)
        return self._library_view

    def _ensure_help_view(self) -> ShortcutsHelpView:
        if self._help_view is None:
            self._help_view = ShortcutsHelpView(self.stack)
            self._help_view.apply_theme_and_font(self.palette_dict, self._font, self._meta_font)
            self.stack.addWidget(self._help_view)
        return self._help_view

    @property
    def find_bar(self) -> QWidget:
        return self._ensure_find_bar()

    @property
    def find_input(self) -> QLineEdit:
        self._ensure_find_bar()
        assert self._find_input is not None
        return self._find_input

    @property
    def replace_input(self) -> QLineEdit:
        self._ensure_find_bar()
        assert self._replace_input is not None
        return self._replace_input

    @property
    def match_count_lbl(self) -> QLabel:
        self._ensure_find_bar()
        assert self._match_count_lbl is not None
        return self._match_count_lbl

    @property
    def save_bar(self) -> QWidget:
        return self._ensure_save_bar()

    @property
    def save_title_input(self) -> QLineEdit:
        self._ensure_save_bar()
        assert self._save_title_input is not None
        return self._save_title_input

    @property
    def library_view(self) -> SavedNotesView:
        return self._ensure_library_view()

    @property
    def help_view(self) -> ShortcutsHelpView:
        return self._ensure_help_view()

    # -----------------------------------------------------------------------
    # Palette, Typography & Windows 11 DWM Styling
    # -----------------------------------------------------------------------
    @property
    def palette_dict(self) -> dict[str, str]:
        return PALETTE_DARK if self._is_dark else PALETTE_LIGHT

    def _sync_win11_dwm(self) -> None:
        if not IS_WINDOWS:
            return
        try:
            apply_win11_dwm_theme(int(self.winId()), self._is_dark, self.palette_dict)
        except Exception:
            pass

    def _apply_theme_and_typography(self, persist: bool = True) -> None:
        p = self.palette_dict
        self._font = select_font(self._font_size, is_monospace=self._is_monospace)
        self._meta_font = QFont(self._font)
        self._meta_font.setPointSize(max(9, min(11, self._font_size - 2)))

        self.editor.setFont(self._font)
        self.editor.update_tab_stop()
        self.word_count_label.setFont(self._meta_font)

        for w in (
            self._lbl_find_key,
            self._find_input,
            self._match_count_lbl,
            self._lbl_replace_key,
            self._replace_input,
            self._lbl_save_key,
            self._save_title_input,
        ):
            if w is not None:
                w.setFont(self._meta_font)

        self.setStyleSheet(
            f"""
            QMainWindow, QWidget {{
                background-color: {p['canvas']};
                color: {p['fg']};
                border: none;
            }}
            QPlainTextEdit {{
                background-color: {p['canvas']};
                color: {p['fg']};
                selection-background-color: {p['sel_bg']};
                selection-color: {p['sel_fg']};
                border: none;
            }}
            QLineEdit {{
                background-color: {p['canvas']};
                color: {p['fg']};
                selection-background-color: {p['sel_bg']};
                selection-color: {p['sel_fg']};
                border: none;
            }}
            QLabel {{
                background: transparent;
                color: {p['meta']};
                padding: 2px 4px;
            }}
            """
        )

        if self._library_view is not None:
            self._library_view.apply_theme_and_font(p, self._font, self._meta_font)
        if self._help_view is not None:
            self._help_view.apply_theme_and_font(p, self._font, self._meta_font)

        self._sync_win11_dwm()

        if persist:
            self.repo.set_prefs(
                {
                    "font_size": str(self._font_size),
                    "is_monospace": "1" if self._is_monospace else "0",
                    "is_dark": "1" if self._is_dark else "0",
                }
            )

        self._update_word_count()

    def adjust_font_size(self, delta: int) -> None:
        new_size = max(MIN_FONT_SIZE, min(MAX_FONT_SIZE, self._font_size + delta))
        if new_size != self._font_size:
            self._font_size = new_size
            self._apply_theme_and_typography()

    def set_font_size(self, size: int) -> None:
        self.adjust_font_size(size - self._font_size)

    def set_monospace(self, is_mono: bool) -> None:
        if is_mono != self._is_monospace:
            self._is_monospace = is_mono
            load_bundled_fonts(is_monospace=self._is_monospace, load_all=True)
            self._apply_theme_and_typography()
            mode_name = "monospace" if self._is_monospace else "sans-serif"
            self.show_status(f"font: {mode_name}")

    def toggle_monospace(self) -> None:
        self.set_monospace(not self._is_monospace)

    def reset_typography(self) -> None:
        self._font_size = DEFAULT_FONT_SIZE
        self._is_monospace = True
        self._apply_theme_and_typography()
        self.show_status(f"reset {DEFAULT_FONT_SIZE}pt")

    def toggle_surface_theme(self) -> None:
        self._is_dark = not self._is_dark
        self._apply_theme_and_typography()
        self.show_status("matte dark" if self._is_dark else "soft light")

    def toggle_zen_mode(self) -> None:
        """Closes any open inline bars for pure full-canvas focus."""
        if self._show_find_bar:
            self.toggle_find_bar()
        if self._show_save_prompt:
            self._close_save_prompt()
        if self.stack.currentWidget() is not self.editor_page:
            self._return_to_editor()

    # -----------------------------------------------------------------------
    # File Open & Save (.txt / .md) + Saved Notes Library Operations
    # -----------------------------------------------------------------------
    def open_file_dialog(self) -> None:
        start_dir = (
            str(self._active_file_path.parent)
            if self._active_file_path is not None
            else str(Path.home())
        )
        file_path, _ = QFileDialog.getOpenFileName(
            self,
            "Open Text or Markdown File",
            start_dir,
            "Text & Markdown Files (*.txt *.md *.markdown);;All Files (*)",
        )
        if file_path:
            self.load_file_from_path(Path(file_path))

    def _init_new_file_path(self, path: Path) -> None:
        """Bind a not-yet-existing file path cleanly without creating it until Ctrl+S."""
        self._suppress_modified = True
        self.editor.clear()
        doc = self.editor.document()
        if doc is not None:
            doc.clearUndoRedoStacks()
        self._suppress_modified = False

        self._active_file_path = path
        self._active_note_id = None
        self._active_note_title = path.name
        self._is_modified = False
        self._return_to_editor()
        self.show_status(f"new {path.name}")

    def _jump_to_line_col(self, line: int, col: int = 1) -> None:
        """Move cursor to 1-based line and column (supports +LINE[,COL] CLI args)."""
        doc = self.editor.document()
        if doc is None:
            return
        block_idx = max(0, min(line - 1, doc.blockCount() - 1))
        block = doc.findBlockByNumber(block_idx)
        if not block.isValid():
            return
        col_offset = max(0, min(col - 1, len(block.text())))
        cursor = QTextCursor(block)
        cursor.setPosition(block.position() + col_offset)
        self.editor.setTextCursor(cursor)
        self.editor.centerCursor()

    def load_file_from_path(self, path: Path) -> None:
        try:
            content = path.read_text(encoding="utf-8", errors="replace")
        except Exception:
            self.show_status(f"error opening {path.name}")
            return

        self._suppress_modified = True
        self.editor.setPlainText(content)
        self._suppress_modified = False

        self._active_file_path = path
        self._active_note_id = None
        self._active_note_title = path.stem or path.name
        self._is_modified = False
        self._save_draft_state()
        self._return_to_editor()
        self.show_status(f"opened {path.name}")

    def save_to_file_dialog(self, suggested_title: str = "") -> None:
        title = (
            suggested_title.strip()
            or (self._active_note_title if self._active_note_title != "Untitled" else "")
            or auto_generate_title(self.editor.toPlainText())
        )
        safe_stem = (
            "".join(c if c.isalnum() or c in "-_ ." else "_" for c in title).strip()
            or "Scratchpad"
        )

        if self._active_file_path is not None:
            default_path = str(self._active_file_path)
        else:
            if not safe_stem.lower().endswith((".txt", ".md", ".markdown")):
                safe_stem += ".txt"
            default_path = str(Path.home() / safe_stem)

        file_path, selected_filter = QFileDialog.getSaveFileName(
            self,
            "Save Scratchpad to File (.txt / .md)",
            default_path,
            "Text Files (*.txt);;Markdown Files (*.md);;All Files (*)",
        )
        if not file_path:
            return

        target = Path(file_path)
        if not target.suffix:
            target = target.with_suffix(
                ".md" if "Markdown" in selected_filter else ".txt"
            )

        try:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(self.editor.toPlainText(), encoding="utf-8")
        except Exception:
            self.show_status("failed to save file")
            return

        self._active_file_path = target
        self._active_note_id = None
        self._active_note_title = target.stem or target.name
        self._is_modified = False
        self._save_draft_state()
        self.show_status(f"saved {target.name}")

    def export_saved_note_to_file(self, note: SavedNote) -> None:
        safe_stem = (
            "".join(c if c.isalnum() or c in "-_ ." else "_" for c in note.title).strip()
            or "Scratchpad"
        )
        if not safe_stem.lower().endswith((".txt", ".md")):
            safe_stem += ".txt"
        default_path = str(Path.home() / safe_stem)
        file_path, selected_filter = QFileDialog.getSaveFileName(
            self,
            "Export Note to File (.txt / .md)",
            default_path,
            "Text Files (*.txt);;Markdown Files (*.md);;All Files (*)",
        )
        if not file_path:
            return
        target = Path(file_path)
        if not target.suffix:
            target = target.with_suffix(
                ".md" if "Markdown" in selected_filter else ".txt"
            )
        try:
            target.write_text(note.content, encoding="utf-8")
            self.show_status(f"exported {target.name}")
        except Exception:
            self.show_status("export failed")

    def _handle_ctrl_s(self) -> None:
        """
        Save shortcut (Ctrl+S):
        - If an external file is open, writes directly to that file.
        - If an existing saved library note is active, updates it immediately.
        - Otherwise opens the minimal zero-chrome inline 'save as' title prompt.
        """
        if self._active_file_path is not None:
            try:
                self._active_file_path.parent.mkdir(parents=True, exist_ok=True)
                self._active_file_path.write_text(
                    self.editor.toPlainText(), encoding="utf-8"
                )
                self._is_modified = False
                self._save_draft_state()
                self.show_status(f"saved {self._active_file_path.name}")
                return
            except Exception:
                self.show_status("failed to save file")
                return

        if self._active_note_id is not None:
            self.save_current_note(self._active_note_title)
            return

        self._open_save_prompt()

    def _open_save_prompt(self) -> None:
        if self._show_find_bar:
            self.toggle_find_bar()
        self._show_save_prompt = True
        self.save_bar.setVisible(True)
        if self._active_note_title and self._active_note_title != "Untitled":
            self.save_title_input.setText(self._active_note_title)
            self.save_title_input.selectAll()
        else:
            self.save_title_input.clear()
        self.save_title_input.setFocus()
        self._position_word_count()

    def _close_save_prompt(self) -> None:
        self._show_save_prompt = False
        if self._save_bar is not None:
            self._save_bar.setVisible(False)
        self.editor.setFocus()
        self._position_word_count()

    def save_current_note(self, custom_title: str = "") -> None:
        content = self.editor.toPlainText()
        final_title = (
            custom_title.strip()
            or (self._active_note_title if self._active_note_title != "Untitled" else "")
            or auto_generate_title(content)
        )
        note_id = self.repo.upsert_note(
            title=final_title,
            content=content,
            note_id=self._active_note_id,
        )
        self._active_note_id = note_id
        self._active_note_title = final_title
        self._is_modified = False
        self._save_draft_state()
        if self._show_save_prompt:
            self._close_save_prompt()
        self.show_status(f"saved {final_title.lower()}")

    def toggle_saved_notes_view(self) -> None:
        if self._library_view is not None and self.stack.currentWidget() is self._library_view:
            self._return_to_editor()
        else:
            view = self._ensure_library_view()
            view.open_view(self._active_note_id)
            self.stack.setCurrentWidget(view)

    def toggle_help_view(self) -> None:
        if self._help_view is not None and self.stack.currentWidget() is self._help_view:
            self._return_to_editor()
        else:
            view = self._ensure_help_view()
            self.stack.setCurrentWidget(view)

    def _return_to_editor(self) -> None:
        self.stack.setCurrentWidget(self.editor_page)
        self.editor.setFocus()
        self._update_word_count()

    def _on_note_selected_from_library(self, note: SavedNote) -> None:
        self.load_saved_note(note)
        self._return_to_editor()

    def load_saved_note(self, note: SavedNote) -> None:
        self._suppress_modified = True
        self.editor.setPlainText(note.content)
        self._suppress_modified = False

        self._active_note_id = note.id
        self._active_note_title = note.title
        self._active_file_path = None
        self._is_modified = False
        self._save_draft_state()
        self.show_status(f"loaded {note.title.lower()}")

    def delete_saved_note(self, note: SavedNote) -> None:
        self._last_deleted_note = note
        self.repo.delete_note(note.id)
        if self._active_note_id == note.id:
            self._active_note_id = None
            self._active_note_title = "Untitled"
            self._is_modified = self.editor.toPlainText().strip() != ""
        self._save_draft_state()
        self.show_status("deleted · ctrl+z undo")

    def undo_delete_note(self) -> bool:
        if self._last_deleted_note is not None:
            restored = self._last_deleted_note
            self._last_deleted_note = None
            self.repo.restore_note(restored)
            if self._library_view is not None and self.stack.currentWidget() is self._library_view:
                self._library_view.refresh_list()
            self.show_status(f"restored {restored.title.lower()}")
            return True
        return False

    def new_scratchpad(self) -> None:
        self._suppress_modified = True
        self.editor.clear()
        doc = self.editor.document()
        if doc is not None:
            doc.clearUndoRedoStacks()
        self._suppress_modified = False

        self._active_note_id = None
        self._active_note_title = "Untitled"
        self._active_file_path = None
        self._is_modified = False
        self._save_draft_state()
        self._return_to_editor()
        self.show_status("new pad")

    def wipe_scratchpad_with_undo(self) -> None:
        cursor = self.editor.textCursor()
        cursor.select(QTextCursor.SelectionType.Document)
        cursor.removeSelectedText()
        self._active_note_id = None
        self._active_note_title = "Untitled"
        self._active_file_path = None
        self._is_modified = False
        self._save_draft_state()
        self.show_status("cleared")

    def copy_all_text(self) -> None:
        clipboard = QApplication.clipboard()
        if clipboard is not None:
            clipboard.setText(self.editor.toPlainText())
        self.show_status("copied all")

    def insert_snippet(self, snippet: str) -> None:
        self.editor.insertPlainText(snippet)
        self.editor.setFocus()

    def insert_timestamp(self) -> None:
        stamp = datetime.datetime.now().strftime("[%Y-%m-%d %H:%M] ")
        self.insert_snippet(stamp)

    # -----------------------------------------------------------------------
    # Minimal Inline Find & Replace (Ctrl+F / Ctrl+H)
    # -----------------------------------------------------------------------
    def toggle_find_bar(self) -> None:
        if self._show_save_prompt:
            self._close_save_prompt()
        self._show_find_bar = not self._show_find_bar
        self.find_bar.setVisible(self._show_find_bar)
        if self._show_find_bar:
            sel = self.editor.textCursor().selectedText()
            if sel and "\u2029" not in sel:
                self.find_input.setText(sel)
            self.find_input.setFocus()
            self.find_input.selectAll()
            self._recompute_find_matches()
        else:
            self.editor.setExtraSelections([])
            self.editor.setFocus()
        self._position_word_count()

    def _recompute_find_matches(
        self,
        target_pos: int | None = None,
        scroll_to_active: bool = True,
    ) -> None:
        query = self.find_input.text()
        self._find_matches.clear()

        if query:
            doc = self.editor.document()
            if doc is not None:
                pos = 0
                while True:
                    cursor = doc.find(query, pos)
                    if cursor.isNull():
                        break
                    start = cursor.selectionStart()
                    end = cursor.selectionEnd()
                    self._find_matches.append((start, end))
                    pos = end if end > pos else pos + 1

        if self._find_matches:
            if target_pos is not None:
                next_idx = next(
                    (i for i, (m_start, _m_end) in enumerate(self._find_matches) if m_start >= target_pos),
                    0,
                )
                self._current_match_idx = next_idx
            elif self._current_match_idx < 0 or self._current_match_idx >= len(self._find_matches):
                self._current_match_idx = 0
            self.match_count_lbl.setText(
                f"{self._current_match_idx + 1}/{len(self._find_matches)}"
            )
            self._highlight_find_matches(scroll_to_active=scroll_to_active)
        else:
            self._current_match_idx = -1
            self.match_count_lbl.setText("0/0")
            self.editor.setExtraSelections([])

    def _highlight_find_matches(self, scroll_to_active: bool = True) -> None:
        p = self.palette_dict
        selections: list[QTextEdit.ExtraSelection] = []
        doc = self.editor.document()

        for i, (start, end) in enumerate(self._find_matches):
            sel = QTextEdit.ExtraSelection()
            cur = QTextCursor(doc)
            cur.setPosition(start)
            cur.setPosition(end, QTextCursor.MoveMode.KeepAnchor)
            fmt = QTextCharFormat()
            if i == self._current_match_idx:
                fmt.setBackground(QColor(p["sel_bg"]))
                fmt.setForeground(QColor(p["sel_fg"]))
                if scroll_to_active:
                    self.editor.setTextCursor(cur)
                    self.editor.ensureCursorVisible()
            else:
                fmt.setBackground(QColor(p["match_bg"]))
                fmt.setForeground(QColor(p["fg"]))
            sel.cursor = cur
            sel.format = fmt
            selections.append(sel)

        self.editor.setExtraSelections(selections)

    def find_next(self) -> None:
        if not self._find_matches:
            return
        self._current_match_idx = (self._current_match_idx + 1) % len(self._find_matches)
        self.match_count_lbl.setText(
            f"{self._current_match_idx + 1}/{len(self._find_matches)}"
        )
        self._highlight_find_matches(scroll_to_active=True)

    def find_previous(self) -> None:
        if not self._find_matches:
            return
        self._current_match_idx = (self._current_match_idx - 1) % len(self._find_matches)
        self.match_count_lbl.setText(
            f"{self._current_match_idx + 1}/{len(self._find_matches)}"
        )
        self._highlight_find_matches(scroll_to_active=True)

    def replace_current_match(self) -> None:
        if not self._find_matches or self._current_match_idx < 0:
            return
        start, end = self._find_matches[self._current_match_idx]
        replacement = self.replace_input.text()
        after_pos = start + len(replacement)
        cur = self.editor.textCursor()
        self._suppress_find_recompute = True
        try:
            cur.beginEditBlock()
            cur.setPosition(start)
            cur.setPosition(end, QTextCursor.MoveMode.KeepAnchor)
            cur.insertText(replacement)
            cur.endEditBlock()
        finally:
            self._suppress_find_recompute = False
        self._recompute_find_matches(target_pos=after_pos, scroll_to_active=True)

    def replace_all_matches(self) -> None:
        if not self._find_matches:
            return
        replacement = self.replace_input.text()
        cur = self.editor.textCursor()
        self._suppress_find_recompute = True
        try:
            cur.beginEditBlock()
            for start, end in reversed(self._find_matches):
                cur.setPosition(start)
                cur.setPosition(end, QTextCursor.MoveMode.KeepAnchor)
                cur.insertText(replacement)
            cur.endEditBlock()
        finally:
            self._suppress_find_recompute = False
        self._recompute_find_matches(scroll_to_active=False)
        self.show_status("replaced all")

    # -----------------------------------------------------------------------
    # Whisper-Quiet Bottom-Right Metadata & Status
    # -----------------------------------------------------------------------
    def _on_editor_text_changed(self) -> None:
        if not self._suppress_modified:
            self._is_modified = True
            if self._owns_draft and not self._editor_mode:
                self._draft_timer.start(750)
        if self._show_find_bar and not self._suppress_find_recompute:
            self._recompute_find_matches(scroll_to_active=False)
        doc = self.editor.document()
        chars = max(0, doc.characterCount() - 1) if doc is not None else 0
        if chars >= 8192:
            self._stats_timer.start(150)
        else:
            self._stats_timer.stop()
            self._update_word_count()

    def _save_draft_state(self) -> None:
        self._draft_timer.stop()
        if self._owns_draft and not self._editor_mode:
            self._flush_draft_state()

    def _flush_draft_state(self) -> None:
        if not self._owns_draft or self._editor_mode:
            return
        self.repo.set_prefs(
            {
                "draft_text": self.editor.toPlainText(),
                "draft_title": self._active_note_title,
                "draft_note_id": str(self._active_note_id) if self._active_note_id is not None else "",
                "draft_modified": "1" if self._is_modified else "0",
            }
        )

    def show_status(self, msg: str) -> None:
        self._transient_status = msg
        self._update_word_count()
        self._status_timer.start(2200)

    def _clear_transient_status(self) -> None:
        self._transient_status = ""
        self._update_word_count()

    def cycle_stat_display_mode(self) -> None:
        self._stat_display_mode = (self._stat_display_mode + 1) % 3
        self._update_word_count()

    def _update_word_count(self) -> None:
        self._stats_timer.stop()
        doc = self.editor.document()
        chars = max(0, doc.characterCount() - 1) if doc is not None else 0
        lines = max(1, doc.blockCount()) if doc is not None else 1
        words = 0
        if doc is not None:
            word_re = re.compile(r"\S+")
            block = doc.begin()
            while block.isValid():
                btext = block.text()
                if btext and not btext.isspace():
                    words += sum(1 for _ in word_re.finditer(btext))
                block = block.next()

        if self._stat_display_mode == 0:
            stats_part = "1 word" if words == 1 else f"{words} words"
        elif self._stat_display_mode == 1:
            stats_part = f"{words} words · {chars} chars"
        else:
            stats_part = f"{words}w · {chars}c · {lines}L · {self._font_size}pt"

        parts: list[str] = []
        if self._transient_status:
            parts.append(self._transient_status)
        elif self._active_file_path is not None:
            mod = "*" if self._is_modified else ""
            parts.append(f"{self._active_file_path.name}{mod}")
        elif self._active_note_title and self._active_note_title != "Untitled":
            mod = "*" if self._is_modified else ""
            parts.append(f"{self._active_note_title.lower()}{mod}")

        parts.append(stats_part)
        self.word_count_label.setText(" · ".join(parts))

        win_title = "Scratchpad"
        if self._active_file_path is not None:
            win_title = f"{self._active_file_path.name} — Scratchpad"
        elif self._active_note_title and self._active_note_title != "Untitled":
            win_title = f"{self._active_note_title} — Scratchpad"
        self.setWindowTitle(win_title)

        self._position_word_count()

    def _position_word_count(self) -> None:
        self.word_count_label.adjustSize()
        margin_right = 16
        margin_bottom = 10
        x = max(0, self.editor.width() - self.word_count_label.width() - margin_right)
        y = max(0, self.editor.height() - self.word_count_label.height() - margin_bottom)
        self.word_count_label.move(x, y)

    def resizeEvent(self, a0: Any) -> None:
        super().resizeEvent(a0)
        self._position_word_count()

    def showEvent(self, a0: Any) -> None:
        super().showEvent(a0)
        self._sync_win11_dwm()
        self._position_word_count()
        self.editor.setFocus()

    # -----------------------------------------------------------------------
    # Keyboard Shortcuts & Frameless Window Management (Windows 11 Ctrl)
    # -----------------------------------------------------------------------
    def _bind_shortcuts(self, sequences: list[QKeySequence], callback) -> None:
        seen: set[str] = set()
        for seq in sequences:
            key_str = seq.toString()
            if key_str and key_str not in seen:
                seen.add(key_str)
                shortcut = QShortcut(seq, self)
                shortcut.setContext(Qt.ShortcutContext.WindowShortcut)
                shortcut.activated.connect(callback)

    def _setup_shortcuts(self) -> None:
        self._bind_shortcuts([QKeySequence(Qt.Key.Key_Escape)], self._handle_escape)
        self._bind_shortcuts([QKeySequence("Ctrl+Q")], self.instant_quit)

        self._bind_shortcuts([QKeySequence("Ctrl+N")], self.new_scratchpad)
        self._bind_shortcuts([QKeySequence("Ctrl+O")], self.open_file_dialog)
        self._bind_shortcuts([QKeySequence("Ctrl+S")], self._handle_ctrl_s)
        self._bind_shortcuts(
            [QKeySequence("Ctrl+Shift+S")],
            lambda: self.save_to_file_dialog(),
        )
        self._bind_shortcuts(
            [QKeySequence("Ctrl+L"), QKeySequence("Ctrl+Shift+O")],
            self.toggle_saved_notes_view,
        )

        self._bind_shortcuts(
            [QKeySequence("Ctrl+W"), QKeySequence("Ctrl+Shift+Backspace")],
            self.wipe_scratchpad_with_undo,
        )
        self._bind_shortcuts([QKeySequence("Ctrl+Shift+C")], self.copy_all_text)

        self._bind_shortcuts([QKeySequence("Ctrl+T")], self.insert_timestamp)
        self._bind_shortcuts(
            [QKeySequence("Ctrl+Shift+L")],
            lambda: self.insert_snippet("- [ ] "),
        )
        self._bind_shortcuts(
            [QKeySequence("Ctrl+Shift+B")],
            lambda: self.insert_snippet("• "),
        )

        self._bind_shortcuts(
            [QKeySequence("Ctrl+F"), QKeySequence("Ctrl+H")],
            self.toggle_find_bar,
        )

        self._bind_shortcuts(
            [QKeySequence("Ctrl+="), QKeySequence(QKeySequence.StandardKey.ZoomIn)],
            lambda: self.adjust_font_size(1),
        )
        self._bind_shortcuts(
            [QKeySequence(QKeySequence.StandardKey.ZoomOut)],
            lambda: self.adjust_font_size(-1),
        )
        self._bind_shortcuts([QKeySequence("Ctrl+0")], self.reset_typography)
        self._bind_shortcuts([QKeySequence("Ctrl+M")], self.toggle_monospace)
        self._bind_shortcuts([QKeySequence("Ctrl+Shift+D")], self.toggle_surface_theme)
        self._bind_shortcuts([QKeySequence("Ctrl+I")], self.cycle_stat_display_mode)

        self._bind_shortcuts(
            [QKeySequence("Ctrl+Shift+F"), QKeySequence(Qt.Key.Key_F11)],
            self.toggle_frameless,
        )
        self._bind_shortcuts(
            [QKeySequence("Ctrl+/"), QKeySequence("Ctrl+Shift+/"), QKeySequence(Qt.Key.Key_F1)],
            self.toggle_help_view,
        )

    def _handle_escape(self) -> None:
        if self.stack.currentWidget() is not self.editor_page:
            self._return_to_editor()
            return
        if self._show_save_prompt:
            self._close_save_prompt()
            return
        if self._show_find_bar:
            self.toggle_find_bar()
            return
        self.instant_quit()

    def toggle_frameless(self) -> None:
        """Toggle between native Windows 11 DWM title bar and zero-chrome frameless mode."""
        self._frameless = not self._frameless
        geom = self.geometry()
        if self._frameless:
            self.setWindowFlags(
                Qt.WindowType.Window | Qt.WindowType.FramelessWindowHint
            )
        else:
            self.setWindowFlags(Qt.WindowType.Window)
        self.setGeometry(geom)
        self.unsetCursor()
        self.show()
        self._sync_win11_dwm()
        self.editor.setFocus()

    def _detect_resize_edges(self, pos: QPoint) -> Qt.Edge:
        edges = Qt.Edge(0)
        if pos.x() <= RESIZE_MARGIN_PX:
            edges |= Qt.Edge.LeftEdge
        elif pos.x() >= self.width() - RESIZE_MARGIN_PX:
            edges |= Qt.Edge.RightEdge

        if pos.y() <= RESIZE_MARGIN_PX:
            edges |= Qt.Edge.TopEdge
        elif pos.y() >= self.height() - RESIZE_MARGIN_PX:
            edges |= Qt.Edge.BottomEdge

        return edges

    def _start_window_move(self, global_pos: QPoint) -> None:
        win_handle = self.windowHandle()
        if win_handle is not None and win_handle.startSystemMove():
            return
        self._manual_drag_offset = global_pos - self.frameGeometry().topLeft()

    def _update_frameless_resize_cursor(self, watched: Any, win_pos: QPoint) -> None:
        edges = self._detect_resize_edges(win_pos)
        if edges == (Qt.Edge.LeftEdge | Qt.Edge.TopEdge) or edges == (
            Qt.Edge.RightEdge | Qt.Edge.BottomEdge
        ):
            shape = Qt.CursorShape.SizeFDiagCursor
        elif edges == (Qt.Edge.RightEdge | Qt.Edge.TopEdge) or edges == (
            Qt.Edge.LeftEdge | Qt.Edge.BottomEdge
        ):
            shape = Qt.CursorShape.SizeBDiagCursor
        elif edges & (Qt.Edge.LeftEdge | Qt.Edge.RightEdge):
            shape = Qt.CursorShape.SizeHorCursor
        elif edges & (Qt.Edge.TopEdge | Qt.Edge.BottomEdge):
            shape = Qt.CursorShape.SizeVerCursor
        else:
            viewport = self.editor.viewport()
            if watched is self.editor or (viewport is not None and watched is viewport):
                shape = Qt.CursorShape.IBeamCursor
            else:
                shape = Qt.CursorShape.ArrowCursor
        self.setCursor(shape)

    def _apply_manual_resize(self, global_pt: QPoint) -> None:
        if self._manual_resize_origin_pos is None or self._manual_resize_origin_geom is None:
            return
        delta = global_pt - self._manual_resize_origin_pos
        orig: QRect = self._manual_resize_origin_geom
        left, top, right, bottom = orig.left(), orig.top(), orig.right(), orig.bottom()
        min_w = max(200, self.minimumWidth())
        min_h = max(140, self.minimumHeight())
        edges = self._manual_resize_edges
        if edges & Qt.Edge.LeftEdge:
            left = min(right - min_w + 1, left + delta.x())
        if edges & Qt.Edge.RightEdge:
            right = max(left + min_w - 1, right + delta.x())
        if edges & Qt.Edge.TopEdge:
            top = min(bottom - min_h + 1, top + delta.y())
        if edges & Qt.Edge.BottomEdge:
            bottom = max(top + min_h - 1, bottom + delta.y())
        self.setGeometry(QRect(left, top, right - left + 1, bottom - top + 1))

    def eventFilter(self, a0: Any, a1: Any) -> bool:
        watched, event = a0, a1
        if event.type() == QEvent.Type.KeyPress:
            key = event.key()
            mods = event.modifiers()
            has_ctrl = bool(mods & Qt.KeyboardModifier.ControlModifier)

            if self._find_input is not None and watched is self._find_input:
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    if mods & Qt.KeyboardModifier.ShiftModifier:
                        self.find_previous()
                    elif has_ctrl:
                        self.replace_current_match()
                    else:
                        self.find_next()
                    return True
                if key == Qt.Key.Key_Escape:
                    self.toggle_find_bar()
                    return True

            if self._replace_input is not None and watched is self._replace_input:
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    if has_ctrl and (mods & Qt.KeyboardModifier.AltModifier):
                        self.replace_all_matches()
                    else:
                        self.replace_current_match()
                    return True
                if key == Qt.Key.Key_Escape:
                    self.toggle_find_bar()
                    return True

            if self._save_title_input is not None and watched is self._save_title_input:
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    self.save_current_note(self._save_title_input.text())
                    return True
                if key == Qt.Key.Key_Escape:
                    self._close_save_prompt()
                    return True

            if (
                self._library_view is not None
                and self.stack.currentWidget() is self._library_view
                and has_ctrl
                and key == Qt.Key.Key_Z
                and self._last_deleted_note is not None
            ):
                self.undo_delete_note()
                return True

        if event.type() == QEvent.Type.MouseButtonPress:
            if event.button() == Qt.MouseButton.LeftButton:
                global_pt = event.globalPosition().toPoint()
                if event.modifiers() & Qt.KeyboardModifier.AltModifier:
                    self._start_window_move(global_pt)
                    return True

                if self._frameless:
                    win_pos = self.mapFromGlobal(global_pt)
                    edges = self._detect_resize_edges(win_pos)
                    win_handle = self.windowHandle()
                    if edges:
                        if win_handle is not None and win_handle.startSystemResize(edges):
                            return True
                        self._manual_resize_edges = edges
                        self._manual_resize_origin_pos = global_pt
                        self._manual_resize_origin_geom = self.geometry()
                        return True
                    if (
                        win_pos.x() < PADDING_PX
                        or win_pos.x() > self.width() - PADDING_PX
                        or win_pos.y() < PADDING_PX
                        or win_pos.y() > self.height() - PADDING_PX
                    ):
                        self._start_window_move(global_pt)
                        return True

        if event.type() == QEvent.Type.MouseMove:
            if self._manual_resize_origin_pos is not None:
                if event.buttons() & Qt.MouseButton.LeftButton:
                    self._apply_manual_resize(event.globalPosition().toPoint())
                    return True
                self._manual_resize_edges = Qt.Edge(0)
                self._manual_resize_origin_pos = None
                self._manual_resize_origin_geom = None
            elif self._manual_drag_offset is not None:
                if event.buttons() & Qt.MouseButton.LeftButton:
                    self.move(event.globalPosition().toPoint() - self._manual_drag_offset)
                    return True
                self._manual_drag_offset = None
            elif self._frameless and not (event.buttons() & Qt.MouseButton.LeftButton):
                win_pos = self.mapFromGlobal(event.globalPosition().toPoint())
                self._update_frameless_resize_cursor(watched, win_pos)

        if event.type() == QEvent.Type.MouseButtonRelease:
            self._manual_drag_offset = None
            self._manual_resize_edges = Qt.Edge(0)
            self._manual_resize_origin_pos = None
            self._manual_resize_origin_geom = None

        return super().eventFilter(watched, event)

    def _wipe_memory(self) -> None:
        self._suppress_modified = True
        try:
            doc = self.editor.document()
            if doc is not None:
                doc.clearUndoRedoStacks()
                doc.clear()
            self.editor.clear()
        finally:
            self._suppress_modified = False
        gc.collect()

    def _finalize_close(self) -> None:
        if self._has_closed:
            return
        self._has_closed = True
        self._stats_timer.stop()
        self._save_draft_state()
        self._wipe_memory()
        if self._on_closed is not None:
            try:
                self._on_closed(self)
            except Exception:
                pass

    def instant_quit(self) -> None:
        self._finalize_close()
        self.close()
        if self._daemon_mode:
            self.deleteLater()
        else:
            QApplication.quit()

    def closeEvent(self, a0: Any) -> None:
        event = a0
        self._finalize_close()
        event.accept()
        if self._daemon_mode:
            self.deleteLater()


def _parse_cli_args(
    argv: list[str], cwd: str | None = None
) -> tuple[bool, bool, str | None, int | None, int | None]:
    """Parse Scratchpad CLI flags: returns (frameless, editor_mode, initial_file, line, col)."""
    start_frameless = False
    editor_mode = False
    jump_line: int | None = None
    jump_col: int | None = None
    file_candidates: list[str] = []

    skip_next_val = False
    _valued_nano_flags = {"-T", "-r", "-C", "-s", "-o", "-Q", "-X", "-Y"}
    for arg in argv:
        if skip_next_val:
            skip_next_val = False
            continue
        if arg in ("--frameless", "-f"):
            start_frameless = True
        elif arg in ("--editor", "-e", "--wait"):
            editor_mode = True
        elif arg in ("--daemon", "--no-daemon", "--stop-daemon"):
            continue
        elif arg in _valued_nano_flags:
            skip_next_val = True
            continue
        elif arg.startswith("+") and len(arg) > 1:
            parts = arg[1:].split(",", 1)
            if parts[0].isdigit():
                jump_line = max(1, int(parts[0]))
                if len(parts) > 1 and parts[1].isdigit():
                    jump_col = max(1, int(parts[1]))
        elif not arg.startswith("-"):
            file_candidates.append(arg)

    initial_file: str | None = None
    if file_candidates:
        raw_path = file_candidates[0]
        p = Path(raw_path).expanduser()
        if not p.is_absolute() and cwd:
            p = (Path(cwd) / p).resolve()
        initial_file = str(p)
        editor_mode = True

    return start_frameless, editor_mode, initial_file, jump_line, jump_col


def _handle_daemon_connection(
    conn: socket.socket,
    expected_token: str,
    on_open_request: Any,
    on_stop_request: Any,
) -> None:
    """Authenticate and dispatch one incoming loopback daemon client request."""
    try:
        conn.settimeout(1.0)
        try:
            conn.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        except OSError:
            pass
        chunks: list[bytes] = []
        while True:
            data = conn.recv(4096)
            if not data:
                break
            chunks.append(data)
            if b"\n" in data:
                break
        req = json.loads(b"".join(chunks).decode("utf-8", errors="ignore").strip() or "{}")
    except Exception:
        try:
            conn.close()
        except OSError:
            pass
        return

    req_token = str(req.get("token", ""))
    if not expected_token or not hmac.compare_digest(req_token, expected_token):
        try:
            conn.close()
        except OSError:
            pass
        return

    cmd = req.get("cmd", "open")
    if cmd == "stop":
        try:
            conn.sendall(b"0\n")
            conn.close()
        except OSError:
            pass
        on_stop_request()
        return

    req_argv = req.get("argv", [])
    req_cwd = req.get("cwd")
    start_frameless, editor_mode, initial_file, jump_line, jump_col = _parse_cli_args(
        req_argv, cwd=req_cwd
    )
    wait_for_close = editor_mode or ("--wait" in req_argv)
    on_open_request(
        start_frameless,
        editor_mode,
        initial_file,
        jump_line,
        jump_col,
        conn if wait_for_close else None,
    )
    if not wait_for_close:
        try:
            conn.sendall(b"0\n")
            conn.close()
        except OSError:
            pass


def _run_daemon(app: QApplication) -> int:
    """Keep PyQt6 warm in the background on Windows 11 via authenticated loopback TCP."""
    import tempfile

    app.setQuitOnLastWindowClosed(False)
    state_path = _get_daemon_state_path()

    mutex_handle = None
    mutex_kernel32 = None
    if sys.platform == "win32":
        try:
            from ctypes import wintypes

            mutex_kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)  # type: ignore[attr-defined]
            mutex_kernel32.CreateMutexW.argtypes = [
                wintypes.LPVOID,
                wintypes.BOOL,
                wintypes.LPCWSTR,
            ]
            mutex_kernel32.CreateMutexW.restype = wintypes.HANDLE
            mutex_kernel32.CloseHandle.argtypes = [wintypes.HANDLE]
            mutex_kernel32.CloseHandle.restype = wintypes.BOOL
            user_tag = "".join(
                ch if ch.isalnum() or ch in "-_" else "_"
                for ch in (os.environ.get("USERNAME") or "user")
            )
            mutex_name = f"Local\\Antigravity.Scratchpad.Daemon.{user_tag}"
            mutex_handle = mutex_kernel32.CreateMutexW(None, False, mutex_name)
            last_err = ctypes.get_last_error()
            if not mutex_handle:
                return 1
            if last_err == 183:  # ERROR_ALREADY_EXISTS
                mutex_kernel32.CloseHandle(mutex_handle)
                return 0
        except Exception:
            mutex_handle = None
            mutex_kernel32 = None

    def _release_mutex() -> None:
        nonlocal mutex_handle
        if mutex_handle and mutex_kernel32 is not None:
            try:
                mutex_kernel32.CloseHandle(mutex_handle)
            except Exception:
                pass
            mutex_handle = None

    token = secrets.token_hex(16)
    server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    try:
        server.bind(("127.0.0.1", 0))
        server.listen(16)
        server.setblocking(False)
        port = int(server.getsockname()[1])
        state_dir = os.path.dirname(state_path)
        tmp_path: str | None = None
        try:
            with tempfile.NamedTemporaryFile(
                mode="w",
                encoding="utf-8",
                dir=state_dir,
                prefix=".daemon-",
                suffix=".tmp",
                delete=False,
            ) as fh:
                tmp_path = fh.name
                json.dump({"port": port, "token": token, "pid": os.getpid()}, fh)
                fh.flush()
                os.fsync(fh.fileno())
            os.replace(tmp_path, state_path)
            tmp_path = None
        finally:
            if tmp_path is not None:
                try:
                    os.unlink(tmp_path)
                except OSError:
                    pass
    except OSError:
        try:
            server.close()
        except OSError:
            pass
        _release_mutex()
        return 1

    active_windows: set[EphemeralPadWindow] = set()
    idle_timer = QTimer()
    idle_timer.setSingleShot(True)
    idle_timer.setInterval(30 * 60 * 1000)

    def _shutdown_daemon() -> None:
        try:
            notifier.setEnabled(False)
        except Exception:
            pass
        try:
            server.close()
        except OSError:
            pass
        try:
            os.unlink(state_path)
        except OSError:
            pass
        _release_mutex()
        app.quit()

    idle_timer.timeout.connect(_shutdown_daemon)
    idle_timer.start()

    def _spawn_window(
        start_frameless: bool,
        editor_mode: bool,
        initial_file: str | None,
        jump_line: int | None,
        jump_col: int | None,
        conn: socket.socket | None = None,
    ) -> None:
        def _on_closed(win: EphemeralPadWindow) -> None:
            active_windows.discard(win)
            if conn is not None:
                try:
                    conn.sendall(b"0\n")
                    conn.close()
                except OSError:
                    pass
            if not active_windows:
                idle_timer.start()

        idle_timer.stop()
        owns_draft = (not editor_mode) and not any(
            getattr(w, "_owns_draft", False) for w in active_windows
        )
        win = EphemeralPadWindow(
            initial_file=initial_file,
            start_frameless=start_frameless,
            editor_mode=editor_mode,
            jump_line=jump_line,
            jump_col=jump_col,
            daemon_mode=True,
            owns_draft=owns_draft,
            on_closed=_on_closed,
        )
        active_windows.add(win)
        win.show()
        win.raise_()
        win.activateWindow()

    def _on_accept() -> None:
        while True:
            try:
                conn, _ = server.accept()
            except OSError:
                break
            _handle_daemon_connection(conn, token, _spawn_window, _shutdown_daemon)

    notifier = QSocketNotifier(server.fileno(), QSocketNotifier.Type.Read, app)
    notifier.activated.connect(_on_accept)

    QTimer.singleShot(50, load_remaining_bundled_fonts)

    try:
        return app.exec()
    finally:
        try:
            server.close()
        except OSError:
            pass
        try:
            os.unlink(state_path)
        except OSError:
            pass
        _release_mutex()


def main() -> int:
    if IS_WINDOWS:
        try:
            ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID(  # type: ignore[attr-defined]
                "Antigravity.Scratchpad.1"
            )
        except Exception:
            pass

    QApplication.setDesktopSettingsAware(True)
    app = QApplication(sys.argv)
    app.setApplicationName("Scratchpad")
    app.setWindowIcon(load_app_icon())
    app.setCursorFlashTime(1000)

    app.commitDataRequest.connect(lambda _manager: None)
    app.saveStateRequest.connect(lambda _manager: None)

    if "--daemon" in sys.argv[1:]:
        return _run_daemon(app)

    start_frameless, editor_mode, initial_file, jump_line, jump_col = _parse_cli_args(
        sys.argv[1:]
    )

    window = EphemeralPadWindow(
        initial_file=initial_file,
        start_frameless=start_frameless,
        editor_mode=editor_mode,
        jump_line=jump_line,
        jump_col=jump_col,
    )
    window.show()
    QTimer.singleShot(25, load_remaining_bundled_fonts)
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
