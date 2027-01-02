#!/usr/bin/env python3
"""
Minimal Music Player (macOS) — Ultra-minimalist, zero-chrome, keyboard-driven
offline music player for macOS (PyQt6 + PyQt6-Multimedia + mutagen).

Engineered as a sibling to Scratchpad (MacOS/Notepad) in the Vibe-Coding Desktop Design System:
- Zero cover art support (never extracted, decoded, cached, or given layout space)
- Zero clickable UI buttons and zero native macOS menu bar chrome
- Main canvas displays ONLY: Track Name, Artist, razor-thin 2px flat progress bar
  with elapsed MM:SS, total Duration MM:SS, hideable 4-column table, and whisper-quiet telemetry
- Hidden shortcuts: F1 is the exclusive way to view the keyboard shortcuts overlay
- SQLite Saved Playlists Library (Cmd+L), inline 'save as' prompt (Cmd+S), .m3u/.m3u8
  import & export, live searchable track switcher (L or /), undo support (Cmd+Z),
  and automatic session & preference persistence in ~/Library/Application Support
- Pure flat matte charcoal (#141414) dark palette & soft off-white (#f2f2f0) light palette
- Strict 24px internal viewport padding, Option+Drag & frameless 8px edge resize
"""

from __future__ import annotations

import ctypes
import datetime
import json
import os
import random
import re
import sqlite3
import sys
import threading
import time
import urllib.parse
import wave
from dataclasses import dataclass
from pathlib import Path
from typing import Any

# ---------------------------------------------------------------------------
# Self-Healing Local .venv Bootstrap
# ---------------------------------------------------------------------------
_APP_DIR = Path(__file__).resolve().parent
_VENV_DIR = _APP_DIR / ".venv"
_VENV_PYTHON = _VENV_DIR / "bin" / "python3"
if not _VENV_PYTHON.exists():
    _VENV_PYTHON = _VENV_DIR / "bin" / "python"

if (
    _VENV_PYTHON.exists()
    and Path(sys.prefix).resolve() != _VENV_DIR.resolve()
    and os.environ.get("_MINIMAL_MUSIC_PLAYER_VENV") != "1"
):
    os.environ["_MINIMAL_MUSIC_PLAYER_VENV"] = "1"
    os.execv(str(_VENV_PYTHON), [str(_VENV_PYTHON), *sys.argv])

# Audio-only player: disable FFmpeg hardware video acceleration probes
# (VideoToolbox/Metal) before Qt loads libffmpegmediaplugin, keeping startup
# faster and RAM usage lean.
os.environ.setdefault("QT_FFMPEG_DECODING_HW_DEVICE_TYPES", ",")
os.environ.setdefault("QT_FFMPEG_ENCODING_HW_DEVICE_TYPES", ",")
os.environ.setdefault("QT_DISABLE_HW_TEXTURES_CONVERSION", "1")

_mutagen_mod: Any = None
_qt_multimedia_mods: tuple[Any, Any, Any] | None = None

from PyQt6.QtCore import (  # type: ignore[import-not-found,reportMissingImports]
    QAbstractTableModel,
    QEvent,
    QModelIndex,
    QObject,
    QPoint,
    QRect,
    Qt,
    QThread,
    QTimer,
    QUrl,
    pyqtSignal,
)
from PyQt6.QtGui import (  # type: ignore[import-not-found,reportMissingImports]
    QBrush,
    QColor,
    QFont,
    QFontDatabase,
    QFontMetrics,
    QIcon,
    QPainter,
)
from PyQt6.QtWidgets import (  # type: ignore[import-not-found,reportMissingImports]
    QAbstractItemView,
    QApplication,
    QFileDialog,
    QFrame,
    QGridLayout,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QMainWindow,
    QScrollArea,
    QSizePolicy,
    QStackedWidget,
    QTableView,
    QVBoxLayout,
    QWidget,
)

_HANDLED_APP_EVENTS: frozenset[QEvent.Type] = frozenset(
    {
        QEvent.Type.KeyPress,
        QEvent.Type.NativeGesture,
        QEvent.Type.Wheel,
        QEvent.Type.MouseMove,
        QEvent.Type.MouseButtonPress,
        QEvent.Type.MouseButtonRelease,
    }
)


def _get_mutagen() -> Any:
    """Lazy-import mutagen only on first metadata cache miss for non-WAV files."""
    global _mutagen_mod
    if _mutagen_mod is None:
        import mutagen  # type: ignore[import-not-found,reportMissingImports]
        _mutagen_mod = mutagen
    return _mutagen_mod


def _get_qt_multimedia() -> tuple[Any, Any, Any]:
    """Lazy-import PyQt6.QtMultimedia only when audio playback is initialized."""
    global _qt_multimedia_mods
    if _qt_multimedia_mods is None:
        from PyQt6.QtMultimedia import (  # type: ignore[import-not-found,reportMissingImports]
            QAudio,
            QAudioOutput,
            QMediaPlayer,
        )
        _qt_multimedia_mods = (QAudio, QAudioOutput, QMediaPlayer)
    return _qt_multimedia_mods


# ---------------------------------------------------------------------------
# Color Palettes (Desktop Design System — Exact Match with Scratchpad)
# ---------------------------------------------------------------------------
PALETTE_DARK: dict[str, str] = {
    "canvas": "#141414",   # 100% flat matte charcoal, zero borders/gradients/shadows
    "fg": "#e0e0e0",       # Track title and primary text
    "sel_bg": "#323842",   # Active highlight background in overlays
    "sel_fg": "#ffffff",   # Active highlight foreground in overlays
    "meta": "#585858",     # Artist subtitle, MM:SS timers, unfilled progress track, telemetry
    "active": "#e0e0e0",   # Filled progress bar segment
}

PALETTE_LIGHT: dict[str, str] = {
    "canvas": "#f2f2f0",
    "fg": "#1e1e1e",
    "sel_bg": "#323842",
    "sel_fg": "#ffffff",
    "meta": "#888888",
    "active": "#141414",
}


# ---------------------------------------------------------------------------
# macOS Paths, Typography, Geometry & Audio Constants
# ---------------------------------------------------------------------------
APP_TITLE = "Minimal Music Player"
DATA_DIR = Path.home() / "Library" / "Application Support" / "minimal-music-player"
DB_PATH = DATA_DIR / "player.db"
ICON_CANDIDATES = ("icon.icns", "icon.png", "icon.svg", "icon.ico")

# Accept either Command (ControlModifier on macOS Qt) or physical Control (MetaModifier on macOS Qt)
CMD_MODS = Qt.KeyboardModifier.ControlModifier | Qt.KeyboardModifier.MetaModifier

PREFERRED_MONO_FONTS: list[str] = [
    "JetBrains Mono",
    "SF Mono",
    "Menlo",
    "Monaco",
    "Fira Code",
    "Cascadia Code",
    "Iosevka",
    "Source Code Pro",
    "Courier New",
    "Monospace",
]

PREFERRED_SANS_FONTS: list[str] = [
    "SF Pro Text",
    "SF Pro Display",
    ".AppleSystemUIFont",
    "Helvetica Neue",
    "Roboto",
    "Inter",
    "Arial",
    "Sans Serif",
]

DEFAULT_FONT_SIZE = 13
MIN_FONT_SIZE = 8
MAX_FONT_SIZE = 48

PADDING_PX = 24
RESIZE_MARGIN_PX = 8

SUPPORTED_AUDIO_EXTENSIONS: frozenset[str] = frozenset(
    {".mp3", ".flac", ".ogg", ".opus", ".m4a", ".wav"}
)
SUPPORTED_PLAYLIST_EXTENSIONS: frozenset[str] = frozenset({".m3u", ".m3u8"})

SEEK_STEP_MS = 5_000
SEEK_LARGE_STEP_MS = 15_000
PREV_RESTART_THRESHOLD_MS = 3_000
VOLUME_STEP_PCT = 5
DEFAULT_VOLUME_PCT = 85

REPEAT_MODES: tuple[str, ...] = ("Off", "All", "One")

SLEEP_FADE_WINDOW_MS = 10_000
SLEEP_MIN_FADE_SCALE = 0.05
SLEEP_MAX_MINUTES = 480
SLEEP_PRESETS_MIN: tuple[int, ...] = (5, 10, 15, 30, 45, 60, 90, 120)

SHORTCUT_TABLE: list[tuple[str, str]] = [
    ("play / pause", "space / f8 (media play)"),
    ("seek ±5s / ±15s", "left / right  (shift ±15s)"),
    ("next track", "n / down / f9 (media next)"),
    ("previous track", "p / up / f7 (media prev · >3s)"),
    ("volume ±5%", "= / +  and  -"),
    ("mute / unmute", "m"),
    ("toggle shuffle", "s"),
    ("cycle repeat", "r  (off -> all -> one)"),
    ("toggle playlist", "h"),
    ("sleep timer", "t  (presets · custom min · end · fade)"),
    ("open folder", "o / cmd+o"),
    ("open .m3u/.m3u8", "cmd+shift+o"),
    ("append files", "a / cmd+a"),
    ("track switcher", "l / /  (filter · ↑↓ · enter · del · cmd+↑↓)"),
    ("saved playlists", "cmd+l  (filter · enter · cmd+p · cmd+e · del)"),
    ("save playlist", "cmd+s  (inline save as)"),
    ("export .m3u/.m3u8", "cmd+shift+s"),
    ("clear queue", "cmd+n / cmd+w  (cmd+z undo)"),
    ("cycle telemetry", "cmd+i"),
    ("font size", "cmd+= / cmd+- / cmd+0 / pinch"),
    ("font family", "cmd+m  (mono / sans)"),
    ("surface theme", "cmd+shift+d  (dark / light)"),
    ("fullscreen / frameless", "f11 / ctrl+cmd+f / cmd+shift+f"),
    ("shortcuts overlay", "f1"),
    ("close / quit", "esc / cmd+q"),
]


# ---------------------------------------------------------------------------
# Font Probing, Modifier & Formatting Helpers
# ---------------------------------------------------------------------------
def has_cmd(mods: Qt.KeyboardModifier) -> bool:
    """Return True if Command (ControlModifier in macOS Qt) or physical Control (MetaModifier) is held."""
    return bool(mods & CMD_MODS)


def is_ctrl_cmd_chord(mods: Qt.KeyboardModifier) -> bool:
    """Return True if both physical Control (MetaModifier) and Command (ControlModifier) are held."""
    return bool(
        (mods & Qt.KeyboardModifier.ControlModifier)
        and (mods & Qt.KeyboardModifier.MetaModifier)
    )


def probe_font_family(candidates: list[str], fallback: str) -> str:
    """Probe installed system fonts and return the first exact available match."""
    installed = QFontDatabase.families()
    lookup = {fam.lower(): fam for fam in installed}
    for candidate in candidates:
        matched = lookup.get(candidate.lower())
        if matched:
            return matched
    return fallback


def make_font(
    family: str,
    point_size: int,
    *,
    bold: bool = False,
    monospace: bool = False,
) -> QFont:
    font = QFont(family, point_size)
    font.setWeight(QFont.Weight.Bold if bold else QFont.Weight.Normal)
    if monospace:
        font.setStyleHint(QFont.StyleHint.Monospace)
        font.setFixedPitch(True)
    else:
        font.setStyleHint(QFont.StyleHint.SansSerif)
    return font


def load_app_icon() -> QIcon:
    for name in ICON_CANDIDATES:
        candidate = _APP_DIR / name
        if candidate.is_file():
            icon = QIcon(str(candidate))
            if not icon.isNull():
                return icon
    return QIcon()


