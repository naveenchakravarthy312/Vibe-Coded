#!/usr/bin/env python3
"""
YT-DLP Desktop Downloader — Zero-chrome, buttonless Linux desktop GUI wrapper for yt-dlp.

Engineered following the Desktop Design System & Style Specification (Linux)
for the Vibe-Coding ecosystem.

Key Principles:
- Pure Flat Charcoal Canvas (#141414) with zero buttons, headers, card boxes, or blue accents
- Uniform Monospace typography across the entire interface
- 100% Keyboard-driven workflow (Enter, Esc, F1, Ctrl+B, Ctrl+O, Ctrl+L, Ctrl+K, Ctrl+P, Ctrl+N, Ctrl+S)
- Native yt-dlp Python engine inside a dedicated QThread (DownloadWorker)
- Smart Playlist Sync with track numbering and two-pass collision-safe renaming
- Media-aware automatic clipboard URL detection
- Persists last output destination, playlist/URL, and format across sessions
- Always embeds author/artist and track metadata into downloaded files
"""

from __future__ import annotations

import os
from pathlib import Path
import sys

# ---------------------------------------------------------------------------
# Fast Early Local Virtualenv Re-execution (before heavy Qt/stdlib imports)
# ---------------------------------------------------------------------------
_local_venv = Path(__file__).resolve().parent / ".venv"
_local_python = _local_venv / "bin" / "python3"
if _local_python.exists() and Path(sys.prefix).resolve() != _local_venv.resolve():
    os.execv(str(_local_python), [str(_local_python), *sys.argv])

import datetime
import importlib.util
import json
import re
import shutil
import threading
import time
from typing import Any
import urllib.parse
import urllib.request
import unicodedata
import uuid
import zipfile

from PyQt6.QtCore import (  # type: ignore[import-not-found,reportMissingImports]
    QEvent,
    QFile,
    Qt,
    QThread,
    QTimer,
    QUrl,
    pyqtSignal,
)
from PyQt6.QtGui import (  # type: ignore[import-not-found,reportMissingImports]
    QCloseEvent,
    QColor,
    QDesktopServices,
    QFont,
    QFontDatabase,
    QIcon,
    QKeyEvent,
    QKeySequence,
    QPainter,
    QPixmap,
    QShortcut,
    QStandardItemModel,
    QTextCursor,
)
from PyQt6.QtWidgets import (  # type: ignore[import-not-found,reportMissingImports]
    QApplication,
    QCheckBox,
    QComboBox,
    QFileDialog,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QMainWindow,
    QPlainTextEdit,
    QProgressBar,
    QVBoxLayout,
    QWidget,
)

_YT_DLP_LOCK = threading.Lock()


def _parse_version_tuple(version_str: str) -> tuple[int, ...]:
    """Parse dotted numeric version strings such as '2026.08.19' into comparable tuples."""
    return tuple(int(p) for p in re.findall(r"\d+", version_str))


def _read_installed_ytdlp_version() -> tuple[int, ...] | None:
    """Read version of already-importable yt_dlp package without importing it."""
    try:
        spec = importlib.util.find_spec("yt_dlp")
        if spec and spec.origin:
            ver_file = Path(spec.origin).parent / "version.py"
            if ver_file.is_file():
                m = re.search(r"__version__\s*=\s*['\"]([^'\"]+)['\"]", ver_file.read_text(encoding="utf-8", errors="ignore"))
                if m:
                    return _parse_version_tuple(m.group(1))
    except Exception:
        pass
    return None


def _read_zipapp_ytdlp_version(candidate: Path) -> tuple[int, ...] | None:
    """Read yt_dlp/__version__ from a standalone yt-dlp zipapp binary if valid."""
    try:
        if not candidate.is_file() or not zipfile.is_zipfile(candidate):
            return None
        with zipfile.ZipFile(candidate, "r") as zf:
            if "yt_dlp/version.py" not in zf.namelist():
                return None
            text = zf.read("yt_dlp/version.py").decode("utf-8", errors="ignore")
        m = re.search(r"__version__\s*=\s*['\"]([^'\"]+)['\"]", text)
        if m:
            return _parse_version_tuple(m.group(1))
    except Exception:
        pass
    return None


def _prefer_newest_yt_dlp_on_sys_path() -> None:
    """
    If the system Python (.deb) ships an outdated yt_dlp (e.g. 2026.03.17) while a newer
    standalone yt-dlp zipapp (e.g. /usr/local/bin/yt-dlp 2026.08.19) is installed,
    prepend that zipapp to sys.path so Python loads the up-to-date module natively.
    """
    pkg_ver = _read_installed_ytdlp_version() or (0,)
    best_ver = pkg_ver
    best_zip: Path | None = None

    candidates: list[Path] = []
    which_bin = shutil.which("yt-dlp")
    if which_bin:
        candidates.append(Path(which_bin))
    candidates.extend([
        Path("/opt/homebrew/bin/yt-dlp"),
        Path("/usr/local/bin/yt-dlp"),
        Path.home() / ".local" / "bin" / "yt-dlp",
        Path("/usr/bin/yt-dlp"),
    ])

    seen: set[Path] = set()
    for cand in candidates:
        try:
            resolved = cand.resolve()
        except Exception:
            resolved = cand
        if resolved in seen:
            continue
        seen.add(resolved)
        zver = _read_zipapp_ytdlp_version(resolved)
        if zver and zver > best_ver:
            best_ver = zver
            best_zip = resolved

    if best_zip is not None:
        zip_str = str(best_zip)
        if zip_str not in sys.path:
            sys.path.insert(0, zip_str)


def _get_yt_dlp() -> tuple[Any, type[BaseException]]:
    """Lazy-import the newest available yt_dlp so GUI startup stays instantaneous."""
    with _YT_DLP_LOCK:
        if "yt_dlp" not in sys.modules:
            _prefer_newest_yt_dlp_on_sys_path()
        import yt_dlp  # type: ignore[import-not-found,reportMissingImports]
        from yt_dlp.utils import DownloadCancelled  # type: ignore[import-not-found,reportMissingImports]
        return yt_dlp, DownloadCancelled


def detect_js_runtimes() -> dict[str, dict[str, str]]:
    """
    Discover installed JavaScript runtimes (deno, node, bun, quickjs) even when launched
    from Finder/Spotlight where PATH omits Homebrew or ~/.deno/bin.
    """
    runtimes: dict[str, dict[str, str]] = {}
    search_table: list[tuple[str, list[Path | None]]] = [
        ("deno", [
            Path(p) if (p := shutil.which("deno")) else None,
            Path("/opt/homebrew/bin/deno"),
            Path("/usr/local/bin/deno"),
            Path.home() / ".deno" / "bin" / "deno",
            Path.home() / ".local" / "bin" / "deno",
        ]),
        ("node", [
            Path(p) if (p := shutil.which("node")) else None,
            Path("/opt/homebrew/bin/node"),
            Path("/usr/local/bin/node"),
            Path("/usr/bin/node"),
        ]),
        ("bun", [
            Path(p) if (p := shutil.which("bun")) else None,
            Path("/opt/homebrew/bin/bun"),
            Path.home() / ".bun" / "bin" / "bun",
            Path.home() / ".local" / "bin" / "bun",
        ]),
        ("quickjs", [
            Path(p) if (p := shutil.which("qjs")) else None,
            Path(p) if (p := shutil.which("quickjs")) else None,
            Path("/opt/homebrew/bin/qjs"),
            Path("/usr/local/bin/qjs"),
        ]),
    ]
    for name, paths in search_table:
        for cand in paths:
            if cand is not None and cand.is_file() and os.access(cand, os.X_OK):
                runtimes[name] = {"path": str(cand)}
                break
    return runtimes


# ---------------------------------------------------------------------------
# Flat Charcoal Palette (Strictly Dark, Zero Blue)
# ---------------------------------------------------------------------------
PALETTE: dict[str, str] = {
    "canvas": "#141414",
    "fg": "#e0e0e0",
    "fg_subtle": "#8a8f9d",
    "sel_bg": "#323842",
    "sel_fg": "#ffffff",
    "meta": "#585858",
    "active": "#e0e0e0",
    "btn_bg": "#21242c",
    "btn_hover": "#2c313d",
    "btn_pressed": "#181a20",
    "btn_border": "#2c313d",
    "input_bg": "#17181c",
    "input_border": "#282b33",
    "input_focus_border": "#4a5568",
    "danger": "#ef4444",
    "console_bg": "#0c0d0f",
    "progress_bg": "#21242b",
    "progress_chunk": "#e0e0e0",
    "checkbox_bg": "#17181c",
    "checkbox_border": "#333742",
}

PREFERRED_MONO_FONTS = [
    "JetBrains Mono",
    "SF Mono",
    "Menlo",
    "Fira Code",
    "Cascadia Code",
    "Iosevka",
    "Source Code Pro",
    "Monaco",
    "monospace",
]

PADDING_PX = 24
UI_FONT_SIZE = 13
DEFAULT_DESTINATION = str(Path.home() / "Music")

SHORTCUTS_HELP_TEXT = (
    "Return      Copy from server / DL   ⌘L   Toggle logs\n"
    "Esc         Cancel / close / quit   ⌘K   Clear logs\n"
    "⌘U          Toggle optional URL     ⌘P   Toggle playlist\n"
    "⌘R          Refresh server list     ⌘N   Toggle track numbers\n"
    "⌘B          Browse destination      ⌘S   Toggle sync (prune)\n"
    "⌘O          Open in Finder          ⌘,   Server & cookies\n"
    "⌘⇧B         Browse cookies.txt      F1   Toggle shortcuts"
)

COOKIE_BROWSER_OPTIONS: list[tuple[str, str]] = [
    ("Cookies: Auto", "auto"),
    ("Cookies: Off", "none"),
    ("Cookies: Safari", "safari"),
    ("Cookies: Firefox", "firefox"),
    ("Cookies: Chrome", "chrome"),
    ("Cookies: Chromium", "chromium"),
    ("Cookies: Brave", "brave"),
    ("Cookies: Edge", "edge"),
    ("Cookies: Vivaldi", "vivaldi"),
    ("Cookies: Opera", "opera"),
]

SUPPORTED_COOKIE_BROWSERS = {
    "firefox",
    "chrome",
    "chromium",
    "brave",
    "edge",
    "vivaldi",
    "opera",
    "safari",
    "whale",
}

FORMAT_OPTIONS = [
    "Best Available (Video + Audio merged)",
    "1080p MP4",
    "720p MP4",
    "Best Audio (Native / No Re-encode)",
    "Audio Only (MP3 320kbps)",
    "Audio Only (FLAC)",
]

FFMPEG_TRANSCODE_FORMATS = {
    "Audio Only (MP3 320kbps)",
    "Audio Only (FLAC)",
}

MEDIA_URL_DOMAINS = (
    "youtube.com",
    "youtu.be",
    "soundcloud.com",
    "bandcamp.com",
    "vimeo.com",
    "twitch.tv",
    "dailymotion.com",
    "tiktok.com",
    "instagram.com",
    "twitter.com",
    "x.com",
    "reddit.com",
    "redd.it",
    "bilibili.com",
    "nicovideo.jp",
    "mixcloud.com",
    "facebook.com",
    "fb.watch",
    "rumble.com",
    "odysee.com",
    "bitchute.com",
    "streamable.com",
)

ANSI_ESCAPE_RE = re.compile(r"\x1B(?:[@-Z\\-_]|\[[0-?]*[ -/]*[@-~])")


def strip_ansi(text: str) -> str:
    """Remove ANSI escape codes from logs and progress metrics."""
    return ANSI_ESCAPE_RE.sub("", text)


SUPPORTED_EXTENSIONS = {".mp3", ".m4a", ".opus", ".flac", ".webm", ".ogg", ".wav", ".mp4", ".mkv"}


def normalize_title(title: str) -> str:
    """
    Normalize title for robust playlist matching across all languages:
    1. Strip leading track numbers and delimiters (e.g. '01 - ', '5. ').
    2. Strip trailing bracketed YouTube video IDs (e.g. ' [wRENuDrnXcs]').
    3. Normalize Unicode via NFKC (decomposes fullwidth punctuation/letters).
    4. Strip noise symbols, punctuation, whitespace, and underscores,
       retaining ALL Unicode letters (\\p{L}) and digits (\\p{N}).
    """
    t = title.replace('ㅣ', ' ')
    t = re.sub(r'^\d+\s*[-._\s]*', '', t)
    t = re.sub(r'\s*\[[a-zA-Z0-9_-]{11}\]\s*$', '', t)
    t = unicodedata.normalize('NFKC', t).lower()
    return re.sub(r'[^\w]|_', '', t)


def get_title_core_tokens(norm_title: str) -> str:
    """
    Remove non-distinguishing connector words from normalized title
    to prevent false-positive matches (such as two different songs colliding on 'feat').
    """
    t = norm_title
    for stop in ("featuring", "feat", "ft", "official", "musicvideo", "video", "lyrics", "cover", "mv", "remix"):
        t = t.replace(stop, "")
    return t


def get_primary_title(title: str) -> str:
    """
    Extract the core song title prior to featured artists, cover tags, or delimiters.
    E.g. 'Melt (メルト)  ㅣ아카네 リゼ 【Cover】' -> 'meltメルト'
    """
    t = re.sub(r'^\d+\s*[-._\s]*', '', title)
    t = re.sub(r'\s*\[[a-zA-Z0-9_-]{11}\]\s*$', '', t)
    # Split by common artist/feature/cover delimiters
    part = re.split(r'[\(\[【\|ㅣ/／⧸]', t)[0].strip()
    return normalize_title(part)


def compress_indices(indices: list[int]) -> str:
    """
    Compress a list of 1-based playlist indices into a range string:
    e.g. [3, 7, 12, 13, 14, 15] -> "3,7,12-15"
    """
    if not indices:
        return ""
    sorted_idx = sorted(set(indices))
    ranges: list[str] = []
    start = sorted_idx[0]
    prev = start
    for x in sorted_idx[1:]:
        if x == prev + 1:
            prev = x
        else:
            if start == prev:
                ranges.append(str(start))
            else:
                ranges.append(f"{start}-{prev}")
            start = x
            prev = x
    if start == prev:
        ranges.append(str(start))
    else:
        ranges.append(f"{start}-{prev}")
    return ",".join(ranges)


def _load_bundled_fonts() -> None:
    """Register any bundled JetBrains Mono TTF/OTF fonts shipped inside Contents/Resources/fonts."""
    fonts_dir = Path(__file__).resolve().parent / "fonts"
    if not fonts_dir.is_dir():
        return
    for font_file in sorted(fonts_dir.iterdir()):
        if font_file.suffix.lower() in {".ttf", ".otf"}:
            try:
                QFontDatabase.addApplicationFont(str(font_file))
            except Exception:
                pass


def resolve_system_font(family_list: list[str]) -> str:
    _load_bundled_fonts()
    available = set(QFontDatabase.families())
    for f in family_list:
        if f in available:
            return f
    return family_list[-1]


def get_default_config_path() -> Path:
    """Return macOS Application Support JSON path for persisted app state."""
    if sys.platform == "darwin":
        return Path.home() / "Library" / "Application Support" / "YT-Downloader" / "state.json"
    config_home = Path(os.environ.get("XDG_CONFIG_HOME") or (Path.home() / ".config"))
    return config_home / "yt-dlp-downloader" / "state.json"


def load_app_state(config_path: Path) -> dict[str, str]:
    """Load persisted last-download state from disk, returning empty dict if absent/invalid."""
    try:
        if not config_path.is_file():
            return {}
        data = json.loads(config_path.read_text(encoding="utf-8"))
        if not isinstance(data, dict):
            return {}
        return {
            k: v
            for k, v in data.items()
            if isinstance(k, str) and isinstance(v, str)
        }
    except Exception:
        return {}


def save_app_state(config_path: Path, state: dict[str, str]) -> None:
    """Atomically persist last-download state to disk."""
    try:
        config_path.parent.mkdir(parents=True, exist_ok=True)
        tmp_path = config_path.with_suffix(".tmp")
        tmp_path.write_text(json.dumps(state, indent=2, ensure_ascii=False), encoding="utf-8")
        tmp_path.replace(config_path)
    except Exception:
        pass


def check_ffmpeg_available() -> tuple[bool, str]:
    """Check if ffmpeg and ffprobe are present on PATH or in Homebrew locations."""
    extra_dirs = ["/opt/homebrew/bin", "/usr/local/bin"]
    cur_path = os.environ.get("PATH", "")
    parts = cur_path.split(os.pathsep) if cur_path else []
    for d in extra_dirs:
        if Path(d).is_dir() and d not in parts:
            parts.insert(0, d)
    if parts:
        os.environ["PATH"] = os.pathsep.join(parts)

    ffmpeg_bin = shutil.which("ffmpeg")
    ffprobe_bin = shutil.which("ffprobe")
    if ffmpeg_bin and ffprobe_bin:
        return True, f"ffmpeg available: {ffmpeg_bin}"
    elif ffmpeg_bin:
        return False, "ffmpeg found, but ffprobe is missing from PATH"
    return False, "ffmpeg not found (install via 'brew install ffmpeg'). Audio conversion (MP3/FLAC) requires ffmpeg."


def clean_url(url: str) -> str:
    """Strip surrounding whitespace and accidental quotes from a URL string."""
    return url.strip().strip('"').strip("'").strip()


def is_valid_url(url: str) -> bool:
    """Validate whether input is a properly formatted HTTP/HTTPS URL."""
    url = clean_url(url)
    if not url:
        return False
    try:
        p = urllib.parse.urlparse(url)
        return (
            p.scheme in ("http", "https")
            and bool(p.netloc)
            and ("." in p.netloc or p.netloc == "localhost")
        )
    except Exception:
        return False


def is_media_url(url: str) -> bool:
    """Check if URL belongs to a recognized media hosting domain for clipboard auto-fill."""
    url = clean_url(url)
    if not is_valid_url(url):
        return False
    try:
        p = urllib.parse.urlparse(url)
        host = (p.hostname or "").lower()
        return any(host == d or host.endswith("." + d) for d in MEDIA_URL_DOMAINS)
    except Exception:
        return False


def normalize_playlist_url(url: str) -> str:
    """
    Convert video-in-playlist URLs (e.g. youtube.com/watch?v=...&list=PL...)
    into canonical playlist URLs (https://www.youtube.com/playlist?list=PL...)
    so flat extraction and playlist downloads target the full playlist rather than a single item.
    """
    url = clean_url(url)
    try:
        p = urllib.parse.urlparse(url)
        host = (p.hostname or "").lower()
        is_yt = host in ("youtube.com", "www.youtube.com", "m.youtube.com", "music.youtube.com", "youtu.be")
        if is_yt and p.path != "/playlist":
            qs = urllib.parse.parse_qs(p.query)
            list_id = (qs.get("list") or [None])[0]
            # Do not rewrite dynamic YouTube Mix/Radio queues (RD...) which require a seed video v=
            if list_id and not list_id.startswith("RD"):
                return f"https://www.youtube.com/playlist?list={list_id}"
    except Exception:
        pass
    return url


def extract_youtube_video_id(url: str) -> str:
    """Extract an 11-character YouTube video ID from watch, shorts, or youtu.be URLs."""
    url = clean_url(url)
    try:
        p = urllib.parse.urlparse(url)
        host = (p.hostname or "").lower()
        if host == "youtu.be":
            seg = p.path.strip("/").split("/")[0]
            if re.fullmatch(r"[a-zA-Z0-9_-]{11}", seg):
                return seg
        if host in ("youtube.com", "www.youtube.com", "m.youtube.com", "music.youtube.com"):
            qs = urllib.parse.parse_qs(p.query)
            vid = (qs.get("v") or [""])[0]
            if re.fullmatch(r"[a-zA-Z0-9_-]{11}", vid):
                return vid
            parts = [seg for seg in p.path.split("/") if seg]
            if len(parts) >= 2 and parts[0] in ("shorts", "embed", "live"):
                if re.fullmatch(r"[a-zA-Z0-9_-]{11}", parts[1]):
                    return parts[1]
    except Exception:
        pass
    return ""


def normalize_server_base_url(server_url: str) -> str:
    s = clean_url(server_url).rstrip("/")
    if not s:
        return ""
    if "://" not in s:
        s = f"http://{s}"
    return s.rstrip("/")


def is_server_file_compatible(ext: str, format_choice: str) -> bool:
    """Check whether a file already stored on the server matches the requested format profile."""
    ext_l = ext.lower()
    if format_choice == "Audio Only (MP3 320kbps)":
        return ext_l == ".mp3"
    if format_choice == "Audio Only (FLAC)":
        return ext_l == ".flac"
    if format_choice == "Best Audio (Native / No Re-encode)":
        return ext_l in {".mp3", ".m4a", ".opus", ".flac", ".webm", ".ogg", ".wav"}
    return ext_l in {".mp4", ".mkv", ".webm"}


def query_server_library(
    server_url: str,
    target_url: str = "",
    token: str = "",
    timeout: float = 3.0,
) -> dict[str, Any] | None:
    """Query the headless LAN server's /api/library index (optionally matching target_url)."""
    base = normalize_server_base_url(server_url)
    if not base:
        return None
    cleaned = clean_url(target_url) if target_url else ""
    url_str = f"{base}/api/library?{urllib.parse.urlencode({'url': cleaned})}" if cleaned else f"{base}/api/library"
    req = urllib.request.Request(url_str, method="GET")
    if token.strip():
        req.add_header("X-Auth-Token", token.strip())
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            if resp.status != 200:
                return None
            data = json.loads(resp.read().decode("utf-8"))
            if isinstance(data, dict) and data.get("ok"):
                return data
    except Exception:
        return None
    return None


def query_server_directory(
    server_url: str,
    dir_path: str = "",
    token: str = "",
    timeout: float = 3.0,
) -> dict[str, Any] | None:
    """List subdirectories and media files in a folder on the headless LAN server via /api/fs."""
    base = normalize_server_base_url(server_url)
    if not base:
        return None
    path_clean = (dir_path or "").strip()
    url_str = f"{base}/api/fs?{urllib.parse.urlencode({'path': path_clean})}" if path_clean else f"{base}/api/fs"
    req = urllib.request.Request(url_str, method="GET")
    if token.strip():
        req.add_header("X-Auth-Token", token.strip())
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            if resp.status != 200:
                return None
            data = json.loads(resp.read().decode("utf-8"))
            if isinstance(data, dict) and data.get("ok"):
                return data
    except Exception:
        return None
    return None


def download_file_from_server(
    server_url: str,
    remote_path: str,
    dest_file: Path,
    token: str = "",
    cancel_check: Any = None,
    progress_cb: Any = None,
    timeout: float = 30.0,
) -> Path:
    """Stream a file from the LAN server to dest_file atomically via a .part temp file."""
    base = normalize_server_base_url(server_url)
    qs = urllib.parse.urlencode({"path": remote_path, "download": "1"})
    req = urllib.request.Request(f"{base}/api/file?{qs}", method="GET")
    if token.strip():
        req.add_header("X-Auth-Token", token.strip())

    dest_file.parent.mkdir(parents=True, exist_ok=True)
    part_path = dest_file.parent / f".{dest_file.name}.{uuid.uuid4().hex[:6]}.part"
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            total = int(resp.headers.get("Content-Length") or "0")
            downloaded = 0
            start_t = time.monotonic()
            last_emit = 0.0
            with part_path.open("wb") as out:
                while True:
                    if cancel_check and cancel_check():
                        raise RuntimeError("CANCELLED")
                    chunk = resp.read(131072)
                    if not chunk:
                        break
                    out.write(chunk)
                    downloaded += len(chunk)
                    now = time.monotonic()
                    if progress_cb and (now - last_emit >= 0.08 or (total > 0 and downloaded >= total)):
                        last_emit = now
                        elapsed = max(now - start_t, 0.001)
                        speed_mb = (downloaded / (1024 * 1024)) / elapsed
                        pct = (downloaded / total) * 100.0 if total > 0 else 0.0
                        eta_s = int((total - downloaded) / (downloaded / elapsed)) if total > 0 and downloaded > 0 else 0
                        mins, secs = divmod(max(0, eta_s), 60)
                        progress_cb(pct, f"{speed_mb:.2f} MB/s", f"{mins:02d}:{secs:02d}")
        os.replace(part_path, dest_file)
        return dest_file
    except Exception:
        try:
            if part_path.exists():
                part_path.unlink()
        except OSError:
            pass
        raise


class _SilentCookieLogger:
    def debug(self, msg: str) -> None:
        pass

    def info(self, msg: str) -> None:
        pass

    def warning(self, msg: str) -> None:
        pass

    def error(self, msg: str) -> None:
        pass


def parse_cookies_browser_spec(spec: str) -> tuple[str, str | None, str | None, str | None] | None:
    """Parse browser spec (e.g. 'firefox', 'chrome:Profile 1', 'firefox+gnomekeyring::Work') for yt-dlp."""
    raw = (spec or "").strip()
    if not raw or raw.lower() in ("none", "off", "auto"):
        return None
    parts = raw.split(":", 2)
    browser_part = parts[0].strip()
    profile = parts[1].strip() if len(parts) > 1 and parts[1].strip() else None
    container = parts[2].strip() if len(parts) > 2 and parts[2].strip() else None
    keyring: str | None = None
    if "+" in browser_part:
        b_name, k_name = browser_part.split("+", 1)
        browser = b_name.strip().lower()
        keyring = k_name.strip().upper() or None
    else:
        browser = browser_part.lower()
    if browser not in SUPPORTED_COOKIE_BROWSERS:
        return None
    return (browser, profile, keyring, container)


def detect_cookie_browser_candidates() -> list[tuple[str, str, str]]:
    """
    Find installed macOS (and fallback Linux) browser profiles that have a cookies database on disk.
    Returns list of (display_label, ytdlp_browser_type, profile_dir_path).
    """
    home = Path.home()
    app_sup = home / "Library" / "Application Support"
    browser_roots: list[tuple[str, str, list[Path], str]] = [
        (
            "firefox",
            "firefox",
            [
                app_sup / "Firefox" / "Profiles",
                home / ".mozilla" / "firefox",
            ],
            "cookies.sqlite",
        ),
        (
            "zen",
            "firefox",
            [
                app_sup / "zen" / "Profiles",
                home / ".zen",
            ],
            "cookies.sqlite",
        ),
        (
            "librewolf",
            "firefox",
            [
                app_sup / "LibreWolf" / "Profiles",
                home / ".librewolf",
            ],
            "cookies.sqlite",
        ),
        (
            "waterfox",
            "firefox",
            [
                app_sup / "Waterfox" / "Profiles",
                home / ".waterfox",
            ],
            "cookies.sqlite",
        ),
        (
            "floorp",
            "firefox",
            [
                app_sup / "Floorp" / "Profiles",
                home / ".floorp",
            ],
            "cookies.sqlite",
        ),
        (
            "brave",
            "brave",
            [
                app_sup / "BraveSoftware" / "Brave-Browser",
                home / ".config" / "BraveSoftware" / "Brave-Browser",
            ],
            "Cookies",
        ),
        (
            "chrome",
            "chrome",
            [
                app_sup / "Google" / "Chrome",
                app_sup / "Google" / "Chrome Beta",
                app_sup / "Arc" / "User Data",
                home / ".config" / "google-chrome",
            ],
            "Cookies",
        ),
        (
            "chromium",
            "chromium",
            [
                app_sup / "Chromium",
                home / ".config" / "chromium",
            ],
            "Cookies",
        ),
        ("vivaldi", "vivaldi", [app_sup / "Vivaldi", home / ".config" / "vivaldi"], "Cookies"),
        ("edge", "edge", [app_sup / "Microsoft Edge", home / ".config" / "microsoft-edge"], "Cookies"),
        ("opera", "opera", [app_sup / "com.operasoftware.Opera", home / ".config" / "opera"], "Cookies"),
    ]

    found: list[tuple[str, str, str]] = []
    seen_profiles: set[str] = set()
    for label, btype, roots, db_name in browser_roots:
        for root in roots:
            if not root.is_dir():
                continue
            try:
                children = sorted(root.iterdir())
            except OSError:
                continue
            for child in children:
                if not child.is_dir():
                    continue
                if (child / db_name).is_file() or (child / "Network" / db_name).is_file():
                    key = str(child)
                    if key not in seen_profiles:
                        seen_profiles.add(key)
                        found.append((f"{label}:{child.name}", btype, key))
    return found


def resolve_ytdlp_cookie_options(
    yt_dlp: Any,
    cookies_browser: str,
    cookies_file: str,
    log_cb: Any = None,
) -> dict[str, Any]:
    """
    Resolve cookiefile / cookiesfrombrowser options for yt-dlp.
    Precedence: explicit cookies_file -> explicit cookies_browser -> auto-detected signed-in browser profile.
    """
    def _log(level: str, msg: str) -> None:
        if log_cb is not None:
            log_cb(level, msg)

    raw_file = (cookies_file or "").strip()
    if raw_file:
        p = Path(raw_file).expanduser()
        if p.is_file():
            _log("info", f"[auth] Using cookies file: {p}")
            return {"cookiefile": str(p)}
        _log("warning", f"[auth] Configured cookies file not found: {p}")

    raw_browser = (cookies_browser or "").strip()
    lower = raw_browser.lower()
    if not lower or lower in ("none", "off"):
        return {}

    if lower == "auto":
        candidates = detect_cookie_browser_candidates()
        if not candidates:
            _log("info", "[auth] No local browser cookie database detected; continuing without cookies.")
            return {}
        try:
            import yt_dlp.cookies as ytdlp_cookies  # type: ignore[import-not-found,reportMissingImports]
        except Exception:
            return {}

        auth_names = {"LOGIN_INFO", "SAPISID", "SID", "__Secure-3PSID", "__Secure-1PSID", "HSID", "SSID"}
        silent = _SilentCookieLogger()
        for label, btype, profile_path in candidates:
            try:
                jar = ytdlp_cookies.extract_cookies_from_browser(btype, profile=profile_path, logger=silent)
                yt_cookies = [c for c in jar if "youtube.com" in (getattr(c, "domain", "") or "").lower()]
                if any(getattr(c, "name", "") in auth_names for c in yt_cookies):
                    _log("info", f"[auth] Auto-selected signed-in YouTube cookies from {label} ({len(yt_cookies)} cookie(s))")
                    return {"cookiesfrombrowser": (btype, profile_path, None, None)}
            except Exception as e:
                _log("debug", f"[auth] Skipping {label} cookies: {e}")

        _log("info", "[auth] No signed-in YouTube browser session detected; continuing without cookies.")
        return {}

    spec = parse_cookies_browser_spec(raw_browser)
    if spec is None:
        _log("warning", f"[auth] Unsupported cookies browser '{raw_browser}'; ignoring.")
        return {}

    _log("info", f"[auth] Using cookies from browser: {raw_browser}")
    return {"cookiesfrombrowser": spec}


def load_app_icon() -> QIcon:
    """Load desktop application icon."""
    for candidate in [
        Path(__file__).resolve().parent / "icon.png",
        Path(__file__).resolve().parent / "icon.svg",
    ]:
        if candidate.is_file() and candidate.stat().st_size > 0:
            return QIcon(str(candidate))

    # Monochrome zero-chrome fallback icon
    pix = QPixmap(64, 64)
    pix.fill(QColor(0, 0, 0, 0))
    p = QPainter(pix)
    p.setRenderHint(QPainter.RenderHint.Antialiasing)
    p.setBrush(QColor("#141414"))
    p.setPen(Qt.PenStyle.NoPen)
    p.drawRoundedRect(4, 4, 56, 56, 12, 12)
    p.setPen(QColor("#e0e0e0"))
    p.drawText(pix.rect(), int(Qt.AlignmentFlag.AlignCenter), "YT")
    p.end()
    return QIcon(pix)