def format_mm_ss(ms: int) -> str:
    """Format milliseconds strictly as MM:SS."""
    total_seconds = max(0, int(ms // 1000))
    minutes = total_seconds // 60
    seconds = total_seconds % 60
    return f"{minutes:02d}:{seconds:02d}"


def format_sleep_countdown(ms: int) -> str:
    """Format sleep timer remaining milliseconds as MM:SS or H:MM:SS (rounding up whole seconds)."""
    total_seconds = max(0, (int(ms) + 999) // 1000) if ms > 0 else 0
    hours = total_seconds // 3600
    minutes = (total_seconds % 3600) // 60
    seconds = total_seconds % 60
    if hours > 0:
        return f"{hours}:{minutes:02d}:{seconds:02d}"
    return f"{minutes:02d}:{seconds:02d}"


def compute_sleep_fade_scale(
    remaining_ms: int,
    fade_enabled: bool,
    fade_window_ms: int = SLEEP_FADE_WINDOW_MS,
) -> float:
    """Return linear volume multiplier in [SLEEP_MIN_FADE_SCALE, 1.0] for sleep fade-out."""
    if not fade_enabled or fade_window_ms <= 0 or remaining_ms >= fade_window_ms:
        return 1.0
    if remaining_ms <= 0:
        return SLEEP_MIN_FADE_SCALE
    ratio = float(remaining_ms) / float(fade_window_ms)
    scale = SLEEP_MIN_FADE_SCALE + (1.0 - SLEEP_MIN_FADE_SCALE) * ratio
    return max(SLEEP_MIN_FADE_SCALE, min(1.0, scale))


def format_timestamp(epoch_ms: int) -> str:
    dt = datetime.datetime.fromtimestamp(epoch_ms / 1000.0)
    return dt.strftime("%b %-d, %H:%M")


def natural_sort_key(path: Path) -> list[Any]:
    """Natural sort key so track 2 precedes track 10."""
    parts = re.split(r"(\d+)", str(path).lower())
    return [int(p) if p.isdigit() else p for p in parts]


def clean_filename_title(path: Path) -> str:
    """Produce a clean fallback track title from an audio filename."""
    stem = path.stem
    stem = re.sub(r"\s*\[[A-Za-z0-9_-]{11}\]\s*$", "", stem)
    stem = re.sub(r"^\d{1,3}\s*[-._)]\s+", "", stem)
    stem = stem.replace("_", " ")
    stem = re.sub(r"\s+", " ", stem).strip()
    return stem or path.stem


def auto_generate_playlist_name(tracks: list[Track], fallback_dir: str = "") -> str:
    """Auto-name a playlist from common parent folder or timestamp (like Scratchpad)."""
    if tracks:
        parents = {t.path.parent.name for t in tracks if t.path.parent.name}
        if len(parents) == 1:
            folder_name = next(iter(parents)).strip()
            if folder_name:
                return folder_name[:32]
    if fallback_dir:
        name = Path(fallback_dir).name.strip()
        if name:
            return name[:32]
    now_str = datetime.datetime.now().strftime("%b %-d, %H:%M")
    return f"Playlist {now_str}"


# ---------------------------------------------------------------------------
# Track & Saved Playlist Models + SQLite Repository (Scratchpad Pattern)
# ---------------------------------------------------------------------------
@dataclass(slots=True)
class Track:
    path: Path
    title: str
    artist: str = "Unknown Artist"
    duration_ms: int = 0
    metadata_loaded: bool = False


@dataclass(slots=True)
class SavedPlaylist:
    id: int
    name: str
    track_paths: list[str]
    track_count: int
    is_pinned: bool
    created_at: int  # epoch ms
    updated_at: int  # epoch ms


class PlaylistRepository:
    """SQLite persistence for Saved Playlists Library, track metadata cache, session, and preferences."""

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
                CREATE TABLE IF NOT EXISTS playlists (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    name TEXT NOT NULL,
                    tracks_json TEXT NOT NULL,
                    track_count INTEGER NOT NULL DEFAULT 0,
                    is_pinned INTEGER NOT NULL DEFAULT 0,
                    created_at INTEGER NOT NULL,
                    updated_at INTEGER NOT NULL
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
            self._conn.execute(
                """
                CREATE TABLE IF NOT EXISTS track_metadata_cache (
                    path TEXT PRIMARY KEY,
                    mtime_ns INTEGER NOT NULL,
                    size INTEGER NOT NULL,
                    title TEXT NOT NULL,
                    artist TEXT NOT NULL,
                    duration_ms INTEGER NOT NULL
                )
                """
            )

    def close(self) -> None:
        try:
            self._conn.close()
        except Exception:
            pass

    def get_all_prefs(self) -> dict[str, str]:
        rows = self._conn.execute("SELECT key, value FROM preferences").fetchall()
        return {str(r["key"]): str(r["value"]) for r in rows}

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
        with self._conn:
            self._conn.executemany(
                "INSERT OR REPLACE INTO preferences (key, value) VALUES (?, ?)",
                [(k, str(v)) for k, v in mapping.items()],
            )

    def get_cached_metadata(
        self, paths: list[str]
    ) -> dict[str, tuple[int, int, str, str, int]]:
        """Batch-fetch cached (mtime_ns, size, title, artist, duration_ms) by file path."""
        if not paths:
            return {}
        result: dict[str, tuple[int, int, str, str, int]] = {}
        chunk_size = 450
        for start in range(0, len(paths), chunk_size):
            chunk = paths[start : start + chunk_size]
            placeholders = ",".join("?" for _ in chunk)
            rows = self._conn.execute(
                f"SELECT path, mtime_ns, size, title, artist, duration_ms "
                f"FROM track_metadata_cache WHERE path IN ({placeholders})",
                chunk,
            ).fetchall()
            for r in rows:
                result[str(r["path"])] = (
                    int(r["mtime_ns"]),
                    int(r["size"]),
                    str(r["title"]),
                    str(r["artist"]),
                    int(r["duration_ms"]),
                )
        return result

    def upsert_metadata_batch(
        self, rows: list[tuple[str, int, int, str, str, int]]
    ) -> None:
        """Persist text-only track metadata entries to SQLite cache (zero cover art)."""
        if not rows:
            return
        try:
            with self._conn:
                self._conn.executemany(
                    """
                    INSERT OR REPLACE INTO track_metadata_cache
                        (path, mtime_ns, size, title, artist, duration_ms)
                    VALUES (?, ?, ?, ?, ?, ?)
                    """,
                    rows,
                )
        except sqlite3.Error:
            pass

    @staticmethod
    def _row_to_playlist(row: sqlite3.Row) -> SavedPlaylist:
        try:
            paths = json.loads(str(row["tracks_json"]))
            if not isinstance(paths, list):
                paths = []
        except Exception:
            paths = []
        clean_paths = [str(p) for p in paths]
        return SavedPlaylist(
            id=int(row["id"]),
            name=str(row["name"]),
            track_paths=clean_paths,
            track_count=len(clean_paths),
            is_pinned=bool(row["is_pinned"]),
            created_at=int(row["created_at"]),
            updated_at=int(row["updated_at"]),
        )

    def list_playlists(self, search_query: str = "") -> list[SavedPlaylist]:
        query = search_query.strip()
        if query:
            like = f"%{query}%"
            rows = self._conn.execute(
                """
                SELECT * FROM playlists
                WHERE name LIKE ? OR tracks_json LIKE ?
                ORDER BY is_pinned DESC, updated_at DESC
                """,
                (like, like),
            ).fetchall()
        else:
            rows = self._conn.execute(
                "SELECT * FROM playlists ORDER BY is_pinned DESC, updated_at DESC"
            ).fetchall()
        return [self._row_to_playlist(r) for r in rows]

    def get_playlist_by_id(self, playlist_id: int) -> SavedPlaylist | None:
        row = self._conn.execute(
            "SELECT * FROM playlists WHERE id = ?", (playlist_id,)
        ).fetchone()
        return self._row_to_playlist(row) if row else None

    def upsert_playlist(
        self,
        name: str,
        track_paths: list[str],
        playlist_id: int | None = None,
        created_at: int | None = None,
        is_pinned: bool = False,
    ) -> int:
        now_ms = int(datetime.datetime.now().timestamp() * 1000)
        encoded = json.dumps(track_paths, ensure_ascii=False)
        count = len(track_paths)
        existing = self.get_playlist_by_id(playlist_id) if playlist_id is not None else None

        with self._conn:
            if existing is not None:
                self._conn.execute(
                    """
                    UPDATE playlists
                    SET name = ?, tracks_json = ?, track_count = ?,
                        is_pinned = ?, updated_at = ?
                    WHERE id = ?
                    """,
                    (name, encoded, count, int(existing.is_pinned), now_ms, existing.id),
                )
                return existing.id
            created = created_at if created_at is not None else now_ms
            cur = self._conn.execute(
                """
                INSERT INTO playlists (name, tracks_json, track_count, is_pinned, created_at, updated_at)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                (name, encoded, count, int(is_pinned), created, now_ms),
            )
            return int(cur.lastrowid or 0)

    def restore_playlist(self, playlist: SavedPlaylist) -> int:
        encoded = json.dumps(playlist.track_paths, ensure_ascii=False)
        with self._conn:
            cur = self._conn.execute(
                """
                INSERT OR REPLACE INTO playlists (id, name, tracks_json, track_count, is_pinned, created_at, updated_at)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    playlist.id,
                    playlist.name,
                    encoded,
                    len(playlist.track_paths),
                    int(playlist.is_pinned),
                    playlist.created_at,
                    playlist.updated_at,
                ),
            )
            return int(cur.lastrowid or playlist.id)

    def toggle_pin(self, playlist: SavedPlaylist) -> None:
        with self._conn:
            self._conn.execute(
                "UPDATE playlists SET is_pinned = ? WHERE id = ?",
                (0 if playlist.is_pinned else 1, playlist.id),
            )

    def delete_playlist(self, playlist_id: int) -> None:
        with self._conn:
            self._conn.execute("DELETE FROM playlists WHERE id = ?", (playlist_id,))


# ---------------------------------------------------------------------------
# Zero-Cover-Art Metadata Scanner & M3U / M3U8 Playlist I/O
# ---------------------------------------------------------------------------
def read_track_metadata(path: Path) -> tuple[str, str, int]:
    """
    Read strictly text title, artist, and duration (zero cover art frames).
    Uses stdlib wave fast-path for uncompressed .wav files and lazy-loads
    mutagen (easy=True) only for tagged compressed formats.
    """
    fallback_title = clean_filename_title(path)
    title = fallback_title
    artist = "Unknown Artist"
    duration_ms = 0

    if path.suffix.lower() == ".wav":
        try:
            with wave.open(str(path), "rb") as wf:
                rate = wf.getframerate()
                if rate > 0:
                    duration_ms = int(round((wf.getnframes() / float(rate)) * 1000))
            return title, artist, duration_ms
        except Exception:
            pass

    try:
        audio = _get_mutagen().File(str(path), easy=True)
        if audio is not None:
            raw_title = audio.get("title")
            if raw_title and isinstance(raw_title, list) and str(raw_title[0]).strip():
                title = str(raw_title[0]).strip()

            raw_artist = audio.get("artist") or audio.get("albumartist")
            if raw_artist and isinstance(raw_artist, list) and str(raw_artist[0]).strip():
                artist = str(raw_artist[0]).strip()

            info = getattr(audio, "info", None)
            length = getattr(info, "length", 0.0) if info is not None else 0.0
            if length and length > 0:
                duration_ms = int(round(length * 1000))
    except Exception:
        pass

    return title, artist, duration_ms


def parse_m3u_playlist(m3u_path: Path) -> list[Path]:
    """Parse an .m3u or .m3u8 playlist preserving explicit track order."""
    tracks: list[Path] = []
    seen: set[Path] = set()
    base_dir = m3u_path.expanduser().resolve().parent

    try:
        lines = m3u_path.read_text(encoding="utf-8", errors="replace").splitlines()
    except OSError:
        return tracks

    for raw in lines:
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        if line.lower().startswith("file://"):
            parsed = urllib.parse.urlparse(line)
            candidate = Path(urllib.parse.unquote(parsed.path))
        else:
            candidate = Path(line)
            if not candidate.is_absolute():
                candidate = base_dir / candidate
        try:
            resolved = candidate.expanduser().resolve()
        except OSError:
            continue
        if (
            resolved.is_file()
            and resolved.suffix.lower() in SUPPORTED_AUDIO_EXTENSIONS
            and resolved not in seen
        ):
            seen.add(resolved)
            tracks.append(resolved)

    return tracks


def write_m3u_playlist(m3u_path: Path, tracks: list[Track]) -> None:
    """Write a standard UTF-8 #EXTM3U playlist file."""
    lines = ["#EXTM3U"]
    for track in tracks:
        secs = max(-1, int(track.duration_ms // 1000)) if track.duration_ms > 0 else -1
        lines.append(f"#EXTINF:{secs},{track.artist} - {track.title}")
        lines.append(str(track.path))
    m3u_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def scan_audio_targets(targets: list[Path]) -> list[Path]:
    """
    Collect supported audio files recursively from directories, direct files,
    or .m3u/.m3u8 playlists. Explicit playlist order is preserved; directory
    scans are naturally sorted.
    """
    discovered: list[Path] = []
    seen: set[Path] = set()

    for target in targets:
        try:
            resolved = target.expanduser().resolve()
        except OSError:
            continue

        if resolved.is_file():
            ext = resolved.suffix.lower()
            if ext in SUPPORTED_PLAYLIST_EXTENSIONS:
                for p in parse_m3u_playlist(resolved):
                    if p not in seen:
                        seen.add(p)
                        discovered.append(p)
            elif ext in SUPPORTED_AUDIO_EXTENSIONS and resolved not in seen:
                seen.add(resolved)
                discovered.append(resolved)
        elif resolved.is_dir():
            dir_files: list[Path] = []
            for root, dirs, files in os.walk(resolved):
                dirs[:] = sorted(
                    (d for d in dirs if not d.startswith(".")),
                    key=str.lower,
                )
                root_path = Path(root)
                for fname in files:
                    if fname.startswith("."):
                        continue
                    dot = fname.rfind(".")
                    if dot <= 0 or fname[dot:].lower() not in SUPPORTED_AUDIO_EXTENSIONS:
                        continue
                    fpath = root_path / fname
                    if fpath not in seen:
                        seen.add(fpath)
                        dir_files.append(fpath)
            dir_files.sort(key=natural_sort_key)
            discovered.extend(dir_files)

    return discovered


class MetadataWorker(QThread):
    """Background reader for track text metadata & duration (zero cover art)."""

    # list of (path_str, mtime_ns, size, title, artist, duration_ms)
    batchReady = pyqtSignal(list)

    def __init__(self, tracks: list[Track], start_index: int = 0) -> None:
        super().__init__()
        indexed: list[tuple[int, Path]] = [
            (i, t.path)
            for i, t in enumerate(tracks)
            if not t.metadata_loaded
        ]
        if start_index > 0:
            indexed.sort(key=lambda pair: (pair[0] < start_index, pair[0]))
        self._paths: list[Path] = [p for _, p in indexed]

    def has_work(self) -> bool:
        return bool(self._paths)

    def run(self) -> None:
        batch: list[tuple[str, int, int, str, str, int]] = []
        for path in self._paths:
            if self.isInterruptionRequested():
                return
            try:
                st = os.stat(path)
                mtime_ns, size = st.st_mtime_ns, st.st_size
            except OSError:
                mtime_ns, size = 0, 0
            title, artist, duration_ms = read_track_metadata(path)
            batch.append((str(path), mtime_ns, size, title, artist, duration_ms))
            if len(batch) >= 64:
                self.batchReady.emit(batch)
                batch = []
        if batch and not self.isInterruptionRequested():
            self.batchReady.emit(batch)


# ---------------------------------------------------------------------------
# macOS Global Unfocused Media Key Engine (MediaPlayer.framework + CGEventTap)
# ---------------------------------------------------------------------------
# macOS IOKit / ev_keymap.h NX_KEYTYPE_* hardware media keycodes (NX_SYSDEFINED subtype 8)
MACOS_NX_MEDIA_KEY_MAP: dict[int, str] = {
    16: "play_pause",  # NX_KEYTYPE_PLAY
    17: "next",        # NX_KEYTYPE_NEXT
    18: "previous",    # NX_KEYTYPE_PREVIOUS
    19: "seek_fwd",    # NX_KEYTYPE_FAST
    20: "seek_back",   # NX_KEYTYPE_REWIND
}


def decode_macos_nx_media_event(subtype: int, data1: int) -> str | None:
    """
    Decode a macOS NSEventTypeSystemDefined (NX_SYSDEFINED=14) event's subtype & data1.
    Returns the media action string on initial key-down (key_state == 0x0A, repeat == 0),
    or None if not a media key down event.
    """
    if subtype != 8:
        return None
    key_code = (data1 & 0xFFFF0000) >> 16
    key_flags = data1 & 0x0000FFFF
    key_state = (key_flags & 0xFF00) >> 8
    is_repeat = bool(key_flags & 0x1)
    if key_state == 0x0A and not is_repeat:
        return MACOS_NX_MEDIA_KEY_MAP.get(key_code)
    return None


class GlobalMediaKeyListener(QObject):
    """
    Captures hardware media keys globally on macOS even when unfocused/minimized
    via a listen-only CoreGraphics CGEventTap for NX_SYSDEFINED (F7/F8/F9).
    """

    actionTriggered = pyqtSignal(str)

    def __init__(self, parent: QObject | None = None, *, enable_threads: bool = True) -> None:
        super().__init__(parent)
        self._started = False
        self._stopped = False
        self.active_backends: list[str] = []
        self._threads: list[threading.Thread] = []
        self._macos_runloop: int | None = None
        self._macos_cf: Any = None

        if enable_threads:
            self.start()

    def start(self) -> None:
        if self._started or self._stopped:
            return
        self._started = True
        if sys.platform == "darwin" and os.environ.get("QT_QPA_PLATFORM") != "offscreen":
            t_mac = threading.Thread(target=self._macos_cgevent_loop, daemon=True)
            t_mac.start()
            self._threads.append(t_mac)

    def stop(self) -> None:
        self._stopped = True
        if self._macos_runloop and self._macos_cf is not None:
            try:
                self._macos_cf.CFRunLoopStop(ctypes.c_void_p(self._macos_runloop))
            except Exception:
                pass
        for t in self._threads:
            if t.is_alive():
                t.join(timeout=0.35)
        self._threads.clear()

    def _macos_cgevent_loop(self) -> None:
        """
        macOS CoreGraphics event tap listening for NX_SYSDEFINED (14) hardware media keys.
        Uses kCGEventTapOptionListenOnly so it never blocks system events.
        """
        try:
            cg = ctypes.cdll.LoadLibrary(
                "/System/Library/Frameworks/ApplicationServices.framework/ApplicationServices"
            )
            cf = ctypes.cdll.LoadLibrary(
                "/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation"
            )
            objc = ctypes.cdll.LoadLibrary("/usr/lib/libobjc.A.dylib")
            ctypes.cdll.LoadLibrary("/System/Library/Frameworks/AppKit.framework/AppKit")

            objc.objc_getClass.restype = ctypes.c_void_p
            objc.objc_getClass.argtypes = [ctypes.c_char_p]
            objc.sel_registerName.restype = ctypes.c_void_p
            objc.sel_registerName.argtypes = [ctypes.c_char_p]

            msg_id = ctypes.CFUNCTYPE(
                ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            msg_void = ctypes.CFUNCTYPE(
                None, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            msg_id_ptr = ctypes.CFUNCTYPE(
                ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            msg_long = ctypes.CFUNCTYPE(
                ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            msg_short = ctypes.CFUNCTYPE(
                ctypes.c_short, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))

            ns_pool_cls = objc.objc_getClass(b"NSAutoreleasePool")
            sel_alloc = objc.sel_registerName(b"alloc")
            sel_init = objc.sel_registerName(b"init")
            sel_drain = objc.sel_registerName(b"drain")

            ns_event_cls = objc.objc_getClass(b"NSEvent")
            sel_with_cg = objc.sel_registerName(b"eventWithCGEvent:")
            sel_subtype = objc.sel_registerName(b"subtype")
            sel_data1 = objc.sel_registerName(b"data1")

            TAP_CALLBACK = ctypes.CFUNCTYPE(
                ctypes.c_void_p,
                ctypes.c_void_p,
                ctypes.c_uint32,
                ctypes.c_void_p,
                ctypes.c_void_p,
            )

            cg.CGEventTapEnable.restype = None
            cg.CGEventTapEnable.argtypes = [ctypes.c_void_p, ctypes.c_bool]

            tap_holder: list[int] = [0]

            def _on_tap(_proxy: int, ev_type: int, event_ref: int, _user_info: int) -> int:
                # Re-enable tap if macOS disabled it due to sleep/wake timeout or user input
                # (kCGEventTapDisabledByTimeout == 0xFFFFFFFE, kCGEventTapDisabledByUserInput == 0xFFFFFFFF)
                if ev_type in (0xFFFFFFFE, 0xFFFFFFFF):
                    if tap_holder[0]:
                        try:
                            cg.CGEventTapEnable(tap_holder[0], True)
                        except Exception:
                            pass
                    return event_ref
                # 14 == NX_SYSDEFINED / NSEventTypeSystemDefined
                if ev_type == 14 and event_ref and ns_event_cls:
                    pool = 0
                    try:
                        if ns_pool_cls:
                            pool = msg_id(msg_id(ns_pool_cls, sel_alloc), sel_init)
                        ns_ev = msg_id_ptr(ns_event_cls, sel_with_cg, event_ref)
                        if ns_ev:
                            subtype = int(msg_short(ns_ev, sel_subtype))
                            data1 = int(msg_long(ns_ev, sel_data1))
                            action = decode_macos_nx_media_event(subtype, data1)
                            if action is not None:
                                self.actionTriggered.emit(action)
                    except Exception:
                        pass
                    finally:
                        if pool:
                            try:
                                msg_void(pool, sel_drain)
                            except Exception:
                                pass
                return event_ref

            cb_ref = TAP_CALLBACK(_on_tap)

            cg.CGEventTapCreate.restype = ctypes.c_void_p
            cg.CGEventTapCreate.argtypes = [
                ctypes.c_uint32,
                ctypes.c_uint32,
                ctypes.c_uint32,
                ctypes.c_uint64,
                TAP_CALLBACK,
                ctypes.c_void_p,
            ]
            # kCGSessionEventTap=1, kCGHeadInsertEventTap=0, kCGEventTapOptionListenOnly=1
            tap = cg.CGEventTapCreate(1, 0, 1, 1 << 14, cb_ref, None)
            if not tap:
                return
            tap_holder[0] = tap

            cf.CFMachPortCreateRunLoopSource.restype = ctypes.c_void_p
            cf.CFMachPortCreateRunLoopSource.argtypes = [
                ctypes.c_void_p,
                ctypes.c_void_p,
                ctypes.c_long,
            ]
            cf.CFRunLoopGetCurrent.restype = ctypes.c_void_p
            cf.CFRunLoopGetCurrent.argtypes = []
            cf.CFRunLoopAddSource.restype = None
            cf.CFRunLoopAddSource.argtypes = [
                ctypes.c_void_p,
                ctypes.c_void_p,
                ctypes.c_void_p,
            ]
            cf.CFRunLoopRun.restype = None
            cf.CFRunLoopRun.argtypes = []
            cf.CFRunLoopStop.restype = None
            cf.CFRunLoopStop.argtypes = [ctypes.c_void_p]

            source = cf.CFMachPortCreateRunLoopSource(None, tap, 0)
            if not source:
                return

            loop = cf.CFRunLoopGetCurrent()
            kCFRunLoopCommonModes = ctypes.c_void_p.in_dll(cf, "kCFRunLoopCommonModes")
            cf.CFRunLoopAddSource(loop, source, kCFRunLoopCommonModes)
            self._macos_runloop = loop
            self._macos_cf = cf
            self.active_backends.append("macos_cgevent")
            cf.CFRunLoopRun()
        except Exception:
            pass


class MacOSRemoteCommandService(QObject):
    """
    Native macOS MediaPlayer.framework bridge (MPRemoteCommandCenter + MPNowPlayingInfoCenter)
    via ctypes libobjc.dylib. Routes physical F7/F8/F9 media keys, Touch Bar, AirPods, and
    Control Center media controls to Minimal Music Player and publishes text-only
    Now Playing track title, artist, and duration (strictly zero cover art).
    """

    actionTriggered = pyqtSignal(str)

    def __init__(self, parent: QObject | None = None) -> None:
        super().__init__(parent)
        self.registered = False
        self._callbacks: list[Any] = []
        self._objc: Any = None
        self._target_instance: int = 0
        self._registered_commands: list[int] = []
        self._sel_remove_target: int = 0
        self._sel_set_enabled: int = 0
        self._msg_void_bool: Any = None
        self._msg_void_id: Any = None
        self._info_center: int | None = None
        self._sel_set_pb_state: int | None = None
        self._sel_set_now_playing: int | None = None
        self._msg_set_state: Any = None
        self._msg_set_info: Any = None
        self._msg_id: Any = None
        self._msg_void: Any = None
        self._msg_id_cstr: Any = None
        self._msg_id_double: Any = None
        self._msg_void_2id: Any = None
        self._ns_pool_cls: int = 0
        self._ns_dict_cls: int = 0
        self._ns_str_cls: int = 0
        self._ns_num_cls: int = 0
        self._sel_alloc: int = 0
        self._sel_init: int = 0
        self._sel_drain: int = 0
        self._sel_dict: int = 0
        self._sel_str_utf8: int = 0
        self._sel_num_double: int = 0
        self._sel_set_obj_key: int = 0
        self._mp_keys: dict[str, int] = {}

        if sys.platform != "darwin":
            return

        try:
            objc = ctypes.cdll.LoadLibrary("/usr/lib/libobjc.A.dylib")
            ctypes.cdll.LoadLibrary(
                "/System/Library/Frameworks/Foundation.framework/Foundation"
            )
            mp_fw = ctypes.cdll.LoadLibrary(
                "/System/Library/Frameworks/MediaPlayer.framework/MediaPlayer"
            )

            objc.objc_getClass.restype = ctypes.c_void_p
            objc.objc_getClass.argtypes = [ctypes.c_char_p]
            objc.sel_registerName.restype = ctypes.c_void_p
            objc.sel_registerName.argtypes = [ctypes.c_char_p]
            objc.objc_allocateClassPair.restype = ctypes.c_void_p
            objc.objc_allocateClassPair.argtypes = [
                ctypes.c_void_p,
                ctypes.c_char_p,
                ctypes.c_size_t,
            ]
            objc.objc_registerClassPair.restype = None
            objc.objc_registerClassPair.argtypes = [ctypes.c_void_p]
            objc.class_addMethod.restype = ctypes.c_bool
            objc.class_addMethod.argtypes = [
                ctypes.c_void_p,
                ctypes.c_void_p,
                ctypes.c_void_p,
                ctypes.c_char_p,
            ]

            msg_id = ctypes.CFUNCTYPE(
                ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            msg_void = ctypes.CFUNCTYPE(
                None, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            msg_void_bool = ctypes.CFUNCTYPE(
                None, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_bool
            )(("objc_msgSend", objc))
            msg_void_id_sel = ctypes.CFUNCTYPE(
                None, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            self._msg_set_state = ctypes.CFUNCTYPE(
                None, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_ulong
            )(("objc_msgSend", objc))
            self._msg_set_info = ctypes.CFUNCTYPE(
                None, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
            )(("objc_msgSend", objc))
            self._msg_id = msg_id
            self._msg_void = msg_void
            self._msg_void_bool = msg_void_bool
            self._msg_void_id = self._msg_set_info
            self._msg_id_cstr = ctypes.CFUNCTYPE(
                ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_char_p
            )(("objc_msgSend", objc))
            self._msg_id_double = ctypes.CFUNCTYPE(
                ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_double
            )(("objc_msgSend", objc))
            self._msg_void_2id = msg_void_id_sel

            CMD_HANDLER = ctypes.CFUNCTYPE(
                ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p
            )

            cls_name = f"MMPMacCommandTarget_{id(self)}".encode("ascii")
            ns_object = objc.objc_getClass(b"NSObject")
            target_cls = objc.objc_allocateClassPair(ns_object, cls_name, 0)
            if not target_cls:
                return

            bindings = (
                (b"onTogglePlayPause:", "play_pause", b"togglePlayPauseCommand"),
                (b"onPlay:", "play", b"playCommand"),
                (b"onPause:", "pause", b"pauseCommand"),
                (b"onStop:", "stop", b"stopCommand"),
                (b"onNextTrack:", "next", b"nextTrackCommand"),
                (b"onPreviousTrack:", "previous", b"previousTrackCommand"),
            )

            for sel_bytes, action_name, _cmd_prop in bindings:
                def _make_handler(act: str):
                    def _handler(_self_ptr: int, _cmd_ptr: int, _event_ptr: int) -> int:
                        # Emit via Qt signal for thread-safe queued dispatch on GUI thread
                        self.actionTriggered.emit(act)
                        return 0  # MPRemoteCommandHandlerStatusSuccess
                    return CMD_HANDLER(_handler)

                cb = _make_handler(action_name)
                self._callbacks.append(cb)
                sel = objc.sel_registerName(sel_bytes)
                objc.class_addMethod(
                    target_cls,
                    sel,
                    ctypes.cast(cb, ctypes.c_void_p),
                    b"q@:@",
                )

            objc.objc_registerClassPair(target_cls)
            target_instance = msg_id(
                msg_id(target_cls, objc.sel_registerName(b"alloc")),
                objc.sel_registerName(b"init"),
            )
            self._target_instance = int(target_instance or 0)

            cc_cls = objc.objc_getClass(b"MPRemoteCommandCenter")
            shared_cc = msg_id(cc_cls, objc.sel_registerName(b"sharedCommandCenter"))
            if not shared_cc:
                return

            sel_set_enabled = objc.sel_registerName(b"setEnabled:")
            sel_add_target = objc.sel_registerName(b"addTarget:action:")
            self._sel_set_enabled = int(sel_set_enabled or 0)
            self._sel_remove_target = int(objc.sel_registerName(b"removeTarget:") or 0)

            for sel_bytes, _action_name, cmd_prop in bindings:
                cmd_obj = msg_id(shared_cc, objc.sel_registerName(cmd_prop))
                if cmd_obj:
                    msg_void_bool(cmd_obj, sel_set_enabled, True)
                    msg_void_id_sel(
                        cmd_obj,
                        sel_add_target,
                        target_instance,
                        objc.sel_registerName(sel_bytes),
                    )
                    self._registered_commands.append(int(cmd_obj))

            ic_cls = objc.objc_getClass(b"MPNowPlayingInfoCenter")
            if ic_cls:
                self._info_center = msg_id(ic_cls, objc.sel_registerName(b"defaultCenter"))
                self._sel_set_pb_state = objc.sel_registerName(b"setPlaybackState:")
                self._sel_set_now_playing = objc.sel_registerName(b"setNowPlayingInfo:")

            self._ns_pool_cls = int(objc.objc_getClass(b"NSAutoreleasePool") or 0)
            self._ns_dict_cls = int(objc.objc_getClass(b"NSMutableDictionary") or 0)
            self._ns_str_cls = int(objc.objc_getClass(b"NSString") or 0)
            self._ns_num_cls = int(objc.objc_getClass(b"NSNumber") or 0)
            self._sel_alloc = int(objc.sel_registerName(b"alloc") or 0)
            self._sel_init = int(objc.sel_registerName(b"init") or 0)
            self._sel_drain = int(objc.sel_registerName(b"drain") or 0)
            self._sel_dict = int(objc.sel_registerName(b"dictionary") or 0)
            self._sel_str_utf8 = int(objc.sel_registerName(b"stringWithUTF8String:") or 0)
            self._sel_num_double = int(objc.sel_registerName(b"numberWithDouble:") or 0)
            self._sel_set_obj_key = int(objc.sel_registerName(b"setObject:forKey:") or 0)

            for key_sym in (
                "MPMediaItemPropertyTitle",
                "MPMediaItemPropertyArtist",
                "MPMediaItemPropertyPlaybackDuration",
                "MPNowPlayingInfoPropertyElapsedPlaybackTime",
                "MPNowPlayingInfoPropertyPlaybackRate",
            ):
                try:
                    ptr = ctypes.c_void_p.in_dll(mp_fw, key_sym)
                    if ptr.value:
                        self._mp_keys[key_sym] = int(ptr.value)
                except ValueError:
                    pass

            self._objc = objc
            self.registered = True
        except Exception:
            self.registered = False

    def update_now_playing(
        self,
        status: str,
        title: str = "",
        artist: str = "",
        duration_ms: int = 0,
        elapsed_ms: int = 0,
    ) -> None:
        if not self.registered or not self._info_center:
            return
        # MPNowPlayingPlaybackState: Playing=1, Paused=2, Stopped=3
        state_code = 1 if status == "Playing" else (2 if status == "Paused" else 3)
        pool = 0
        try:
            if (
                self._ns_pool_cls
                and self._sel_alloc
                and self._sel_init
                and self._msg_id is not None
            ):
                pool = self._msg_id(
                    self._msg_id(self._ns_pool_cls, self._sel_alloc),
                    self._sel_init,
                )

            if self._sel_set_pb_state and self._msg_set_state is not None:
                self._msg_set_state(self._info_center, self._sel_set_pb_state, state_code)

            if (
                self._sel_set_now_playing
                and self._msg_set_info is not None
                and self._ns_dict_cls
                and self._ns_str_cls
                and self._ns_num_cls
                and self._mp_keys
            ):
                info_dict = self._msg_id(self._ns_dict_cls, self._sel_dict)
                if not info_dict:
                    return
                if title and "MPMediaItemPropertyTitle" in self._mp_keys:
                    ns_title = self._msg_id_cstr(
                        self._ns_str_cls, self._sel_str_utf8, title.encode("utf-8")
                    )
                    if ns_title:
                        self._msg_void_2id(
                            info_dict,
                            self._sel_set_obj_key,
                            ns_title,
                            self._mp_keys["MPMediaItemPropertyTitle"],
                        )
                if artist and "MPMediaItemPropertyArtist" in self._mp_keys:
                    ns_artist = self._msg_id_cstr(
                        self._ns_str_cls, self._sel_str_utf8, artist.encode("utf-8")
                    )
                    if ns_artist:
                        self._msg_void_2id(
                            info_dict,
                            self._sel_set_obj_key,
                            ns_artist,
                            self._mp_keys["MPMediaItemPropertyArtist"],
                        )
                if "MPMediaItemPropertyPlaybackDuration" in self._mp_keys:
                    ns_dur = self._msg_id_double(
                        self._ns_num_cls,
                        self._sel_num_double,
                        max(0.0, duration_ms / 1000.0),
                    )
                    if ns_dur:
                        self._msg_void_2id(
                            info_dict,
                            self._sel_set_obj_key,
                            ns_dur,
                            self._mp_keys["MPMediaItemPropertyPlaybackDuration"],
                        )
                if "MPNowPlayingInfoPropertyElapsedPlaybackTime" in self._mp_keys:
                    ns_el = self._msg_id_double(
                        self._ns_num_cls,
                        self._sel_num_double,
                        max(0.0, elapsed_ms / 1000.0),
                    )
                    if ns_el:
                        self._msg_void_2id(
                            info_dict,
                            self._sel_set_obj_key,
                            ns_el,
                            self._mp_keys["MPNowPlayingInfoPropertyElapsedPlaybackTime"],
                        )
                if "MPNowPlayingInfoPropertyPlaybackRate" in self._mp_keys:
                    ns_rate = self._msg_id_double(
                        self._ns_num_cls,
                        self._sel_num_double,
                        1.0 if status == "Playing" else 0.0,
                    )
                    if ns_rate:
                        self._msg_void_2id(
                            info_dict,
                            self._sel_set_obj_key,
                            ns_rate,
                            self._mp_keys["MPNowPlayingInfoPropertyPlaybackRate"],
                        )
                self._msg_set_info(self._info_center, self._sel_set_now_playing, info_dict)
        except Exception:
            pass
        finally:
            if pool and self._sel_drain and self._msg_void is not None:
                try:
                    self._msg_void(pool, self._sel_drain)
                except Exception:
                    pass

    def stop(self) -> None:
        """Unregister remote command targets and clear Now Playing metadata."""
        if not self.registered:
            return
        self.registered = False
        try:
            if (
                self._target_instance
                and self._sel_remove_target
                and self._msg_void_id is not None
            ):
                for cmd_obj in self._registered_commands:
                    if cmd_obj:
                        self._msg_void_id(
                            cmd_obj, self._sel_remove_target, self._target_instance
                        )
                        if self._sel_set_enabled and self._msg_void_bool is not None:
                            self._msg_void_bool(cmd_obj, self._sel_set_enabled, False)
            if (
                self._info_center
                and self._sel_set_now_playing
                and self._msg_set_info is not None
            ):
                self._msg_set_info(self._info_center, self._sel_set_now_playing, None)
        except Exception:
            pass
        self._registered_commands.clear()
        self._target_instance = 0
        self._callbacks.clear()


# ---------------------------------------------------------------------------
# Zero-Chrome Widgets (Scratchpad Aesthetic)
# ---------------------------------------------------------------------------
class FlatProgressBar(QWidget):
    """
    Razor-thin 2px flat progress bar.
    Zero borders, zero gradients, zero draggable thumb/knob.
    """

    def __init__(self, parent: QWidget | None = None) -> None:
        super().__init__(parent)
        self._ratio: float = 0.0
        self._track_color = QColor(PALETTE_DARK["meta"])
        self._fill_color = QColor(PALETTE_DARK["active"])
        self.setFixedHeight(2)
        self.setSizePolicy(QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Fixed)
        self.setAttribute(Qt.WidgetAttribute.WA_TransparentForMouseEvents, True)

    def set_progress(self, position_ms: int, duration_ms: int) -> None:
        if duration_ms > 0:
            ratio = max(0.0, min(1.0, position_ms / float(duration_ms)))
        else:
            ratio = 0.0
        if abs(ratio - self._ratio) >= 1e-4 or (ratio in (0.0, 1.0) and ratio != self._ratio):
            self._ratio = ratio
            self.update()

    def set_colors(self, track_hex: str, fill_hex: str) -> None:
        self._track_color = QColor(track_hex)
        self._fill_color = QColor(fill_hex)
        self.update()

    def paintEvent(self, a0: Any) -> None:
        painter = QPainter(self)
        painter.setPen(Qt.PenStyle.NoPen)

        w = self.width()
        h = self.height()
        if w <= 0 or h <= 0:
            return

        painter.fillRect(0, 0, w, h, self._track_color)
        fill_w = int(round(w * self._ratio))
        if fill_w > 0:
            painter.fillRect(0, 0, min(w, fill_w), h, self._fill_color)


class PlaylistTableModel(QAbstractTableModel):
    """
    Virtualized 4-column table model (#, Title, Artist, Duration).
    Allocates zero per-cell QTableWidgetItem objects regardless of playlist size
    (500 or 50,000 tracks) and caches QFont/QBrush instances for fast painting.
    """

    _ALIGN_LEFT = int(Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter)
    _ALIGN_RIGHT = int(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)

    def __init__(self, parent: QObject | None = None) -> None:
        super().__init__(parent)
        self._tracks: list[Track] = []
        self._indices: list[int] | None = None  # None => identity [0..len(tracks)-1]
        self._playing_index: int = -1
        self._selected_row: int = -1
        self._use_cursor_marker: bool = False
        self._idx_width: int = 2
        self._row_count: int = 0

        self._row_font = QFont()
        self._bold_row_font = QFont()
        self._mono_font = QFont()
        self._bold_mono_font = QFont()

        self._sel_bg = QBrush(QColor(PALETTE_DARK["sel_bg"]))
        self._sel_fg = QBrush(QColor(PALETTE_DARK["sel_fg"]))
        self._canvas_bg = QBrush(QColor(PALETTE_DARK["canvas"]))
        self._fg_brush = QBrush(QColor(PALETTE_DARK["fg"]))
        self._meta_brush = QBrush(QColor(PALETTE_DARK["meta"]))

    def set_style(
        self,
        palette: dict[str, str],
        row_font: QFont,
        mono_font: QFont,
    ) -> None:
        self._row_font = QFont(row_font)
        self._bold_row_font = QFont(row_font)
        self._bold_row_font.setBold(True)
        self._mono_font = QFont(mono_font)
        self._bold_mono_font = QFont(mono_font)
        self._bold_mono_font.setBold(True)

        self._sel_bg = QBrush(QColor(palette["sel_bg"]))
        self._sel_fg = QBrush(QColor(palette["sel_fg"]))
        self._canvas_bg = QBrush(QColor(palette["canvas"]))
        self._fg_brush = QBrush(QColor(palette["fg"]))
        self._meta_brush = QBrush(QColor(palette["meta"]))

        if self._row_count > 0:
            self.dataChanged.emit(self.index(0, 0), self.index(self._row_count - 1, 3))

    def rowCount(self, parent: QModelIndex = QModelIndex()) -> int:
        if parent.isValid():
            return 0
        return self._row_count

    def columnCount(self, parent: QModelIndex = QModelIndex()) -> int:
        if parent.isValid():
            return 0
        return 4

    def track_index_for_row(self, row: int) -> int | None:
        if not (0 <= row < self._row_count):
            return None
        return row if self._indices is None else self._indices[row]

    def data(self, index: QModelIndex, role: int = Qt.ItemDataRole.DisplayRole) -> Any:
        if not index.isValid():
            return None
        row = index.row()
        col = index.column()
        if not (0 <= row < self._row_count) or not (0 <= col < 4):
            return None

        track_idx = row if self._indices is None else self._indices[row]

        if role == Qt.ItemDataRole.UserRole:
            return track_idx

        if role == Qt.ItemDataRole.TextAlignmentRole:
            return self._ALIGN_RIGHT if col == 3 else self._ALIGN_LEFT

        is_sel = row == self._selected_row
        is_playing = track_idx == self._playing_index

        if role == Qt.ItemDataRole.DisplayRole:
            track = self._tracks[track_idx]
            if col == 0:
                if self._use_cursor_marker:
                    marker = "›" if is_sel else ("▸" if is_playing else " ")
                else:
                    marker = "▸" if is_playing else " "
                return f"{marker} {track_idx + 1:0{self._idx_width}d}"
            if col == 1:
                return track.title
            if col == 2:
                return track.artist
            return format_mm_ss(track.duration_ms) if track.duration_ms > 0 else "--:--"

        if role == Qt.ItemDataRole.FontRole:
            if col in (0, 3):
                return self._bold_mono_font if is_sel else self._mono_font
            return self._bold_row_font if is_sel else self._row_font

        if role == Qt.ItemDataRole.ForegroundRole:
            if is_sel:
                return self._sel_fg
            return self._fg_brush if is_playing else self._meta_brush

        if role == Qt.ItemDataRole.BackgroundRole:
            return self._sel_bg if is_sel else self._canvas_bg

        return None

    def set_selected_row(self, selected_row: int) -> None:
        old_sel = self._selected_row
        if old_sel == selected_row:
            return
        self._selected_row = selected_row
        for r in (old_sel, selected_row):
            if 0 <= r < self._row_count:
                self.dataChanged.emit(self.index(r, 0), self.index(r, 3))

    def refresh_all(self) -> None:
        if self._row_count > 0:
            self.dataChanged.emit(self.index(0, 0), self.index(self._row_count - 1, 3))

    def update_rows(
        self,
        tracks: list[Track],
        indices: list[int] | None,
        playing_index: int,
        selected_row: int,
        *,
        use_cursor_marker: bool = False,
        structure_changed: bool = True,
    ) -> None:
        new_count = len(tracks) if indices is None else len(indices)
        new_idx_w = max(2, len(str(len(tracks)))) if tracks else 2

        if (
            not structure_changed
            and self._tracks is tracks
            and self._row_count == new_count
            and self._idx_width == new_idx_w
            and self._use_cursor_marker == use_cursor_marker
            and (
                (self._indices is None and indices is None)
                or (self._indices is indices)
            )
        ):
            old_playing = self._playing_index
            old_selected = self._selected_row
            self._playing_index = playing_index
            self._selected_row = selected_row
            changed_rows: set[int] = set()
            if old_selected != selected_row:
                changed_rows.add(old_selected)
                changed_rows.add(selected_row)
            if old_playing != playing_index:
                if self._indices is None:
                    changed_rows.add(old_playing)
                    changed_rows.add(playing_index)
                else:
                    self.refresh_all()
                    return
            for r in changed_rows:
                if 0 <= r < self._row_count:
                    self.dataChanged.emit(self.index(r, 0), self.index(r, 3))
            return

        self.beginResetModel()
        self._tracks = tracks
        self._indices = indices
        self._playing_index = playing_index
        self._selected_row = selected_row
        self._use_cursor_marker = use_cursor_marker
        self._idx_width = new_idx_w
        self._row_count = new_count
        self.endResetModel()


class ZeroChromePlaylistTable(QTableView):
    """
    Virtualized zero-chrome 4-column table (#, Title, Artist, Duration) that aligns
    every column to the exact pixel regardless of CJK/Japanese/fullwidth character widths.
    Zero borders, zero gridlines, zero headers, zero scrollbars, zero per-cell widget bloat.
    """

    trackActivated = pyqtSignal(int)

    def __init__(self, parent: QWidget | None = None) -> None:
        super().__init__(parent)
        self._model = PlaylistTableModel(self)
        self.setModel(self._model)

        self.setMouseTracking(True)
        self.setFrameShape(QFrame.Shape.NoFrame)
        self.setShowGrid(False)
        self.setSelectionMode(QAbstractItemView.SelectionMode.NoSelection)
        self.setEditTriggers(QAbstractItemView.EditTrigger.NoEditTriggers)
        self.setFocusPolicy(Qt.FocusPolicy.NoFocus)
        self.setVerticalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.setTextElideMode(Qt.TextElideMode.ElideRight)
        self.setWordWrap(False)
        self.setCornerButtonEnabled(False)
        self.setCursor(Qt.CursorShape.PointingHandCursor)

        h_header = self.horizontalHeader()
        if h_header is not None:
            h_header.setVisible(False)
            h_header.setMinimumSectionSize(24)

        v_header = self.verticalHeader()
        if v_header is not None:
            v_header.setVisible(False)
            v_header.setMinimumSectionSize(20)
            v_header.setDefaultSectionSize(28)

        self._palette: dict[str, str] = PALETTE_DARK
        self._row_font: QFont = QFont()
        self._mono_font: QFont = QFont()

        self.clicked.connect(self._on_index_clicked)

    def _on_index_clicked(self, index: QModelIndex) -> None:
        if index.isValid():
            self.activate_row(index.row())

    def activate_row(self, row: int) -> None:
        track_idx = self._model.track_index_for_row(row)
        if track_idx is not None:
            self.trackActivated.emit(track_idx)

    def rowCount(self) -> int:
        return self._model.rowCount()

    def columnCount(self) -> int:
        return self._model.columnCount()

    def cell_text(self, row: int, col: int) -> str:
        val = self._model.data(self._model.index(row, col), Qt.ItemDataRole.DisplayRole)
        return str(val) if val is not None else ""

    def cell_rect(self, row: int, col: int) -> QRect:
        return self.visualRect(self._model.index(row, col))

    def clear_rows(self) -> None:
        self._model.update_rows([], [], -1, -1, use_cursor_marker=False, structure_changed=True)

    def set_selected_row(self, selected_row: int) -> None:
        self._model.set_selected_row(selected_row)
        if 0 <= selected_row < self._model.rowCount():
            self.scrollTo(
                self._model.index(selected_row, 0),
                QAbstractItemView.ScrollHint.EnsureVisible,
            )

    def refresh_visible_data(self) -> None:
        self._model.refresh_all()

    def apply_style(
        self,
        palette: dict[str, str],
        row_font: QFont,
        mono_font: QFont,
    ) -> None:
        self._palette = palette
        self._row_font = row_font
        self._mono_font = mono_font

        fm = QFontMetrics(row_font)
        row_h = max(26, fm.height() + 10)
        v_header = self.verticalHeader()
        if v_header is not None:
            v_header.setDefaultSectionSize(row_h)

        self.setStyleSheet(
            f"""
            QTableView {{
                background-color: {palette['canvas']};
                color: {palette['meta']};
                border: none;
                outline: none;
                gridline-color: transparent;
            }}
            QTableView::item {{
                padding: 0px 6px;
                border: none;
            }}
            """
        )
        self._model.set_style(palette, row_font, mono_font)
        self._recompute_column_widths()

    def _recompute_column_widths(self) -> None:
        vp = self.viewport()
        avail_w = vp.width() if (vp is not None and vp.width() > 0) else self.width()
        if avail_w <= 0:
            avail_w = 640

        fm_mono = QFontMetrics(self._mono_font)
        col0_w = max(54, fm_mono.horizontalAdvance("▸ 999 ") + 16)
        col3_w = max(62, fm_mono.horizontalAdvance(" 999:59") + 16)
        rem = max(120, avail_w - col0_w - col3_w)
        col1_w = int(rem * 0.62)
        col2_w = max(60, rem - col1_w)

        self.setColumnWidth(0, col0_w)
        self.setColumnWidth(1, col1_w)
        self.setColumnWidth(2, col2_w)
        self.setColumnWidth(3, col3_w)

    def populate_rows(
        self,
        tracks: list[Track],
        indices: list[int] | None,
        playing_index: int,
        selected_row: int,
        *,
        use_cursor_marker: bool = False,
        structure_changed: bool = True,
    ) -> None:
        self._model.update_rows(
            tracks,
            indices,
            playing_index,
            selected_row,
            use_cursor_marker=use_cursor_marker,
            structure_changed=structure_changed,
        )
        if structure_changed:
            self._recompute_column_widths()

        total_rows = self._model.rowCount()
        if 0 <= selected_row < total_rows:
            self.scrollTo(
                self._model.index(selected_row, 0),
                QAbstractItemView.ScrollHint.EnsureVisible,
            )

    def resizeEvent(self, a0: Any) -> None:
        super().resizeEvent(a0)
        self._recompute_column_widths()

    def showEvent(self, a0: Any) -> None:
        super().showEvent(a0)
        self._recompute_column_widths()


class PlaybackCanvas(QWidget):
    """
    Main playback canvas displaying the Now Playing header (Track Name, Artist,
    razor-thin 2px flat progress bar, Elapsed & Duration MM:SS) at the top and
    the aligned 4-column Playlist Table directly below (hideable via 'H').
    Zero cover art space, zero buttons, zero shortcut hints.
    """

    trackActivated = pyqtSignal(int)

    def __init__(self, parent: QWidget | None = None) -> None:
        super().__init__(parent)
        self.setMouseTracking(True)

        self._tracks: list[Track] = []
        self._playing_index: int = -1
        self._playlist_visible: bool = True
        self._palette: dict[str, str] = PALETTE_DARK

        self._outer_layout = QVBoxLayout(self)
        self._outer_layout.setContentsMargins(
            PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX
        )
        self._outer_layout.setSpacing(0)

        # Index 0: top stretch (active when playlist is hidden via 'H')
        self._outer_layout.addStretch(0)

        # Index 1: Now Playing header block
        self.center_block = QWidget(self)
        self.center_block.setMouseTracking(True)
        self.center_block.setSizePolicy(
            QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Minimum
        )

        block_layout = QVBoxLayout(self.center_block)
        block_layout.setContentsMargins(0, 0, 0, 0)
        block_layout.setSpacing(0)

        # 1. Track Name
        self.title_label = QLabel("No Track Loaded", self.center_block)
        self.title_label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        self.title_label.setWordWrap(True)
        self.title_label.setMouseTracking(True)
        self.title_label.setTextFormat(Qt.TextFormat.PlainText)
        block_layout.addWidget(self.title_label)

        block_layout.addSpacing(4)

        # 2. Artist
        self.artist_label = QLabel("—", self.center_block)
        self.artist_label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        self.artist_label.setWordWrap(True)
        self.artist_label.setMouseTracking(True)
        self.artist_label.setTextFormat(Qt.TextFormat.PlainText)
        block_layout.addWidget(self.artist_label)

        block_layout.addSpacing(16)

        # 3. Razor-thin 2px Flat Progress Bar (no thumb/knob)
        self.progress_bar = FlatProgressBar(self.center_block)
        block_layout.addWidget(self.progress_bar)

        block_layout.addSpacing(8)

        # 3b & 4. Elapsed / Duration MM:SS Readout
        time_row = QHBoxLayout()
        time_row.setContentsMargins(0, 0, 0, 0)
        time_row.setSpacing(0)

        self.elapsed_label = QLabel("00:00", self.center_block)
        self.elapsed_label.setAlignment(Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter)
        self.elapsed_label.setMouseTracking(True)
        self.elapsed_label.setTextFormat(Qt.TextFormat.PlainText)

        self.duration_label = QLabel("00:00", self.center_block)
        self.duration_label.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
        self.duration_label.setMouseTracking(True)
        self.duration_label.setTextFormat(Qt.TextFormat.PlainText)

        time_row.addWidget(self.elapsed_label)
        time_row.addStretch(1)
        time_row.addWidget(self.duration_label)
        block_layout.addLayout(time_row)

        self._outer_layout.addWidget(self.center_block, 0)

        # Index 2: gap between header and playlist table
        self.playlist_gap = QWidget(self)
        self.playlist_gap.setFixedHeight(14)
        self._outer_layout.addWidget(self.playlist_gap, 0)

        # Index 3: Live 4-Column Playlist Table directly on the main canvas
        self.playlist_table = ZeroChromePlaylistTable(self)
        self.playlist_table.trackActivated.connect(self.trackActivated.emit)
        self._outer_layout.addWidget(self.playlist_table, 1)

        # Index 4: bottom clearance / stretch (expands when playlist is hidden)
        self.bottom_clearance = QWidget(self)
        self.bottom_clearance.setFixedHeight(18)
        self._outer_layout.addWidget(self.bottom_clearance, 0)
        self._outer_layout.addStretch(0)

        # Index 6: Scratchpad-style zero-chrome inline 'save as' prompt (hidden unless Ctrl+S)
        self.save_bar = QWidget(self)
        self.save_bar.setVisible(False)
        self.save_bar.setMouseTracking(True)
        save_layout = QHBoxLayout(self.save_bar)
        save_layout.setContentsMargins(0, 4, 0, 0)
        save_layout.setSpacing(8)

        self.lbl_save_key = QLabel("save as", self.save_bar)
        self.lbl_save_key.setTextFormat(Qt.TextFormat.PlainText)
        save_layout.addWidget(self.lbl_save_key)

        self.save_name_input = QLineEdit(self.save_bar)
        self.save_name_input.setFrame(False)
        self.save_name_input.setPlaceholderText("playlist name…")
        save_layout.addWidget(self.save_name_input, 1)

        self._outer_layout.addWidget(self.save_bar, 0)

    def set_playlist_visible(self, visible: bool) -> None:
        self._playlist_visible = visible
        self.playlist_gap.setVisible(visible)
        self.playlist_table.setVisible(visible)
        self.bottom_clearance.setVisible(visible)
        self._outer_layout.setStretch(0, 0 if visible else 1)
        self._outer_layout.setStretch(3, 1 if visible else 0)
        self._outer_layout.setStretch(5, 0 if visible else 1)

    def is_playlist_visible(self) -> bool:
        return self._playlist_visible

    def set_track_info(self, title: str, artist: str, duration_ms: int) -> None:
        self.title_label.setText(title)
        self.artist_label.setText(artist)
        self.duration_label.setText(format_mm_ss(duration_ms))

    def set_time(self, position_ms: int, duration_ms: int) -> None:
        self.elapsed_label.setText(format_mm_ss(position_ms))
        self.duration_label.setText(format_mm_ss(duration_ms))
        self.progress_bar.set_progress(position_ms, duration_ms)

    def sync_playlist(
        self,
        tracks: list[Track],
        playing_index: int,
        *,
        structure_changed: bool = True,
    ) -> None:
        """Render the current playlist queue in the aligned 4-column table."""
        self._tracks = tracks
        self._playing_index = playing_index
        self.playlist_table.populate_rows(
            tracks,
            None,
            playing_index=playing_index,
            selected_row=playing_index,
            use_cursor_marker=False,
            structure_changed=structure_changed,
        )

    def refresh_playlist_data(self) -> None:
        """Repaint visible table rows in-place when track metadata/durations arrive."""
        self.playlist_table.refresh_visible_data()

    def apply_style(
        self,
        palette: dict[str, str],
        title_font: QFont,
        artist_font: QFont,
        timer_font: QFont,
        list_font: QFont,
        prompt_font: QFont,
    ) -> None:
        self._palette = palette

        self.setStyleSheet(f"background-color: {palette['canvas']}; border: none;")
        self.center_block.setStyleSheet("background: transparent; border: none;")
        self.playlist_gap.setStyleSheet("background: transparent; border: none;")
        self.bottom_clearance.setStyleSheet("background: transparent; border: none;")
        self.save_bar.setStyleSheet("background: transparent; border: none;")

        self.title_label.setFont(title_font)
        self.title_label.setStyleSheet(
            f"color: {palette['fg']}; background: transparent; border: none;"
        )

        self.artist_label.setFont(artist_font)
        self.artist_label.setStyleSheet(
            f"color: {palette['meta']}; background: transparent; border: none;"
        )

        self.elapsed_label.setFont(timer_font)
        self.elapsed_label.setStyleSheet(
            f"color: {palette['meta']}; background: transparent; border: none;"
        )

        self.duration_label.setFont(timer_font)
        self.duration_label.setStyleSheet(
            f"color: {palette['meta']}; background: transparent; border: none;"
        )

        self.lbl_save_key.setFont(prompt_font)
        self.lbl_save_key.setStyleSheet(
            f"color: {palette['meta']}; background: transparent; border: none;"
        )

        self.save_name_input.setFont(prompt_font)
        self.save_name_input.setStyleSheet(
            f"""
            QLineEdit {{
                background-color: {palette['canvas']};
                color: {palette['fg']};
                selection-background-color: {palette['sel_bg']};
                selection-color: {palette['sel_fg']};
                border: none;
            }}
            """
        )

        self.progress_bar.set_colors(palette["meta"], palette["active"])
        self.playlist_table.apply_style(palette, list_font, timer_font)
        if self._tracks:
            self.playlist_table.refresh_visible_data()


class TrackSwitcherOverlay(QWidget):
    """
    Scratchpad-style zero-chrome searchable track switcher overlay (L or /).
    Uses ZeroChromePlaylistTable so columns (#, Title, Artist, Duration) align
    pixel-perfectly across all tracks.
    """

    def __init__(
        self,
        on_activate_track,
        on_remove_track,
        on_reorder_track,
        on_undo_remove,
        on_close,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self.setMouseTracking(True)
        self._on_activate_track = on_activate_track
        self._on_remove_track = on_remove_track
        self._on_reorder_track = on_reorder_track
        self._on_undo_remove = on_undo_remove
        self._on_close = on_close

        self._all_tracks: list[Track] = []
        self._filtered_indices: list[int] = []
        self._playing_index: int = -1
        self._selected_pos: int = 0
        self._palette: dict[str, str] = PALETTE_DARK
        self._row_font: QFont = QFont()
        self._meta_font: QFont = QFont()

        layout = QVBoxLayout(self)
        layout.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        layout.setSpacing(6)

        search_row = QHBoxLayout()
        search_row.setContentsMargins(0, 0, 0, 6)
        search_row.setSpacing(0)

        self.lbl_search_key = QLabel(f"{'search':<15}", self)
        self.lbl_search_key.setTextFormat(Qt.TextFormat.PlainText)
        self.lbl_search_key.setMouseTracking(True)
        search_row.addWidget(self.lbl_search_key)

        self.search_input = QLineEdit(self)
        self.search_input.setFrame(False)
        self.search_input.setPlaceholderText("filter tracks…")
        self.search_input.textChanged.connect(self._on_search_changed)
        self.search_input.installEventFilter(self)
        search_row.addWidget(self.search_input, 1)
        layout.addLayout(search_row)

        self.table = ZeroChromePlaylistTable(self)
        self.table.trackActivated.connect(self._on_activate_track)
        layout.addWidget(self.table, 1)

        self._empty_lbl = QLabel("no tracks", self)
        self._empty_lbl.setTextFormat(Qt.TextFormat.PlainText)
        self._empty_lbl.setAlignment(Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignTop)
        self._empty_lbl.hide()
        layout.addWidget(self._empty_lbl, 1)

        self.count_label = QLabel("", self)
        self.count_label.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
        self.count_label.setTextFormat(Qt.TextFormat.PlainText)
        self.count_label.setMouseTracking(True)
        layout.addWidget(self.count_label)

    def open_view(self, tracks: list[Track], playing_index: int) -> None:
        self._all_tracks = tracks
        self._playing_index = playing_index
        self.search_input.blockSignals(True)
        self.search_input.clear()
        self.search_input.blockSignals(False)
        self._selected_pos = playing_index if 0 <= playing_index < len(tracks) else 0
        self.refresh_list()
        self.search_input.setFocus()

    def sync_tracks(
        self,
        tracks: list[Track],
        playing_index: int,
        keep_selected_pos: int | None = None,
    ) -> None:
        self._all_tracks = tracks
        self._playing_index = playing_index
        if keep_selected_pos is not None:
            self._selected_pos = keep_selected_pos
        self.refresh_list()

    def _on_search_changed(self) -> None:
        self._selected_pos = 0
        self.refresh_list()

    def _compute_filtered_indices(self) -> list[int]:
        q = self.search_input.text().strip().lower()
        if not q:
            return list(range(len(self._all_tracks)))
        return [
            idx
            for idx, tr in enumerate(self._all_tracks)
            if q in tr.title.lower() or q in tr.artist.lower()
        ]

    def selected_track_index(self) -> int | None:
        if 0 <= self._selected_pos < len(self._filtered_indices):
            return self._filtered_indices[self._selected_pos]
        return None

    def refresh_list(self) -> None:
        self._filtered_indices = self._compute_filtered_indices()
        total_all = len(self._all_tracks)
        total_shown = len(self._filtered_indices)

        if total_all == 0:
            self.count_label.setText("0 tracks")
        elif total_shown != total_all:
            self.count_label.setText(f"{total_shown}/{total_all} tracks")
        else:
            self.count_label.setText("1 track" if total_all == 1 else f"{total_all} tracks")

        if total_shown == 0:
            self._selected_pos = 0
            self.table.clear_rows()
            self.table.hide()
            self._empty_lbl.setFont(self._row_font)
            self._empty_lbl.setStyleSheet(
                f"color: {self._palette['meta']}; background: transparent; padding: 3px 6px;"
            )
            self._empty_lbl.show()
            return

        self._empty_lbl.hide()
        self.table.show()
        self._selected_pos = max(0, min(self._selected_pos, total_shown - 1))
        self.table.populate_rows(
            self._all_tracks,
            self._filtered_indices,
            playing_index=self._playing_index,
            selected_row=self._selected_pos,
            use_cursor_marker=True,
            structure_changed=True,
        )

    def move_selection(self, delta: int) -> None:
        if not self._filtered_indices:
            return
        self._selected_pos = (self._selected_pos + delta) % len(self._filtered_indices)
        self.table.set_selected_row(self._selected_pos)

    def jump_edge(self, to_end: bool) -> None:
        if not self._filtered_indices:
            return
        self._selected_pos = len(self._filtered_indices) - 1 if to_end else 0
        self.table.set_selected_row(self._selected_pos)

    def apply_style(
        self,
        palette: dict[str, str],
        row_font: QFont,
        meta_font: QFont,
    ) -> None:
        self._palette = palette
        self._row_font = row_font
        self._meta_font = meta_font

        self.lbl_search_key.setFont(row_font)
        self.search_input.setFont(row_font)
        self.count_label.setFont(meta_font)
        self.table.apply_style(palette, row_font, meta_font)
        self.setStyleSheet(
            f"""
            QWidget {{
                background-color: {palette['canvas']};
                color: {palette['fg']};
                border: none;
            }}
            QLabel {{
                color: {palette['meta']};
                background: transparent;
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
        if self._all_tracks:
            self.table.refresh_visible_data()

    def eventFilter(self, a0: Any, a1: Any) -> bool:
        watched, event = a0, a1
        if watched is self.search_input and event is not None and event.type() == QEvent.Type.KeyPress:
            key = event.key()
            mods = event.modifiers()
            cmd = has_cmd(mods)

            if key == Qt.Key.Key_Down:
                if cmd and not self.search_input.text().strip():
                    idx = self.selected_track_index()
                    if idx is not None:
                        self._on_reorder_track(idx, 1)
                else:
                    self.move_selection(1)
                return True
            if key == Qt.Key.Key_Up:
                if cmd and not self.search_input.text().strip():
                    idx = self.selected_track_index()
                    if idx is not None:
                        self._on_reorder_track(idx, -1)
                else:
                    self.move_selection(-1)
                return True
            if key == Qt.Key.Key_PageDown:
                self.move_selection(10)
                return True
            if key == Qt.Key.Key_PageUp:
                self.move_selection(-10)
                return True
            if key == Qt.Key.Key_Home and cmd:
                self.jump_edge(to_end=False)
                return True
            if key == Qt.Key.Key_End and cmd:
                self.jump_edge(to_end=True)
                return True
            if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                idx = self.selected_track_index()
                if idx is not None:
                    self._on_activate_track(idx)
                return True
            if key == Qt.Key.Key_Escape:
                self._on_close()
                return True
            if key == Qt.Key.Key_Delete or (cmd and key in (Qt.Key.Key_D, Qt.Key.Key_Backspace)):
                idx = self.selected_track_index()
                if idx is not None:
                    self._on_remove_track(idx, self._selected_pos)
                return True
            if cmd and key == Qt.Key.Key_Z:
                if self._on_undo_remove():
                    return True
        return super().eventFilter(watched, event)


class ClickableLabel(QLabel):
    """Minimal clickable plain-text row label for zero-chrome list views."""

    clicked = pyqtSignal()

    def __init__(self, text: str = "", parent: QWidget | None = None) -> None:
        super().__init__(text, parent)
        self.setCursor(Qt.CursorShape.PointingHandCursor)

    def mousePressEvent(self, ev: Any) -> None:
        if ev is not None and ev.button() == Qt.MouseButton.LeftButton:
            self.clicked.emit()
            ev.accept()
            return
        super().mousePressEvent(ev)


class SavedPlaylistsView(QWidget):
    """
    Scratchpad-style zero-chrome Saved Playlists Library (Cmd+L):
    - 100% flat canvas, 24px margins, zero borders/buttons/scrollbars
    - Live filter search bar at top ('playlists        <flat entry>')
    - Keyboard-driven: Up/Down navigate, Return load & play, Cmd+P pin/unpin,
      Cmd+E export to .m3u/.m3u8, Fn+Del/Cmd+Backspace/Cmd+D delete, Cmd+Z undo, Esc close.
    """

    def __init__(
        self,
        repo: PlaylistRepository,
        on_select_playlist,
        on_export_playlist,
        on_delete_playlist,
        on_undo_delete,
        on_close,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self.setMouseTracking(True)
        self.repo = repo
        self._on_select_playlist = on_select_playlist
        self._on_export_playlist = on_export_playlist
        self._on_delete_playlist = on_delete_playlist
        self._on_undo_delete = on_undo_delete
        self._on_close = on_close

        self._playlists: list[SavedPlaylist] = []
        self._selected_idx: int = 0
        self._active_playlist_id: int | None = None
        self._row_labels: list[ClickableLabel] = []
        self._palette: dict[str, str] = PALETTE_DARK
        self._row_font: QFont = QFont()
        self._meta_font: QFont = QFont()

        layout = QVBoxLayout(self)
        layout.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        layout.setSpacing(6)

        search_row = QHBoxLayout()
        search_row.setContentsMargins(0, 0, 0, 6)
        search_row.setSpacing(0)

        self.lbl_search_key = QLabel(f"{'playlists':<15}", self)
        self.lbl_search_key.setTextFormat(Qt.TextFormat.PlainText)
        self.lbl_search_key.setMouseTracking(True)
        search_row.addWidget(self.lbl_search_key)

        self.search_input = QLineEdit(self)
        self.search_input.setFrame(False)
        self.search_input.setPlaceholderText("filter playlists…")
        self.search_input.textChanged.connect(self._on_search_changed)
        self.search_input.installEventFilter(self)
        search_row.addWidget(self.search_input, 1)
        layout.addLayout(search_row)

        self.scroll_area = QScrollArea(self)
        self.scroll_area.setWidgetResizable(True)
        self.scroll_area.setFrameShape(QFrame.Shape.NoFrame)
        self.scroll_area.setVerticalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.scroll_area.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.scroll_area.setFocusPolicy(Qt.FocusPolicy.NoFocus)
        self.scroll_area.setMouseTracking(True)

        self.rows_widget = QWidget()
        self.rows_widget.setMouseTracking(True)
        self.rows_layout = QVBoxLayout(self.rows_widget)
        self.rows_layout.setContentsMargins(0, 0, 0, 0)
        self.rows_layout.setSpacing(3)
        self.scroll_area.setWidget(self.rows_widget)
        layout.addWidget(self.scroll_area, 1)

        self.count_label = QLabel("", self)
        self.count_label.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
        self.count_label.setTextFormat(Qt.TextFormat.PlainText)
        self.count_label.setMouseTracking(True)
        layout.addWidget(self.count_label)

        self._empty_lbl = QLabel("no saved playlists", self.rows_widget)
        self._empty_lbl.setTextFormat(Qt.TextFormat.PlainText)
        self._empty_lbl.hide()
        self.rows_layout.addWidget(self._empty_lbl)
        self.rows_layout.addStretch(1)

    def _activate_row(self, index: int) -> None:
        if 0 <= index < len(self._playlists):
            self._selected_idx = index
            self._on_select_playlist(self._playlists[index])

    def open_view(self, active_playlist_id: int | None) -> None:
        self._active_playlist_id = active_playlist_id
        self.search_input.blockSignals(True)
        self.search_input.clear()
        self.search_input.blockSignals(False)
        self._selected_idx = 0
        self.refresh_list()
        if active_playlist_id is not None:
            for idx, pl in enumerate(self._playlists):
                if pl.id == active_playlist_id:
                    self._selected_idx = idx
                    self.refresh_list()
                    break
        self.search_input.setFocus()

    def _on_search_changed(self) -> None:
        self._selected_idx = 0
        self.refresh_list()

    def refresh_list(self) -> None:
        self._playlists = self.repo.list_playlists(self.search_input.text())
        total = len(self._playlists)
        self.count_label.setText("1 playlist" if total == 1 else f"{total} playlists")

        if not self._playlists:
            self._selected_idx = 0
            for lbl in self._row_labels:
                lbl.hide()
            self._empty_lbl.setFont(self._row_font)
            self._empty_lbl.setStyleSheet(
                f"color: {self._palette['meta']}; background: transparent; padding: 3px 6px;"
            )
            self._empty_lbl.show()
            return

        self._empty_lbl.hide()
        self._selected_idx = max(0, min(self._selected_idx, total - 1))

        bold_font = QFont(self._row_font)
        bold_font.setBold(True)

        while len(self._row_labels) < total:
            row_idx = len(self._row_labels)
            lbl = ClickableLabel("", self.rows_widget)
            lbl.setTextFormat(Qt.TextFormat.PlainText)
            lbl.setMouseTracking(True)
            lbl.clicked.connect(lambda i=row_idx: self._activate_row(i))
            insert_at = max(0, self.rows_layout.count() - 1)
            self.rows_layout.insertWidget(insert_at, lbl)
            self._row_labels.append(lbl)

        for idx, pl in enumerate(self._playlists):
            is_sel = idx == self._selected_idx
            is_active = self._active_playlist_id is not None and pl.id == self._active_playlist_id
            lbl = self._row_labels[idx]
            lbl.setFont(bold_font if is_sel else self._row_font)
            if is_sel:
                lbl.setStyleSheet(
                    f"background-color: {self._palette['sel_bg']}; "
                    f"color: {self._palette['sel_fg']}; padding: 3px 6px; border: none;"
                )
            elif is_active:
                lbl.setStyleSheet(
                    f"background: transparent; color: {self._palette['fg']}; "
                    f"padding: 3px 6px; border: none;"
                )
            else:
                lbl.setStyleSheet(
                    f"background: transparent; color: {self._palette['meta']}; "
                    f"padding: 3px 6px; border: none;"
                )

            marker = "›" if is_sel else ("▸" if is_active else " ")
            pin_tag = "* " if pl.is_pinned else ""
            name_str = f"{pin_tag}{pl.name}"
            if len(name_str) > 30:
                name_str = name_str[:29] + "…"
            tr_word = "track" if pl.track_count == 1 else "tracks"
            meta_str = f"{pl.track_count} {tr_word} · {format_timestamp(pl.updated_at)}"
            lbl.setText(f"{marker} {name_str:<32}  {meta_str}")
            lbl.show()

        for idx in range(total, len(self._row_labels)):
            self._row_labels[idx].hide()

        active_lbl = self._row_labels[self._selected_idx]
        self.scroll_area.ensureWidgetVisible(active_lbl, 0, 24)

    def apply_style(
        self,
        palette: dict[str, str],
        row_font: QFont,
        meta_font: QFont,
    ) -> None:
        self._palette = palette
        self._row_font = row_font
        self._meta_font = meta_font

        self.lbl_search_key.setFont(row_font)
        self.search_input.setFont(row_font)
        self.count_label.setFont(meta_font)
        self.setStyleSheet(
            f"""
            QWidget {{
                background-color: {palette['canvas']};
                color: {palette['fg']};
                border: none;
            }}
            QLabel {{
                color: {palette['meta']};
                background: transparent;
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
        if watched is self.search_input and event is not None and event.type() == QEvent.Type.KeyPress:
            key = event.key()
            mods = event.modifiers()
            cmd = has_cmd(mods)

            if key == Qt.Key.Key_Down:
                if self._playlists:
                    self._selected_idx = (self._selected_idx + 1) % len(self._playlists)
                    self.refresh_list()
                return True
            if key == Qt.Key.Key_Up:
                if self._playlists:
                    self._selected_idx = (self._selected_idx - 1) % len(self._playlists)
                    self.refresh_list()
                return True
            if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                if self._playlists:
                    self._on_select_playlist(self._playlists[self._selected_idx])
                return True
            if key == Qt.Key.Key_Escape:
                self._on_close()
                return True
            if cmd and key == Qt.Key.Key_P:
                if self._playlists:
                    self.repo.toggle_pin(self._playlists[self._selected_idx])
                    self.refresh_list()
                return True
            if cmd and key == Qt.Key.Key_E:
                if self._playlists:
                    self._on_export_playlist(self._playlists[self._selected_idx])
                return True
            if key == Qt.Key.Key_Delete or (cmd and key in (Qt.Key.Key_D, Qt.Key.Key_Backspace)):
                if self._playlists:
                    self._on_delete_playlist(self._playlists[self._selected_idx])
                    self.refresh_list()
                return True
            if cmd and key == Qt.Key.Key_Z:
                if self._on_undo_delete():
                    self.refresh_list()
                    return True
        return super().eventFilter(watched, event)


class ShortcutsHelpOverlay(QWidget):
    """
    Centered Scratchpad-style two-column monospace keyboard shortcuts overlay.
    Toggled exclusively via F1 (dismissed via F1 or Escape).
    """

    def __init__(self, parent: QWidget | None = None) -> None:
        super().__init__(parent)
        self.setMouseTracking(True)

        outer = QVBoxLayout(self)
        outer.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        outer.setSpacing(0)
        outer.addStretch(1)

        row_wrap = QHBoxLayout()
        row_wrap.setContentsMargins(0, 0, 0, 0)
        row_wrap.addStretch(1)

        self.table_container = QWidget(self)
        self.table_container.setMouseTracking(True)
        grid = QGridLayout(self.table_container)
        grid.setContentsMargins(0, 0, 0, 0)
        grid.setHorizontalSpacing(24)
        grid.setVerticalSpacing(3)

        self.header_label = QLabel("KEYBOARD SHORTCUTS", self.table_container)
        self.header_label.setAlignment(Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter)
        self.header_label.setMouseTracking(True)
        self.header_label.setTextFormat(Qt.TextFormat.PlainText)
        grid.addWidget(self.header_label, 0, 0, 1, 2)

        self.action_labels: list[QLabel] = []
        self.key_labels: list[QLabel] = []

        for row_idx, (action_str, shortcut_str) in enumerate(SHORTCUT_TABLE, start=1):
            a_lbl = QLabel(action_str, self.table_container)
            a_lbl.setAlignment(Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter)
            a_lbl.setMouseTracking(True)
            a_lbl.setTextFormat(Qt.TextFormat.PlainText)

            k_lbl = QLabel(shortcut_str, self.table_container)
            k_lbl.setAlignment(Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter)
            k_lbl.setMouseTracking(True)
            k_lbl.setTextFormat(Qt.TextFormat.PlainText)

            grid.addWidget(a_lbl, row_idx, 0)
            grid.addWidget(k_lbl, row_idx, 1)
            self.action_labels.append(a_lbl)
            self.key_labels.append(k_lbl)

        row_wrap.addWidget(self.table_container)
        row_wrap.addStretch(1)
        outer.addLayout(row_wrap)
        outer.addStretch(1)

    def apply_style(
        self,
        palette: dict[str, str],
        mono_font: QFont,
        header_font: QFont,
    ) -> None:
        self.setStyleSheet(f"background-color: {palette['canvas']}; border: none;")
        self.table_container.setStyleSheet("background: transparent; border: none;")

        self.header_label.setFont(header_font)
        self.header_label.setStyleSheet(
            f"background-color: {palette['sel_bg']}; color: {palette['sel_fg']}; "
            f"padding: 3px 8px; border: none;"
        )

        for a_lbl in self.action_labels:
            a_lbl.setFont(mono_font)
            a_lbl.setStyleSheet(
                f"color: {palette['meta']}; background: transparent; border: none;"
            )
        for k_lbl in self.key_labels:
            k_lbl.setFont(mono_font)
            k_lbl.setStyleSheet(
                f"color: {palette['fg']}; background: transparent; border: none;"
            )


class SleepTimerOverlay(QWidget):
    """
    Zero-chrome, keyboard-first Sleep Timer overlay (T).
    Type custom minutes (1-480) + Return, or pick presets / end-of-track /
    +5m / +15m / cancel / fade-out toggle with Up/Down + Return (or click).
    """

    def __init__(
        self,
        on_start_minutes,
        on_extend_minutes,
        on_start_end_of_track,
        on_toggle_fade,
        on_cancel,
        on_close,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self.setMouseTracking(True)
        self._on_start_minutes = on_start_minutes
        self._on_extend_minutes = on_extend_minutes
        self._on_start_end_of_track = on_start_end_of_track
        self._on_toggle_fade = on_toggle_fade
        self._on_cancel = on_cancel
        self._on_close = on_close

        self._mode: str = "off"
        self._remaining_ms: int = 0
        self._fade_enabled: bool = True
        self._has_tracks: bool = False
        self._items: list[tuple[str, str, str, Any]] = []
        self._row_widgets: list[ClickableLabel] = []
        self._selected_pos: int = 0
        self._palette: dict[str, str] = PALETTE_DARK
        self._row_font: QFont = QFont()
        self._meta_font: QFont = QFont()

        layout = QVBoxLayout(self)
        layout.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        layout.setSpacing(6)

        prompt_row = QHBoxLayout()
        prompt_row.setContentsMargins(0, 0, 0, 6)
        prompt_row.setSpacing(0)

        self.lbl_key = QLabel(f"{'sleep timer':<15}", self)
        self.lbl_key.setTextFormat(Qt.TextFormat.PlainText)
        self.lbl_key.setMouseTracking(True)
        prompt_row.addWidget(self.lbl_key)

        self.minutes_input = QLineEdit(self)
        self.minutes_input.setFrame(False)
        self.minutes_input.setPlaceholderText("minutes (1–480) or select below…")
        self.minutes_input.textChanged.connect(self._on_input_changed)
        self.minutes_input.installEventFilter(self)
        prompt_row.addWidget(self.minutes_input, 1)

        self.status_badge = QLabel("off", self)
        self.status_badge.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
        self.status_badge.setTextFormat(Qt.TextFormat.PlainText)
        self.status_badge.setMouseTracking(True)
        prompt_row.addWidget(self.status_badge)
        layout.addLayout(prompt_row)

        self.scroll = QScrollArea(self)
        self.scroll.setWidgetResizable(True)
        self.scroll.setFrameShape(QFrame.Shape.NoFrame)
        self.scroll.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.scroll.setVerticalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        self.scroll.setMouseTracking(True)

        self.list_container = QWidget(self.scroll)
        self.list_container.setMouseTracking(True)
        self.list_layout = QVBoxLayout(self.list_container)
        self.list_layout.setContentsMargins(0, 0, 0, 0)
        self.list_layout.setSpacing(2)
        self.list_layout.addStretch(1)
        self.scroll.setWidget(self.list_container)
        layout.addWidget(self.scroll, 1)

        self.footer_label = QLabel("", self)
        self.footer_label.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
        self.footer_label.setTextFormat(Qt.TextFormat.PlainText)
        self.footer_label.setMouseTracking(True)
        layout.addWidget(self.footer_label)

    def open_view(
        self,
        *,
        mode: str,
        remaining_ms: int,
        fade_enabled: bool,
        has_tracks: bool,
    ) -> None:
        self._mode = mode
        self._remaining_ms = remaining_ms
        self._fade_enabled = fade_enabled
        self._has_tracks = has_tracks
        self.minutes_input.blockSignals(True)
        self.minutes_input.clear()
        self.minutes_input.blockSignals(False)
        self._selected_pos = 0
        self._rebuild_rows()
        self.minutes_input.setFocus()

    def sync_state(
        self,
        *,
        mode: str,
        remaining_ms: int,
        fade_enabled: bool,
        has_tracks: bool,
    ) -> None:
        structure_changed = (
            (mode != "off") != (self._mode != "off")
            or mode != self._mode
            or fade_enabled != self._fade_enabled
            or has_tracks != self._has_tracks
        )
        self._mode = mode
        self._remaining_ms = remaining_ms
        self._fade_enabled = fade_enabled
        self._has_tracks = has_tracks
        self._update_status_labels()
        if structure_changed:
            self._rebuild_rows()

    def _on_input_changed(self) -> None:
        self._selected_pos = 0
        self._rebuild_rows()

    def _update_status_labels(self) -> None:
        if self._mode == "countdown":
            badge = format_sleep_countdown(self._remaining_ms)
        elif self._mode == "end_of_track":
            badge = "end of track"
        else:
            badge = "off"
        self.status_badge.setText(badge)
        fade_str = "fade 10s on" if self._fade_enabled else "fade off"
        self.footer_label.setText(f"{badge} · {fade_str}")

    def _build_items(self) -> list[tuple[str, str, str, Any]]:
        raw = self.minutes_input.text().strip()
        items: list[tuple[str, str, str, Any]] = []

        if raw.isdigit():
            mins = int(raw)
            if 1 <= mins <= SLEEP_MAX_MINUTES:
                items.append(("custom", f"set timer · {mins} min", f"{mins}m", mins))

        if self._mode != "off":
            items.append(("extend", "extend timer · +5 min", "+5m", 5))
            items.append(("extend", "extend timer · +15 min", "+15m", 15))
            items.append(("cancel", "cancel sleep timer", "off", None))

        for mins in SLEEP_PRESETS_MIN:
            if mins >= 60 and mins % 60 == 0:
                hrs = mins // 60
                label = f"{hrs} hour" if hrs == 1 else f"{hrs} hours"
                short = f"{hrs}h"
            else:
                label = f"{mins} minutes"
                short = f"{mins}m"
            items.append(("preset", label, short, mins))

        if self._has_tracks:
            suffix = "active" if self._mode == "end_of_track" else "track"
            items.append(("end_of_track", "end of current track", suffix, None))

        fade_val = "on" if self._fade_enabled else "off"
        items.append(("fade", "fade out audio (10s)", fade_val, None))

        if raw and not raw.isdigit():
            q = raw.lower()
            items = [it for it in items if q in it[1].lower() or q in it[2].lower()]

        return items

    def _rebuild_rows(self) -> None:
        while self.list_layout.count() > 0:
            item = self.list_layout.takeAt(0)
            w = item.widget() if item is not None else None
            if w is not None:
                w.deleteLater()
        self._row_widgets.clear()

        self._items = self._build_items()
        if self._items:
            self._selected_pos = max(0, min(self._selected_pos, len(self._items) - 1))
        else:
            self._selected_pos = 0

        for pos, (_kind, label, tag, _payload) in enumerate(self._items):
            text = f"  {label:<32}  {tag}"
            row = ClickableLabel(text, self.list_container)
            row.setFont(self._meta_font)
            row.setTextFormat(Qt.TextFormat.PlainText)
            row.setMouseTracking(True)
            row.clicked.connect(lambda p=pos: self._activate_pos(p))
            self.list_layout.addWidget(row)
            self._row_widgets.append(row)

        self.list_layout.addStretch(1)
        self._update_status_labels()
        self._refresh_selection_styles()

    def _refresh_selection_styles(self) -> None:
        pal = self._palette
        for pos, row in enumerate(self._row_widgets):
            kind = self._items[pos][0]
            if pos == self._selected_pos:
                row.setStyleSheet(
                    f"background-color: {pal['sel_bg']}; color: {pal['sel_fg']}; "
                    f"padding: 4px 6px; border: none;"
                )
            else:
                fg = pal["fg"] if kind in ("custom", "preset", "extend") else pal["meta"]
                row.setStyleSheet(
                    f"background: transparent; color: {fg}; padding: 4px 6px; border: none;"
                )
        if 0 <= self._selected_pos < len(self._row_widgets):
            self.scroll.ensureWidgetVisible(self._row_widgets[self._selected_pos], 0, 18)

    def move_selection(self, delta: int) -> None:
        if not self._items:
            return
        self._selected_pos = (self._selected_pos + delta) % len(self._items)
        self._refresh_selection_styles()

    def activate_selected(self) -> None:
        if not self._items:
            return
        self._activate_pos(self._selected_pos)

    def _activate_pos(self, pos: int) -> None:
        if not (0 <= pos < len(self._items)):
            return
        self._selected_pos = pos
        kind, _label, _tag, payload = self._items[pos]
        if kind in ("custom", "preset"):
            self._on_start_minutes(int(payload))
        elif kind == "extend":
            self._on_extend_minutes(int(payload))
        elif kind == "end_of_track":
            self._on_start_end_of_track()
        elif kind == "fade":
            self._on_toggle_fade()
        elif kind == "cancel":
            self._on_cancel()

    def eventFilter(self, a0: Any, a1: Any) -> bool:
        if a0 is self.minutes_input and a1 is not None and a1.type() == QEvent.Type.KeyPress:
            key = a1.key()
            mods = a1.modifiers()
            cmd = has_cmd(mods)
            if not cmd:
                if key == Qt.Key.Key_Down:
                    self.move_selection(1)
                    return True
                if key == Qt.Key.Key_Up:
                    self.move_selection(-1)
                    return True
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    self.activate_selected()
                    return True
                if key == Qt.Key.Key_Escape:
                    self._on_close()
                    return True
                if key == Qt.Key.Key_T and not self.minutes_input.text():
                    self._on_close()
                    return True
        return super().eventFilter(a0, a1)

    def apply_style(
        self,
        palette: dict[str, str],
        row_font: QFont,
        meta_font: QFont,
    ) -> None:
        self._palette = palette
        self._row_font = row_font
        self._meta_font = meta_font
        self.setStyleSheet(f"background-color: {palette['canvas']}; border: none;")
        self.scroll.setStyleSheet(f"background-color: {palette['canvas']}; border: none;")
        self.list_container.setStyleSheet(f"background-color: {palette['canvas']}; border: none;")

        self.lbl_key.setFont(meta_font)
        self.lbl_key.setStyleSheet(
            f"color: {palette['meta']}; background: transparent; border: none;"
        )
        self.minutes_input.setFont(meta_font)
        self.minutes_input.setStyleSheet(
            f"QLineEdit {{ background: transparent; color: {palette['fg']}; border: none; "
            f"selection-background-color: {palette['sel_bg']}; "
            f"selection-color: {palette['sel_fg']}; }}"
        )
        self.status_badge.setFont(meta_font)
        self.status_badge.setStyleSheet(
            f"color: {palette['fg']}; background: transparent; border: none;"
        )
        self.footer_label.setFont(meta_font)
        self.footer_label.setStyleSheet(
            f"color: {palette['meta']}; background: transparent; border: none;"
        )
        for row in self._row_widgets:
            row.setFont(meta_font)
        self._refresh_selection_styles()


# ---------------------------------------------------------------------------
# Main Application Window
# ---------------------------------------------------------------------------
class MinimalMusicPlayerWindow(QMainWindow):
    """
    Zero-chrome, keyboard-driven offline music player with Scratchpad-style
    playlist library, inline prompts, transient status whispers, and persistence.
    """

    VIEW_PLAYER = 0
    VIEW_SWITCHER = 1
    VIEW_PLAYLISTS = 2
    VIEW_HELP = 3
    VIEW_SLEEP_TIMER = 4

    def __init__(
        self,
        initial_targets: list[Path] | None = None,
        start_frameless: bool = False,
        db_path: Path | None = None,
    ) -> None:
        super().__init__()

        self.repo = PlaylistRepository(db_path=db_path)
        prefs = self.repo.get_all_prefs()

        # Typography stacks: reuse cached resolved font families when still installed
        # to avoid scanning all system fonts unnecessarily.
        installed_families = set(QFontDatabase.families())
        cached_mono = prefs.get("mono_family", "")
        cached_sans = prefs.get("sans_family", "")
        if (
            cached_mono
            and cached_sans
            and cached_mono in installed_families
            and cached_sans in installed_families
        ):
            self._mono_family = cached_mono
            self._sans_family = cached_sans
        else:
            self._mono_family = probe_font_family(PREFERRED_MONO_FONTS, "monospace")
            self._sans_family = probe_font_family(PREFERRED_SANS_FONTS, "sans-serif")
            self.repo.set_prefs(
                {"mono_family": self._mono_family, "sans_family": self._sans_family}
            )

        # Load persisted typography, palette, and audio preferences (Scratchpad style)
        try:
            saved_size = int(prefs.get("font_size", str(DEFAULT_FONT_SIZE)))
            self._font_size = max(MIN_FONT_SIZE, min(MAX_FONT_SIZE, saved_size))
        except ValueError:
            self._font_size = DEFAULT_FONT_SIZE

        self._use_monospace_primary = prefs.get("is_monospace", "0") == "1"
        self._is_dark = prefs.get("is_dark", "1") != "0"

        try:
            saved_vol = int(prefs.get("volume_pct", str(DEFAULT_VOLUME_PCT)))
            self._volume_pct = max(0, min(100, saved_vol))
        except ValueError:
            self._volume_pct = DEFAULT_VOLUME_PCT

        self._muted: bool = prefs.get("muted", "0") == "1"
        self._shuffle: bool = prefs.get("shuffle", "0") == "1"
        try:
            saved_rep = int(prefs.get("repeat_mode_idx", "0"))
            self._repeat_mode_idx = saved_rep % len(REPEAT_MODES)
        except ValueError:
            self._repeat_mode_idx = 0

        self._last_folder: str = prefs.get("last_folder", str(Path.home()))
        self._show_playlist: bool = prefs.get("show_playlist", "1") != "0"
        self._telemetry_mode: int = 0

        # Sleep timer state (uses monotonic clock; fade-out preference persisted)
        self._sleep_mode: str = "off"  # "off" | "countdown" | "end_of_track"
        self._sleep_target_monotonic: float = 0.0
        self._sleep_remaining_ms: int = 0
        self._sleep_fade_enabled: bool = prefs.get("sleep_fade_out", "1") != "0"
        self._sleep_fade_scale: float = 1.0

        # Window chrome / drag-resize / trackpad pinch zoom state
        self._frameless = start_frameless
        self._was_frameless_before_fs = start_frameless
        self._manual_drag_offset: QPoint | None = None
        self._manual_resize_edges: Qt.Edge = Qt.Edge(0)
        self._manual_resize_origin_pos: QPoint | None = None
        self._manual_resize_origin_geom: QRect | None = None
        self._pinch_zoom_acc: float = 0.0
        self._has_closed = False

        # Library, playlist & playback state
        self._tracks: list[Track] = []
        self._current_index: int = -1
        self._shuffle_order: list[int] = []
        self._shuffle_pos: int = -1
        self._error_flag: bool = False
        self._last_position_ms: int = 0
        self._pending_seek_ms: int | None = None
        self._source_loaded: bool = False
        self._metadata_worker: MetadataWorker | None = None

        # Active playlist metadata & undo state (mirroring Scratchpad)
        self._active_playlist_id: int | None = None
        self._active_playlist_name: str = ""
        self._active_m3u_path: Path | None = None
        self._playlist_modified: bool = False
        self._show_save_prompt: bool = False
        self._last_deleted_playlist: SavedPlaylist | None = None
        self._last_removed_track: tuple[int, Track] | None = None
        self._last_cleared_queue: tuple[list[Track], int, int | None, str, Path | None] | None = None
        self._transient_status: str = ""

        # Configure window flags & geometry
        self.setWindowTitle(APP_TITLE)
        if self._frameless:
            self.setWindowFlags(
                Qt.WindowType.Window | Qt.WindowType.FramelessWindowHint
            )
        self.setMinimumSize(380, 260)
        self.resize(760, 500)
        self.setAcceptDrops(True)
        self.setMouseTracking(True)
        self.setFocusPolicy(Qt.FocusPolicy.StrongFocus)

        # Stacked zero-chrome views (overlays are lazily constructed on first open)
        self.stack = QStackedWidget(self)
        self.stack.setMouseTracking(True)
        self.setCentralWidget(self.stack)

        self.player_canvas = PlaybackCanvas(self.stack)
        self.player_canvas.set_playlist_visible(self._show_playlist)
        self.player_canvas.save_name_input.installEventFilter(self)
        self.player_canvas.trackActivated.connect(
            lambda idx: self._load_track_at(idx, auto_play=True)
        )

        self._switcher_overlay: TrackSwitcherOverlay | None = None
        self._playlists_view: SavedPlaylistsView | None = None
        self._help_overlay: ShortcutsHelpOverlay | None = None
        self._sleep_timer_overlay: SleepTimerOverlay | None = None
        self._style_cache: dict[str, Any] = {}

        self.stack.addWidget(self.player_canvas)    # 0: VIEW_PLAYER
        self.stack.addWidget(QWidget(self.stack))   # 1: VIEW_SWITCHER placeholder
        self.stack.addWidget(QWidget(self.stack))   # 2: VIEW_PLAYLISTS placeholder
        self.stack.addWidget(QWidget(self.stack))   # 3: VIEW_HELP placeholder
        self.stack.addWidget(QWidget(self.stack))   # 4: VIEW_SLEEP_TIMER placeholder

        # Whisper-quiet bottom-right telemetry (never shows keybinding hints)
        self.telemetry_label = QLabel("", self)
        self.telemetry_label.setAlignment(
            Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter
        )
        self.telemetry_label.setTextFormat(Qt.TextFormat.PlainText)
        self.telemetry_label.setAttribute(
            Qt.WidgetAttribute.WA_TransparentForMouseEvents, True
        )
        self.telemetry_label.raise_()

        # Transient status timer (Scratchpad 2.2s whisper fade)
        self._status_timer = QTimer(self)
        self._status_timer.setSingleShot(True)
        self._status_timer.timeout.connect(self._clear_transient_status)

        # Sleep timer tick (only active during countdown; zero idle overhead)
        self._sleep_timer = QTimer(self)
        self._sleep_timer.setInterval(250)
        self._sleep_timer.timeout.connect(self._on_sleep_timer_tick)

        # Debounced scalar playback preference persistence (avoids serializing session_tracks JSON)
        self._playback_prefs_timer = QTimer(self)
        self._playback_prefs_timer.setSingleShot(True)
        self._playback_prefs_timer.setInterval(300)
        self._playback_prefs_timer.timeout.connect(self._save_playback_prefs)

        # Lazy audio engine (created on first playback so paused/idle startups stay instant & lean)
        self._audio_output: Any = None
        self._media_player: Any = None

        # macOS global unfocused media key listeners (MediaPlayer.framework + deferred CGEventTap)
        self._last_media_action_ts: dict[str, float] = {}
        self.macos_remote_service = MacOSRemoteCommandService(self)
        self.macos_remote_service.actionTriggered.connect(self.dispatch_media_action)
        self.global_media_keys = GlobalMediaKeyListener(self, enable_threads=False)
        self.global_media_keys.actionTriggered.connect(self.dispatch_media_action)
        QTimer.singleShot(80, self._start_deferred_media_keys)

        # Application-level event filter for frameless drag/resize, wheel zoom, pinch zoom & global Cmd keys
        app = QApplication.instance()
        if app is not None:
            app.installEventFilter(self)

        self._apply_theme_and_typography(persist=False)

        # Load CLI targets if supplied, else restore last session queue (paused)
        if initial_targets:
            self.load_targets(initial_targets, auto_play=True)
        else:
            self._restore_last_session(prefs)

        self._update_telemetry()

    def _start_deferred_media_keys(self) -> None:
        if not self._has_closed:
            self.global_media_keys.start()

    # -----------------------------------------------------------------------
    # Lazy Overlays & Lazy Audio Engine
    # -----------------------------------------------------------------------
    def _replace_stack_widget(self, index: int, widget: QWidget) -> None:
        old = self.stack.widget(index)
        self.stack.insertWidget(index, widget)
        if old is not None:
            self.stack.removeWidget(old)
            old.deleteLater()

    @property
    def switcher_overlay(self) -> TrackSwitcherOverlay:
        if self._switcher_overlay is None:
            overlay = TrackSwitcherOverlay(
                on_activate_track=self._on_switcher_track_activated,
                on_remove_track=self._remove_track_at,
                on_reorder_track=self._reorder_track,
                on_undo_remove=self.undo_remove_track,
                on_close=self._return_to_player,
                parent=self.stack,
            )
            if self._style_cache:
                overlay.apply_style(
                    self._style_cache["pal"],
                    self._style_cache["list_font"],
                    self._style_cache["timer_font"],
                )
            self._replace_stack_widget(self.VIEW_SWITCHER, overlay)
            self._switcher_overlay = overlay
        return self._switcher_overlay

    @property
    def playlists_view(self) -> SavedPlaylistsView:
        if self._playlists_view is None:
            view = SavedPlaylistsView(
                repo=self.repo,
                on_select_playlist=self._on_playlist_selected_from_library,
                on_export_playlist=self.export_saved_playlist_to_m3u,
                on_delete_playlist=self.delete_saved_playlist,
                on_undo_delete=self.undo_delete_playlist,
                on_close=self._return_to_player,
                parent=self.stack,
            )
            if self._style_cache:
                view.apply_style(
                    self._style_cache["pal"],
                    self._style_cache["list_font"],
                    self._style_cache["timer_font"],
                )
            self._replace_stack_widget(self.VIEW_PLAYLISTS, view)
            self._playlists_view = view
        return self._playlists_view

    @property
    def help_overlay(self) -> ShortcutsHelpOverlay:
        if self._help_overlay is None:
            overlay = ShortcutsHelpOverlay(self.stack)
            if self._style_cache:
                overlay.apply_style(
                    self._style_cache["pal"],
                    self._style_cache["help_font"],
                    self._style_cache["help_header_font"],
                )
            self._replace_stack_widget(self.VIEW_HELP, overlay)
            self._help_overlay = overlay
        return self._help_overlay

    @property
    def sleep_timer_overlay(self) -> SleepTimerOverlay:
        if self._sleep_timer_overlay is None:
            overlay = SleepTimerOverlay(
                on_start_minutes=self.start_sleep_timer,
                on_extend_minutes=self.extend_sleep_timer,
                on_start_end_of_track=self.start_sleep_timer_end_of_track,
                on_toggle_fade=self.toggle_sleep_fade_out,
                on_cancel=self.cancel_sleep_timer,
                on_close=self._return_to_player,
                parent=self.stack,
            )
            if self._style_cache:
                overlay.apply_style(
                    self._style_cache["pal"],
                    self._style_cache["list_font"],
                    self._style_cache["timer_font"],
                )
            self._replace_stack_widget(self.VIEW_SLEEP_TIMER, overlay)
            self._sleep_timer_overlay = overlay
        return self._sleep_timer_overlay

    def _ensure_audio_engine(self) -> Any:
        if self._media_player is None:
            _QAudio, QAudioOutput, QMediaPlayer = _get_qt_multimedia()
            self._audio_output = QAudioOutput(self)
            self._media_player = QMediaPlayer(self)
            self._media_player.setAudioOutput(self._audio_output)
            self._apply_audio_volume()
            self._media_player.positionChanged.connect(self._on_position_changed)
            self._media_player.durationChanged.connect(self._on_duration_changed)
            self._media_player.playbackStateChanged.connect(self._on_playback_state_changed)
            self._media_player.mediaStatusChanged.connect(self._on_media_status_changed)
            self._media_player.errorOccurred.connect(self._on_media_error)
        return self._media_player

    @property
    def media_player(self) -> Any:
        return self._ensure_audio_engine()

    @property
    def audio_output(self) -> Any:
        self._ensure_audio_engine()
        return self._audio_output

    def _is_playing(self) -> bool:
        if self._media_player is None:
            return False
        _, _, QMediaPlayer = _get_qt_multimedia()
        return self._media_player.playbackState() == QMediaPlayer.PlaybackState.PlayingState

    def _is_paused(self) -> bool:
        if self._media_player is None:
            return False
        _, _, QMediaPlayer = _get_qt_multimedia()
        return self._media_player.playbackState() == QMediaPlayer.PlaybackState.PausedState

    # -----------------------------------------------------------------------
    # Palette & Typography Application
    # -----------------------------------------------------------------------
    @property
    def palette_colors(self) -> dict[str, str]:
        return PALETTE_DARK if self._is_dark else PALETTE_LIGHT

    def _apply_theme_and_typography(self, *, persist: bool = True) -> None:
        pal = self.palette_colors
        base = self._font_size
        primary_family = self._mono_family if self._use_monospace_primary else self._sans_family

        title_pt = max(base + 4, int(round(base * 1.45)))
        artist_pt = base
        timer_pt = max(MIN_FONT_SIZE, base - 2)
        telemetry_pt = max(MIN_FONT_SIZE, base - 3)
        help_pt = max(MIN_FONT_SIZE, base - 2)
        list_pt = max(MIN_FONT_SIZE, base - 1)

        title_font = make_font(
            primary_family, title_pt, bold=True, monospace=self._use_monospace_primary
        )
        artist_font = make_font(
            primary_family, artist_pt, bold=False, monospace=self._use_monospace_primary
        )
        timer_font = make_font(self._mono_family, timer_pt, monospace=True)
        telemetry_font = make_font(self._mono_family, telemetry_pt, monospace=True)
        help_font = make_font(self._mono_family, help_pt, monospace=True)
        help_header_font = make_font(self._mono_family, help_pt, bold=True, monospace=True)
        list_font = make_font(
            primary_family, list_pt, bold=False, monospace=self._use_monospace_primary
        )
        prompt_font = make_font(self._mono_family, timer_pt, monospace=True)

        self._style_cache = {
            "pal": pal,
            "list_font": list_font,
            "timer_font": timer_font,
            "help_font": help_font,
            "help_header_font": help_header_font,
        }

        self.setStyleSheet(
            f"QMainWindow {{ background-color: {pal['canvas']}; border: none; }}"
        )
        self.stack.setStyleSheet(
            f"QStackedWidget {{ background-color: {pal['canvas']}; border: none; }}"
        )

        self.player_canvas.apply_style(
            pal, title_font, artist_font, timer_font, list_font, prompt_font
        )
        if self._switcher_overlay is not None:
            self._switcher_overlay.apply_style(pal, list_font, timer_font)
        if self._playlists_view is not None:
            self._playlists_view.apply_style(pal, list_font, timer_font)
        if self._help_overlay is not None:
            self._help_overlay.apply_style(pal, help_font, help_header_font)
        if self._sleep_timer_overlay is not None:
            self._sleep_timer_overlay.apply_style(pal, list_font, timer_font)

        self.telemetry_label.setFont(telemetry_font)
        self.telemetry_label.setStyleSheet(
            f"color: {pal['meta']}; background: transparent; border: none;"
        )

        if persist:
            self.repo.set_prefs(
                {
                    "font_size": str(self._font_size),
                    "is_monospace": "1" if self._use_monospace_primary else "0",
                    "is_dark": "1" if self._is_dark else "0",
                }
            )

        self._position_telemetry()

    def adjust_font_size(self, delta: int) -> None:
        new_size = max(MIN_FONT_SIZE, min(MAX_FONT_SIZE, self._font_size + delta))
        if new_size != self._font_size:
            self._font_size = new_size
            self._apply_theme_and_typography()

    def reset_font_size(self) -> None:
        self._font_size = DEFAULT_FONT_SIZE
        self._apply_theme_and_typography()
        self.show_status(f"reset {DEFAULT_FONT_SIZE}pt")

    def toggle_font_family(self) -> None:
        self._use_monospace_primary = not self._use_monospace_primary
        self._apply_theme_and_typography()
        mode_name = "monospace" if self._use_monospace_primary else "sans-serif"
        self.show_status(f"font: {mode_name}")

    def toggle_theme(self) -> None:
        self._is_dark = not self._is_dark
        self._apply_theme_and_typography()
        self.show_status("matte dark" if self._is_dark else "soft light")

    def toggle_playlist_visibility(self) -> None:
        self._show_playlist = not self._show_playlist
        self.player_canvas.set_playlist_visible(self._show_playlist)
        self.repo.set_pref("show_playlist", "1" if self._show_playlist else "0")

    def cycle_telemetry_mode(self) -> None:
        self._telemetry_mode = (self._telemetry_mode + 1) % 3
        self._update_telemetry()

    # -----------------------------------------------------------------------
    # Whisper-Quiet Bottom-Right Telemetry (Scratchpad Pattern, Zero Key Hints)
    # -----------------------------------------------------------------------
    def show_status(self, msg: str) -> None:
        self._transient_status = msg
        self._update_telemetry()
        self._status_timer.start(2200)

    def _clear_transient_status(self) -> None:
        self._transient_status = ""
        self._update_telemetry()

    def _update_telemetry(self) -> None:
        total = len(self._tracks)
        if total == 0:
            state_str = "idle"
            index_str = "00/00"
        else:
            if self._error_flag:
                state_str = "error"
            elif self._is_playing():
                state_str = "playing"
            elif self._is_paused():
                state_str = "paused"
            else:
                state_str = "stopped"
            width = max(2, len(str(total)))
            cur_num = (self._current_index + 1) if self._current_index >= 0 else 0
            index_str = f"{cur_num:0{width}d}/{total:0{width}d}"

        vol_str = "muted" if self._muted else f"{self._volume_pct}%"

        parts: list[str] = []
        if self._transient_status:
            parts.append(self._transient_status)
        elif self._active_playlist_name and self._telemetry_mode >= 1:
            mod = "*" if self._playlist_modified else ""
            parts.append(f"{self._active_playlist_name.lower()}{mod}")

        parts.extend([state_str, index_str, vol_str])

        if self._shuffle:
            parts.append("shuffle")
        repeat_mode = REPEAT_MODES[self._repeat_mode_idx]
        if repeat_mode != "Off":
            parts.append(f"repeat {repeat_mode.lower()}")
        if self._sleep_mode == "countdown":
            parts.append(f"sleep {format_sleep_countdown(self._sleep_remaining_ms)}")
        elif self._sleep_mode == "end_of_track":
            parts.append("sleep end")
        if self._telemetry_mode == 2:
            parts.append(f"{self._font_size}pt")

        self.telemetry_label.setText(" · ".join(parts))

        if self._active_playlist_name:
            mod = "*" if self._playlist_modified else ""
            self.setWindowTitle(f"{self._active_playlist_name}{mod} — {APP_TITLE}")
        else:
            self.setWindowTitle(APP_TITLE)

        self._position_telemetry()

    def _position_telemetry(self) -> None:
        visible = (
            self.stack.currentIndex() == self.VIEW_PLAYER
            and not self._show_save_prompt
        )
        self.telemetry_label.setVisible(visible)
        if not visible:
            return
        self.telemetry_label.adjustSize()
        x = max(PADDING_PX, self.width() - self.telemetry_label.width() - PADDING_PX)
        y = max(PADDING_PX, self.height() - self.telemetry_label.height() - 12)
        self.telemetry_label.move(x, y)
        self.telemetry_label.raise_()

    # -----------------------------------------------------------------------
    # Session Persistence (Scratchpad Draft-Style Auto-Restore)
    # -----------------------------------------------------------------------
    def _save_playback_prefs(self) -> None:
        """Persist scalar playback preferences without re-serializing session_tracks JSON."""
        self.repo.set_prefs(
            {
                "volume_pct": str(self._volume_pct),
                "muted": "1" if self._muted else "0",
                "shuffle": "1" if self._shuffle else "0",
                "repeat_mode_idx": str(self._repeat_mode_idx),
                "last_folder": self._last_folder,
                "sleep_fade_out": "1" if self._sleep_fade_enabled else "0",
            }
        )

    def _schedule_playback_prefs_save(self) -> None:
        self._playback_prefs_timer.start()

    def _save_session_state(self) -> None:
        if self._playback_prefs_timer.isActive():
            self._playback_prefs_timer.stop()
        self.repo.set_prefs(
            {
                "volume_pct": str(self._volume_pct),
                "muted": "1" if self._muted else "0",
                "shuffle": "1" if self._shuffle else "0",
                "repeat_mode_idx": str(self._repeat_mode_idx),
                "last_folder": self._last_folder,
                "session_tracks": json.dumps([str(t.path) for t in self._tracks], ensure_ascii=False),
                "session_index": str(self._current_index),
                "session_playlist_id": (
                    str(self._active_playlist_id) if self._active_playlist_id is not None else ""
                ),
                "session_playlist_name": self._active_playlist_name,
                "session_m3u_path": str(self._active_m3u_path) if self._active_m3u_path else "",
                "session_modified": "1" if self._playlist_modified else "0",
            }
        )

    def _restore_last_session(self, prefs: dict[str, str] | None = None) -> None:
        src = prefs if prefs is not None else self.repo.get_all_prefs()
        raw_tracks = src.get("session_tracks", "")
        if not raw_tracks:
            return
        try:
            paths_list = json.loads(raw_tracks)
            if not isinstance(paths_list, list):
                return
        except Exception:
            return

        existing: list[Path] = []
        for p in paths_list:
            if not isinstance(p, str):
                continue
            dot = p.rfind(".")
            if dot > 0 and p[dot:].lower() in SUPPORTED_AUDIO_EXTENSIONS and os.path.isfile(p):
                existing.append(Path(p))
        if not existing:
            return

        saved_id = src.get("session_playlist_id", "")
        saved_name = src.get("session_playlist_name", "")
        saved_m3u = src.get("session_m3u_path", "")
        saved_mod = src.get("session_modified", "0") == "1"
        try:
            saved_idx = int(src.get("session_index", "0"))
        except ValueError:
            saved_idx = 0

        self._active_playlist_id = int(saved_id) if saved_id.isdigit() else None
        self._active_playlist_name = saved_name
        self._active_m3u_path = Path(saved_m3u) if saved_m3u and os.path.isfile(saved_m3u) else None
        self._playlist_modified = saved_mod

        start_idx = max(0, min(saved_idx, len(existing) - 1))
        self._set_queue_paths(existing, start_index=start_idx, auto_play=False, persist=False)

    # -----------------------------------------------------------------------
    # Library, Folder & Playlist Loading / Editing
    # -----------------------------------------------------------------------
    def _stop_metadata_worker(self) -> None:
        if self._metadata_worker is not None:
            if self._metadata_worker.isRunning():
                self._metadata_worker.requestInterruption()
                self._metadata_worker.quit()
                self._metadata_worker.wait(1000)
            self._metadata_worker.deleteLater()
            self._metadata_worker = None

    def _hydrate_tracks_from_cache(self, tracks: list[Track]) -> int:
        """
        Hydrate Track metadata from SQLite track_metadata_cache when file
        (mtime_ns, size) still matches. Returns count of uncached tracks.
        """
        if not tracks:
            return 0
        path_strs = [str(t.path) for t in tracks]
        cached = self.repo.get_cached_metadata(path_strs)
        uncached = 0
        for track, p_str in zip(tracks, path_strs):
            entry = cached.get(p_str)
            if entry is not None:
                c_mtime, c_size, c_title, c_artist, c_dur = entry
                try:
                    st = os.stat(p_str)
                    if st.st_mtime_ns == c_mtime and st.st_size == c_size:
                        track.title = c_title
                        track.artist = c_artist
                        track.duration_ms = c_dur
                        track.metadata_loaded = True
                        continue
                except OSError:
                    pass
            uncached += 1
        return uncached

    def open_folder_dialog(self) -> None:
        folder = QFileDialog.getExistingDirectory(
            self,
            "Open Music Folder",
            self._last_folder,
            QFileDialog.Option.ShowDirsOnly,
        )
        if folder:
            self._last_folder = folder
            self.load_targets([Path(folder)], auto_play=True)
        self.activateWindow()
        self.setFocus()

    def open_playlist_file_dialog(self) -> None:
        start_dir = (
            str(self._active_m3u_path.parent)
            if self._active_m3u_path is not None
            else self._last_folder
        )
        file_path, _ = QFileDialog.getOpenFileName(
            self,
            "Open Playlist (.m3u / .m3u8)",
            start_dir,
            "Playlists (*.m3u *.m3u8);;All Files (*)",
        )
        if file_path:
            self.load_m3u_file(Path(file_path), auto_play=True)
        self.activateWindow()
        self.setFocus()

    def append_files_dialog(self) -> None:
        files, _ = QFileDialog.getOpenFileNames(
            self,
            "Append Audio Files to Playlist",
            self._last_folder,
            "Audio Files (*.mp3 *.flac *.ogg *.opus *.m4a *.wav);;Playlists (*.m3u *.m3u8);;All Files (*)",
        )
        if files:
            self.append_targets([Path(f) for f in files])
        self.activateWindow()
        self.setFocus()

    def load_m3u_file(self, m3u_path: Path, auto_play: bool = True) -> None:
        resolved = m3u_path.expanduser().resolve()
        paths = parse_m3u_playlist(resolved)
        if not paths:
            self.show_status(f"empty playlist {resolved.name}")
            return
        self._last_folder = str(resolved.parent)
        self._active_m3u_path = resolved
        self._active_playlist_id = None
        self._active_playlist_name = resolved.stem or resolved.name
        self._playlist_modified = False
        self._set_queue_paths(paths, start_index=0, auto_play=auto_play)
        self._return_to_player()
        self.show_status(f"opened {resolved.name}")

    def load_targets(self, targets: list[Path], auto_play: bool = True) -> None:
        if len(targets) == 1:
            single = targets[0].expanduser().resolve()
            if single.is_file() and single.suffix.lower() in SUPPORTED_PLAYLIST_EXTENSIONS:
                self.load_m3u_file(single, auto_play=auto_play)
                return

        files = scan_audio_targets(targets)
        if not files:
            self.show_status("no audio files found")
            return

        first_target = targets[0].expanduser().resolve()
        self._last_folder = str(first_target if first_target.is_dir() else first_target.parent)
        self._active_playlist_id = None
        self._active_m3u_path = None
        self._active_playlist_name = ""
        self._playlist_modified = False

        self._set_queue_paths(files, start_index=0, auto_play=auto_play)
        if self.stack.currentIndex() == self.VIEW_PLAYLISTS:
            self._return_to_player()

    def append_targets(self, targets: list[Path]) -> None:
        new_files = scan_audio_targets(targets)
        if not new_files:
            return

        if not self._tracks:
            self.load_targets(targets, auto_play=True)
            return

        was_count = len(self._tracks)
        new_tracks = [Track(path=p, title=clean_filename_title(p)) for p in new_files]
        uncached = self._hydrate_tracks_from_cache(new_tracks)
        self._tracks.extend(new_tracks)

        if self._shuffle:
            extra_indices = list(range(was_count, len(self._tracks)))
            random.shuffle(extra_indices)
            self._shuffle_order.extend(extra_indices)

        self._playlist_modified = True
        if uncached > 0:
            self._start_metadata_worker(start_index=was_count)

        self.player_canvas.sync_playlist(
            self._tracks, self._current_index, structure_changed=True
        )
        if self._switcher_overlay is not None and self.stack.currentIndex() == self.VIEW_SWITCHER:
            self._switcher_overlay.sync_tracks(self._tracks, self._current_index)

        self._save_session_state()
        added = len(new_files)
        self.show_status(f"added {added} {'track' if added == 1 else 'tracks'}")

    def _set_queue_paths(
        self,
        paths: list[Path],
        *,
        start_index: int = 0,
        auto_play: bool = True,
        persist: bool = True,
    ) -> None:
        self._stop_metadata_worker()
        if self._media_player is not None:
            self._media_player.stop()
        self._source_loaded = False

        self._tracks = [Track(path=p, title=clean_filename_title(p)) for p in paths]
        uncached = self._hydrate_tracks_from_cache(self._tracks)
        self._current_index = max(0, min(start_index, len(self._tracks) - 1))
        self._error_flag = False
        self._last_position_ms = 0

        if not self._tracks[self._current_index].metadata_loaded:
            self._ensure_track_metadata(self._current_index)
            uncached = max(0, uncached - 1)

        if self._shuffle:
            self._rebuild_shuffle_order(anchor_index=self._current_index)
        else:
            self._shuffle_order.clear()
            self._shuffle_pos = -1

        if uncached > 0:
            self._start_metadata_worker(start_index=self._current_index)

        if self._switcher_overlay is not None and self.stack.currentIndex() == self.VIEW_SWITCHER:
            self._switcher_overlay.sync_tracks(self._tracks, self._current_index)

        self._load_track_at(self._current_index, auto_play=auto_play, structure_changed=True)
        if persist:
            self._save_session_state()

    def _start_metadata_worker(self, start_index: int = 0) -> None:
        self._stop_metadata_worker()
        worker = MetadataWorker(self._tracks, start_index=start_index)
        if not worker.has_work():
            worker.deleteLater()
            return
        worker.batchReady.connect(self._on_metadata_batch_ready)
        self._metadata_worker = worker
        worker.start()

    def _ensure_track_metadata(self, index: int) -> None:
        if not (0 <= index < len(self._tracks)):
            return
        track = self._tracks[index]
        if not track.metadata_loaded:
            try:
                st = os.stat(track.path)
                mtime_ns, size = st.st_mtime_ns, st.st_size
            except OSError:
                mtime_ns, size = 0, 0
            title, artist, duration_ms = read_track_metadata(track.path)
            track.title = title
            track.artist = artist
            if duration_ms > 0:
                track.duration_ms = duration_ms
            track.metadata_loaded = True
            if mtime_ns > 0:
                self.repo.upsert_metadata_batch(
                    [(str(track.path), mtime_ns, size, title, artist, track.duration_ms)]
                )

    def _on_metadata_batch_ready(
        self, batch: list[tuple[str, int, int, str, str, int]]
    ) -> None:
        cache_rows = [row for row in batch if row[1] > 0]
        if cache_rows:
            self.repo.upsert_metadata_batch(cache_rows)

        by_path = {p: (t, a, d) for p, _m, _s, t, a, d in batch}
        cur_updated = False
        any_updated = False

        for idx, track in enumerate(self._tracks):
            info = by_path.get(str(track.path))
            if info is not None:
                title, artist, duration_ms = info
                track.title = title
                track.artist = artist
                if duration_ms > 0 and track.duration_ms <= 0:
                    track.duration_ms = duration_ms
                track.metadata_loaded = True
                any_updated = True
                if idx == self._current_index:
                    cur_updated = True

        if cur_updated and 0 <= self._current_index < len(self._tracks):
            cur = self._tracks[self._current_index]
            self.player_canvas.set_track_info(cur.title, cur.artist, cur.duration_ms)
            self._notify_now_playing()

        if any_updated:
            self.player_canvas.refresh_playlist_data()
            if self._switcher_overlay is not None and self.stack.currentIndex() == self.VIEW_SWITCHER:
                self._switcher_overlay.refresh_list()

    def clear_queue(self) -> None:
        """Clear active queue (Cmd+N / Cmd+W) with Cmd+Z undo support."""
        if not self._tracks and not self._active_playlist_name:
            return
        self._last_cleared_queue = (
            list(self._tracks),
            self._current_index,
            self._active_playlist_id,
            self._active_playlist_name,
            self._active_m3u_path,
        )
        self._stop_metadata_worker()
        if self._media_player is not None:
            self._media_player.stop()
            self._media_player.setSource(QUrl())
        self._source_loaded = False
        self._tracks = []
        self._current_index = -1
        self._shuffle_order.clear()
        self._shuffle_pos = -1
        self._last_position_ms = 0
        self._error_flag = False
        self._active_playlist_id = None
        self._active_playlist_name = ""
        self._active_m3u_path = None
        self._playlist_modified = False

        self.player_canvas.set_track_info("No Track Loaded", "—", 0)
        self.player_canvas.set_time(0, 0)
        self.player_canvas.sync_playlist(self._tracks, self._current_index, structure_changed=True)
        self._save_session_state()
        self._return_to_player()
        self.show_status("cleared queue")
        self._notify_now_playing()

    def undo_clear_queue(self) -> bool:
        if self._last_cleared_queue is None:
            return False
        tracks, cur_idx, pl_id, pl_name, m3u_path = self._last_cleared_queue
        self._last_cleared_queue = None
        self._tracks = tracks
        self._active_playlist_id = pl_id
        self._active_playlist_name = pl_name
        self._active_m3u_path = m3u_path
        self._playlist_modified = False
        if self._tracks:
            target = max(0, min(cur_idx, len(self._tracks) - 1))
            self._load_track_at(target, auto_play=False, structure_changed=True)
        else:
            self.player_canvas.sync_playlist(
                self._tracks, self._current_index, structure_changed=True
            )
        self._save_session_state()
        self.show_status("restored queue")
        return True

    def _remove_track_at(self, track_index: int, selected_pos: int) -> None:
        if not (0 <= track_index < len(self._tracks)):
            return
        removed = self._tracks.pop(track_index)
        self._last_removed_track = (track_index, removed)
        self._playlist_modified = True

        was_playing = self._is_playing()

        if not self._tracks:
            if self._media_player is not None:
                self._media_player.stop()
                self._media_player.setSource(QUrl())
            self._source_loaded = False
            self._current_index = -1
            self._last_position_ms = 0
            self.player_canvas.set_track_info("No Track Loaded", "—", 0)
            self.player_canvas.set_time(0, 0)
        elif track_index == self._current_index:
            new_idx = min(track_index, len(self._tracks) - 1)
            self._load_track_at(new_idx, auto_play=was_playing, structure_changed=True)
        elif track_index < self._current_index:
            self._current_index -= 1

        if self._shuffle:
            self._rebuild_shuffle_order(anchor_index=max(0, self._current_index))

        self.player_canvas.sync_playlist(self._tracks, self._current_index, structure_changed=True)
        if self._switcher_overlay is not None:
            self._switcher_overlay.sync_tracks(
                self._tracks,
                self._current_index,
                keep_selected_pos=max(0, min(selected_pos, len(self._tracks) - 1)),
            )
        self._save_session_state()
        self._update_telemetry()
        self._notify_now_playing()

    def undo_remove_track(self) -> bool:
        if self._last_removed_track is None:
            return False
        idx, track = self._last_removed_track
        self._last_removed_track = None
        insert_at = max(0, min(idx, len(self._tracks)))
        self._tracks.insert(insert_at, track)
        if self._current_index < 0:
            self._load_track_at(insert_at, auto_play=False, structure_changed=True)
        elif insert_at <= self._current_index:
            self._current_index += 1
        if self._shuffle:
            self._rebuild_shuffle_order(anchor_index=max(0, self._current_index))
        self._playlist_modified = True
        self.player_canvas.sync_playlist(self._tracks, self._current_index, structure_changed=True)
        if self._switcher_overlay is not None:
            self._switcher_overlay.sync_tracks(
                self._tracks, self._current_index, keep_selected_pos=insert_at
            )
        self._save_session_state()
        self._update_telemetry()
        return True

    def _reorder_track(self, track_index: int, delta: int) -> None:
        target = track_index + delta
        if not (0 <= track_index < len(self._tracks) and 0 <= target < len(self._tracks)):
            return
        self._tracks[track_index], self._tracks[target] = (
            self._tracks[target],
            self._tracks[track_index],
        )
        if self._current_index == track_index:
            self._current_index = target
        elif self._current_index == target:
            self._current_index = track_index

        if self._shuffle and self._shuffle_order:
            self._shuffle_order = [
                target if idx == track_index else (track_index if idx == target else idx)
                for idx in self._shuffle_order
            ]
            if self._current_index in self._shuffle_order:
                self._shuffle_pos = self._shuffle_order.index(self._current_index)

        self._playlist_modified = True
        self.player_canvas.sync_playlist(self._tracks, self._current_index, structure_changed=True)
        if self._switcher_overlay is not None:
            self._switcher_overlay.sync_tracks(
                self._tracks, self._current_index, keep_selected_pos=target
            )
        self._save_session_state()
        self._update_telemetry()

    # -----------------------------------------------------------------------
    # Saved Playlists Library & Save / Export (Scratchpad Pattern)
    # -----------------------------------------------------------------------
    def handle_save_playlist(self) -> None:
        """
        Save shortcut (Ctrl+S), mirroring Scratchpad:
        - If an external .m3u/.m3u8 file is active, writes directly to that file.
        - If an existing saved library playlist is active, updates it immediately.
        - Otherwise opens the minimal zero-chrome inline 'save as' prompt.
        """
        if not self._tracks:
            self.show_status("nothing to save")
            return

        if self._active_m3u_path is not None:
            try:
                write_m3u_playlist(self._active_m3u_path, self._tracks)
                self._playlist_modified = False
                self._save_session_state()
                self.show_status(f"saved {self._active_m3u_path.name}")
                return
            except OSError:
                self.show_status("failed to save playlist")
                return

        if self._active_playlist_id is not None:
            self.save_current_playlist(self._active_playlist_name)
            return

        self._open_save_prompt()

    def _open_save_prompt(self) -> None:
        if self.stack.currentIndex() != self.VIEW_PLAYER:
            self.stack.setCurrentIndex(self.VIEW_PLAYER)
        self._show_save_prompt = True
        self.player_canvas.save_bar.setVisible(True)
        if self._active_playlist_name:
            self.player_canvas.save_name_input.setText(self._active_playlist_name)
            self.player_canvas.save_name_input.selectAll()
        else:
            self.player_canvas.save_name_input.clear()
        self.player_canvas.save_name_input.setFocus()
        self._position_telemetry()

    def _close_save_prompt(self) -> None:
        self._show_save_prompt = False
        self.player_canvas.save_bar.setVisible(False)
        self.setFocus()
        self._position_telemetry()

    def save_current_playlist(self, custom_name: str = "") -> None:
        if not self._tracks:
            self._close_save_prompt()
            return
        final_name = (
            custom_name.strip()
            or self._active_playlist_name.strip()
            or auto_generate_playlist_name(self._tracks, self._last_folder)
        )
        paths = [str(t.path) for t in self._tracks]
        pl_id = self.repo.upsert_playlist(
            name=final_name,
            track_paths=paths,
            playlist_id=self._active_playlist_id,
        )
        self._active_playlist_id = pl_id
        self._active_playlist_name = final_name
        self._active_m3u_path = None
        self._playlist_modified = False
        self._close_save_prompt()
        self._save_session_state()
        self.show_status(f'saved "{final_name}"')

    def export_current_playlist_dialog(self) -> None:
        if not self._tracks:
            self.show_status("nothing to export")
            return
        suggested = (
            self._active_playlist_name
            or auto_generate_playlist_name(self._tracks, self._last_folder)
        )
        safe_stem = (
            "".join(c if c.isalnum() or c in "-_ ." else "_" for c in suggested).strip()
            or "playlist"
        )
        if not safe_stem.lower().endswith((".m3u", ".m3u8")):
            safe_stem += ".m3u8"
        default_path = (
            str(self._active_m3u_path)
            if self._active_m3u_path is not None
            else str(Path(self._last_folder) / safe_stem)
        )
        file_path, selected_filter = QFileDialog.getSaveFileName(
            self,
            "Export Playlist (.m3u8 / .m3u)",
            default_path,
            "UTF-8 Playlist (*.m3u8);;M3U Playlist (*.m3u);;All Files (*)",
        )
        if not file_path:
            self.setFocus()
            return
        target = Path(file_path)
        if not target.suffix:
            target = target.with_suffix(".m3u" if "M3U Playlist" in selected_filter else ".m3u8")
        try:
            write_m3u_playlist(target, self._tracks)
            self._active_m3u_path = target
            self._active_playlist_id = None
            self._active_playlist_name = target.stem or target.name
            self._playlist_modified = False
            self._save_session_state()
            self.show_status(f"exported {target.name}")
        except OSError:
            self.show_status("export failed")
        self.setFocus()

    def export_saved_playlist_to_m3u(self, playlist: SavedPlaylist) -> None:
        safe_stem = (
            "".join(c if c.isalnum() or c in "-_ ." else "_" for c in playlist.name).strip()
            or "playlist"
        )
        if not safe_stem.lower().endswith((".m3u", ".m3u8")):
            safe_stem += ".m3u8"
        default_path = str(Path(self._last_folder) / safe_stem)
        file_path, selected_filter = QFileDialog.getSaveFileName(
            self,
            "Export Saved Playlist (.m3u8 / .m3u)",
            default_path,
            "UTF-8 Playlist (*.m3u8);;M3U Playlist (*.m3u);;All Files (*)",
        )
        if not file_path:
            return
        target = Path(file_path)
        if not target.suffix:
            target = target.with_suffix(".m3u" if "M3U Playlist" in selected_filter else ".m3u8")
        tracks = [Track(path=Path(p), title=clean_filename_title(Path(p))) for p in playlist.track_paths]
        self._hydrate_tracks_from_cache(tracks)
        try:
            write_m3u_playlist(target, tracks)
            self.show_status(f"exported {target.name}")
        except OSError:
            self.show_status("export failed")

    def _on_playlist_selected_from_library(self, playlist: SavedPlaylist) -> None:
        existing = [
            Path(p)
            for p in playlist.track_paths
            if Path(p).is_file() and Path(p).suffix.lower() in SUPPORTED_AUDIO_EXTENSIONS
        ]
        if not existing:
            self.show_status("no available tracks in playlist")
            self._return_to_player()
            return
        self._active_playlist_id = playlist.id
        self._active_playlist_name = playlist.name
        self._active_m3u_path = None
        self._playlist_modified = False
        self._set_queue_paths(existing, start_index=0, auto_play=True)
        self._return_to_player()
        self.show_status(f'loaded "{playlist.name}"')

    def delete_saved_playlist(self, playlist: SavedPlaylist) -> None:
        self._last_deleted_playlist = playlist
        self.repo.delete_playlist(playlist.id)
        if self._active_playlist_id == playlist.id:
            self._active_playlist_id = None
            self._active_playlist_name = ""
            self._playlist_modified = False
            self._save_session_state()
        self.show_status(f'deleted "{playlist.name}"')

    def undo_delete_playlist(self) -> bool:
        if self._last_deleted_playlist is None:
            return False
        restored = self._last_deleted_playlist
        self._last_deleted_playlist = None
        self.repo.restore_playlist(restored)
        self.show_status(f'restored "{restored.name}"')
        return True

    # -----------------------------------------------------------------------
    # Playback Controls
    # -----------------------------------------------------------------------
    def _load_track_at(
        self,
        index: int,
        auto_play: bool = True,
        *,
        structure_changed: bool = False,
    ) -> None:
        if not (0 <= index < len(self._tracks)):
            return

        self._current_index = index
        self._error_flag = False
        self._last_position_ms = 0
        self._pending_seek_ms = None
        self._ensure_track_metadata(index)
        track = self._tracks[index]

        if self._shuffle:
            if index in self._shuffle_order:
                self._shuffle_pos = self._shuffle_order.index(index)
            else:
                self._rebuild_shuffle_order(anchor_index=index)

        self.player_canvas.set_track_info(track.title, track.artist, track.duration_ms)
        self.player_canvas.set_time(0, track.duration_ms)
        self.player_canvas.sync_playlist(
            self._tracks, self._current_index, structure_changed=structure_changed
        )

        if auto_play:
            player = self._ensure_audio_engine()
            player.setSource(QUrl.fromLocalFile(str(track.path)))
            self._source_loaded = True
            player.play()
        else:
            if self._media_player is not None:
                self._media_player.stop()
            self._source_loaded = False

        self._update_telemetry()
        self._notify_now_playing()

    def playback_status_str(self) -> str:
        if self._is_playing():
            return "Playing"
        if self._is_paused():
            return "Paused"
        return "Stopped"

    def now_playing_metadata(self) -> dict[str, Any]:
        """Return text-only Now Playing metadata (strictly zero cover art)."""
        if not (0 <= self._current_index < len(self._tracks)):
            return {}
        track = self._tracks[self._current_index]
        return {
            "title": track.title,
            "artist": track.artist,
            "duration_ms": self._effective_duration_ms(),
            "elapsed_ms": self._last_position_ms,
        }

    def _notify_now_playing(self) -> None:
        if hasattr(self, "macos_remote_service"):
            meta = self.now_playing_metadata()
            self.macos_remote_service.update_now_playing(
                self.playback_status_str(),
                title=str(meta.get("title", "")),
                artist=str(meta.get("artist", "")),
                duration_ms=int(meta.get("duration_ms", 0)),
                elapsed_ms=int(meta.get("elapsed_ms", 0)),
            )

    def dispatch_media_action(self, action: str, *, debounce_sec: float = 0.22) -> bool:
        """
        Unified debounced dispatcher for hardware/global media keys across macOS
        MediaPlayer.framework (MPRemoteCommandCenter), CGEventTap (NX_SYSDEFINED),
        and focused Qt QKeyEvents.
        """
        now = time.monotonic()
        bucket = "play_state" if action in ("play_pause", "play", "pause") else action
        last_ts = self._last_media_action_ts.get(bucket, -10.0)
        if debounce_sec > 0 and (now - last_ts) < debounce_sec:
            return False
        self._last_media_action_ts[bucket] = now

        if action == "play_pause":
            self.toggle_play_pause()
            return True
        if action == "play":
            if not self._is_playing():
                self.toggle_play_pause()
            return True
        if action == "pause":
            if self._is_playing() and self._media_player is not None:
                self._media_player.pause()
                self._update_telemetry()
                self._notify_now_playing()
            return True
        if action == "stop":
            if self._media_player is not None:
                self._media_player.stop()
            self._last_position_ms = 0
            self._pending_seek_ms = None
            self.player_canvas.set_time(0, self._effective_duration_ms())
            self._update_telemetry()
            self._notify_now_playing()
            return True
        if action == "next":
            self.next_track()
            return True
        if action == "previous":
            self.previous_track()
            return True
        if action == "seek_fwd":
            self.seek_relative(SEEK_STEP_MS)
            return True
        if action == "seek_back":
            self.seek_relative(-SEEK_STEP_MS)
            return True
        return False

    def toggle_play_pause(self) -> None:
        if not self._tracks:
            return
        if self._is_playing() and self._media_player is not None:
            self._media_player.pause()
        else:
            if self._current_index < 0:
                self._load_track_at(0, auto_play=True)
                return
            player = self._ensure_audio_engine()
            if not self._source_loaded:
                track = self._tracks[self._current_index]
                self._pending_seek_ms = (
                    self._last_position_ms if self._last_position_ms > 0 else None
                )
                player.setSource(QUrl.fromLocalFile(str(track.path)))
                self._source_loaded = True
                if self._pending_seek_ms is not None:
                    player.setPosition(self._pending_seek_ms)
            player.play()
        self._update_telemetry()
        self._notify_now_playing()

    def seek_relative(self, delta_ms: int) -> None:
        if not self._tracks or self._current_index < 0:
            return
        duration = self._effective_duration_ms()
        target = max(0, self._last_position_ms + delta_ms)
        if duration > 0:
            target = min(target, max(0, duration - 100))
        self._last_position_ms = target
        if self._media_player is not None and self._source_loaded:
            if self._pending_seek_ms is not None:
                self._pending_seek_ms = target
            self._media_player.setPosition(target)
        self.player_canvas.set_time(target, duration)
        self._notify_now_playing()

    def _effective_duration_ms(self) -> int:
        if self._media_player is not None and self._source_loaded:
            dur = self._media_player.duration()
            if dur > 0:
                return dur
        if 0 <= self._current_index < len(self._tracks):
            return self._tracks[self._current_index].duration_ms
        return 0

    def _rebuild_shuffle_order(self, anchor_index: int | None = None) -> None:
        n = len(self._tracks)
        if n == 0:
            self._shuffle_order = []
            self._shuffle_pos = -1
            return
        indices = list(range(n))
        if anchor_index is not None and 0 <= anchor_index < n:
            indices.remove(anchor_index)
            random.shuffle(indices)
            self._shuffle_order = [anchor_index, *indices]
            self._shuffle_pos = 0
        else:
            random.shuffle(indices)
            self._shuffle_order = indices
            self._shuffle_pos = 0

    def next_track(self, *, from_end_of_media: bool = False) -> None:
        n = len(self._tracks)
        if n == 0:
            return

        repeat_mode = REPEAT_MODES[self._repeat_mode_idx]

        if from_end_of_media and repeat_mode == "One":
            self._last_position_ms = 0
            player = self._ensure_audio_engine()
            player.setPosition(0)
            player.play()
            return

        if self._shuffle:
            if len(self._shuffle_order) != n:
                self._rebuild_shuffle_order(anchor_index=max(0, self._current_index))
            next_pos = self._shuffle_pos + 1
            if next_pos >= n:
                if from_end_of_media and repeat_mode == "Off":
                    self._last_position_ms = 0
                    if self._media_player is not None:
                        self._media_player.stop()
                    self.player_canvas.set_time(0, self._effective_duration_ms())
                    self._update_telemetry()
                    return
                self._rebuild_shuffle_order()
                next_pos = 0
            self._shuffle_pos = next_pos
            self._load_track_at(self._shuffle_order[next_pos], auto_play=True)
            return

        next_idx = self._current_index + 1
        if next_idx >= n:
            if from_end_of_media and repeat_mode == "Off":
                self._last_position_ms = 0
                if self._media_player is not None:
                    self._media_player.stop()
                self.player_canvas.set_time(0, self._effective_duration_ms())
                self._update_telemetry()
                return
            next_idx = 0

        self._load_track_at(next_idx, auto_play=True)

    def previous_track(self) -> None:
        n = len(self._tracks)
        if n == 0:
            return

        cur_pos = (
            self._media_player.position()
            if (self._media_player is not None and self._source_loaded)
            else 0
        )
        if max(cur_pos, self._last_position_ms) > PREV_RESTART_THRESHOLD_MS:
            self._last_position_ms = 0
            if self._media_player is not None and self._source_loaded:
                self._media_player.setPosition(0)
            self.player_canvas.set_time(0, self._effective_duration_ms())
            self._notify_now_playing()
            return

        if self._shuffle:
            if len(self._shuffle_order) != n:
                self._rebuild_shuffle_order(anchor_index=max(0, self._current_index))
            prev_pos = (self._shuffle_pos - 1) % n
            self._shuffle_pos = prev_pos
            self._load_track_at(self._shuffle_order[prev_pos], auto_play=True)
            return

        prev_idx = (self._current_index - 1) % n
        self._load_track_at(prev_idx, auto_play=True)

    def adjust_volume(self, delta_pct: int) -> None:
        new_vol = max(0, min(100, self._volume_pct + delta_pct))
        if self._muted and delta_pct > 0:
            self._muted = False
        self._volume_pct = new_vol
        self._apply_audio_volume()
        self._update_telemetry()
        self._schedule_playback_prefs_save()

    def toggle_mute(self) -> None:
        self._muted = not self._muted
        self._apply_audio_volume()
        self._update_telemetry()
        self._schedule_playback_prefs_save()

    def _apply_audio_volume(self) -> None:
        if self._audio_output is None:
            return
        QAudio, _, _ = _get_qt_multimedia()
        linear = QAudio.convertVolume(
            self._volume_pct / 100.0,
            QAudio.VolumeScale.LogarithmicVolumeScale,
            QAudio.VolumeScale.LinearVolumeScale,
        )
        effective = max(0.0, min(1.0, float(linear) * self._sleep_fade_scale))
        self._audio_output.setVolume(effective)
        self._audio_output.setMuted(self._muted)

    def toggle_shuffle(self) -> None:
        self._shuffle = not self._shuffle
        if self._shuffle and self._tracks:
            anchor = self._current_index if self._current_index >= 0 else 0
            self._rebuild_shuffle_order(anchor_index=anchor)
        else:
            self._shuffle_order.clear()
            self._shuffle_pos = -1
        self._update_telemetry()
        self._schedule_playback_prefs_save()

    def cycle_repeat(self) -> None:
        self._repeat_mode_idx = (self._repeat_mode_idx + 1) % len(REPEAT_MODES)
        self._update_telemetry()
        self._schedule_playback_prefs_save()

    # -----------------------------------------------------------------------
    # Sleep Timer (Monotonic Countdown, End-of-Track, 10s Fade-Out)
    # -----------------------------------------------------------------------
    def _sync_sleep_overlay(self) -> None:
        if self._sleep_timer_overlay is not None:
            self._sleep_timer_overlay.sync_state(
                mode=self._sleep_mode,
                remaining_ms=self._sleep_remaining_ms,
                fade_enabled=self._sleep_fade_enabled,
                has_tracks=bool(self._tracks),
            )

    def start_sleep_timer(self, minutes: int) -> None:
        clamped = max(1, min(SLEEP_MAX_MINUTES, int(minutes)))
        duration_ms = clamped * 60_000
        self._sleep_mode = "countdown"
        self._sleep_remaining_ms = duration_ms
        self._sleep_target_monotonic = time.monotonic() + (duration_ms / 1000.0)
        self._sleep_fade_scale = 1.0
        self._apply_audio_volume()
        self._sleep_timer.start()
        if self.stack.currentIndex() == self.VIEW_SLEEP_TIMER:
            self._return_to_player()
        self._sync_sleep_overlay()
        self.show_status(f"sleep timer {clamped}m")

    def extend_sleep_timer(self, delta_minutes: int) -> None:
        if delta_minutes <= 0:
            return
        now = time.monotonic()
        if self._sleep_mode == "countdown" and self._sleep_target_monotonic > now:
            base_rem_ms = int((self._sleep_target_monotonic - now) * 1000.0)
        else:
            base_rem_ms = 0
        max_ms = SLEEP_MAX_MINUTES * 60_000
        new_rem_ms = min(max_ms, base_rem_ms + (delta_minutes * 60_000))
        self._sleep_mode = "countdown"
        self._sleep_remaining_ms = new_rem_ms
        self._sleep_target_monotonic = now + (new_rem_ms / 1000.0)
        self._sleep_fade_scale = compute_sleep_fade_scale(new_rem_ms, self._sleep_fade_enabled)
        self._apply_audio_volume()
        self._sleep_timer.start()
        self._sync_sleep_overlay()
        self.show_status(f"sleep timer +{delta_minutes}m")

    def start_sleep_timer_end_of_track(self) -> None:
        self._sleep_timer.stop()
        self._sleep_mode = "end_of_track"
        self._sleep_remaining_ms = 0
        self._sleep_target_monotonic = 0.0
        self._sleep_fade_scale = 1.0
        self._apply_audio_volume()
        if self.stack.currentIndex() == self.VIEW_SLEEP_TIMER:
            self._return_to_player()
        self._sync_sleep_overlay()
        self.show_status("sleep after track")

    def toggle_sleep_fade_out(self) -> None:
        self._sleep_fade_enabled = not self._sleep_fade_enabled
        if self._sleep_mode == "countdown":
            self._sleep_fade_scale = compute_sleep_fade_scale(
                self._sleep_remaining_ms, self._sleep_fade_enabled
            )
        else:
            self._sleep_fade_scale = 1.0
        self._apply_audio_volume()
        self._schedule_playback_prefs_save()
        self._sync_sleep_overlay()
        self.show_status("sleep fade on" if self._sleep_fade_enabled else "sleep fade off")

    def cancel_sleep_timer(self) -> None:
        self._sleep_timer.stop()
        was_active = self._sleep_mode != "off"
        self._sleep_mode = "off"
        self._sleep_remaining_ms = 0
        self._sleep_target_monotonic = 0.0
        self._sleep_fade_scale = 1.0
        self._apply_audio_volume()
        self._sync_sleep_overlay()
        if was_active:
            self.show_status("sleep timer off")
        else:
            self._update_telemetry()

    def _on_sleep_timer_tick(self) -> None:
        if self._sleep_mode != "countdown":
            self._sleep_timer.stop()
            return
        remaining_ms = max(0, int((self._sleep_target_monotonic - time.monotonic()) * 1000.0))
        if remaining_ms <= 0:
            self._expire_sleep_timer()
            return

        prev_sec = (self._sleep_remaining_ms + 999) // 1000
        self._sleep_remaining_ms = remaining_ms
        new_scale = compute_sleep_fade_scale(remaining_ms, self._sleep_fade_enabled)
        if abs(new_scale - self._sleep_fade_scale) > 0.002:
            self._sleep_fade_scale = new_scale
            self._apply_audio_volume()

        new_sec = (remaining_ms + 999) // 1000
        if new_sec != prev_sec:
            self._update_telemetry()
            self._sync_sleep_overlay()

    def _expire_sleep_timer(self) -> None:
        self._sleep_timer.stop()
        self._sleep_mode = "off"
        self._sleep_remaining_ms = 0
        self._sleep_target_monotonic = 0.0
        if self._media_player is not None and self._is_playing():
            self._media_player.pause()
        self._sleep_fade_scale = 1.0
        self._apply_audio_volume()
        self._sync_sleep_overlay()
        self._notify_now_playing()
        self.show_status("sleep timer paused")

    # -----------------------------------------------------------------------
    # Media Player Signals
    # -----------------------------------------------------------------------
    def _on_position_changed(self, position_ms: int) -> None:
        self._last_position_ms = position_ms
        self.player_canvas.set_time(position_ms, self._effective_duration_ms())

    def _on_duration_changed(self, duration_ms: int) -> None:
        if duration_ms > 0 and 0 <= self._current_index < len(self._tracks):
            track = self._tracks[self._current_index]
            if track.duration_ms != duration_ms:
                track.duration_ms = duration_ms
                self.player_canvas.refresh_playlist_data()
                self._notify_now_playing()
        self.player_canvas.set_time(self._last_position_ms, self._effective_duration_ms())

    def _on_playback_state_changed(self, _state: Any) -> None:
        self._update_telemetry()
        self._notify_now_playing()

    def _on_media_status_changed(self, status: Any) -> None:
        _, _, QMediaPlayer = _get_qt_multimedia()
        if (
            self._pending_seek_ms is not None
            and self._media_player is not None
            and status
            in (
                QMediaPlayer.MediaStatus.LoadedMedia,
                QMediaPlayer.MediaStatus.BufferedMedia,
            )
        ):
            target = self._pending_seek_ms
            self._pending_seek_ms = None
            self._media_player.setPosition(target)
            self._last_position_ms = target
            self.player_canvas.set_time(target, self._effective_duration_ms())
        elif status == QMediaPlayer.MediaStatus.EndOfMedia:
            if self._sleep_mode == "end_of_track":
                self._sleep_mode = "off"
                self._sleep_remaining_ms = 0
                self._sleep_target_monotonic = 0.0
                self._sleep_fade_scale = 1.0
                self._last_position_ms = 0
                if self._media_player is not None:
                    self._media_player.stop()
                self._apply_audio_volume()
                self.player_canvas.set_time(0, self._effective_duration_ms())
                self._sync_sleep_overlay()
                self._notify_now_playing()
                self.show_status("sleep timer paused")
                return
            self.next_track(from_end_of_media=True)

    def _on_media_error(self, _error: Any, _error_string: str) -> None:
        self._pending_seek_ms = None
        self._error_flag = True
        self._update_telemetry()

    # -----------------------------------------------------------------------
    # Overlays (F1 Help, L / Track Switcher, Cmd+L Saved Playlists, T Sleep)
    # -----------------------------------------------------------------------
    def _return_to_player(self) -> None:
        self.stack.setCurrentIndex(self.VIEW_PLAYER)
        self._position_telemetry()
        self.setFocus()

    def toggle_help_overlay(self) -> None:
        if self._show_save_prompt:
            self._close_save_prompt()
        if self.stack.currentIndex() == self.VIEW_HELP:
            self._return_to_player()
        else:
            _ = self.help_overlay
            self.stack.setCurrentIndex(self.VIEW_HELP)
            self._position_telemetry()
            self.setFocus()

    def toggle_track_switcher(self) -> None:
        if self._show_save_prompt:
            self._close_save_prompt()
        if self.stack.currentIndex() == self.VIEW_SWITCHER:
            self._return_to_player()
        else:
            self.switcher_overlay.open_view(self._tracks, self._current_index)
            self.stack.setCurrentIndex(self.VIEW_SWITCHER)
            self._position_telemetry()

    def toggle_saved_playlists(self) -> None:
        if self._show_save_prompt:
            self._close_save_prompt()
        if self.stack.currentIndex() == self.VIEW_PLAYLISTS:
            self._return_to_player()
        else:
            self.playlists_view.open_view(self._active_playlist_id)
            self.stack.setCurrentIndex(self.VIEW_PLAYLISTS)
            self._position_telemetry()

    def toggle_sleep_timer(self) -> None:
        if self._show_save_prompt:
            self._close_save_prompt()
        if self.stack.currentIndex() == self.VIEW_SLEEP_TIMER:
            self._return_to_player()
        else:
            self.sleep_timer_overlay.open_view(
                mode=self._sleep_mode,
                remaining_ms=self._sleep_remaining_ms,
                fade_enabled=self._sleep_fade_enabled,
                has_tracks=bool(self._tracks),
            )
            self.stack.setCurrentIndex(self.VIEW_SLEEP_TIMER)
            self._position_telemetry()

    def _on_switcher_track_activated(self, index: int) -> None:
        self._return_to_player()
        self._load_track_at(index, auto_play=True)

    def handle_escape(self) -> None:
        if self._show_save_prompt:
            self._close_save_prompt()
            return
        if self.stack.currentIndex() != self.VIEW_PLAYER:
            self._return_to_player()
            return
        self.instant_quit()

    # -----------------------------------------------------------------------
    # Window Mode (Fullscreen & Frameless) + Edge Resize / Drag
    # -----------------------------------------------------------------------
    def toggle_fullscreen(self) -> None:
        if self.isFullScreen():
            self.showNormal()
            if self._was_frameless_before_fs != self._frameless:
                self._set_frameless_flag(self._was_frameless_before_fs)
        else:
            self._was_frameless_before_fs = self._frameless
            self.showFullScreen()
        self._position_telemetry()
        self.setFocus()

    def toggle_frameless(self) -> None:
        if self.isFullScreen():
            self.showNormal()
        self._set_frameless_flag(not self._frameless)

    def _set_frameless_flag(self, enable: bool) -> None:
        self._frameless = enable
        geom = self.geometry()
        if self._frameless:
            self.setWindowFlags(
                Qt.WindowType.Window | Qt.WindowType.FramelessWindowHint
            )
        else:
            self.setWindowFlags(Qt.WindowType.Window)
        self.setGeometry(geom)
        self.show()
        self.unsetCursor()
        self._position_telemetry()
        self.setFocus()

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

    def _update_resize_cursor(self, pos: QPoint) -> None:
        if not self._frameless or self.isFullScreen():
            self.unsetCursor()
            return

        edges = self._detect_resize_edges(pos)
        if edges == (Qt.Edge.LeftEdge | Qt.Edge.TopEdge) or edges == (
            Qt.Edge.RightEdge | Qt.Edge.BottomEdge
        ):
            self.setCursor(Qt.CursorShape.SizeFDiagCursor)
        elif edges == (Qt.Edge.RightEdge | Qt.Edge.TopEdge) or edges == (
            Qt.Edge.LeftEdge | Qt.Edge.BottomEdge
        ):
            self.setCursor(Qt.CursorShape.SizeBDiagCursor)
        elif edges in (Qt.Edge.LeftEdge, Qt.Edge.RightEdge):
            self.setCursor(Qt.CursorShape.SizeHorCursor)
        elif edges in (Qt.Edge.TopEdge, Qt.Edge.BottomEdge):
            self.setCursor(Qt.CursorShape.SizeVerCursor)
        else:
            self.unsetCursor()

    def _is_in_viewport_margin(self, pos: QPoint) -> bool:
        return (
            pos.x() < PADDING_PX
            or pos.x() > self.width() - PADDING_PX
            or pos.y() < PADDING_PX
            or pos.y() > self.height() - PADDING_PX
        )

    def _apply_manual_resize(self, global_pos: QPoint) -> None:
        if self._manual_resize_origin_pos is None or self._manual_resize_origin_geom is None:
            return
        delta = global_pos - self._manual_resize_origin_pos
        rect = QRect(self._manual_resize_origin_geom)
        edges = self._manual_resize_edges
        min_w, min_h = self.minimumWidth(), self.minimumHeight()

        if edges & Qt.Edge.LeftEdge:
            new_left = min(rect.right() - min_w + 1, rect.left() + delta.x())
            rect.setLeft(new_left)
        if edges & Qt.Edge.RightEdge:
            new_right = max(rect.left() + min_w - 1, rect.right() + delta.x())
            rect.setRight(new_right)
        if edges & Qt.Edge.TopEdge:
            new_top = min(rect.bottom() - min_h + 1, rect.top() + delta.y())
            rect.setTop(new_top)
        if edges & Qt.Edge.BottomEdge:
            new_bottom = max(rect.top() + min_h - 1, rect.bottom() + delta.y())
            rect.setBottom(new_bottom)

        self.setGeometry(rect)

    # -----------------------------------------------------------------------
    # Global Shortcut Dispatch (Works Even When Inline Search / Save Input Focused)
    # -----------------------------------------------------------------------
    def _handle_global_key(self, key: int, mods: Qt.KeyboardModifier) -> bool:
        # Hardware media keys (work in any view)
        if key in (Qt.Key.Key_MediaTogglePlayPause, Qt.Key.Key_MediaPlay):
            self.dispatch_media_action("play_pause")
            return True
        if key == Qt.Key.Key_MediaPause:
            self.dispatch_media_action("pause")
            return True
        if key == Qt.Key.Key_MediaStop:
            self.dispatch_media_action("stop")
            return True
        if key == Qt.Key.Key_MediaNext:
            self.dispatch_media_action("next")
            return True
        if key == Qt.Key.Key_MediaPrevious:
            self.dispatch_media_action("previous")
            return True
        if key == Qt.Key.Key_AudioForward:
            self.dispatch_media_action("seek_fwd")
            return True
        if key == Qt.Key.Key_AudioRewind:
            self.dispatch_media_action("seek_back")
            return True

        cmd = has_cmd(mods)
        shift = bool(mods & Qt.KeyboardModifier.ShiftModifier)
        alt = bool(mods & Qt.KeyboardModifier.AltModifier)

        if alt and not cmd:
            return False

        if cmd and key == Qt.Key.Key_Q:
            self.instant_quit()
            return True

        if key == Qt.Key.Key_F1 and not cmd:
            self.toggle_help_overlay()
            return True

        if key == Qt.Key.Key_F11 and not cmd:
            self.toggle_fullscreen()
            return True

        if is_ctrl_cmd_chord(mods) and not shift and key == Qt.Key.Key_F:
            self.toggle_fullscreen()
            return True

        if cmd and shift and key == Qt.Key.Key_F:
            self.toggle_frameless()
            return True

        if cmd and shift and key == Qt.Key.Key_D:
            self.toggle_theme()
            return True

        if cmd and not shift and key == Qt.Key.Key_M:
            self.toggle_font_family()
            return True

        if cmd and key in (Qt.Key.Key_Equal, Qt.Key.Key_Plus):
            self.adjust_font_size(1)
            return True

        if cmd and key == Qt.Key.Key_Minus:
            self.adjust_font_size(-1)
            return True

        if cmd and not shift and key == Qt.Key.Key_0:
            self.reset_font_size()
            return True

        if cmd and not shift and key == Qt.Key.Key_I:
            self.cycle_telemetry_mode()
            return True

        if cmd and not shift and key == Qt.Key.Key_L:
            self.toggle_saved_playlists()
            return True

        if cmd and shift and key == Qt.Key.Key_O:
            self.open_playlist_file_dialog()
            return True

        if cmd and not shift and key == Qt.Key.Key_O:
            self.open_folder_dialog()
            return True

        if cmd and shift and key == Qt.Key.Key_S:
            self.export_current_playlist_dialog()
            return True

        if cmd and not shift and key == Qt.Key.Key_S:
            self.handle_save_playlist()
            return True

        if cmd and not shift and key in (Qt.Key.Key_N, Qt.Key.Key_W):
            self.clear_queue()
            return True

        return False

    def keyPressEvent(self, a0: Any) -> None:
        event = a0
        if event is None:
            return
        key = event.key()
        mods = event.modifiers()
        cmd = has_cmd(mods)
        shift = bool(mods & Qt.KeyboardModifier.ShiftModifier)

        if self._handle_global_key(key, mods):
            event.accept()
            return

        if key == Qt.Key.Key_Escape and not cmd:
            self.handle_escape()
            event.accept()
            return

        view = self.stack.currentIndex()
        if view == self.VIEW_HELP:
            event.accept()
            return

        if view == self.VIEW_SWITCHER:
            if not cmd:
                if key == Qt.Key.Key_Down:
                    self.switcher_overlay.move_selection(1)
                    event.accept()
                    return
                if key == Qt.Key.Key_Up:
                    self.switcher_overlay.move_selection(-1)
                    event.accept()
                    return
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    idx = self.switcher_overlay.selected_track_index()
                    if idx is not None:
                        self._on_switcher_track_activated(idx)
                    event.accept()
                    return
            event.accept()
            return

        if view == self.VIEW_PLAYLISTS:
            event.accept()
            return

        if view == self.VIEW_SLEEP_TIMER:
            if not cmd:
                if key == Qt.Key.Key_Down:
                    self.sleep_timer_overlay.move_selection(1)
                    event.accept()
                    return
                if key == Qt.Key.Key_Up:
                    self.sleep_timer_overlay.move_selection(-1)
                    event.accept()
                    return
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    self.sleep_timer_overlay.activate_selected()
                    event.accept()
                    return
                if key == Qt.Key.Key_T:
                    self._return_to_player()
                    event.accept()
                    return
            event.accept()
            return

        # --- Root Playback Canvas Shortcuts ---
        if cmd and not shift:
            if key == Qt.Key.Key_A:
                self.append_files_dialog()
                event.accept()
                return
            if key == Qt.Key.Key_Down:
                if 0 <= self._current_index < len(self._tracks):
                    self._reorder_track(self._current_index, 1)
                event.accept()
                return
            if key == Qt.Key.Key_Up:
                if 0 <= self._current_index < len(self._tracks):
                    self._reorder_track(self._current_index, -1)
                event.accept()
                return
            if key in (Qt.Key.Key_D, Qt.Key.Key_Backspace):
                if 0 <= self._current_index < len(self._tracks):
                    self._remove_track_at(self._current_index, self._current_index)
                event.accept()
                return
            if key == Qt.Key.Key_Z:
                if not self.undo_remove_track():
                    self.undo_clear_queue()
                event.accept()
                return

        if not cmd:
            if key == Qt.Key.Key_Delete:
                if 0 <= self._current_index < len(self._tracks):
                    self._remove_track_at(self._current_index, self._current_index)
                event.accept()
                return
            if key == Qt.Key.Key_Space:
                self.toggle_play_pause()
                event.accept()
                return
            if key == Qt.Key.Key_Right:
                self.seek_relative(SEEK_LARGE_STEP_MS if shift else SEEK_STEP_MS)
                event.accept()
                return
            if key == Qt.Key.Key_Left:
                self.seek_relative(-(SEEK_LARGE_STEP_MS if shift else SEEK_STEP_MS))
                event.accept()
                return
            if key in (Qt.Key.Key_N, Qt.Key.Key_Down):
                self.next_track()
                event.accept()
                return
            if key in (Qt.Key.Key_P, Qt.Key.Key_Up):
                self.previous_track()
                event.accept()
                return
            if key in (Qt.Key.Key_Equal, Qt.Key.Key_Plus):
                self.adjust_volume(VOLUME_STEP_PCT)
                event.accept()
                return
            if key == Qt.Key.Key_Minus:
                self.adjust_volume(-VOLUME_STEP_PCT)
                event.accept()
                return
            if key == Qt.Key.Key_M:
                self.toggle_mute()
                event.accept()
                return
            if key == Qt.Key.Key_S:
                self.toggle_shuffle()
                event.accept()
                return
            if key == Qt.Key.Key_R:
                self.cycle_repeat()
                event.accept()
                return
            if key == Qt.Key.Key_H:
                self.toggle_playlist_visibility()
                event.accept()
                return
            if key == Qt.Key.Key_T:
                self.toggle_sleep_timer()
                event.accept()
                return
            if key == Qt.Key.Key_O:
                self.open_folder_dialog()
                event.accept()
                return
            if key == Qt.Key.Key_A:
                self.append_files_dialog()
                event.accept()
                return
            if key in (Qt.Key.Key_L, Qt.Key.Key_Slash):
                self.toggle_track_switcher()
                event.accept()
                return

        super().keyPressEvent(event)

    # -----------------------------------------------------------------------
    # Application Event Filter (Save Prompt, Global Keys, Pinch, Drag & Resize)
    # -----------------------------------------------------------------------
    def eventFilter(self, a0: Any, a1: Any) -> bool:
        if a1 is None:
            return False
        etype = a1.type()
        if etype not in _HANDLED_APP_EVENTS:
            return False

        watched, event = a0, a1
        if not isinstance(watched, QWidget):
            return False

        if watched.window() is not self:
            return False

        if etype == QEvent.Type.KeyPress:
            key = event.key()
            mods = event.modifiers()

            # Inline Save Playlist prompt (Scratchpad style)
            if watched is self.player_canvas.save_name_input:
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    self.save_current_playlist(self.player_canvas.save_name_input.text())
                    return True
                if key == Qt.Key.Key_Escape:
                    self._close_save_prompt()
                    return True

            # Ensure global shortcuts work even when a child QLineEdit has focus
            if watched is not self:
                if self._handle_global_key(key, mods):
                    return True

        # Native macOS two-finger trackpad pinch-to-zoom gesture
        if etype == QEvent.Type.NativeGesture:
            gesture_type = getattr(event, "gestureType", lambda: None)()
            if gesture_type == Qt.NativeGestureType.ZoomNativeGesture:
                val = float(getattr(event, "value", lambda: 0.0)())
                self._pinch_zoom_acc += val
                if self._pinch_zoom_acc >= 0.12:
                    self.adjust_font_size(1)
                    self._pinch_zoom_acc = 0.0
                elif self._pinch_zoom_acc <= -0.12:
                    self.adjust_font_size(-1)
                    self._pinch_zoom_acc = 0.0
                return True

        # Cmd/Ctrl + Mouse Wheel / Trackpad scroll dynamic font zoom
        if etype == QEvent.Type.Wheel:
            if has_cmd(event.modifiers()):
                delta = event.angleDelta().y()
                if delta > 0:
                    self.adjust_font_size(1)
                elif delta < 0:
                    self.adjust_font_size(-1)
                return True

        # Hover cursor feedback along 8px outer resize perimeter when frameless
        if etype == QEvent.Type.MouseMove:
            if (
                not self._frameless
                and self._manual_drag_offset is None
                and self._manual_resize_edges == Qt.Edge(0)
            ):
                return False
            global_pos = event.globalPosition().toPoint()
            if self._manual_drag_offset is not None:
                self.move(global_pos - self._manual_drag_offset)
                return True
            if self._manual_resize_edges != Qt.Edge(0):
                self._apply_manual_resize(global_pos)
                return True
            win_pos = self.mapFromGlobal(global_pos)
            self._update_resize_cursor(win_pos)
            return False

        if etype == QEvent.Type.MouseButtonPress:
            if event.button() == Qt.MouseButton.LeftButton:
                global_pos = event.globalPosition().toPoint()
                win_pos = self.mapFromGlobal(global_pos)
                win_handle = self.windowHandle()

                if (
                    event.modifiers() & Qt.KeyboardModifier.AltModifier
                ) and not self.isFullScreen():
                    if win_handle is not None and win_handle.startSystemMove():
                        return True
                    self._manual_drag_offset = global_pos - self.frameGeometry().topLeft()
                    return True

                if self._frameless and not self.isFullScreen():
                    edges = self._detect_resize_edges(win_pos)
                    if edges != Qt.Edge(0):
                        if win_handle is not None and win_handle.startSystemResize(edges):
                            return True
                        self._manual_resize_edges = edges
                        self._manual_resize_origin_pos = global_pos
                        self._manual_resize_origin_geom = QRect(self.geometry())
                        return True

                    if self._is_in_viewport_margin(win_pos):
                        if win_handle is not None and win_handle.startSystemMove():
                            return True
                        self._manual_drag_offset = global_pos - self.frameGeometry().topLeft()
                        return True

        if etype == QEvent.Type.MouseButtonRelease:
            if self._manual_drag_offset is not None or self._manual_resize_edges != Qt.Edge(0):
                self._manual_drag_offset = None
                self._manual_resize_edges = Qt.Edge(0)
                self._manual_resize_origin_pos = None
                self._manual_resize_origin_geom = None
                return True

        return False

    # -----------------------------------------------------------------------
    # Drag & Drop Audio Files, Folders & .m3u/.m3u8 Playlists
    # -----------------------------------------------------------------------
    def dragEnterEvent(self, a0: Any) -> None:
        event = a0
        if event is not None and event.mimeData() is not None and event.mimeData().hasUrls():
            event.acceptProposedAction()
            return
        super().dragEnterEvent(event)

    def dropEvent(self, a0: Any) -> None:
        event = a0
        if event is not None and event.mimeData() is not None and event.mimeData().hasUrls():
            paths: list[Path] = []
            for url in event.mimeData().urls():
                if url.isLocalFile():
                    paths.append(Path(url.toLocalFile()))
            if paths:
                self.load_targets(paths, auto_play=True)
                event.acceptProposedAction()
                return
        super().dropEvent(event)

    # -----------------------------------------------------------------------
    # Window Events & Clean Audio Teardown
    # -----------------------------------------------------------------------
    def resizeEvent(self, a0: Any) -> None:
        super().resizeEvent(a0)
        self._position_telemetry()

    def showEvent(self, a0: Any) -> None:
        super().showEvent(a0)
        self._position_telemetry()
        self.setFocus()

    def _cleanup_audio(self) -> None:
        if self._has_closed:
            return
        self._has_closed = True
        self._status_timer.stop()
        if hasattr(self, "_sleep_timer") and self._sleep_timer.isActive():
            self._sleep_timer.stop()
        if hasattr(self, "_playback_prefs_timer") and self._playback_prefs_timer.isActive():
            self._playback_prefs_timer.stop()
        if hasattr(self, "global_media_keys"):
            self.global_media_keys.stop()
        if hasattr(self, "macos_remote_service"):
            self.macos_remote_service.stop()
        self._save_session_state()
        self._stop_metadata_worker()
        if self._media_player is not None:
            for sig, slot in (
                (self._media_player.positionChanged, self._on_position_changed),
                (self._media_player.durationChanged, self._on_duration_changed),
                (self._media_player.playbackStateChanged, self._on_playback_state_changed),
                (self._media_player.mediaStatusChanged, self._on_media_status_changed),
                (self._media_player.errorOccurred, self._on_media_error),
            ):
                try:
                    sig.disconnect(slot)
                except TypeError:
                    pass
            self._media_player.stop()
            self._media_player.setSource(QUrl())
            self._media_player.setAudioOutput(None)
        if self._audio_output is not None:
            self._audio_output.setMuted(True)
        self.repo.close()

    def instant_quit(self) -> None:
        self._cleanup_audio()
        self.close()
        QApplication.quit()

    def closeEvent(self, a0: Any) -> None:
        self._cleanup_audio()
        if a0 is not None:
            a0.accept()


# ---------------------------------------------------------------------------
# macOS .app Bundle Generator & Application Subclass (QFileOpenEvent)
# ---------------------------------------------------------------------------
def create_macos_app_bundle(dest_dir: Path | None = None) -> Path:
    """
    Creates a native macOS application bundle ('Minimal Music Player.app') that
    launches music_player.py inside the local .venv (or bundled Contents/Resources
    fallback if relocated) and registers supported audio/playlist file associations
    in Info.plist.
    """
    target_parent = dest_dir if dest_dir is not None else (Path.home() / "Applications")
    app_bundle = target_parent / f"{APP_TITLE}.app"
    contents_dir = app_bundle / "Contents"
    macos_dir = contents_dir / "MacOS"
    resources_dir = contents_dir / "Resources"

    macos_dir.mkdir(parents=True, exist_ok=True)
    resources_dir.mkdir(parents=True, exist_ok=True)

    script_path = Path(__file__).resolve()
    (resources_dir / "music_player.py").write_bytes(script_path.read_bytes())
    for icon_name in ("icon.svg", "icon.png", "icon.icns"):
        icon_src = script_path.parent / icon_name
        if icon_src.is_file():
            (resources_dir / icon_name).write_bytes(icon_src.read_bytes())

    launcher_path = macos_dir / "MinimalMusicPlayer"
    launcher_script = f"""#!/usr/bin/env bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
BUNDLE_MACOS_DIR="$(cd "$(dirname "${{BASH_SOURCE[0]}}")" && pwd)"
BUNDLE_RESOURCES_DIR="$(cd "$BUNDLE_MACOS_DIR/../Resources" 2>/dev/null && pwd || echo "$BUNDLE_MACOS_DIR/../Resources")"
SCRIPT_DIR="{script_path.parent}"
if [[ -f "$SCRIPT_DIR/music_player.py" ]]; then
    TARGET_SCRIPT="$SCRIPT_DIR/music_player.py"
elif [[ -f "$BUNDLE_RESOURCES_DIR/music_player.py" ]]; then
    TARGET_SCRIPT="$BUNDLE_RESOURCES_DIR/music_player.py"
else
    TARGET_SCRIPT="{script_path}"
fi
if [[ -x "$SCRIPT_DIR/.venv/bin/python3" ]]; then
    exec "$SCRIPT_DIR/.venv/bin/python3" "$TARGET_SCRIPT" "$@"
elif [[ -x "$SCRIPT_DIR/.venv/bin/python" ]]; then
    exec "$SCRIPT_DIR/.venv/bin/python" "$TARGET_SCRIPT" "$@"
fi
exec /usr/bin/env python3 "$TARGET_SCRIPT" "$@"
"""
    launcher_path.write_text(launcher_script, encoding="utf-8")
    launcher_path.chmod(0o755)

    info_plist = f"""<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>{APP_TITLE}</string>
    <key>CFBundleDisplayName</key>
    <string>{APP_TITLE}</string>
    <key>CFBundleIdentifier</key>
    <string>com.vibecoding.minimalmusicplayer</string>
    <key>CFBundleVersion</key>
    <string>1.0.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleExecutable</key>
    <string>MinimalMusicPlayer</string>
    <key>CFBundleIconFile</key>
    <string>icon.png</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>LSMinimumSystemVersion</key>
    <string>11.0</string>
    <key>CFBundleDocumentTypes</key>
    <array>
        <dict>
            <key>CFBundleTypeName</key>
            <string>Audio and Playlist Files</string>
            <key>CFBundleTypeRole</key>
            <string>Viewer</string>
            <key>CFBundleTypeExtensions</key>
            <array>
                <string>mp3</string>
                <string>flac</string>
                <string>ogg</string>
                <string>opus</string>
                <string>m4a</string>
                <string>wav</string>
                <string>m3u</string>
                <string>m3u8</string>
            </array>
            <key>LSItemContentTypes</key>
            <array>
                <string>public.audio</string>
                <string>public.mp3</string>
                <string>public.mpeg-4-audio</string>
                <string>org.xiph.flac</string>
                <string>public.m3u-playlist</string>
                <string>public.folder</string>
            </array>
        </dict>
    </array>
</dict>
</plist>
"""
    (contents_dir / "Info.plist").write_text(info_plist, encoding="utf-8")
    return app_bundle


class MinimalMusicPlayerApp(QApplication):
    """
    Custom QApplication that suppresses native menu bar chrome and handles
    macOS Finder / Dock QFileOpenEvent notifications.
    """

    def __init__(self, argv: list[str]) -> None:
        super().__init__(argv)
        self.main_window: MinimalMusicPlayerWindow | None = None
        self._pending_open_paths: list[Path] = []
        self._open_coalesce_timer = QTimer(self)
        self._open_coalesce_timer.setSingleShot(True)
        self._open_coalesce_timer.setInterval(75)
        self._open_coalesce_timer.timeout.connect(self._flush_pending_open_paths)
        self.setAttribute(Qt.ApplicationAttribute.AA_DontUseNativeMenuBar, True)

    def bind_window(self, window: MinimalMusicPlayerWindow) -> None:
        self.main_window = window
        if self._pending_open_paths:
            self._open_coalesce_timer.start()

    def _flush_pending_open_paths(self) -> None:
        if self.main_window is None or not self._pending_open_paths:
            return
        paths = list(self._pending_open_paths)
        self._pending_open_paths.clear()
        self.main_window.load_targets(paths, auto_play=True)

    def event(self, a0: Any) -> bool:
        ev = a0
        if ev is not None and ev.type() == QEvent.Type.FileOpen:
            file_str = ""
            if hasattr(ev, "file"):
                file_str = ev.file() or ""
            if not file_str and hasattr(ev, "url"):
                url = ev.url()
                if url is not None and url.isLocalFile():
                    file_str = url.toLocalFile()
            if file_str:
                path = Path(file_str).expanduser()
                if path.exists():
                    self._pending_open_paths.append(path)
                    if self.main_window is not None:
                        self._open_coalesce_timer.start()
                    return True
        return super().event(ev)


# ---------------------------------------------------------------------------
# Entry Point
# ---------------------------------------------------------------------------
def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv

    if "--install-macos-app" in args:
        bundle_path = create_macos_app_bundle()
        print(f"Created macOS application bundle: {bundle_path}")
        return 0

    QApplication.setDesktopSettingsAware(True)
    QApplication.setAttribute(Qt.ApplicationAttribute.AA_DontUseNativeMenuBar, True)
    app = MinimalMusicPlayerApp([sys.argv[0], *args])
    app.setApplicationName(APP_TITLE)
    app.setWindowIcon(load_app_icon())
    app.setCursorFlashTime(1000)

    start_frameless = "--frameless" in args or "-f" in args
    targets = [
        Path(a)
        for a in args
        if not a.startswith("-") and Path(a).expanduser().exists()
    ]

    window = MinimalMusicPlayerWindow(
        initial_targets=targets,
        start_frameless=start_frameless,
    )
    app.commitDataRequest.connect(lambda _manager: window._save_session_state())
    app.saveStateRequest.connect(lambda _manager: None)
    app.bind_window(window)
    window.show()
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