# ---------------------------------------------------------------------------
# Custom Logger for yt-dlp to Pipe into Qt Console
# ---------------------------------------------------------------------------
class YtDlpQtLogger:
    """Redirects yt-dlp internal logging directly to PyQt signals."""

    def __init__(self, log_signal: Any) -> None:
        self.log_signal = log_signal
        self.errors: list[str] = []

    def debug(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self.log_signal.emit("debug", clean)

    def info(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self.log_signal.emit("info", clean)

    def warning(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self.log_signal.emit("warning", clean)

    def error(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self.errors.append(clean)
            self.log_signal.emit("error", clean)


# ---------------------------------------------------------------------------
# Background Server Library Loader (QThread)
# ---------------------------------------------------------------------------
class ServerLibraryLoader(QThread):
    """Asynchronously fetches playlists (/api/library) and folders (/api/fs) from the LAN server."""

    libraryLoaded = pyqtSignal(dict)

    def __init__(self, server_url: str, server_token: str = "", parent: Any = None) -> None:
        super().__init__(parent)
        self.server_url = normalize_server_base_url(server_url)
        self.server_token = (server_token or "").strip()

    def run(self) -> None:
        if not self.server_url:
            self.libraryLoaded.emit({"ok": False, "playlists": [], "root_dir": None, "server_url": ""})
            return
        lib = query_server_library(self.server_url, "", token=self.server_token, timeout=4.0)
        root_dir = query_server_directory(self.server_url, "", token=self.server_token, timeout=4.0)
        ok = lib is not None or root_dir is not None
        playlists = list((lib or {}).get("playlists") or [])
        self.libraryLoaded.emit({
            "ok": ok,
            "playlists": playlists,
            "root_dir": root_dir,
            "server_url": self.server_url,
        })


# ---------------------------------------------------------------------------
# Dedicated Background Download Worker (QThread)
# ---------------------------------------------------------------------------
class DownloadWorker(QThread):
    """
    Dedicated QThread worker executing server-first LAN copy/sync and yt_dlp
    extraction, download, and post-processing pipelines asynchronously without
    blocking the Qt UI.
    """

    progressUpdated = pyqtSignal(float, str, str, str)  # percent, speed, eta, status_message
    logEmitted = pyqtSignal(str, str)                    # level (info/warn/err/debug), text
    metadataLoaded = pyqtSignal(dict)                   # media info dictionary
    downloadFinished = pyqtSignal(bool, str, str)        # success, message, target_filepath

    def __init__(
        self,
        url: str = "",
        output_dir: str = "",
        format_choice: str = FORMAT_OPTIONS[0],
        download_playlist: bool = True,
        number_playlist: bool = True,
        sync_mode: bool = False,
        server_url: str = "",
        server_token: str = "",
        cookies_browser: str = "auto",
        cookies_file: str = "",
        server_playlist: dict[str, Any] | None = None,
        server_folder: str = "",
        parent: Any = None,
    ) -> None:
        super().__init__(parent)
        self.url = clean_url(url) if url else ""
        self.output_dir = output_dir
        self.format_choice = format_choice
        self.download_playlist = download_playlist
        self.number_playlist = number_playlist
        self.sync_mode = sync_mode
        self.server_url = normalize_server_base_url(server_url)
        self.server_token = (server_token or "").strip()
        self.cookies_browser = (cookies_browser or "").strip()
        self.cookies_file = (cookies_file or "").strip()
        self.server_playlist = server_playlist
        self.server_folder = (server_folder or "").strip()
        self._cookie_opts_resolved = False
        self._cookie_opts: dict[str, Any] = {}
        self._is_cancelled = False
        self._last_filename: str | None = None
        self._last_progress_emit: float = 0.0
        self._title: str = ""
        self._rename_lock = threading.Lock()

    def _get_cookie_opts(self, yt_dlp: Any) -> dict[str, Any]:
        if not self._cookie_opts_resolved:
            self._cookie_opts = resolve_ytdlp_cookie_options(
                yt_dlp,
                self.cookies_browser,
                self.cookies_file,
                log_cb=self.logEmitted.emit,
            )
            self._cookie_opts_resolved = True
        return dict(self._cookie_opts)

    def _emit_cookie_hint_if_needed(self, errors: list[str]) -> None:
        if any("sign in to confirm" in e.lower() for e in errors):
            self.logEmitted.emit(
                "warning",
                "[hint] YouTube requested sign-in. Press ⌘, to select your logged-in browser (Cookies) or set a cookies.txt file.",
            )

    def cancel(self) -> None:
        """Mark cancellation flag so hooks immediately raise DownloadCancelled."""
        self._is_cancelled = True

    def _progress_hook(self, d: dict) -> None:
        if self._is_cancelled:
            _, DownloadCancelled = _get_yt_dlp()
            raise DownloadCancelled("Download cancelled by user.")

        status = d.get("status")
        if status == "downloading":
            # Target filename tracking (always capture immediately even when UI emit is throttled)
            filename = d.get("filename")
            if filename:
                self._last_filename = filename

            now = time.monotonic()
            if now - self._last_progress_emit < 0.08:
                return
            self._last_progress_emit = now

            downloaded = d.get("downloaded_bytes", 0)
            total = d.get("total_bytes") or d.get("total_bytes_estimate") or 0

            # Percentage calculation (strip ANSI sequences from fallback string)
            if total > 0:
                percent = (downloaded / total) * 100.0
            else:
                percent_str = strip_ansi(d.get("_percent_str", "")).strip().rstrip("%")
                try:
                    percent = float(percent_str)
                except ValueError:
                    percent = 0.0

            # Transfer speed (in MB/s)
            speed_val = d.get("speed")
            if speed_val is not None:
                speed_str = f"{speed_val / (1024 * 1024):.2f} MB/s"
            else:
                speed_str = strip_ansi(d.get("_speed_str", "")).strip() or "-- MB/s"

            # Estimated Time Remaining (ETA)
            eta_val = d.get("eta")
            if eta_val is not None:
                mins, secs = divmod(int(eta_val), 60)
                hours, mins = divmod(mins, 60)
                if hours > 0:
                    eta_str = f"{hours:02d}:{mins:02d}:{secs:02d}"
                else:
                    eta_str = f"{mins:02d}:{secs:02d}"
            else:
                eta_str = strip_ansi(d.get("_eta_str", "")).strip() or "--:--"

            # Playlist progress indicator if available
            info_dict = d.get("info_dict") or {}
            pl_idx = info_dict.get("playlist_index") or d.get("playlist_index")
            pl_count = info_dict.get("n_entries") or d.get("playlist_count")

            if pl_idx and pl_count:
                status_msg = f"Downloading item {pl_idx} of {pl_count}…"
            elif pl_idx:
                status_msg = f"Downloading playlist item {pl_idx}…"
            else:
                status_msg = "Downloading media…"

            self.progressUpdated.emit(percent, speed_str, eta_str, status_msg)

        elif status == "finished":
            filename = d.get("filename")
            if filename:
                self._last_filename = filename
            self._last_progress_emit = time.monotonic()
            self.progressUpdated.emit(100.0, "", "00:00", "Download complete. Merging / Post-processing…")

    def _postprocessor_hook(self, d: dict) -> None:
        if self._is_cancelled:
            _, DownloadCancelled = _get_yt_dlp()
            raise DownloadCancelled("Download cancelled by user.")

        status = d.get("status")
        pp_name = d.get("postprocessor", "Post-processor")
        if status == "started":
            self.progressUpdated.emit(100.0, "", "", f"Processing ({pp_name})…")
            self.logEmitted.emit("info", f"[postprocess] Started {pp_name}")
        elif status == "finished":
            info_dict = d.get("info_dict") or {}
            final_filepath = info_dict.get("filepath") or d.get("filepath")
            if final_filepath:
                self._last_filename = str(final_filepath)
            self.progressUpdated.emit(100.0, "", "", f"Finished {pp_name}")
            self.logEmitted.emit("info", f"[postprocess] Finished {pp_name}")

    def _build_ydl_opts(self, dest_path: Path, logger: YtDlpQtLogger, yt_dlp: Any = None) -> dict[str, Any]:
        has_ffmpeg, _ = check_ffmpeg_available()

        ydl_opts: dict[str, Any] = {
            "paths": {"home": str(dest_path)},
            "progress_hooks": [self._progress_hook],
            "postprocessor_hooks": [self._postprocessor_hook],
            "logger": logger,
            "no_color": True,
            "continuedl": True,
            "windowsfilenames": False,
            "restrictfilenames": False,
            "overwrites": False,
            "remote_components": ["ejs:github"],
        }

        if self.download_playlist or self.sync_mode:
            ydl_opts["ignoreerrors"] = True

        js_runtimes = detect_js_runtimes()
        if js_runtimes:
            ydl_opts["js_runtimes"] = js_runtimes

        cookie_opts = self._get_cookie_opts(yt_dlp)
        if cookie_opts:
            ydl_opts.update(cookie_opts)

        if self.format_choice in FFMPEG_TRANSCODE_FORMATS and not has_ffmpeg:
            raise RuntimeError(
                f"FFmpeg is required for '{self.format_choice}'. "
                "Install ffmpeg or select 'Best Audio (Native / No Re-encode)'."
            )

        if self.format_choice == "Best Available (Video + Audio merged)":
            if has_ffmpeg:
                ydl_opts["format"] = "bestvideo*+bestaudio/best"
                ydl_opts["merge_output_format"] = "mp4"
            else:
                ydl_opts["format"] = "best[ext=mp4]/best"
        elif self.format_choice == "1080p MP4":
            if has_ffmpeg:
                ydl_opts["format"] = (
                    "bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/"
                    "bestvideo[height<=1080]+bestaudio/best[height<=1080]/best"
                )
                ydl_opts["merge_output_format"] = "mp4"
            else:
                ydl_opts["format"] = "best[height<=1080][ext=mp4]/best[height<=1080]/best"
        elif self.format_choice == "720p MP4":
            if has_ffmpeg:
                ydl_opts["format"] = (
                    "bestvideo[height<=720][ext=mp4]+bestaudio[ext=m4a]/"
                    "bestvideo[height<=720]+bestaudio/best[height<=720]/best"
                )
                ydl_opts["merge_output_format"] = "mp4"
            else:
                ydl_opts["format"] = "best[height<=720][ext=mp4]/best[height<=720]/best"
        elif self.format_choice == "Best Audio (Native / No Re-encode)":
            ydl_opts["format"] = "bestaudio/best"
        elif self.format_choice == "Audio Only (MP3 320kbps)":
            ydl_opts["format"] = "bestaudio/best"
            ydl_opts["postprocessors"] = [
                {
                    "key": "FFmpegExtractAudio",
                    "preferredcodec": "mp3",
                    "preferredquality": "320",
                }
            ]
        elif self.format_choice == "Audio Only (FLAC)":
            ydl_opts["format"] = "bestaudio/best"
            ydl_opts["postprocessors"] = [
                {
                    "key": "FFmpegExtractAudio",
                    "preferredcodec": "flac",
                }
            ]

        # Always embed author/artist and track metadata into the downloaded media file
        if has_ffmpeg:
            ydl_opts.setdefault("postprocessors", []).append(
                {
                    "key": "FFmpegMetadata",
                    "add_metadata": True,
                }
            )

        return ydl_opts

    @staticmethod
    def _match_files_by_title(
        files: list[Path],
        playlist_items: list[dict[str, Any]],
        matched_file_to_item: dict[Path, dict[str, Any]],
        matched_item_indices: set[int],
    ) -> None:
        """Run Pass B (full normalized title) and Pass C (primary title) against unmatched files."""
        # Pass B: Match by Full Normalized Title (all languages)
        for f in files:
            if f in matched_file_to_item:
                continue
            clean_name = re.sub(r'^\d+\s*[-._\s]*', '', f.stem)
            clean_name_no_id = re.sub(r'\s*\[[a-zA-Z0-9_-]{11}\]$', '', clean_name)
            clean_norm = normalize_title(clean_name_no_id)
            clean_core = get_title_core_tokens(clean_norm)

            if not clean_norm:
                continue

            for item in playlist_items:
                if item["index"] in matched_item_indices:
                    continue
                # Ensure match is on distinctive content, not solely a stop word like 'feat'
                if clean_norm in item["norm_titles"]:
                    if len(clean_core) >= 2 or any(ord(c) > 127 for c in clean_norm):
                        matched_file_to_item[f] = item
                        matched_item_indices.add(item["index"])
                        break

        # Pass C: Match by Primary Title (before feature/cover/artist delimiters)
        for f in files:
            if f in matched_file_to_item:
                continue
            clean_name = re.sub(r'^\d+\s*[-._\s]*', '', f.stem)
            clean_name_no_id = re.sub(r'\s*\[[a-zA-Z0-9_-]{11}\]$', '', clean_name)
            clean_primary = get_primary_title(clean_name_no_id)

            if not clean_primary or (len(clean_primary) < 2 and not any(ord(c) > 127 for c in clean_primary)):
                continue

            for item in playlist_items:
                if item["index"] in matched_item_indices:
                    continue
                if clean_primary in item["primary_titles"]:
                    matched_file_to_item[f] = item
                    matched_item_indices.add(item["index"])
                    break

    def _pick_compatible_server_file(self, candidates: list[dict[str, Any]]) -> dict[str, Any] | None:
        for cand in candidates:
            ext = str(cand.get("ext") or Path(str(cand.get("name") or "")).suffix)
            if is_server_file_compatible(ext, self.format_choice):
                return cand
        return None

    def _sync_files_from_server(
        self,
        dest_path: Path,
        source_name: str,
        raw_files: list[dict[str, Any]],
        DownloadCancelled: type[BaseException],
        prune_unlisted: bool,
        rename_matched: bool,
    ) -> bool:
        """
        Copy missing files from a list of server media entries, match existing local
        files by YouTube ID and normalized title, optionally prune unlisted files,
        and apply collision-safe two-pass renaming/re-indexing.
        """
        if not raw_files:
            return False

        self._title = source_name
        self.metadataLoaded.emit({"_type": "playlist", "title": source_name, "entries": raw_files})
        self.logEmitted.emit(
            "info",
            f"[server] Syncing '{source_name}' from server ({len(raw_files)} track(s))…",
        )

        playlist_items: list[dict[str, Any]] = []
        used_indices: set[int] = set()
        next_fallback = 1
        for sf in raw_files:
            raw_idx = sf.get("index")
            if isinstance(raw_idx, int) and raw_idx > 0 and raw_idx not in used_indices:
                idx = raw_idx
            else:
                while next_fallback in used_indices:
                    next_fallback += 1
                idx = next_fallback
                next_fallback += 1
            used_indices.add(idx)

            vid = str(sf.get("video_id") or sf.get("track_id") or "")
            sf_name = str(sf.get("name") or "")
            if not vid and sf_name:
                id_matches = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", Path(sf_name).stem)
                if id_matches:
                    vid = id_matches[-1]
            title = str(sf.get("title") or Path(sf_name or f"Track {idx}").stem)
            nt = normalize_title(title)
            pt = get_primary_title(title)
            playlist_items.append({
                "index": idx,
                "id": vid,
                "title": title,
                "norm_titles": {nt} if nt else set(),
                "core_tokens": {get_title_core_tokens(nt)} if nt and get_title_core_tokens(nt) else set(),
                "primary_titles": {pt} if pt else set(),
                "server_file": sf,
            })

        # Match existing local files
        self.progressUpdated.emit(10.0, "-- MB/s", "--:--", "Server: Scanning local files…")
        local_files = [
            p for p in dest_path.iterdir()
            if p.is_file() and p.suffix.lower() in SUPPORTED_EXTENSIONS and not p.name.startswith("__tmp_sync_")
        ]
        matched_file_to_item: dict[Path, dict[str, Any]] = {}
        matched_item_indices: set[int] = set()
        id_to_item = {item["id"]: item for item in playlist_items if item["id"]}
        name_to_item = {
            str(item["server_file"].get("name") or "").lower(): item
            for item in playlist_items
            if item["server_file"].get("name")
        }

        # Pass A0: Exact filename match (case-insensitive)
        for f in local_files:
            exact = name_to_item.get(f.name.lower())
            if exact is not None and exact["index"] not in matched_item_indices:
                matched_file_to_item[f] = exact
                matched_item_indices.add(exact["index"])

        # Pass A1: YouTube ID match
        for f in local_files:
            if f in matched_file_to_item:
                continue
            id_matches = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", f.stem)
            matched = None
            for vid in id_matches:
                if vid in id_to_item and id_to_item[vid]["index"] not in matched_item_indices:
                    matched = id_to_item[vid]
                    break
            if matched:
                matched_file_to_item[f] = matched
                matched_item_indices.add(matched["index"])

        # Pass B & C: Normalized title / primary title match
        self._match_files_by_title(local_files, playlist_items, matched_file_to_item, matched_item_indices)

        orphans = [f for f in local_files if f not in matched_file_to_item]
        missing_items = [item for item in playlist_items if item["index"] not in matched_item_indices]
        self.logEmitted.emit(
            "info",
            f"[server] Match summary: {len(matched_file_to_item)} matched, {len(orphans)} unlisted, {len(missing_items)} to copy from server.",
        )

        # Prune unlisted local files only when Sync mode is enabled (Trash first)
        pruned_count = 0
        if prune_unlisted:
            for orphan in orphans:
                if self._is_cancelled:
                    raise DownloadCancelled("Server sync cancelled during pruning.")
                try:
                    if QFile.moveToTrash(str(orphan)):
                        self.logEmitted.emit("warning", f"[server:prune] Moved unlisted file to Trash: {orphan.name}")
                    else:
                        orphan.unlink()
                        self.logEmitted.emit("warning", f"[server:prune] Deleted unlisted local file: {orphan.name}")
                    pruned_count += 1
                except Exception as e:
                    self.logEmitted.emit("error", f"[server:prune] Could not remove {orphan.name}: {e}")

        # Two-pass collision-safe renaming / re-indexing
        renamed_count = 0
        if rename_matched:
            rename_plan: list[tuple[Path, Path, str]] = []
            planned_targets: set[str] = set()
            for f, item in matched_file_to_item.items():
                sf_name = str(item["server_file"].get("name") or "")
                if sf_name and Path(sf_name).suffix.lower() == f.suffix.lower():
                    target_filename = sf_name
                else:
                    clean_name = re.sub(r"^\d+\s*[-._\s]*", "", f.stem)
                    clean_name_no_id = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", clean_name)
                    title_part = f"{clean_name_no_id} [{item['id']}]" if item["id"] else clean_name_no_id
                    target_filename = f"{item['index']:02d} - {title_part}{f.suffix}"
                if f.name != target_filename and target_filename.lower() not in planned_targets:
                    planned_targets.add(target_filename.lower())
                    rename_plan.append((f, f.parent / target_filename, f.name))

            if rename_plan:
                with self._rename_lock:
                    temp_renames: list[tuple[Path, Path, Path]] = []
                    completed_pass2: list[tuple[Path, Path]] = []
                    try:
                        for current_file, final_target, _ in rename_plan:
                            if self._is_cancelled:
                                raise DownloadCancelled("Server sync cancelled during re-indexing.")
                            tmp_path = current_file.parent / f"__tmp_sync_{uuid.uuid4().hex[:8]}_{current_file.name}"
                            current_file.rename(tmp_path)
                            temp_renames.append((tmp_path, final_target, current_file))
                        for tmp_path, final_target, orig_file in temp_renames:
                            if self._is_cancelled:
                                raise DownloadCancelled("Server sync cancelled during re-indexing.")
                            tmp_path.rename(final_target)
                            completed_pass2.append((final_target, tmp_path))
                            renamed_count += 1
                            self.logEmitted.emit("info", f"[server:rename] {orig_file.name} -> {final_target.name}")
                    except Exception:
                        for final_target, tmp_path in reversed(completed_pass2):
                            if final_target.exists() and not tmp_path.exists():
                                try:
                                    final_target.rename(tmp_path)
                                except Exception:
                                    pass
                        for tmp_path, _, orig_file in reversed(temp_renames):
                            if tmp_path.exists() and not orig_file.exists():
                                try:
                                    tmp_path.rename(orig_file)
                                except Exception:
                                    pass
                        raise

        if not missing_items:
            extras = []
            if renamed_count:
                extras.append(f"renamed {renamed_count}")
            if pruned_count:
                extras.append(f"pruned {pruned_count}")
            suffix = f" ({', '.join(extras)})" if extras else ""
            msg = f"Up to date with server{suffix}."
            self.logEmitted.emit("info", f"[server] {msg}")
            self.progressUpdated.emit(100.0, "", "00:00", msg)
            self.downloadFinished.emit(True, msg, str(dest_path))
            return True

        # Fetch missing tracks directly from server over LAN
        copied = 0
        total_missing = len(missing_items)
        for pos, item in enumerate(missing_items, 1):
            if self._is_cancelled:
                raise DownloadCancelled("Server sync cancelled.")
            sf = item["server_file"]
            remote_path = str(sf.get("path") or "")
            target_name = str(sf.get("name") or f"{item['index']:02d} - {item['title']}{sf.get('ext', '.mp3')}")
            dest_file = dest_path / target_name
            self.logEmitted.emit("info", f"[server] Copying ({pos}/{total_missing}): {target_name}")

            def _prog(pct: float, spd: str, eta: str, _pos: int = pos) -> None:
                overall = ((_pos - 1) + (pct / 100.0)) / total_missing * 100.0
                self.progressUpdated.emit(overall, spd, eta, f"Server: Copying item {_pos} of {total_missing}…")

            try:
                download_file_from_server(
                    self.server_url,
                    remote_path,
                    dest_file,
                    token=self.server_token,
                    cancel_check=lambda: self._is_cancelled,
                    progress_cb=_prog,
                )
                self._last_filename = str(dest_file)
                copied += 1
            except RuntimeError as e:
                if str(e) == "CANCELLED":
                    raise DownloadCancelled("Server sync cancelled.")
                raise

        extras = []
        if renamed_count:
            extras.append(f"renamed {renamed_count}")
        if pruned_count:
            extras.append(f"pruned {pruned_count}")
        suffix = f" ({', '.join(extras)})" if extras else ""
        msg = f"Copied {copied} track(s) from server{suffix}."
        self.logEmitted.emit("info", f"[server] {msg}")
        self.progressUpdated.emit(100.0, "", "00:00", msg)
        self.downloadFinished.emit(True, msg, str(dest_path))
        return True

    def _try_sync_from_server_playlist(
        self,
        dest_path: Path,
        matched_pl: dict[str, Any],
        DownloadCancelled: type[BaseException],
    ) -> bool:
        """
        Sync local folder directly from a matched server playlist over LAN without
        querying YouTube at all. Returns True if handled completely by the server.
        """
        raw_files = [
            f for f in (matched_pl.get("files") or [])
            if is_server_file_compatible(str(f.get("ext") or Path(str(f.get("name") or "")).suffix), self.format_choice)
        ]
        if not raw_files:
            return False
        pl_name = str(matched_pl.get("name") or "Playlist")
        return self._sync_files_from_server(
            dest_path=dest_path,
            source_name=pl_name,
            raw_files=raw_files,
            DownloadCancelled=DownloadCancelled,
            prune_unlisted=self.sync_mode,
            rename_matched=(self.sync_mode or self.number_playlist),
        )

    def _run_direct_server_copy(
        self,
        dest_path: Path,
        DownloadCancelled: type[BaseException],
    ) -> None:
        """
        Copy/sync directly from a selected LAN server playlist or folder without
        requiring a URL or invoking yt-dlp.
        """
        if not self.server_url:
            raise RuntimeError("No LAN server URL configured. Press ⌘, to set your server.")

        self.progressUpdated.emit(2.0, "-- MB/s", "--:--", "Fetching file list from server…")
        source_name = "Server"
        raw_files: list[dict[str, Any]] = []

        if self.server_playlist is not None:
            source_name = str(self.server_playlist.get("name") or "Server Playlist")
            pl_id = str(self.server_playlist.get("id") or "")
            pl_dir = str(self.server_playlist.get("output_dir") or "")
            # Refresh playlist files from server so newly synced tracks are included
            fresh_lib = query_server_library(self.server_url, "", token=self.server_token, timeout=4.0)
            if fresh_lib and isinstance(fresh_lib.get("playlists"), list):
                for cand in fresh_lib["playlists"]:
                    if (pl_id and cand.get("id") == pl_id) or (pl_dir and cand.get("output_dir") == pl_dir):
                        raw_files = list(cand.get("files") or [])
                        source_name = str(cand.get("name") or source_name)
                        break
            if not raw_files:
                raw_files = list(self.server_playlist.get("files") or [])
            if not raw_files and pl_dir:
                listing = query_server_directory(self.server_url, pl_dir, token=self.server_token, timeout=4.0)
                if listing:
                    raw_files = list(listing.get("files") or [])
        elif self.server_folder:
            listing = query_server_directory(self.server_url, self.server_folder, token=self.server_token, timeout=4.0)
            if listing is None:
                raise RuntimeError(f"Could not read server folder: {self.server_folder}")
            source_name = Path(str(listing.get("path") or self.server_folder)).name or self.server_folder
            raw_files = list(listing.get("files") or [])

        if not raw_files:
            raise RuntimeError(f"No media files found in '{source_name}' on server.")

        self._sync_files_from_server(
            dest_path=dest_path,
            source_name=source_name,
            raw_files=raw_files,
            DownloadCancelled=DownloadCancelled,
            prune_unlisted=self.sync_mode,
            rename_matched=(self.sync_mode or self.number_playlist),
        )

    def _run_sync(
        self,
        dest_path: Path,
        logger: YtDlpQtLogger,
        yt_dlp: Any,
        DownloadCancelled: type[BaseException],
    ) -> None:
        """
        Smart Playlist Sync Engine:
        0. If a LAN server is configured, check it first before contacting YouTube.
        1. Extract playlist metadata without downloading (extract_flat + dump_single_json).
        2. Scan and match local files (by ID, then normalized title).
        3. Prune removed songs (delete orphan files).
        4. Collision-safe two-pass renaming.
        5. Pull any missing tracks available on server over LAN, then download remainder via yt-dlp.
        """
        sync_url = normalize_playlist_url(self.url)
        if sync_url != self.url:
            self.logEmitted.emit("info", f"[sync:1] Normalized video+playlist URL to playlist: {sync_url}")

        # Step 0: Check LAN server BEFORE querying YouTube
        server_by_id: dict[str, list[dict[str, Any]]] = {}
        if self.server_url:
            self.progressUpdated.emit(0.0, "-- MB/s", "--:--", "Checking LAN server…")
            self.logEmitted.emit("info", f"[server] Checking {self.server_url} before YouTube…")
            lib = query_server_library(self.server_url, sync_url, token=self.server_token)
            if lib is not None:
                server_by_id = lib.get("by_id") or {}
                matched_pl = lib.get("matched_playlist")
                if isinstance(matched_pl, dict) and matched_pl.get("files"):
                    if self._try_sync_from_server_playlist(dest_path, matched_pl, DownloadCancelled):
                        return
                self.logEmitted.emit(
                    "info",
                    f"[server] Playlist not matched on server (indexed {len(server_by_id)} track ID(s)); checking YouTube…",
                )
            else:
                self.logEmitted.emit("warning", f"[server] Server unreachable ({self.server_url}); falling back to YouTube.")

        # Step 1: Extract Playlist Metadata Without Downloading (Single Pass)
        self.logEmitted.emit("info", f"[sync:1] Fetching playlist structure: {sync_url}")
        self.progressUpdated.emit(0.0, "-- MB/s", "--:--", "Sync: Extracting playlist metadata…")

        extract_opts: dict[str, Any] = {
            "extract_flat": True,
            "dump_single_json": True,
            "noplaylist": False,
            "ignoreerrors": True,
            "quiet": True,
            "no_warnings": True,
            "logger": logger,
            "extractor_args": {"youtube": {"lang": ["ja", "en"]}},
            "http_headers": {"Accept-Language": "ja,en;q=0.9"},
        }
        cookie_opts = self._get_cookie_opts(yt_dlp)
        if cookie_opts:
            extract_opts.update(cookie_opts)

        try:
            with yt_dlp.YoutubeDL(extract_opts) as ydl:
                if self._is_cancelled:
                    raise DownloadCancelled("Sync cancelled before extraction.")
                info = ydl.extract_info(sync_url, download=False)
        except DownloadCancelled:
            raise
        except Exception as e:
            raise RuntimeError(f"Failed to fetch playlist metadata: {e}")

        if not info:
            raise RuntimeError("Could not retrieve playlist information.")

        entries_raw = info.get("entries")
        if entries_raw is None and info.get("_type") != "playlist":
            self.logEmitted.emit("warning", "[sync] Target is a single video, not a playlist. Proceeding with standard download.")
            self._run_standard_download(dest_path, logger, yt_dlp, DownloadCancelled)
            return

        indexed_entries = [(idx, e) for idx, e in enumerate(entries_raw or [], 1) if e]
        if not indexed_entries:
            raise RuntimeError("Playlist is empty or contains no accessible entries.")

        playlist_title = info.get("title") or "Playlist"
        self._title = playlist_title
        self.metadataLoaded.emit(info)
        self.logEmitted.emit("info", f"[sync:1] Loaded '{playlist_title}' with {len(indexed_entries)} track(s).")

        playlist_items: list[dict[str, Any]] = []
        for idx, entry in indexed_entries:
            vid = entry.get("id") or ""
            title = entry.get("title") or f"Track {idx}"
            alt_title = entry.get("alt_title") or ""

            raw_titles = {t for t in [title, alt_title] if t}
            norm_titles = {normalize_title(t) for t in raw_titles if normalize_title(t)}
            core_tokens = {get_title_core_tokens(nt) for nt in norm_titles if get_title_core_tokens(nt)}
            primary_titles = {get_primary_title(t) for t in raw_titles if get_primary_title(t)}

            playlist_items.append({
                "index": idx,
                "id": vid,
                "title": title,
                "clean_title": yt_dlp.utils.sanitize_filename(title),
                "norm_titles": norm_titles,
                "core_tokens": core_tokens,
                "primary_titles": primary_titles,
                "entry": entry,
            })

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after metadata extraction.")

        # Step 2: Scan and Match Local Files
        self.progressUpdated.emit(10.0, "-- MB/s", "--:--", "Sync: Scanning local files…")
        local_files = [
            p for p in dest_path.iterdir()
            if p.is_file() and p.suffix.lower() in SUPPORTED_EXTENSIONS and not p.name.startswith("__tmp_sync_")
        ]

        matched_file_to_item: dict[Path, dict[str, Any]] = {}
        matched_item_indices: set[int] = set()

        id_to_item = {item["id"]: item for item in playlist_items if item["id"]}

        # Pass A: Match by YouTube Video ID
        for f in local_files:
            id_matches = re.findall(r'[\[\(]([a-zA-Z0-9_-]{11})[\]\)]', f.stem)
            matched = None
            for vid in id_matches:
                if vid in id_to_item and id_to_item[vid]["index"] not in matched_item_indices:
                    matched = id_to_item[vid]
                    break
            if not matched:
                for vid, item in id_to_item.items():
                    if item["index"] not in matched_item_indices and vid in f.stem:
                        matched = item
                        break
            if matched:
                matched_file_to_item[f] = matched
                matched_item_indices.add(matched["index"])

        # Pass B & C: Match by Normalized and Primary Title
        self._match_files_by_title(local_files, playlist_items, matched_file_to_item, matched_item_indices)

        orphans = [f for f in local_files if f not in matched_file_to_item]
        missing_items = [item for item in playlist_items if item["index"] not in matched_item_indices]

        # Conditional localized fallback: only query default English titles if there are
        # both unmatched local files (orphans) and unmatched playlist items (missing_items)
        if orphans and missing_items:
            if self._is_cancelled:
                raise DownloadCancelled("Sync cancelled before fallback title check.")
            try:
                def_opts = {
                    "extract_flat": True,
                    "dump_single_json": True,
                    "noplaylist": False,
                    "ignoreerrors": True,
                    "quiet": True,
                    "no_warnings": True,
                }
                with yt_dlp.YoutubeDL(def_opts) as ydl_def:
                    info_def = ydl_def.extract_info(sync_url, download=False)
                    for e in (info_def.get("entries") or []):
                        if not e:
                            continue
                        vid = e.get("id") or ""
                        t_def = e.get("title") or ""
                        if vid and t_def and vid in id_to_item:
                            item = id_to_item[vid]
                            nt = normalize_title(t_def)
                            if nt:
                                item["norm_titles"].add(nt)
                                ct = get_title_core_tokens(nt)
                                if ct:
                                    item["core_tokens"].add(ct)
                            pt = get_primary_title(t_def)
                            if pt:
                                item["primary_titles"].add(pt)
                if self._is_cancelled:
                    raise DownloadCancelled("Sync cancelled after fallback title check.")
                self._match_files_by_title(orphans, playlist_items, matched_file_to_item, matched_item_indices)
                orphans = [f for f in local_files if f not in matched_file_to_item]
                missing_items = [item for item in playlist_items if item["index"] not in matched_item_indices]
            except DownloadCancelled:
                raise
            except Exception:
                pass

        self.logEmitted.emit(
            "info",
            f"[sync:2] Match summary: {len(matched_file_to_item)} matched, {len(orphans)} unlisted/orphan, {len(missing_items)} missing."
        )

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after local scan.")

        # Step 3: Prune Removed Songs (move to Trash first for recoverability)
        if orphans:
            self.progressUpdated.emit(20.0, "-- MB/s", "--:--", f"Sync: Pruning {len(orphans)} unlisted file(s)…")
            for orphan in orphans:
                if self._is_cancelled:
                    raise DownloadCancelled("Sync cancelled during pruning.")
                try:
                    if QFile.moveToTrash(str(orphan)):
                        self.logEmitted.emit("warning", f"[sync:prune] Moved unlisted file to Trash: {orphan.name}")
                    else:
                        orphan.unlink()
                        self.logEmitted.emit("warning", f"[sync:prune] Deleted unlisted local file: {orphan.name}")
                except Exception as e:
                    self.logEmitted.emit("error", f"[sync:prune] Could not remove {orphan.name}: {e}")
        else:
            self.logEmitted.emit("info", "[sync:3] No unlisted files to prune.")

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after pruning.")

        # Step 4: Collision-Safe Renaming (Two-Pass)
        rename_plan: list[tuple[Path, Path, str]] = []
        for f, item in matched_file_to_item.items():
            new_idx = item["index"]
            ext = f.suffix
            clean_name = re.sub(r'^\d+\s*[-._\s]*', '', f.stem)
            clean_name_no_id = re.sub(r'\s*\[[a-zA-Z0-9_-]{11}\]\s*$', '', clean_name)

            # Preserve or include [video_id] to match Step 5 format
            if item["id"]:
                title_part = f"{clean_name_no_id} [{item['id']}]"
            else:
                title_part = clean_name_no_id

            target_filename = f"{new_idx:02d} - {title_part}{ext}"
            target_path = f.parent / target_filename
            if f.name != target_filename:
                rename_plan.append((f, target_path, f.name))

        if rename_plan:
            self.progressUpdated.emit(35.0, "-- MB/s", "--:--", f"Sync: Re-indexing {len(rename_plan)} track(s)…")
            self.logEmitted.emit("info", f"[sync:4] Re-indexing {len(rename_plan)} file(s) via two-pass collision-safe rename...")

            temp_renames: list[tuple[Path, Path, Path]] = []
            completed_pass2: list[tuple[Path, Path]] = []
            with self._rename_lock:
                try:
                    # Pass 1: Rename files to unique temporary names
                    for current_file, final_target, old_name in rename_plan:
                        if self._is_cancelled:
                            raise DownloadCancelled("Sync cancelled during re-indexing.")
                        tmp_name = f"__tmp_sync_{uuid.uuid4().hex[:8]}_{current_file.name}"
                        tmp_path = current_file.parent / tmp_name
                        current_file.rename(tmp_path)
                        temp_renames.append((tmp_path, final_target, current_file))

                    # Pass 2: Rename temporary files to their final destination
                    for tmp_path, final_target, orig_file in temp_renames:
                        if self._is_cancelled:
                            raise DownloadCancelled("Sync cancelled during re-indexing.")
                        tmp_path.rename(final_target)
                        completed_pass2.append((final_target, tmp_path))
                        self.logEmitted.emit("info", f"[sync:4] Renamed: {orig_file.name} -> {final_target.name}")
                except Exception:
                    # Collision-safe two-stage rollback: first revert Pass 2 targets back to temp, then temp back to orig
                    for final_target, tmp_path in reversed(completed_pass2):
                        if final_target.exists() and not tmp_path.exists():
                            try:
                                final_target.rename(tmp_path)
                            except Exception:
                                pass
                    for tmp_path, _, orig_file in reversed(temp_renames):
                        if tmp_path.exists() and not orig_file.exists():
                            try:
                                tmp_path.rename(orig_file)
                            except Exception:
                                pass
                    raise
        else:
            self.logEmitted.emit("info", "[sync:4] All matched files are already correctly indexed.")

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after re-indexing.")

        # Step 5: Pull any missing items already on the LAN server first, then yt-dlp the rest
        server_copied = 0
        if missing_items and self.server_url and server_by_id:
            still_missing: list[dict[str, Any]] = []
            for item in missing_items:
                if self._is_cancelled:
                    raise DownloadCancelled("Sync cancelled during server fetch.")
                vid = item.get("id") or ""
                cand = self._pick_compatible_server_file(server_by_id.get(vid, [])) if vid else None
                if cand is not None:
                    ext = str(cand.get("ext") or Path(str(cand.get("name") or "")).suffix or ".mp3")
                    clean_title = item.get("clean_title") or item.get("title") or f"Track {item['index']}"
                    target_name = f"{item['index']:02d} - {clean_title} [{vid}]{ext}" if vid else f"{item['index']:02d} - {clean_title}{ext}"
                    dest_file = dest_path / target_name
                    self.logEmitted.emit("info", f"[server] Pulling track {item['index']} from server: {target_name}")
                    try:
                        download_file_from_server(
                            self.server_url,
                            str(cand.get("path") or ""),
                            dest_file,
                            token=self.server_token,
                            cancel_check=lambda: self._is_cancelled,
                            progress_cb=lambda pct, spd, eta, _n=target_name: self.progressUpdated.emit(
                                pct, spd, eta, f"Server: {_n}"
                            ),
                        )
                        self._last_filename = str(dest_file)
                        server_copied += 1
                        continue
                    except RuntimeError as e:
                        if str(e) == "CANCELLED":
                            raise DownloadCancelled("Sync cancelled during server fetch.")
                        self.logEmitted.emit("warning", f"[server] Failed to copy {target_name}, will use YouTube: {e}")
                    except Exception as e:
                        self.logEmitted.emit("warning", f"[server] Failed to copy {target_name}, will use YouTube: {e}")
                still_missing.append(item)
            missing_items = still_missing

        if not missing_items:
            if server_copied > 0:
                up_to_date_msg = f"Playlist synced! {server_copied} track(s) copied from server."
            else:
                up_to_date_msg = "Playlist is already up to date. Re-indexed existing tracks."
            self.logEmitted.emit("info", f"[sync:5] {up_to_date_msg}")
            self.progressUpdated.emit(100.0, "", "00:00", up_to_date_msg)
            self.downloadFinished.emit(True, up_to_date_msg, str(dest_path))
            return

        missing_indices = [item["index"] for item in missing_items]
        missing_indices_str = compress_indices(missing_indices)
        self.logEmitted.emit(
            "info",
            f"[sync:5] Downloading {len(missing_items)} missing track(s) from YouTube (indices: {missing_indices_str})..."
        )
        self.progressUpdated.emit(40.0, "-- MB/s", "--:--", f"Sync: Downloading {len(missing_items)} missing song(s)…")

        # Selective download configuration (directory passed via 'paths' in _build_ydl_opts)
        ydl_sync_opts = self._build_ydl_opts(dest_path, logger, yt_dlp=yt_dlp)
        ydl_sync_opts["noplaylist"] = False
        ydl_sync_opts["playlist_items"] = missing_indices_str
        ydl_sync_opts["outtmpl"] = "%(playlist_index)02d - %(title)s [%(id)s].%(ext)s"

        errors_before = len(logger.errors)
        with yt_dlp.YoutubeDL(ydl_sync_opts) as ydl:
            ret = ydl.download([sync_url])
        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled during download.")

        new_errors = logger.errors[errors_before:]
        skipped_count = len(new_errors)
        if skipped_count > 0 or ret != 0:
            self._emit_cookie_hint_if_needed(new_errors)
            warn_msg = (
                f"Playlist synced with {skipped_count} unavailable/skipped error(s) "
                f"out of {len(missing_items)} missing track(s)."
                if skipped_count > 0
                else f"Playlist synced (yt-dlp returned code {ret}; some track(s) may have been skipped)."
            )
            self.logEmitted.emit("warning", f"[sync] {warn_msg}")
            self.downloadFinished.emit(True, warn_msg, str(dest_path))
            return

        if server_copied > 0:
            success_msg = f"Playlist synced! {server_copied} from server, {len(missing_items)} from YouTube."
        else:
            success_msg = f"Playlist synced! {len(missing_items)} missing track(s) downloaded."
        self.logEmitted.emit("info", f"[sync] {success_msg}")
        self.downloadFinished.emit(True, success_msg, str(dest_path))

    def _run_standard_download(
        self,
        dest_path: Path,
        logger: YtDlpQtLogger,
        yt_dlp: Any,
        DownloadCancelled: type[BaseException],
    ) -> None:
        """Standard download mode for single items or standard playlists."""
        target_url = normalize_playlist_url(self.url) if self.download_playlist else self.url

        # Server-first check for single videos before querying YouTube
        if self.server_url and not self.download_playlist:
            vid = extract_youtube_video_id(target_url)
            if vid:
                self.progressUpdated.emit(0.0, "-- MB/s", "--:--", "Checking LAN server…")
                self.logEmitted.emit("info", f"[server] Checking {self.server_url} for video {vid}…")
                lib = query_server_library(self.server_url, target_url, token=self.server_token)
                if lib is not None:
                    cand = self._pick_compatible_server_file((lib.get("by_id") or {}).get(vid, []))
                    if cand is not None:
                        target_name = str(cand.get("name") or f"{vid}{cand.get('ext', '.mp3')}")
                        dest_file = dest_path / target_name
                        self.logEmitted.emit("info", f"[server] Found on server — copying over LAN: {target_name}")
                        try:
                            download_file_from_server(
                                self.server_url,
                                str(cand.get("path") or ""),
                                dest_file,
                                token=self.server_token,
                                cancel_check=lambda: self._is_cancelled,
                                progress_cb=lambda pct, spd, eta: self.progressUpdated.emit(
                                    pct, spd, eta, "Copying from server…"
                                ),
                            )
                            self._last_filename = str(dest_file)
                            msg = "Copied from LAN server!"
                            self.progressUpdated.emit(100.0, "", "00:00", msg)
                            self.downloadFinished.emit(True, msg, str(dest_file))
                            return
                        except RuntimeError as e:
                            if str(e) == "CANCELLED":
                                raise DownloadCancelled("Cancelled during server copy.")
                            self.logEmitted.emit("warning", f"[server] Copy failed, falling back to YouTube: {e}")
                        except Exception as e:
                            self.logEmitted.emit("warning", f"[server] Copy failed, falling back to YouTube: {e}")

        ydl_opts = self._build_ydl_opts(dest_path, logger, yt_dlp=yt_dlp)
        if self.download_playlist and self.number_playlist:
            ydl_opts["outtmpl"] = "%(playlist_index&{:02d} - |)s%(title)s.%(ext)s"
        else:
            ydl_opts["outtmpl"] = "%(title)s.%(ext)s"
        ydl_opts["noplaylist"] = not self.download_playlist
        if self.download_playlist:
            ydl_opts["ignoreerrors"] = True
        else:
            ydl_opts.pop("ignoreerrors", None)

        self.logEmitted.emit("info", f"[init] Target: {target_url}")
        self.logEmitted.emit("info", f"[format] Profile: {self.format_choice}")
        self.logEmitted.emit("info", f"[playlist] Download playlist: {self.download_playlist} (numbering: {self.number_playlist})")
        self.logEmitted.emit("info", f"[destination] Destination: {dest_path}")

        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            if self._is_cancelled:
                raise DownloadCancelled("Cancelled before extraction.")

            self.progressUpdated.emit(0.0, "-- MB/s", "--:--", "Extracting media metadata…")
            info = ydl.extract_info(target_url, download=False, process=not self.download_playlist)
            if info:
                self._title = info.get("title", "")
                self.metadataLoaded.emit(info)
                self.logEmitted.emit("info", f"[meta] Title: {self._title}")

            if self._is_cancelled:
                raise DownloadCancelled("Cancelled before payload download.")

            errors_before = len(logger.errors)
            ret = ydl.download([target_url])
            if self._is_cancelled:
                raise DownloadCancelled("Cancelled during download.")

            new_errors = logger.errors[errors_before:]
            skipped_count = len(new_errors)
            if self.download_playlist:
                if skipped_count > 0 or ret != 0:
                    self._emit_cookie_hint_if_needed(new_errors)
                    warn_msg = (
                        f"Playlist finished with {skipped_count} unavailable/skipped error(s)."
                        if skipped_count > 0
                        else f"Playlist finished (yt-dlp returned code {ret}; some track(s) may have been skipped)."
                    )
                    self.logEmitted.emit("warning", f"[done] {warn_msg}")
                    final_file = self._last_filename or str(dest_path)
                    self.downloadFinished.emit(True, warn_msg, final_file)
                    return
            elif ret != 0:
                self._emit_cookie_hint_if_needed(new_errors)
                raise RuntimeError(f"yt-dlp exited with non-zero return code: {ret}")

        final_file = self._last_filename or str(dest_path)
        self.downloadFinished.emit(True, "Download and processing completed successfully!", final_file)

    def run(self) -> None:
        dest_path = Path(self.output_dir).expanduser()
        try:
            dest_path.mkdir(parents=True, exist_ok=True)
        except Exception as e:
            self.logEmitted.emit("error", f"Could not create destination directory: {e}")
            self.downloadFinished.emit(False, f"Cannot create destination path: {e}", "")
            return

        logger = YtDlpQtLogger(self.logEmitted)

        class _DirectServerCancelled(Exception):
            pass

        DownloadCancelled: type[BaseException] = _DirectServerCancelled
        try:
            if not self.url and (self.server_playlist is not None or self.server_folder):
                self._run_direct_server_copy(dest_path, _DirectServerCancelled)
                return

            yt_dlp, DownloadCancelled = _get_yt_dlp()
            ytdlp_ver = getattr(getattr(yt_dlp, "version", None), "__version__", "unknown")
            js_names = ", ".join(detect_js_runtimes().keys()) or "none"
            self.logEmitted.emit("info", f"[engine] yt-dlp {ytdlp_ver} · js-runtimes: {js_names}")

            if self.sync_mode:
                self._run_sync(dest_path, logger, yt_dlp, DownloadCancelled)
            else:
                self._run_standard_download(dest_path, logger, yt_dlp, DownloadCancelled)
        except BaseException as e:
            if isinstance(e, DownloadCancelled):
                self.logEmitted.emit("warning", f"[cancelled] {e}")
                self.downloadFinished.emit(False, "Operation cancelled by user.", "")
            elif isinstance(e, Exception):
                err_msg = str(e)
                self.logEmitted.emit("error", f"[error] {err_msg}")
                self._emit_cookie_hint_if_needed([err_msg, *logger.errors])
                self.downloadFinished.emit(False, f"Failed: {err_msg}", "")
            else:
                raise


# ---------------------------------------------------------------------------
# Main Window Interface
# ---------------------------------------------------------------------------
class YtDownloaderWindow(QMainWindow):
    """
    Main Desktop Window implementing zero-chrome, buttonless Linux styling,
    uniform monospace typography, and 100% keyboard-driven control.
    """

    def __init__(self, config_path: Path | None = None) -> None:
        super().__init__()
        self._config_path: Path = config_path if config_path is not None else get_default_config_path()
        self._logs_expanded = False
        self._help_expanded = False
        self._log_line_count = 0
        self._has_ffmpeg = True
        self._last_clipboard_url = ""
        self._url_completed = False
        self._url_visible = True
        self._saved_server_source_key = ""
        self._server_sources_loaded = False
        self._library_loader: ServerLibraryLoader | None = None

        self._active_worker: DownloadWorker | None = None
        self._last_completed_target: str = ""
        self._transient_status: str = ""
        self._idle_status_text: str = "Idle"

        self.setWindowTitle("YT-DLP Downloader")
        app = QApplication.instance()
        if app is not None and not app.windowIcon().isNull():
            self.setWindowIcon(app.windowIcon())
        else:
            self.setWindowIcon(load_app_icon())
        self.resize(680, 260)
        self.setMinimumSize(460, 220)

        self._build_ui()
        self._load_saved_state()
        self._setup_shortcuts()
        self._apply_theme()

        # Startup system dependency checks
        self._check_system_ffmpeg()

        # Clipboard detection setup
        self._setup_clipboard_monitor()

        # If a LAN server is configured, load server playlists & folders in background
        if normalize_server_base_url(self.txt_server.text()):
            self.refresh_server_library(silent=True)

    # -----------------------------------------------------------------------
    # UI Construction (Pure Flat Canvas, Zero Buttons, Zero Headers)
    # -----------------------------------------------------------------------
    def _build_ui(self) -> None:
        root = QWidget(self)
        root_layout = QVBoxLayout(root)
        root_layout.setContentsMargins(PADDING_PX, PADDING_PX, PADDING_PX, PADDING_PX)
        root_layout.setSpacing(12)
        root_layout.setAlignment(Qt.AlignmentFlag.AlignTop)

        # -------------------------------------------------------------------
        # Input 1: Server Source Selector (Primary when LAN server configured)
        # -------------------------------------------------------------------
        self.combo_server_source = QComboBox(root)
        self.combo_server_source.setFixedHeight(34)
        self.combo_server_source.setToolTip("Select a server playlist or folder to copy/sync (⌘R refresh, ⌘U URL)")
        self.combo_server_source.currentIndexChanged.connect(self._on_server_source_changed)
        self.combo_server_source.hide()
        root_layout.addWidget(self.combo_server_source)

        # -------------------------------------------------------------------
        # Input 1b: Optional Media URL (Ctrl+U to toggle when server is set)
        # -------------------------------------------------------------------
        self.txt_url = QLineEdit(root)
        self.txt_url.setFixedHeight(34)
        self.txt_url.setPlaceholderText("Optional media URL (⌘U to toggle, Return to download)")
        self.txt_url.textChanged.connect(self._on_url_input_changed)
        self.txt_url.returnPressed.connect(self.start_download)
        root_layout.addWidget(self.txt_url)

        self.lbl_url_validation = QLabel("", root)
        self.lbl_url_validation.setObjectName("validationLabel")
        self.lbl_url_validation.hide()
        root_layout.addWidget(self.lbl_url_validation)

        # -------------------------------------------------------------------
        # Input 2: Output Destination (Ctrl+B browse, Ctrl+O open folder)
        # -------------------------------------------------------------------
        default_dir = DEFAULT_DESTINATION if Path(DEFAULT_DESTINATION).exists() else str(Path.home() / "Music")
        self.txt_path = QLineEdit(default_dir, root)
        self.txt_path.setFixedHeight(34)
        self.txt_path.returnPressed.connect(self.start_download)
        self.txt_path.textChanged.connect(self._on_path_input_changed)
        root_layout.addWidget(self.txt_path)

        # -------------------------------------------------------------------
        # Input 3: Download Format Selector
        # -------------------------------------------------------------------
        self.combo_format = QComboBox(root)
        self.combo_format.setFixedHeight(34)
        for fmt in FORMAT_OPTIONS:
            self.combo_format.addItem(fmt)
        root_layout.addWidget(self.combo_format)

        self.lbl_ffmpeg_warning = QLabel("", root)
        self.lbl_ffmpeg_warning.setObjectName("validationLabel")
        self.lbl_ffmpeg_warning.setWordWrap(True)
        self.lbl_ffmpeg_warning.hide()
        root_layout.addWidget(self.lbl_ffmpeg_warning)

        # -------------------------------------------------------------------
        # Options Row: Concise Checkboxes (Playlist, Number tracks, Sync)
        # -------------------------------------------------------------------
        options_row = QHBoxLayout()
        options_row.setContentsMargins(0, 2, 0, 2)
        options_row.setSpacing(24)

        self.chk_playlist = QCheckBox("Playlist", root)
        self.chk_playlist.setToolTip("Download entire playlist (⌘P)")
        self.chk_playlist.setChecked(True)
        self.chk_playlist.toggled.connect(self._on_playlist_toggled)

        self.chk_numbering = QCheckBox("Number tracks", root)
        self.chk_numbering.setToolTip("Prefix playlist items with track index (⌘N)")
        self.chk_numbering.setChecked(True)
        self.chk_numbering.setEnabled(False)

        self.chk_sync = QCheckBox("Sync", root)
        self.chk_sync.setToolTip("Smart Playlist Sync: re-index existing tracks, delete unlisted songs, download missing (⌘S)")
        self.chk_sync.setChecked(True)
        self.chk_sync.toggled.connect(self._on_sync_toggled)

        options_row.addWidget(self.chk_playlist)
        options_row.addWidget(self.chk_numbering)
        options_row.addWidget(self.chk_sync)
        options_row.addStretch(1)
        root_layout.addLayout(options_row)

        # -------------------------------------------------------------------
        # Collapsible Settings Drawer: LAN Server + Cookies (Ctrl+,)
        # -------------------------------------------------------------------
        self._server_expanded = False
        self.server_box = QWidget(root)
        server_outer = QVBoxLayout(self.server_box)
        server_outer.setContentsMargins(0, 0, 0, 0)
        server_outer.setSpacing(6)

        server_row = QHBoxLayout()
        server_row.setContentsMargins(0, 0, 0, 0)
        server_row.setSpacing(8)

        self.txt_server = QLineEdit(self.server_box)
        self.txt_server.setFixedHeight(32)
        self.txt_server.setPlaceholderText("LAN server URL (e.g. http://192.168.2.66:8082)")
        self.txt_server.editingFinished.connect(self._save_server_config)
        self.txt_server.returnPressed.connect(self._save_server_config)

        self.txt_server_token = QLineEdit(self.server_box)
        self.txt_server_token.setFixedHeight(32)
        self.txt_server_token.setFixedWidth(160)
        self.txt_server_token.setEchoMode(QLineEdit.EchoMode.Password)
        self.txt_server_token.setPlaceholderText("Token (optional)")
        self.txt_server_token.editingFinished.connect(self._save_server_config)
        self.txt_server_token.returnPressed.connect(self._save_server_config)

        server_row.addWidget(self.txt_server, 1)
        server_row.addWidget(self.txt_server_token, 0)
        server_outer.addLayout(server_row)

        cookies_row = QHBoxLayout()
        cookies_row.setContentsMargins(0, 0, 0, 0)
        cookies_row.setSpacing(8)

        self.combo_cookies_browser = QComboBox(self.server_box)
        self.combo_cookies_browser.setFixedHeight(32)
        self.combo_cookies_browser.setFixedWidth(210)
        self.combo_cookies_browser.setToolTip("Browser to read YouTube cookies from (prevents bot-check errors)")
        for label, value in COOKIE_BROWSER_OPTIONS:
            self.combo_cookies_browser.addItem(label, value)
        self.combo_cookies_browser.currentIndexChanged.connect(self._on_cookies_browser_changed)

        self.txt_cookies_file = QLineEdit(self.server_box)
        self.txt_cookies_file.setFixedHeight(32)
        self.txt_cookies_file.setPlaceholderText("cookies.txt path (optional, ⌘⇧B to browse)")
        self.txt_cookies_file.editingFinished.connect(self._save_server_config)
        self.txt_cookies_file.returnPressed.connect(self._save_server_config)

        cookies_row.addWidget(self.combo_cookies_browser, 0)
        cookies_row.addWidget(self.txt_cookies_file, 1)
        server_outer.addLayout(cookies_row)

        self.server_box.hide()
        root_layout.addWidget(self.server_box)

        # -------------------------------------------------------------------
        # Metadata Strip (Flat text, shown during extraction/download)
        # -------------------------------------------------------------------
        self.lbl_meta_text = QLabel("", root)
        self.lbl_meta_text.setObjectName("metaContent")
        self.lbl_meta_text.setWordWrap(True)
        self.lbl_meta_text.hide()
        root_layout.addWidget(self.lbl_meta_text)

        # -------------------------------------------------------------------
        # Progress Bar & Single Unified Telemetry Row
        # -------------------------------------------------------------------
        progress_box = QWidget(root)
        progress_layout = QVBoxLayout(progress_box)
        progress_layout.setContentsMargins(0, 4, 0, 0)
        progress_layout.setSpacing(6)

        self.progress_bar = QProgressBar(progress_box)
        self.progress_bar.setFixedHeight(6)
        self.progress_bar.setRange(0, 1000)
        self.progress_bar.setValue(0)
        self.progress_bar.setTextVisible(False)
        progress_layout.addWidget(self.progress_bar)

        metrics_row = QHBoxLayout()
        metrics_row.setContentsMargins(0, 0, 0, 0)

        self.lbl_progress_status = QLabel("Idle", progress_box)
        self.lbl_progress_status.setObjectName("statusLabel")

        self.lbl_progress_speed = QLabel("", progress_box)
        self.lbl_progress_speed.setObjectName("metricLabel")

        self.lbl_progress_eta = QLabel("", progress_box)
        self.lbl_progress_eta.setObjectName("metricLabel")

        self.lbl_progress_percent = QLabel("0.0%", progress_box)
        self.lbl_progress_percent.setObjectName("percentLabel")

        metrics_row.addWidget(self.lbl_progress_status, 2)
        metrics_row.addWidget(self.lbl_progress_speed, 1, Qt.AlignmentFlag.AlignCenter)
        metrics_row.addWidget(self.lbl_progress_eta, 1, Qt.AlignmentFlag.AlignCenter)
        metrics_row.addWidget(self.lbl_progress_percent, 1, Qt.AlignmentFlag.AlignRight)
        progress_layout.addLayout(metrics_row)

        root_layout.addWidget(progress_box, 0)

        # -------------------------------------------------------------------
        # F1 Inline Keyboard Shortcuts Reference (Hidden by default)
        # -------------------------------------------------------------------
        self.lbl_shortcuts_help = QLabel(SHORTCUTS_HELP_TEXT, root)
        self.lbl_shortcuts_help.setObjectName("shortcutsHelp")
        self.lbl_shortcuts_help.hide()
        root_layout.addWidget(self.lbl_shortcuts_help, 0)

        # -------------------------------------------------------------------
        # Collapsible Text Console for yt-dlp Log Output (Toggled via Ctrl+L)
        # -------------------------------------------------------------------
        self.txt_console = QPlainTextEdit(root)
        self.txt_console.setObjectName("logConsole")
        self.txt_console.setReadOnly(True)
        self.txt_console.setLineWrapMode(QPlainTextEdit.LineWrapMode.NoWrap)
        self.txt_console.hide()
        root_layout.addWidget(self.txt_console, 1)

        self.setCentralWidget(root)

        # Transient status timer
        self._transient_timer = QTimer(self)
        self._transient_timer.setSingleShot(True)
        self._transient_timer.timeout.connect(self._clear_transient_status)

    # -----------------------------------------------------------------------
    # Theme & Styling (Uniform Monospace Font, Pure Dark Charcoal, Zero Boxes)
    # -----------------------------------------------------------------------
    def _apply_theme(self) -> None:
        p = PALETTE
        mono_family = resolve_system_font(PREFERRED_MONO_FONTS)

        font_ui = QFont(mono_family, UI_FONT_SIZE)
        font_meta = QFont(mono_family, 10)
        font_mono_console = QFont(mono_family, 11)

        self.combo_server_source.setFont(font_ui)
        self.txt_url.setFont(font_ui)
        self.lbl_url_validation.setFont(font_meta)
        self.txt_path.setFont(font_ui)
        self.combo_format.setFont(font_ui)
        self.lbl_ffmpeg_warning.setFont(font_meta)

        self.chk_playlist.setFont(font_ui)
        self.chk_numbering.setFont(font_ui)
        self.chk_sync.setFont(font_ui)
        self.txt_server.setFont(font_ui)
        self.txt_server_token.setFont(font_ui)
        self.combo_cookies_browser.setFont(font_ui)
        self.txt_cookies_file.setFont(font_ui)

        self.lbl_meta_text.setFont(font_ui)

        self.lbl_progress_status.setFont(font_ui)
        self.lbl_progress_speed.setFont(font_meta)
        self.lbl_progress_eta.setFont(font_meta)
        self.lbl_progress_percent.setFont(QFont(mono_family, UI_FONT_SIZE, QFont.Weight.Bold))

        self.lbl_shortcuts_help.setFont(font_meta)
        self.txt_console.setFont(font_mono_console)

        self.setStyleSheet(
            f"""
            QMainWindow, QWidget {{
                background-color: {p['canvas']};
                color: {p['fg']};
                border: none;
            }}
            QLabel#validationLabel {{
                color: {p['danger']};
            }}
            QLabel#statusLabel {{
                color: {p['fg']};
            }}
            QLabel#metricLabel {{
                color: {p['fg_subtle']};
            }}
            QLabel#percentLabel {{
                color: {p['fg']};
            }}
            QLabel#metaContent {{
                color: {p['fg']};
                padding: 4px 0;
            }}
            QLabel#shortcutsHelp {{
                color: {p['fg_subtle']};
                padding: 6px 0;
            }}
            QLineEdit {{
                background-color: {p['input_bg']};
                color: {p['fg']};
                border: 1px solid {p['input_border']};
                border-radius: 4px;
                padding: 4px 10px;
                selection-background-color: {p['sel_bg']};
                selection-color: {p['sel_fg']};
            }}
            QLineEdit:focus {{
                border: 1px solid {p['input_focus_border']};
            }}
            QComboBox {{
                background-color: {p['input_bg']};
                color: {p['fg']};
                border: 1px solid {p['input_border']};
                border-radius: 4px;
                padding: 4px 10px;
            }}
            QComboBox:focus {{
                border: 1px solid {p['input_focus_border']};
            }}
            QComboBox::drop-down {{
                border: none;
                width: 24px;
            }}
            QComboBox QAbstractItemView {{
                background-color: {p['input_bg']};
                color: {p['fg']};
                border: 1px solid {p['input_border']};
                selection-background-color: {p['sel_bg']};
                selection-color: {p['sel_fg']};
                padding: 4px;
            }}
            /* Checkboxes */
            QCheckBox {{
                color: {p['fg']};
                background-color: transparent;
                spacing: 8px;
            }}
            QCheckBox:hover {{
                color: #ffffff;
            }}
            QCheckBox:disabled {{
                color: {p['meta']};
            }}
            QCheckBox::indicator {{
                width: 14px;
                height: 14px;
                background-color: {p['checkbox_bg']};
                border: 1px solid {p['checkbox_border']};
                border-radius: 3px;
            }}
            QCheckBox::indicator:hover {{
                border: 1px solid {p['input_focus_border']};
            }}
            QCheckBox::indicator:checked {{
                background-color: {p['fg']};
                border: 2px solid {p['checkbox_bg']};
                border-radius: 3px;
            }}
            QCheckBox::indicator:disabled {{
                background-color: {p['checkbox_bg']};
                border: 1px solid {p['input_border']};
            }}
            QCheckBox::indicator:checked:disabled {{
                background-color: {p['meta']};
                border: 2px solid {p['checkbox_bg']};
                border-radius: 3px;
            }}
            /* Monochrome Progress Bar */
            QProgressBar {{
                background-color: {p['progress_bg']};
                border: none;
                border-radius: 3px;
            }}
            QProgressBar::chunk {{
                background-color: {p['progress_chunk']};
                border-radius: 3px;
            }}
            /* Console */
            QPlainTextEdit#logConsole {{
                background-color: {p['console_bg']};
                color: {p['fg_subtle']};
                border: 1px solid {p['input_border']};
                border-radius: 4px;
                padding: 8px;
                selection-background-color: {p['sel_bg']};
                selection-color: {p['sel_fg']};
            }}
            """
        )

    # -----------------------------------------------------------------------
    # System Dependency & Clipboard Checks
    # -----------------------------------------------------------------------
    def _check_system_ffmpeg(self) -> None:
        self._has_ffmpeg, msg = check_ffmpeg_available()
        if not self._has_ffmpeg:
            self._append_console_log("warning", f"[dependency] {msg}")
            self.lbl_ffmpeg_warning.setText(
                "⚠ ffmpeg not found on PATH — MP3/FLAC conversion unavailable; using native streams."
            )
            self.lbl_ffmpeg_warning.show()

            # Disable transcode-only profiles in combobox when FFmpeg is absent
            model = self.combo_format.model()
            if isinstance(model, QStandardItemModel):
                for idx in range(self.combo_format.count()):
                    if self.combo_format.itemText(idx) in FFMPEG_TRANSCODE_FORMATS:
                        item = model.item(idx)
                        if item is not None:
                            item.setEnabled(False)
            if self.combo_format.currentText() in FFMPEG_TRANSCODE_FORMATS:
                native_idx = self.combo_format.findText("Best Audio (Native / No Re-encode)")
                if native_idx >= 0:
                    self.combo_format.setCurrentIndex(native_idx)
        else:
            self._append_console_log("info", f"[dependency] {msg}")
            self.lbl_ffmpeg_warning.hide()

    # -----------------------------------------------------------------------
    # Persisted Last-Download State (Destination, URL/Playlist, Format)
    # -----------------------------------------------------------------------
    def _selected_cookies_browser(self) -> str:
        data = self.combo_cookies_browser.currentData()
        return str(data) if isinstance(data, str) else "auto"

    def _set_cookies_browser_value(self, value: str) -> None:
        v = (value or "auto").strip().lower()
        idx = self.combo_cookies_browser.findData(v)
        if idx < 0:
            # Allow custom specs like "firefox:Profile 1" by adding them on the fly
            if parse_cookies_browser_spec(value) is not None:
                self.combo_cookies_browser.addItem(f"Cookies: {value.strip()}", value.strip())
                idx = self.combo_cookies_browser.count() - 1
            else:
                idx = 0
        self.combo_cookies_browser.blockSignals(True)
        self.combo_cookies_browser.setCurrentIndex(idx)
        self.combo_cookies_browser.blockSignals(False)

    def _load_saved_state(self) -> None:
        state = load_app_state(self._config_path)

        saved_dir = state.get("last_output_dir", "").strip()
        if saved_dir and Path(saved_dir).expanduser().exists():
            self.txt_path.setText(saved_dir)

        saved_fmt = state.get("last_format", "").strip()
        if saved_fmt:
            fmt_idx = self.combo_format.findText(saved_fmt)
            if fmt_idx >= 0:
                self.combo_format.setCurrentIndex(fmt_idx)

        saved_url = clean_url(state.get("last_url", ""))
        if saved_url and is_valid_url(saved_url):
            self.txt_url.blockSignals(True)
            self.txt_url.setText(saved_url)
            self.txt_url.blockSignals(False)

            if "list=" in saved_url or "/playlist" in saved_url:
                self.chk_playlist.blockSignals(True)
                self.chk_playlist.setChecked(True)
                self.chk_playlist.blockSignals(False)
                self.chk_numbering.setEnabled(not self.chk_sync.isChecked())

            self._url_completed = True

        saved_server = state.get("server_url", "").strip() or os.environ.get("YTDLP_SERVER_URL", "").strip()
        if saved_server:
            self.txt_server.setText(normalize_server_base_url(saved_server))

        saved_token = state.get("server_token", "").strip() or os.environ.get("YTDLP_SERVER_TOKEN", "").strip()
        if saved_token:
            self.txt_server_token.setText(saved_token)

        self._saved_server_source_key = state.get("last_server_source", "").strip()

        saved_browser = state.get("cookies_browser", "").strip() or os.environ.get("YTDLP_COOKIES_BROWSER", "").strip() or "auto"
        self._set_cookies_browser_value(saved_browser)

        saved_cookies_file = state.get("cookies_file", "").strip() or os.environ.get("YTDLP_COOKIES_FILE", "").strip()
        if saved_cookies_file:
            self.txt_cookies_file.setText(saved_cookies_file)

        # When a LAN server is configured, default to Server Copy mode (URL bar optional/collapsed)
        has_server = bool(normalize_server_base_url(self.txt_server.text()))
        self._url_visible = not has_server
        if has_server:
            self._populate_server_sources([], None, online=False, loading=True)
        self._sync_url_and_source_visibility()

    def _current_server_source_key(self) -> str:
        data = self.combo_server_source.currentData()
        if isinstance(data, dict):
            return str(data.get("key") or "")
        return ""

    def _save_last_download_state(self, url: str, output_dir: str, format_choice: str) -> None:
        existing = load_app_state(self._config_path)
        cleaned_url = clean_url(url) if url else existing.get("last_url", "")
        src_key = self._current_server_source_key() or self._saved_server_source_key or existing.get("last_server_source", "")
        state = {
            "last_output_dir": output_dir.strip(),
            "last_url": cleaned_url,
            "last_format": format_choice.strip(),
            "last_server_source": src_key,
            "server_url": normalize_server_base_url(self.txt_server.text()),
            "server_token": self.txt_server_token.text().strip(),
            "cookies_browser": self._selected_cookies_browser(),
            "cookies_file": self.txt_cookies_file.text().strip(),
        }
        save_app_state(self._config_path, state)

    def _on_cookies_browser_changed(self, _idx: int) -> None:
        self._save_server_config(source="cookies")

    def _save_server_config(self, source: str = "all") -> None:
        prev_server = load_app_state(self._config_path).get("server_url", "").strip()
        normalized = normalize_server_base_url(self.txt_server.text())
        if self.txt_server.text().strip() != normalized:
            self.txt_server.blockSignals(True)
            self.txt_server.setText(normalized)
            self.txt_server.blockSignals(False)
        cookies_browser = self._selected_cookies_browser()
        cookies_file = self.txt_cookies_file.text().strip()

        existing = load_app_state(self._config_path)
        existing["server_url"] = normalized
        existing["server_token"] = self.txt_server_token.text().strip()
        existing["cookies_browser"] = cookies_browser
        existing["cookies_file"] = cookies_file
        save_app_state(self._config_path, existing)

        if source != "cookies":
            if normalized:
                if not prev_server:
                    self._url_visible = False
                self._sync_url_and_source_visibility()
                self.refresh_server_library(silent=True)
            else:
                self._server_sources_loaded = False
                self._url_visible = True
                self._sync_url_and_source_visibility()

        if source == "cookies":
            if cookies_file:
                self.show_transient_status(f"cookies file: {Path(cookies_file).name}")
            else:
                self.show_transient_status(f"cookies: {cookies_browser}")
        elif normalized:
            self.show_transient_status(f"settings saved · server: {normalized}")
        elif cookies_file:
            self.show_transient_status(f"settings saved · cookies: {Path(cookies_file).name}")
        else:
            self.show_transient_status(f"settings saved · cookies: {cookies_browser}")

    def toggle_server_config(self) -> None:
        self._server_expanded = not self._server_expanded
        self.server_box.setVisible(self._server_expanded)
        self._adjust_window_height()
        if self._server_expanded:
            self.txt_server.setFocus()
            self.txt_server.selectAll()
            self.show_transient_status("configure server & cookies (Esc to close)")
        else:
            self._save_server_config()
            if self._url_visible:
                self.txt_url.setFocus()
            elif self.combo_server_source.isVisible():
                self.combo_server_source.setFocus()

    # -----------------------------------------------------------------------
    # Server Source Discovery & Optional URL Bar (Ctrl+R / Ctrl+U)
    # -----------------------------------------------------------------------
    def _has_server_configured(self) -> bool:
        return bool(normalize_server_base_url(self.txt_server.text()))

    def _sync_url_and_source_visibility(self) -> None:
        has_server = self._has_server_configured()
        self.combo_server_source.setVisible(has_server)
        if not has_server:
            self._url_visible = True
        self.txt_url.setVisible(self._url_visible)
        if not self._url_visible and self.lbl_url_validation.isVisible():
            self.lbl_url_validation.hide()
        self._adjust_window_height()

    def toggle_url_bar(self, show: bool | None = None) -> None:
        has_server = self._has_server_configured()
        target = (not self._url_visible) if show is None else bool(show)
        if not has_server:
            target = True
        self._url_visible = target
        self._sync_url_and_source_visibility()
        if self._url_visible:
            self.txt_url.setFocus()
            self.txt_url.selectAll()
            self._check_clipboard_for_url(force=True)
            self.show_transient_status("URL mode (Return to download, ⌘U to hide)")
        else:
            data = self.combo_server_source.currentData()
            if isinstance(data, dict) and data.get("kind") == "url" and self.combo_server_source.count() > 1:
                self.combo_server_source.blockSignals(True)
                self.combo_server_source.setCurrentIndex(0)
                self.combo_server_source.blockSignals(False)
            if self.combo_server_source.isVisible():
                self.combo_server_source.setFocus()
            self.show_transient_status("server copy mode (Enter to copy/sync)")

    def refresh_server_library(self, silent: bool = False) -> None:
        server_url = normalize_server_base_url(self.txt_server.text())
        if not server_url:
            if not silent:
                self.show_transient_status("no server configured (⌘, to set)")
            return
        if self._library_loader is not None and self._library_loader.isRunning():
            return
        if not silent:
            self.show_transient_status("refreshing server library…")
        loader = ServerLibraryLoader(server_url, self.txt_server_token.text(), parent=self)
        self._library_loader = loader
        loader.libraryLoaded.connect(lambda payload, s=silent: self._on_server_library_loaded(payload, silent=s))
        loader.finished.connect(lambda l=loader: self._on_library_loader_finished(l))
        loader.finished.connect(loader.deleteLater)
        loader.start()

    def _on_library_loader_finished(self, loader: ServerLibraryLoader) -> None:
        if self._library_loader is loader:
            self._library_loader = None

    def _on_server_library_loaded(self, payload: dict[str, Any], silent: bool = False) -> None:
        if payload.get("server_url") != normalize_server_base_url(self.txt_server.text()):
            return
        ok = bool(payload.get("ok"))
        playlists = list(payload.get("playlists") or [])
        root_dir = payload.get("root_dir") if isinstance(payload.get("root_dir"), dict) else None
        self._server_sources_loaded = ok
        self._populate_server_sources(playlists, root_dir, online=ok, loading=False)
        if not silent:
            if ok:
                self.show_transient_status(f"server loaded ({len(playlists)} playlist(s))")
            else:
                self.show_transient_status("server unreachable (⌘U to use URL)")

    def _populate_server_sources(
        self,
        playlists: list[dict[str, Any]],
        root_dir: dict[str, Any] | None,
        online: bool,
        loading: bool = False,
    ) -> None:
        prev_key = self._current_server_source_key() or self._saved_server_source_key
        self.combo_server_source.blockSignals(True)
        self.combo_server_source.clear()

        seen_dirs: set[str] = set()
        for pl in playlists:
            pl_name = str(pl.get("name") or Path(str(pl.get("output_dir") or "Playlist")).name or "Playlist")
            pl_files = pl.get("files") or []
            pl_dir = str(pl.get("output_dir") or "").rstrip("/")
            if pl_dir:
                seen_dirs.add(pl_dir)
            pl_key = f"playlist:{pl.get('id') or pl_name}"
            self.combo_server_source.addItem(
                f"Server · {pl_name} ({len(pl_files)} tracks)",
                {"kind": "playlist", "key": pl_key, "playlist": pl, "name": pl_name},
            )

        if root_dir:
            root_path = str(root_dir.get("path") or "").rstrip("/")
            root_files = root_dir.get("files") or []
            if root_path and root_files and root_path not in seen_dirs:
                root_name = Path(root_path).name or "Server Root"
                seen_dirs.add(root_path)
                self.combo_server_source.addItem(
                    f"Server folder · {root_name} ({len(root_files)} files)",
                    {"kind": "folder", "key": f"folder:{root_path}", "path": root_path, "name": root_name},
                )
            for d in root_dir.get("dirs") or []:
                d_path = str(d.get("path") or "").rstrip("/")
                d_name = str(d.get("name") or Path(d_path).name)
                if not d_path or d_path in seen_dirs:
                    continue
                seen_dirs.add(d_path)
                self.combo_server_source.addItem(
                    f"Server folder · {d_name}",
                    {"kind": "folder", "key": f"folder:{d_path}", "path": d_path, "name": d_name},
                )

        if self.combo_server_source.count() == 0:
            if loading:
                self.combo_server_source.addItem(
                    "Server · connecting… (⌘U for URL)",
                    {"kind": "placeholder", "key": "placeholder"},
                )
            elif not online:
                self.combo_server_source.addItem(
                    "Server offline (⌘R retry · ⌘U URL)",
                    {"kind": "placeholder", "key": "placeholder"},
                )

        self.combo_server_source.addItem(
            "From Internet URL…  (⌘U)",
            {"kind": "url", "key": "url"},
        )

        # Restore previously selected server source when available
        restored_idx = -1
        if prev_key and prev_key != "placeholder":
            for i in range(self.combo_server_source.count()):
                item_data = self.combo_server_source.itemData(i)
                if isinstance(item_data, dict) and item_data.get("key") == prev_key:
                    restored_idx = i
                    break
        if restored_idx >= 0:
            self.combo_server_source.setCurrentIndex(restored_idx)
        else:
            self.combo_server_source.setCurrentIndex(0)
        self.combo_server_source.blockSignals(False)

        cur = self.combo_server_source.currentData()
        if isinstance(cur, dict) and cur.get("kind") == "url":
            self._url_visible = True
            self._sync_url_and_source_visibility()

    def _on_server_source_changed(self, _idx: int) -> None:
        data = self.combo_server_source.currentData()
        if not isinstance(data, dict):
            return
        kind = data.get("kind")
        key = str(data.get("key") or "")
        if kind == "url":
            self._url_visible = True
            self._sync_url_and_source_visibility()
            self.txt_url.setFocus()
            self.txt_url.selectAll()
            self.show_transient_status("URL mode (Enter to download)")
        elif kind in ("playlist", "folder"):
            self._saved_server_source_key = key
            if self._url_visible:
                self._url_visible = False
                self._sync_url_and_source_visibility()
            self.show_transient_status(f"source: {data.get('name', 'server')} (Enter to copy/sync)")

    def _setup_clipboard_monitor(self) -> None:
        clipboard = QApplication.clipboard()
        if clipboard is not None:
            clipboard.dataChanged.connect(self._on_clipboard_changed)
            # If we restored a saved URL on startup, snapshot any pre-existing clipboard
            # text so stale clipboard links do not overwrite the restored URL on launch.
            if self.txt_url.text().strip():
                self._last_clipboard_url = clean_url(clipboard.text())
        # Only auto-populate on launch when URL bar is active
        if self._url_visible:
            self._check_clipboard_for_url()

    def _on_clipboard_changed(self) -> None:
        if self._url_visible:
            self._check_clipboard_for_url()

    def _check_clipboard_for_url(self, force: bool = False) -> None:
        if not self._url_visible and not force:
            return
        clipboard = QApplication.clipboard()
        if clipboard is None:
            return
        text = clean_url(clipboard.text())
        if not text or text == self._last_clipboard_url:
            return
        if is_media_url(text):
            # Auto-populate if URL input is empty or holds a previously finished download
            if not self.txt_url.text().strip() or self._url_completed:
                self._last_clipboard_url = text
                self.txt_url.setText(text)
                self._url_completed = False
                self.show_transient_status("auto-detected media URL from clipboard")

    def _on_url_input_changed(self, text: str) -> None:
        self._url_completed = False
        if self.lbl_url_validation.isVisible():
            self.lbl_url_validation.hide()

        # Auto-detect if URL points to a playlist
        if "list=" in text or "/playlist" in text:
            if not self.chk_playlist.isChecked():
                self.chk_playlist.setChecked(True)
                self.show_transient_status("playlist detected")

    def _on_path_input_changed(self, _text: str) -> None:
        self._last_completed_target = ""

    def _on_playlist_toggled(self, checked: bool) -> None:
        if not checked and self.chk_sync.isChecked():
            self.chk_sync.setChecked(False)
        self.chk_numbering.setEnabled(checked and not self.chk_sync.isChecked())
        self.show_transient_status("playlist download enabled" if checked else "single item download")

    def _on_sync_toggled(self, checked: bool) -> None:
        if checked:
            if not self.chk_playlist.isChecked():
                self.chk_playlist.setChecked(True)
            self.chk_numbering.setChecked(True)
            self.chk_numbering.setEnabled(False)
            self.show_transient_status("sync mode enabled (deletes unlisted files)")
        else:
            self.chk_numbering.setEnabled(self.chk_playlist.isChecked())
            self.show_transient_status("sync mode disabled")

    def _toggle_numbering_shortcut(self) -> None:
        if self.chk_numbering.isEnabled():
            self.chk_numbering.setChecked(not self.chk_numbering.isChecked())

    def _validate_input_url(self) -> bool:
        url = clean_url(self.txt_url.text())
        if not url:
            self.lbl_url_validation.setText("Please enter a media URL.")
            self.lbl_url_validation.show()
            return False
        if not is_valid_url(url):
            self.lbl_url_validation.setText("Invalid URL. Must be http:// or https://")
            self.lbl_url_validation.show()
            return False
        self.lbl_url_validation.hide()
        return True

    # -----------------------------------------------------------------------
    # Directory Picker & Actions (Ctrl+B / Ctrl+O)
    # -----------------------------------------------------------------------
    def browse_destination(self) -> None:
        raw = self.txt_path.text().strip()
        current = str(Path(raw).expanduser()) if raw else str(Path.home())
        chosen = QFileDialog.getExistingDirectory(self, "Select Output Destination", current)
        if chosen:
            self.txt_path.setText(chosen)

    def browse_cookies_file(self) -> None:
        raw = self.txt_cookies_file.text().strip()
        start_dir = str(Path(raw).expanduser().parent) if raw else str(Path.home())
        chosen, _ = QFileDialog.getOpenFileName(
            self,
            "Select YouTube cookies.txt",
            start_dir,
            "Cookies Files (*.txt);;All Files (*)",
        )
        if chosen:
            self.txt_cookies_file.setText(chosen)
            if not self._server_expanded:
                self._server_expanded = True
                self.server_box.setVisible(True)
                self._adjust_window_height()
            self._save_server_config(source="cookies")

    def open_destination_folder(self) -> None:
        target = self._last_completed_target or self.txt_path.text().strip()
        path = Path(target).expanduser()
        folder = path if path.is_dir() else path.parent

        if folder.exists():
            QDesktopServices.openUrl(QUrl.fromLocalFile(str(folder)))
            self.show_transient_status(f"opened: {folder.name}")
        else:
            self.show_transient_status("destination folder does not exist yet")

    # -----------------------------------------------------------------------
    # Download Execution & Lifecycle
    # -----------------------------------------------------------------------
    def start_download(self) -> None:
        if self._active_worker and self._active_worker.isRunning():
            return
        source_view = self.combo_server_source.view()
        if source_view is not None and source_view.isVisible():
            return
        combo_view = self.combo_format.view()
        if combo_view is not None and combo_view.isVisible():
            return
        cookies_view = self.combo_cookies_browser.view()
        if cookies_view is not None and cookies_view.isVisible():
            return

        raw_dest = self.txt_path.text().strip()
        if not raw_dest:
            self.lbl_url_validation.setText("Please select an output destination directory.")
            self.lbl_url_validation.show()
            return
        dest_dir = str(Path(raw_dest).expanduser())
        fmt_choice = self.combo_format.currentText()
        dl_playlist = self.chk_playlist.isChecked()
        num_playlist = self.chk_numbering.isChecked()
        sync_mode = self.chk_sync.isChecked()

        # Decide whether we are doing a direct LAN server copy (no URL needed) or URL download
        src_data = self.combo_server_source.currentData() if self._has_server_configured() else None
        use_url_mode = self._url_visible or not self._has_server_configured() or (
            isinstance(src_data, dict) and src_data.get("kind") == "url"
        )

        url = ""
        server_playlist: dict[str, Any] | None = None
        server_folder = ""

        if use_url_mode:
            if not self._validate_input_url():
                return
            url = clean_url(self.txt_url.text())
            if fmt_choice in FFMPEG_TRANSCODE_FORMATS and not self._has_ffmpeg:
                self.lbl_url_validation.setText(
                    f"FFmpeg is required for '{fmt_choice}'. Select 'Best Audio (Native / No Re-encode)'."
                )
                self.lbl_url_validation.show()
                return
        else:
            if isinstance(src_data, dict) and src_data.get("kind") == "playlist":
                server_playlist = src_data.get("playlist")
            elif isinstance(src_data, dict) and src_data.get("kind") == "folder":
                server_folder = str(src_data.get("path") or "")
            else:
                self.refresh_server_library(silent=False)
                self.show_transient_status("no server source selected (⌘R refresh · ⌘U URL)")
                return
            self.lbl_url_validation.hide()

        # UI state transitions
        self._transient_timer.stop()
        self._transient_status = ""
        self.progress_bar.setValue(0)
        self.lbl_progress_percent.setText("0.0%")
        self.lbl_progress_status.setText("Connecting to server…" if not url else "Connecting…")
        self.lbl_progress_speed.setText("-- MB/s")
        self.lbl_progress_eta.setText("ETA: --:--")

        self.lbl_meta_text.hide()
        self.lbl_meta_text.setText("")

        # Instantiate background worker
        worker = DownloadWorker(
            url=url,
            output_dir=dest_dir,
            format_choice=fmt_choice,
            download_playlist=dl_playlist,
            number_playlist=num_playlist,
            sync_mode=sync_mode,
            server_url=self.txt_server.text(),
            server_token=self.txt_server_token.text(),
            cookies_browser=self._selected_cookies_browser(),
            cookies_file=self.txt_cookies_file.text(),
            server_playlist=server_playlist,
            server_folder=server_folder,
            parent=self,
        )
        self._active_worker = worker
        worker.progressUpdated.connect(self._on_worker_progress)
        worker.logEmitted.connect(self._append_console_log)
        worker.metadataLoaded.connect(self._on_metadata_loaded)
        worker.downloadFinished.connect(self._on_download_finished)
        worker.finished.connect(lambda w=worker: self._on_worker_thread_finished(w))
        worker.finished.connect(worker.deleteLater)
        worker.start()

    def _on_worker_thread_finished(self, worker: DownloadWorker) -> None:
        if self._active_worker is worker:
            self._active_worker = None

    def cancel_download(self) -> None:
        if self._active_worker and self._active_worker.isRunning():
            self.lbl_progress_status.setText("Cancelling…")
            self._active_worker.cancel()

    def _on_worker_progress(self, percent: float, speed_str: str, eta_str: str, status_msg: str) -> None:
        int_val = int(max(0.0, min(100.0, percent)) * 10)
        self.progress_bar.setValue(int_val)
        self.lbl_progress_percent.setText(f"{percent:.1f}%")

        if speed_str:
            self.lbl_progress_speed.setText(speed_str)
        if eta_str:
            self.lbl_progress_eta.setText(f"ETA: {eta_str}" if not eta_str.startswith("ETA") else eta_str)
        if status_msg:
            self.lbl_progress_status.setText(status_msg)

    def _on_metadata_loaded(self, info: dict) -> None:
        title = info.get("title", "")
        duration = info.get("duration")
        uploader = info.get("uploader") or info.get("channel", "")

        dur_str = ""
        if duration:
            m, s = divmod(int(duration), 60)
            h, m = divmod(m, 60)
            dur_str = f" · {h:02d}:{m:02d}:{s:02d}" if h > 0 else f" · {m:02d}:{s:02d}"

        channel_str = f" · {uploader}" if uploader else ""
        if title:
            self.lbl_meta_text.setText(f"{title}{channel_str}{dur_str}")
            self.lbl_meta_text.show()

    def _on_download_finished(self, success: bool, message: str, target_path: str) -> None:
        worker = self._active_worker
        self._last_completed_target = target_path
        self._transient_timer.stop()
        self._transient_status = ""

        if success:
            saved_url = worker.url if worker is not None else clean_url(self.txt_url.text())
            saved_dir = worker.output_dir if worker is not None else self.txt_path.text().strip()
            saved_fmt = worker.format_choice if worker is not None else self.combo_format.currentText()
            self._save_last_download_state(saved_url, saved_dir, saved_fmt)

            if saved_url:
                self._url_completed = True
                if self._url_visible:
                    self.txt_url.selectAll()
            self.progress_bar.setValue(1000)
            self.lbl_progress_percent.setText("100.0%")
            self._idle_status_text = f"✓ {message}"
            self.lbl_progress_status.setText(self._idle_status_text)
            self.lbl_progress_speed.setText("")
            self.lbl_progress_eta.setText("Finished")
        else:
            self._idle_status_text = f"✕ {message}"
            self.lbl_progress_status.setText(self._idle_status_text)
            self.lbl_progress_speed.setText("")
            self.lbl_progress_eta.setText("")

    # -----------------------------------------------------------------------
    # Console Logs & F1 Shortcuts Reference
    # -----------------------------------------------------------------------
    def toggle_shortcuts_help(self) -> None:
        self._help_expanded = not self._help_expanded
        self.lbl_shortcuts_help.setVisible(self._help_expanded)
        self._adjust_window_height()

    def toggle_console_expanded(self) -> None:
        self._logs_expanded = not self._logs_expanded
        self.txt_console.setVisible(self._logs_expanded)
        self._adjust_window_height()

    def _adjust_window_height(self) -> None:
        target_h = 260
        if self._has_server_configured() and self._url_visible:
            target_h += 46
        if self._server_expanded:
            target_h += 76
        if self._help_expanded:
            target_h += 148
        if self._logs_expanded:
            target_h += 230
        if self.height() < target_h or not (self._help_expanded or self._logs_expanded or self._server_expanded):
            self.resize(self.width(), target_h)

    def _append_console_log(self, level: str, msg: str) -> None:
        timestamp = datetime.datetime.now().strftime("%H:%M:%S")
        prefix = f"[{timestamp}] [{level.upper()}] "
        line = f"{prefix}{msg}"

        self._log_line_count += 1
        self.txt_console.appendPlainText(line)
        self.txt_console.moveCursor(QTextCursor.MoveOperation.End)

    def clear_console_logs(self) -> None:
        self.txt_console.clear()
        self._log_line_count = 0
        self.show_transient_status("logs cleared")

    # -----------------------------------------------------------------------
    # Transient Status Routing (Unified into lbl_progress_status)
    # -----------------------------------------------------------------------
    def show_transient_status(self, msg: str) -> None:
        self._transient_status = msg
        if not (self._active_worker and self._active_worker.isRunning()):
            self.lbl_progress_status.setText(msg)
        self._transient_timer.start(2800)

    def _clear_transient_status(self) -> None:
        self._transient_status = ""
        if not (self._active_worker and self._active_worker.isRunning()):
            self.lbl_progress_status.setText(self._idle_status_text)

    # -----------------------------------------------------------------------
    # Shortcuts & Event Handling
    # -----------------------------------------------------------------------
    def _setup_shortcuts(self) -> None:
        def bind(keys: str, callback: Any) -> None:
            QShortcut(QKeySequence(keys), self, callback)

        bind("F1", self.toggle_shortcuts_help)
        bind("Escape", self._handle_escape)

        bind("Ctrl+U", self.toggle_url_bar)
        bind("Ctrl+R", lambda: self.refresh_server_library(silent=False))
        bind("Ctrl+B", self.browse_destination)
        bind("Ctrl+Shift+B", self.browse_cookies_file)
        bind("Ctrl+O", self.open_destination_folder)
        bind("Ctrl+L", self.toggle_console_expanded)
        bind("Ctrl+K", self.clear_console_logs)
        bind("Ctrl+Shift+L", self.clear_console_logs)

        bind("Ctrl+P", lambda: self.chk_playlist.setChecked(not self.chk_playlist.isChecked()))
        bind("Ctrl+N", self._toggle_numbering_shortcut)
        bind("Ctrl+S", lambda: self.chk_sync.setChecked(not self.chk_sync.isChecked()))
        bind("Ctrl+,", self.toggle_server_config)

        bind("Ctrl+Q", self.close)

    def keyPressEvent(self, a0: QKeyEvent | None) -> None:
        if a0 is not None and a0.key() in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
            if (
                self.txt_server.hasFocus()
                or self.txt_server_token.hasFocus()
                or self.txt_cookies_file.hasFocus()
            ):
                if self._server_expanded:
                    self.toggle_server_config()
                a0.accept()
                return
            source_view = self.combo_server_source.view()
            combo_view = self.combo_format.view()
            cookies_view = self.combo_cookies_browser.view()
            if (
                (source_view is None or not source_view.isVisible())
                and (combo_view is None or not combo_view.isVisible())
                and (cookies_view is None or not cookies_view.isVisible())
            ):
                self.start_download()
                a0.accept()
                return
        super().keyPressEvent(a0)

    def _handle_escape(self) -> None:
        if self._server_expanded:
            self.toggle_server_config()
            return
        if self._help_expanded:
            self.toggle_shortcuts_help()
            return
        if self._logs_expanded:
            self.toggle_console_expanded()
            return
        if self._active_worker and self._active_worker.isRunning():
            self.cancel_download()
            return
        if self._has_server_configured() and self._url_visible:
            self.toggle_url_bar(show=False)
            return
        self.close()

    def changeEvent(self, a0: QEvent | None) -> None:
        if a0 is not None and a0.type() == QEvent.Type.ActivationChange and self.isActiveWindow():
            self._check_clipboard_for_url()
        super().changeEvent(a0)

    def closeEvent(self, a0: QCloseEvent | None) -> None:
        loader = self._library_loader
        if loader is not None and loader.isRunning():
            try:
                loader.libraryLoaded.disconnect()
            except Exception:
                pass
            if not loader.wait(1000):
                loader.terminate()
                loader.wait(300)
        worker = self._active_worker
        if worker is not None and worker.isRunning():
            worker.cancel()
            try:
                worker.progressUpdated.disconnect()
                worker.logEmitted.disconnect()
                worker.metadataLoaded.disconnect()
                worker.downloadFinished.disconnect()
            except Exception:
                pass
            # Wait for any in-progress two-pass rename/rollback to finish before tearing down
            with worker._rename_lock:
                pass
            if not worker.wait(3000):
                worker.terminate()
                worker.wait(500)
        super().closeEvent(a0)


# ---------------------------------------------------------------------------
# Entry Point
# ---------------------------------------------------------------------------
def main() -> None:
    app = QApplication(sys.argv)
    app.setApplicationName("YT-DLP Downloader")
    app.setOrganizationName("Vibe-Coding")
    app.setWindowIcon(load_app_icon())

    window = YtDownloaderWindow()
    window.show()

    # Pre-import yt_dlp in background right after the window paints
    QTimer.singleShot(0, lambda: threading.Thread(target=_get_yt_dlp, daemon=True).start())

    sys.exit(app.exec())


if __name__ == "__main__":
    main()
