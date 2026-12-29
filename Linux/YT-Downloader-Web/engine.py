#!/usr/bin/env python3
"""
Headless yt-dlp download & Smart Playlist Sync engine (zero GUI dependencies).

Designed to power a LAN-accessible web server on headless Linux machines while
preserving full feature parity with the desktop YT-Downloader:
- Native yt_dlp Python module with automatic preference for newer standalone zipapps
- Automatic JS runtime discovery (deno, node, bun, quickjs) + ejs:github
- Mandatory author/artist metadata embedding via FFmpegMetadata
- Smart Playlist Sync (3-pass matching, Trash-first pruning, 2-pass collision-safe
  renaming with rollback, selective missing-track download, skip unavailable items)
- Thread-safe live state and Server-Sent Events (SSE) log/progress pub-sub
"""

from __future__ import annotations

import importlib.util
import json
import os
import queue
import re
import shutil
import subprocess
import sys
import threading
import time
import unicodedata
import urllib.parse
import uuid
import zipfile
from collections import deque
from datetime import datetime
from pathlib import Path
from typing import Any, Callable


_YT_DLP_LOCK = threading.Lock()


# ---------------------------------------------------------------------------
# yt-dlp Version Selection & JS Runtime Discovery
# ---------------------------------------------------------------------------
def _parse_version_tuple(version_str: str) -> tuple[int, ...]:
    nums = re.findall(r"\d+", version_str)
    return tuple(int(n) for n in nums) if nums else (0,)


def _read_installed_ytdlp_version() -> tuple[int, ...] | None:
    try:
        spec = importlib.util.find_spec("yt_dlp.version")
        if spec and spec.origin and Path(spec.origin).is_file():
            text = Path(spec.origin).read_text(encoding="utf-8", errors="ignore")
            m = re.search(r"__version__\s*=\s*['\"]([^'\"]+)['\"]", text)
            if m:
                return _parse_version_tuple(m.group(1))
    except Exception:
        pass
    return None


def _read_zipapp_ytdlp_version(candidate: Path) -> tuple[int, ...] | None:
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
    """Prefer a newer standalone yt-dlp zipapp over an older distro package."""
    pkg_ver = _read_installed_ytdlp_version() or (0,)
    best_ver = pkg_ver
    best_zip: Path | None = None

    candidates: list[Path] = []
    which_bin = shutil.which("yt-dlp")
    if which_bin:
        candidates.append(Path(which_bin))
    candidates.extend([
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
    """Lazy-import the newest available yt_dlp."""
    with _YT_DLP_LOCK:
        if "yt_dlp" not in sys.modules:
            _prefer_newest_yt_dlp_on_sys_path()
        import yt_dlp  # type: ignore[import-not-found,reportMissingImports]
        from yt_dlp.utils import DownloadCancelled  # type: ignore[import-not-found,reportMissingImports]
        return yt_dlp, DownloadCancelled


def detect_js_runtimes() -> dict[str, dict[str, str]]:
    """Discover installed JS runtimes even under minimal systemd/service PATHs."""
    runtimes: dict[str, dict[str, str]] = {}
    search_table: list[tuple[str, list[Path | None]]] = [
        ("deno", [
            Path(p) if (p := shutil.which("deno")) else None,
            Path.home() / ".deno" / "bin" / "deno",
            Path.home() / ".local" / "bin" / "deno",
            Path("/usr/local/bin/deno"),
        ]),
        ("node", [
            Path(p) if (p := shutil.which("node")) else None,
            Path("/usr/bin/node"),
            Path("/usr/local/bin/node"),
        ]),
        ("bun", [
            Path(p) if (p := shutil.which("bun")) else None,
            Path.home() / ".bun" / "bin" / "bun",
            Path.home() / ".local" / "bin" / "bun",
        ]),
        ("quickjs", [
            Path(p) if (p := shutil.which("qjs")) else None,
            Path(p) if (p := shutil.which("quickjs")) else None,
        ]),
    ]
    for name, paths in search_table:
        for cand in paths:
            if cand is not None and cand.is_file() and os.access(cand, os.X_OK):
                runtimes[name] = {"path": str(cand)}
                break
    return runtimes


# ---------------------------------------------------------------------------
# Constants & Normalization Helpers
# ---------------------------------------------------------------------------
DEFAULT_DESTINATION = str(Path.home() / "Music")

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

SUPPORTED_EXTENSIONS = {".mp3", ".m4a", ".opus", ".flac", ".webm", ".ogg", ".wav", ".mp4", ".mkv"}

ANSI_ESCAPE_RE = re.compile(r"\x1B(?:[@-Z\\-_]|\[[0-?]*[ -/]*[@-~])")


def strip_ansi(text: str) -> str:
    return ANSI_ESCAPE_RE.sub("", text)


def normalize_title(title: str) -> str:
    t = title.replace("ㅣ", " ")
    t = re.sub(r"^\d+\s*[-._\s]*", "", t)
    t = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", t)
    t = unicodedata.normalize("NFKC", t).lower()
    return re.sub(r"[^\w]|_", "", t)


def get_title_core_tokens(norm_title: str) -> str:
    t = norm_title
    for stop in (
        "featuring",
        "feat",
        "ft",
        "official",
        "musicvideo",
        "video",
        "lyrics",
        "cover",
        "mv",
        "remix",
    ):
        t = t.replace(stop, "")
    return t


def get_primary_title(title: str) -> str:
    t = re.sub(r"^\d+\s*[-._\s]*", "", title)
    t = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", t)
    part = re.split(r"[\(\[【\|ㅣ/／⧸]", t)[0].strip()
    return normalize_title(part)


def compress_indices(indices: list[int]) -> str:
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
            ranges.append(str(start) if start == prev else f"{start}-{prev}")
            start = x
            prev = x
    ranges.append(str(start) if start == prev else f"{start}-{prev}")
    return ",".join(ranges)


def get_default_config_path() -> Path:
    config_home = Path(os.environ.get("XDG_CONFIG_HOME") or (Path.home() / ".config"))
    return config_home / "yt-dlp-downloader-web" / "state.json"


def load_app_state(config_path: Path) -> dict[str, Any]:
    try:
        if not config_path.is_file():
            return {}
        data = json.loads(config_path.read_text(encoding="utf-8"))
        if not isinstance(data, dict):
            return {}
        return data
    except Exception:
        return {}


def save_app_state(config_path: Path, state: dict[str, Any]) -> None:
    try:
        config_path.parent.mkdir(parents=True, exist_ok=True)
        tmp_path = config_path.with_suffix(".tmp")
        tmp_path.write_text(json.dumps(state, indent=2, ensure_ascii=False), encoding="utf-8")
        tmp_path.replace(config_path)
    except Exception:
        pass


def check_ffmpeg_available() -> tuple[bool, str]:
    ffmpeg_bin = shutil.which("ffmpeg")
    ffprobe_bin = shutil.which("ffprobe")
    if ffmpeg_bin and ffprobe_bin:
        return True, f"ffmpeg available: {ffmpeg_bin}"
    if ffmpeg_bin:
        return False, "ffmpeg found, but ffprobe is missing from PATH"
    return False, "ffmpeg not found on PATH. Audio conversion (MP3/FLAC) and muxing require ffmpeg."


def clean_url(url: str) -> str:
    return url.strip().strip('"').strip("'").strip()


def is_valid_url(url: str) -> bool:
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


def normalize_playlist_url(url: str) -> str:
    url = clean_url(url)
    try:
        p = urllib.parse.urlparse(url)
        host = (p.hostname or "").lower()
        is_yt = host in ("youtube.com", "www.youtube.com", "m.youtube.com", "music.youtube.com", "youtu.be")
        if is_yt and p.path != "/playlist":
            qs = urllib.parse.parse_qs(p.query)
            list_id = (qs.get("list") or [None])[0]
            if list_id and not list_id.startswith("RD"):
                return f"https://www.youtube.com/playlist?list={list_id}"
    except Exception:
        pass
    return url


def move_to_trash_headless(path: Path) -> bool:
    """
    Attempt to move a file to FreeDesktop Trash without Qt/GUI dependencies.
    Tries `gio trash` first, then XDG Trash on the same filesystem, returning False
    if Trash is unavailable (caller should fall back to unlink).
    """
    gio_bin = shutil.which("gio")
    if gio_bin:
        try:
            res = subprocess.run(
                [gio_bin, "trash", str(path)],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=10,
                check=False,
            )
            if res.returncode == 0 and not path.exists():
                return True
        except Exception:
            pass

    try:
        data_home = Path(os.environ.get("XDG_DATA_HOME") or (Path.home() / ".local" / "share"))
        trash_files = data_home / "Trash" / "files"
        trash_info = data_home / "Trash" / "info"
        trash_files.mkdir(parents=True, exist_ok=True)
        trash_info.mkdir(parents=True, exist_ok=True)

        # Only rename into XDG Trash if on the same device to avoid expensive cross-fs copies
        if os.stat(path).st_dev != os.stat(trash_files).st_dev:
            return False

        target_name = path.name
        candidate = trash_files / target_name
        suffix = 1
        while candidate.exists():
            candidate = trash_files / f"{path.stem}.{suffix}{path.suffix}"
            suffix += 1

        info_file = trash_info / f"{candidate.name}.trashinfo"
        encoded_orig = urllib.parse.quote(str(path.resolve()), safe="/")
        del_date = datetime.now().strftime("%Y-%m-%dT%H:%M:%S")
        info_file.write_text(
            f"[Trash Info]\nPath={encoded_orig}\nDeletionDate={del_date}\n",
            encoding="utf-8",
        )
        path.rename(candidate)
        return True
    except Exception:
        return False


# ---------------------------------------------------------------------------
# YouTube Cookies Helpers (Browser & Netscape cookies.txt)
# ---------------------------------------------------------------------------
COOKIE_BROWSER_OPTIONS: list[tuple[str, str]] = [
    ("Off (no browser cookies)", "none"),
    ("Auto-detect installed browser", "auto"),
    ("Firefox", "firefox"),
    ("Chrome", "chrome"),
    ("Chromium", "chromium"),
    ("Brave", "brave"),
    ("Edge", "edge"),
    ("Vivaldi", "vivaldi"),
    ("Opera", "opera"),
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
    """Parse browser spec (e.g. 'firefox', 'chrome:Profile 1') for yt-dlp cookiesfrombrowser."""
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
    Find installed Linux browser profiles that have a cookies database on disk.
    Returns list of (display_label, ytdlp_browser_type, profile_dir_path), covering
    native, Snap, and Flatpak installs (including Zen, LibreWolf, Waterfox, Floorp,
    and multi-profile Chrome/Brave/Chromium).
    """
    home = Path.home()
    browser_roots: list[tuple[str, str, list[Path], str]] = [
        (
            "firefox",
            "firefox",
            [
                home / ".mozilla" / "firefox",
                home / "snap" / "firefox" / "common" / ".mozilla" / "firefox",
                home / ".var" / "app" / "org.mozilla.firefox" / ".mozilla" / "firefox",
                home / ".var" / "app" / "org.mozilla.firefox" / "config" / "mozilla" / "firefox",
            ],
            "cookies.sqlite",
        ),
        (
            "zen",
            "firefox",
            [
                home / ".zen",
                home / ".var" / "app" / "app.zen_browser.zen" / ".zen",
            ],
            "cookies.sqlite",
        ),
        (
            "librewolf",
            "firefox",
            [
                home / ".librewolf",
                home / ".var" / "app" / "io.gitlab.librewolf-community" / ".librewolf",
            ],
            "cookies.sqlite",
        ),
        (
            "waterfox",
            "firefox",
            [
                home / ".waterfox",
                home / ".var" / "app" / "net.waterfox.waterfox" / ".waterfox",
            ],
            "cookies.sqlite",
        ),
        (
            "floorp",
            "firefox",
            [
                home / ".floorp",
                home / ".var" / "app" / "one.ablaze.floorp" / ".floorp",
            ],
            "cookies.sqlite",
        ),
        (
            "brave",
            "brave",
            [
                home / ".config" / "BraveSoftware" / "Brave-Browser",
                home / "snap" / "brave" / "current" / ".config" / "BraveSoftware" / "Brave-Browser",
                home / ".var" / "app" / "com.brave.Browser" / "config" / "BraveSoftware" / "Brave-Browser",
            ],
            "Cookies",
        ),
        (
            "chrome",
            "chrome",
            [
                home / ".config" / "google-chrome",
                home / ".config" / "google-chrome-beta",
                home / ".config" / "google-chrome-unstable",
                home / ".var" / "app" / "com.google.Chrome" / "config" / "google-chrome",
                home / ".var" / "app" / "com.google.ChromeDev" / "config" / "google-chrome-unstable",
            ],
            "Cookies",
        ),
        (
            "chromium",
            "chromium",
            [
                home / ".config" / "chromium",
                home / "snap" / "chromium" / "common" / "chromium",
                home / ".var" / "app" / "org.chromium.Chromium" / "config" / "chromium",
                home / ".var" / "app" / "io.github.ungoogled_software.ungoogled_chromium" / "config" / "chromium",
            ],
            "Cookies",
        ),
        ("vivaldi", "vivaldi", [home / ".config" / "vivaldi"], "Cookies"),
        ("edge", "edge", [home / ".config" / "microsoft-edge"], "Cookies"),
        ("opera", "opera", [home / ".config" / "opera"], "Cookies"),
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


def validate_netscape_cookies_text(text: str) -> tuple[bool, int, int, str]:
    """
    Validate Netscape HTTP Cookie File text.
    Returns (valid, total_cookies, youtube_cookies, error_message).
    """
    if not text or not text.strip():
        return False, 0, 0, "Cookies file is empty."

    total = 0
    yt_count = 0
    for raw_line in text.splitlines():
        line = raw_line.strip()
        if not line:
            continue
        if line.startswith("#HttpOnly_"):
            line = line[len("#HttpOnly_"):]
        elif line.startswith("#"):
            continue
        cols = line.split("\t")
        if len(cols) >= 7:
            total += 1
            domain = cols[0].lower()
            if "youtube.com" in domain or "youtu.be" in domain:
                yt_count += 1

    if total == 0:
        return (
            False,
            0,
            0,
            "No valid Netscape cookie entries found. Export cookies in Netscape cookies.txt format.",
        )
    return True, total, yt_count, ""


def inspect_cookies_file(path: Path) -> tuple[bool, int, int]:
    """Return (exists, total_cookie_count, youtube_cookie_count) without exposing secrets."""
    try:
        if not path.is_file():
            return False, 0, 0
        text = path.read_text(encoding="utf-8", errors="ignore")
        _, total, yt_count, _ = validate_netscape_cookies_text(text)
        return True, total, yt_count
    except Exception:
        return False, 0, 0


def resolve_ytdlp_cookie_options(
    yt_dlp: Any,
    cookies_browser: str,
    cookies_file: str,
    log_cb: Callable[[str, str], None] | None = None,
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


# ---------------------------------------------------------------------------
# Headless yt-dlp Logger
# ---------------------------------------------------------------------------
class HeadlessYtDlpLogger:
    """Redirects yt-dlp log callbacks into the engine's event stream."""

    def __init__(self, emit_log: Callable[[str, str], None]) -> None:
        self._emit_log = emit_log
        self.errors: list[str] = []

    def debug(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self._emit_log("debug", clean)

    def info(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self._emit_log("info", clean)

    def warning(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self._emit_log("warning", clean)

    def error(self, msg: str) -> None:
        clean = strip_ansi(msg).strip()
        if clean:
            self.errors.append(clean)
            self._emit_log("error", clean)


# ---------------------------------------------------------------------------
# Background Download Job (Pure Python Thread)
# ---------------------------------------------------------------------------
class DownloadJob:
    """
    Executes a single yt-dlp download or Smart Playlist Sync pipeline inside a
    standard Python daemon thread and reports progress/logs via callbacks.
    """

    def __init__(
        self,
        url: str,
        output_dir: str,
        format_choice: str,
        download_playlist: bool,
        number_playlist: bool,
        sync_mode: bool,
        on_progress: Callable[[float, str, str, str], None],
        on_log: Callable[[str, str], None],
        on_metadata: Callable[[dict[str, Any]], None],
        on_finished: Callable[[bool, str, str], None],
        prune_removed: bool = True,
        cookies_browser: str = "",
        cookies_file: str = "",
    ) -> None:
        self.url = clean_url(url)
        self.output_dir = output_dir
        self.format_choice = format_choice
        self.download_playlist = download_playlist
        self.number_playlist = number_playlist
        self.sync_mode = sync_mode
        self.prune_removed = prune_removed
        self.cookies_browser = (cookies_browser or "").strip()
        self.cookies_file = (cookies_file or "").strip()
        self._cookie_opts_resolved = False
        self._cookie_opts: dict[str, Any] = {}

        self._on_progress = on_progress
        self._on_log = on_log
        self._on_metadata = on_metadata
        self._on_finished = on_finished

        self._is_cancelled = False
        self._last_filename: str | None = None
        self._last_progress_emit: float = 0.0
        self._title: str = ""
        self._thread: threading.Thread | None = None

    def _get_cookie_opts(self, yt_dlp: Any) -> dict[str, Any]:
        if not self._cookie_opts_resolved:
            self._cookie_opts = resolve_ytdlp_cookie_options(
                yt_dlp,
                self.cookies_browser,
                self.cookies_file,
                log_cb=self._on_log,
            )
            self._cookie_opts_resolved = True
        return dict(self._cookie_opts)

    def _emit_cookie_hint_if_needed(self, errors: list[str]) -> None:
        if any("sign in to confirm" in e.lower() for e in errors):
            self._on_log(
                "warning",
                "[hint] YouTube requested sign-in. Open Manage -> YouTube Cookies to upload cookies.txt or choose a browser.",
            )

    def start(self) -> None:
        self._thread = threading.Thread(target=self.run, name="yt-dlp-job", daemon=True)
        self._thread.start()

    def is_running(self) -> bool:
        return self._thread is not None and self._thread.is_alive()

    def join(self, timeout: float | None = None) -> None:
        if self._thread is not None:
            self._thread.join(timeout=timeout)

    def cancel(self) -> None:
        self._is_cancelled = True

    def _progress_hook(self, d: dict[str, Any]) -> None:
        if self._is_cancelled:
            _, DownloadCancelled = _get_yt_dlp()
            raise DownloadCancelled("Download cancelled by user.")

        status = d.get("status")
        if status == "downloading":
            filename = d.get("filename")
            if filename:
                self._last_filename = filename

            now = time.monotonic()
            if now - self._last_progress_emit < 0.08:
                return
            self._last_progress_emit = now

            downloaded = d.get("downloaded_bytes", 0)
            total = d.get("total_bytes") or d.get("total_bytes_estimate") or 0

            if total > 0:
                percent = (downloaded / total) * 100.0
            else:
                percent_str = strip_ansi(d.get("_percent_str", "")).strip().rstrip("%")
                try:
                    percent = float(percent_str)
                except ValueError:
                    percent = 0.0

            speed_val = d.get("speed")
            if speed_val is not None:
                speed_str = f"{speed_val / (1024 * 1024):.2f} MB/s"
            else:
                speed_str = strip_ansi(d.get("_speed_str", "")).strip() or "-- MB/s"

            eta_val = d.get("eta")
            if eta_val is not None:
                mins, secs = divmod(int(eta_val), 60)
                hours, mins = divmod(mins, 60)
                eta_str = f"{hours:02d}:{mins:02d}:{secs:02d}" if hours > 0 else f"{mins:02d}:{secs:02d}"
            else:
                eta_str = strip_ansi(d.get("_eta_str", "")).strip() or "--:--"

            info_dict = d.get("info_dict") or {}
            pl_idx = info_dict.get("playlist_index") or d.get("playlist_index")
            pl_count = info_dict.get("n_entries") or d.get("playlist_count")

            if pl_idx and pl_count:
                status_msg = f"Downloading item {pl_idx} of {pl_count}…"
            elif pl_idx:
                status_msg = f"Downloading playlist item {pl_idx}…"
            else:
                status_msg = "Downloading media…"

            self._on_progress(percent, speed_str, eta_str, status_msg)

        elif status == "finished":
            filename = d.get("filename")
            if filename:
                self._last_filename = filename
            self._last_progress_emit = time.monotonic()
            self._on_progress(100.0, "", "00:00", "Download complete. Merging / Post-processing…")

    def _postprocessor_hook(self, d: dict[str, Any]) -> None:
        if self._is_cancelled:
            _, DownloadCancelled = _get_yt_dlp()
            raise DownloadCancelled("Download cancelled by user.")

        status = d.get("status")
        pp_name = d.get("postprocessor", "Post-processor")
        if status == "started":
            self._on_progress(100.0, "", "", f"Processing ({pp_name})…")
            self._on_log("info", f"[postprocess] Started {pp_name}")
        elif status == "finished":
            info_dict = d.get("info_dict") or {}
            final_filepath = info_dict.get("filepath") or d.get("filepath")
            if final_filepath:
                self._last_filename = str(final_filepath)
            self._on_progress(100.0, "", "", f"Finished {pp_name}")
            self._on_log("info", f"[postprocess] Finished {pp_name}")

    def _build_ydl_opts(self, dest_path: Path, logger: Any, yt_dlp: Any = None) -> dict[str, Any]:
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

        # Always embed author/artist and track metadata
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
        # Pass B: Full normalized title
        for f in files:
            if f in matched_file_to_item:
                continue
            clean_name = re.sub(r"^\d+\s*[-._\s]*", "", f.stem)
            clean_name_no_id = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]$", "", clean_name)
            clean_norm = normalize_title(clean_name_no_id)
            clean_core = get_title_core_tokens(clean_norm)
            if not clean_norm:
                continue
            for item in playlist_items:
                if item["index"] in matched_item_indices:
                    continue
                if clean_norm in item["norm_titles"]:
                    if len(clean_core) >= 2 or any(ord(c) > 127 for c in clean_norm):
                        matched_file_to_item[f] = item
                        matched_item_indices.add(item["index"])
                        break

        # Pass C: Primary title
        for f in files:
            if f in matched_file_to_item:
                continue
            clean_name = re.sub(r"^\d+\s*[-._\s]*", "", f.stem)
            clean_name_no_id = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]$", "", clean_name)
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

    def _run_sync(
        self,
        dest_path: Path,
        logger: HeadlessYtDlpLogger,
        yt_dlp: Any,
        DownloadCancelled: type[BaseException],
    ) -> None:
        sync_url = normalize_playlist_url(self.url)
        if sync_url != self.url:
            self._on_log("info", f"[sync:1] Normalized video+playlist URL to playlist: {sync_url}")

        self._on_log("info", f"[sync:1] Fetching playlist structure: {sync_url}")
        self._on_progress(0.0, "-- MB/s", "--:--", "Sync: Extracting playlist metadata…")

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
            self._on_log("warning", "[sync] Target is a single video, not a playlist. Proceeding with standard download.")
            self._run_standard_download(dest_path, logger, yt_dlp, DownloadCancelled)
            return

        indexed_entries = [(idx, e) for idx, e in enumerate(entries_raw or [], 1) if e]
        if not indexed_entries:
            raise RuntimeError("Playlist is empty or contains no accessible entries.")

        playlist_title = info.get("title") or "Playlist"
        self._title = playlist_title
        self._on_metadata(info)
        self._on_log("info", f"[sync:1] Loaded '{playlist_title}' with {len(indexed_entries)} track(s).")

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
        self._on_progress(10.0, "-- MB/s", "--:--", "Sync: Scanning local files…")
        local_files = [
            p for p in dest_path.iterdir()
            if p.is_file() and p.suffix.lower() in SUPPORTED_EXTENSIONS and not p.name.startswith("__tmp_sync_")
        ]

        matched_file_to_item: dict[Path, dict[str, Any]] = {}
        matched_item_indices: set[int] = set()
        id_to_item = {item["id"]: item for item in playlist_items if item["id"]}

        # Pass A: Match by YouTube Video ID
        for f in local_files:
            id_matches = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", f.stem)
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

        # Pass B & C: Normalized and Primary Title
        self._match_files_by_title(local_files, playlist_items, matched_file_to_item, matched_item_indices)

        orphans = [f for f in local_files if f not in matched_file_to_item]
        missing_items = [item for item in playlist_items if item["index"] not in matched_item_indices]

        # Conditional localized fallback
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

        self._on_log(
            "info",
            f"[sync:2] Match summary: {len(matched_file_to_item)} matched, {len(orphans)} unlisted/orphan, {len(missing_items)} missing.",
        )

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after local scan.")

        # Step 3: Prune Removed Songs
        if orphans and self.prune_removed:
            self._on_progress(20.0, "-- MB/s", "--:--", f"Sync: Pruning {len(orphans)} unlisted file(s)…")
            for orphan in orphans:
                if self._is_cancelled:
                    raise DownloadCancelled("Sync cancelled during pruning.")
                try:
                    if move_to_trash_headless(orphan):
                        self._on_log("warning", f"[sync:prune] Moved unlisted file to Trash: {orphan.name}")
                    else:
                        orphan.unlink()
                        self._on_log("warning", f"[sync:prune] Deleted unlisted local file: {orphan.name}")
                except Exception as e:
                    self._on_log("error", f"[sync:prune] Could not remove {orphan.name}: {e}")
        elif orphans:
            self._on_log("info", f"[sync:3] Prune disabled — keeping {len(orphans)} unlisted file(s).")
        else:
            self._on_log("info", "[sync:3] No unlisted files to prune.")

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after pruning.")

        # Step 4: Collision-Safe Two-Pass Renaming
        rename_plan: list[tuple[Path, Path, str]] = []
        for f, item in matched_file_to_item.items():
            new_idx = item["index"]
            ext = f.suffix
            clean_name = re.sub(r"^\d+\s*[-._\s]*", "", f.stem)
            clean_name_no_id = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", clean_name)

            if item["id"]:
                title_part = f"{clean_name_no_id} [{item['id']}]"
            else:
                title_part = clean_name_no_id

            target_filename = f"{new_idx:02d} - {title_part}{ext}"
            target_path = f.parent / target_filename
            if f.name != target_filename:
                rename_plan.append((f, target_path, f.name))

        if rename_plan:
            self._on_progress(35.0, "-- MB/s", "--:--", f"Sync: Re-indexing {len(rename_plan)} track(s)…")
            self._on_log("info", f"[sync:4] Re-indexing {len(rename_plan)} file(s) via two-pass collision-safe rename...")

            temp_renames: list[tuple[Path, Path, Path]] = []
            completed_pass2: list[tuple[Path, Path]] = []
            try:
                for current_file, final_target, _old_name in rename_plan:
                    if self._is_cancelled:
                        raise DownloadCancelled("Sync cancelled during re-indexing.")
                    tmp_name = f"__tmp_sync_{uuid.uuid4().hex[:8]}_{current_file.name}"
                    tmp_path = current_file.parent / tmp_name
                    current_file.rename(tmp_path)
                    temp_renames.append((tmp_path, final_target, current_file))

                for tmp_path, final_target, orig_file in temp_renames:
                    if self._is_cancelled:
                        raise DownloadCancelled("Sync cancelled during re-indexing.")
                    tmp_path.rename(final_target)
                    completed_pass2.append((final_target, tmp_path))
                    self._on_log("info", f"[sync:4] Renamed: {orig_file.name} -> {final_target.name}")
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
        else:
            self._on_log("info", "[sync:4] All matched files are already correctly indexed.")

        if self._is_cancelled:
            raise DownloadCancelled("Sync cancelled after re-indexing.")

        # Step 5: Selective Download for Missing Items
        if not missing_items:
            up_to_date_msg = "Playlist is already up to date. Re-indexed existing tracks."
            self._on_log("info", f"[sync:5] {up_to_date_msg}")
            self._on_progress(100.0, "", "00:00", up_to_date_msg)
            self._on_finished(True, up_to_date_msg, str(dest_path))
            return

        missing_indices = [item["index"] for item in missing_items]
        missing_indices_str = compress_indices(missing_indices)
        self._on_log(
            "info",
            f"[sync:5] Downloading {len(missing_items)} missing track(s) (indices: {missing_indices_str})...",
        )
        self._on_progress(40.0, "-- MB/s", "--:--", f"Sync: Downloading {len(missing_items)} missing song(s)…")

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
            self._on_log("warning", f"[sync] {warn_msg}")
            self._on_finished(True, warn_msg, str(dest_path))
            return

        success_msg = f"Playlist synced! {len(missing_items)} missing track(s) downloaded."
        self._on_log("info", f"[sync] {success_msg}")
        self._on_finished(True, success_msg, str(dest_path))

    def _run_standard_download(
        self,
        dest_path: Path,
        logger: HeadlessYtDlpLogger,
        yt_dlp: Any,
        DownloadCancelled: type[BaseException],
    ) -> None:
        target_url = normalize_playlist_url(self.url) if self.download_playlist else self.url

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

        self._on_log("info", f"[init] Target: {target_url}")
        self._on_log("info", f"[format] Profile: {self.format_choice}")
        self._on_log("info", f"[playlist] Download playlist: {self.download_playlist} (numbering: {self.number_playlist})")
        self._on_log("info", f"[destination] Destination: {dest_path}")

        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            if self._is_cancelled:
                raise DownloadCancelled("Cancelled before extraction.")

            self._on_progress(0.0, "-- MB/s", "--:--", "Extracting media metadata…")
            info = ydl.extract_info(target_url, download=False, process=not self.download_playlist)
            if info:
                self._title = info.get("title", "")
                self._on_metadata(info)
                self._on_log("info", f"[meta] Title: {self._title}")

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
                    self._on_log("warning", f"[done] {warn_msg}")
                    final_file = self._last_filename or str(dest_path)
                    self._on_finished(True, warn_msg, final_file)
                    return
            elif ret != 0:
                self._emit_cookie_hint_if_needed(new_errors)
                raise RuntimeError(f"yt-dlp exited with non-zero return code: {ret}")

        final_file = self._last_filename or str(dest_path)
        self._on_finished(True, "Download and processing completed successfully!", final_file)

    def run(self) -> None:
        dest_path = Path(self.output_dir).expanduser()
        try:
            dest_path.mkdir(parents=True, exist_ok=True)
        except Exception as e:
            self._on_log("error", f"Could not create destination directory: {e}")
            self._on_finished(False, f"Cannot create destination path: {e}", "")
            return

        logger = HeadlessYtDlpLogger(self._on_log)
        try:
            yt_dlp, DownloadCancelled = _get_yt_dlp()
        except Exception as e:
            self._on_log("error", f"Failed to import yt_dlp: {e}")
            self._on_finished(False, f"yt-dlp unavailable: {e}", "")
            return

        ytdlp_ver = getattr(getattr(yt_dlp, "version", None), "__version__", "unknown")
        js_names = ", ".join(detect_js_runtimes().keys()) or "none"
        self._on_log("info", f"[engine] yt-dlp {ytdlp_ver} · js-runtimes: {js_names}")

        try:
            if self.sync_mode:
                self._run_sync(dest_path, logger, yt_dlp, DownloadCancelled)
            else:
                self._run_standard_download(dest_path, logger, yt_dlp, DownloadCancelled)
        except DownloadCancelled as e:
            self._on_log("warning", f"[cancelled] {e}")
            self._on_finished(False, "Download cancelled by user.", "")
        except Exception as e:
            err_msg = str(e)
            self._on_log("error", f"[error] {err_msg}")
            self._emit_cookie_hint_if_needed([err_msg, *logger.errors])
            self._on_finished(False, f"Download failed: {err_msg}", "")


# ---------------------------------------------------------------------------
# Stateful Multi-Client Server Controller & SSE Hub
# ---------------------------------------------------------------------------
class DownloadManager:
    """
    Coordinates active download jobs, managed playlists, periodic auto-sync
    scheduling, persisted preferences, log ring buffer, and SSE broadcasting.
    """

    MAX_LOG_LINES = 1000
    MIN_INTERVAL_MINUTES = 5
    MAX_INTERVAL_MINUTES = 10080  # 7 days
    PLAYBACK_PERSIST_INTERVAL_SEC = 10.0
    MAX_PLAYBACK_QUEUE = 1000

    def __init__(
        self,
        config_path: Path | None = None,
        default_dir: str | None = None,
        root_dir: Path | None = None,
        default_cookies_browser: str = "",
        default_cookies_file: str = "",
    ) -> None:
        self._lock = threading.RLock()
        self._config_path = config_path or get_default_config_path()
        self._root_dir = root_dir.resolve() if root_dir is not None else None

        saved = load_app_state(self._config_path)
        saved_settings = saved.get("settings") if isinstance(saved.get("settings"), dict) else {}

        base_default_dir = (
            default_dir
            or str(saved_settings.get("default_dir") or "").strip()
            or str(saved.get("last_output_dir") or "").strip()
            or DEFAULT_DESTINATION
        )
        if self._root_dir is not None:
            base_default_dir = str(self._resolve_allowed_path(base_default_dir, fallback=self._root_dir))

        initial_dir = default_dir or str(saved.get("last_output_dir") or "").strip() or base_default_dir
        if self._root_dir is not None:
            initial_dir = str(self._resolve_allowed_path(initial_dir, fallback=self._root_dir))

        default_fmt = str(saved_settings.get("default_format") or "").strip()
        if default_fmt not in FORMAT_OPTIONS:
            default_fmt = FORMAT_OPTIONS[0]

        initial_fmt = str(saved.get("last_format") or "").strip()
        if initial_fmt not in FORMAT_OPTIONS:
            initial_fmt = default_fmt

        initial_url = clean_url(str(saved.get("last_url") or ""))
        if initial_url and not is_valid_url(initial_url):
            initial_url = ""

        interval_raw = saved_settings.get("interval_minutes", 60)
        try:
            interval_min = int(interval_raw)
        except (TypeError, ValueError):
            interval_min = 60
        interval_min = max(self.MIN_INTERVAL_MINUTES, min(self.MAX_INTERVAL_MINUTES, interval_min))

        init_cookies_browser = (
            (default_cookies_browser or "").strip()
            or str(saved_settings.get("cookies_browser") or "").strip()
            or os.environ.get("YTDLP_COOKIES_BROWSER", "").strip()
            or "none"
        )
        init_cookies_file = (
            (default_cookies_file or "").strip()
            or str(saved_settings.get("cookies_file") or "").strip()
            or os.environ.get("YTDLP_COOKIES_FILE", "").strip()
        )
        # Auto-pick previously uploaded managed cookies.txt if present and no explicit file set
        managed_cookies = self._config_path.parent / "cookies.txt"
        if not init_cookies_file and managed_cookies.is_file():
            init_cookies_file = str(managed_cookies)

        self._settings: dict[str, Any] = {
            "auto_sync_enabled": bool(saved_settings.get("auto_sync_enabled", False)),
            "interval_minutes": interval_min,
            "default_format": default_fmt,
            "default_dir": base_default_dir,
            "cookies_browser": init_cookies_browser,
            "cookies_file": init_cookies_file,
        }

        self._managed_playlists: list[dict[str, Any]] = []
        raw_playlists = saved.get("managed_playlists")
        if isinstance(raw_playlists, list):
            for raw in raw_playlists:
                if not isinstance(raw, dict):
                    continue
                item = self._sanitize_saved_playlist(raw)
                if item is not None:
                    self._managed_playlists.append(item)

        self._playback: dict[str, Any] = self._empty_playback_state()
        raw_playback = saved.get("playback")
        if isinstance(raw_playback, dict):
            try:
                loaded_pb = self._sanitize_playback_payload(raw_playback, strict_paths=False)
                if loaded_pb.get("device_id") or loaded_pb.get("track_path") or loaded_pb.get("track_id"):
                    # Server just booted; mark persisted playback as paused until a client resumes
                    loaded_pb["is_playing"] = False
                    self._playback = loaded_pb
            except Exception:
                pass
        self._last_playback_persist_mono: float = 0.0
        self._playback_dirty: bool = False

        has_ffmpeg, ffmpeg_msg = check_ffmpeg_available()

        self._active_job: DownloadJob | None = None
        self._active_playlist_id: str | None = None
        self._pending_queue: deque[dict[str, Any]] = deque()
        self._logs: deque[dict[str, Any]] = deque(maxlen=self.MAX_LOG_LINES)
        self._log_seq: int = 0
        self._subscribers: set[queue.Queue[tuple[str, dict[str, Any]]]] = set()

        self._stop_event = threading.Event()
        self._sched_wake = threading.Event()
        self._next_auto_sync_ts: float | None = None
        self._recompute_next_schedule_locked()

        self._state: dict[str, Any] = {
            "running": False,
            "percent": 0.0,
            "speed": "-- MB/s",
            "eta": "--:--",
            "status": "Idle",
            "status_kind": "idle",  # idle | active | success | error
            "title": "",
            "last_url": initial_url,
            "last_output_dir": initial_dir,
            "last_format": initial_fmt,
            "download_playlist": True,
            "number_playlist": True,
            "sync_mode": True,
            "ffmpeg_ok": has_ffmpeg,
            "ffmpeg_msg": ffmpeg_msg,
            "js_runtimes": list(detect_js_runtimes().keys()),
            "format_options": list(FORMAT_OPTIONS),
            "ffmpeg_transcode_formats": sorted(FFMPEG_TRANSCODE_FORMATS),
            "root_dir": str(self._root_dir) if self._root_dir else "",
            "active_playlist_id": "",
            "queue_remaining": 0,
            "next_auto_sync_at": self._format_ts(self._next_auto_sync_ts),
        }

        self._append_log("info" if has_ffmpeg else "warning", f"[dependency] {ffmpeg_msg}")

        self._scheduler_thread = threading.Thread(
            target=self._scheduler_loop,
            name="yt-dlp-scheduler",
            daemon=True,
        )
        self._scheduler_thread.start()

    def shutdown(self) -> None:
        self._stop_event.set()
        self._sched_wake.set()
        with self._lock:
            if self._playback_dirty:
                self._persist_locked()
        if self._scheduler_thread.is_alive():
            self._scheduler_thread.join(timeout=2.0)

    @staticmethod
    def _empty_playback_state() -> dict[str, Any]:
        return {
            "device_id": "",
            "device_name": "",
            "track_id": "",
            "track_title": "",
            "track_name": "",
            "track_path": "",
            "playlist_dir": "",
            "playlist_name": "",
            "queue": [],
            "queue_index": 0,
            "position_sec": 0.0,
            "duration_sec": 0.0,
            "is_playing": False,
            "shuffle": False,
            "repeat": "all",
            "updated_at": 0.0,
        }

    def _copy_playback_locked(self) -> dict[str, Any]:
        pb = dict(self._playback)
        pb["queue"] = [dict(item) for item in (self._playback.get("queue") or [])]
        return pb

    def _sanitize_playback_payload(self, raw: dict[str, Any], *, strict_paths: bool) -> dict[str, Any]:
        device_id = str(raw.get("device_id") or "").strip()[:120]
        device_name = str(raw.get("device_name") or "").strip()[:120] or device_id
        track_id = str(raw.get("track_id") or "").strip()[:64]
        track_title = str(raw.get("track_title") or "").strip()[:300]
        track_name = str(raw.get("track_name") or "").strip()[:300]

        raw_track_path = str(raw.get("track_path") or "").strip()
        track_path = ""
        if raw_track_path:
            try:
                track_path = str(self._resolve_allowed_path(raw_track_path))
            except ValueError:
                if strict_paths:
                    raise
                track_path = ""

        raw_playlist_dir = str(raw.get("playlist_dir") or "").strip()
        playlist_dir = ""
        if raw_playlist_dir:
            try:
                playlist_dir = str(self._resolve_allowed_path(raw_playlist_dir))
            except ValueError:
                if strict_paths:
                    raise
                playlist_dir = ""
        elif track_path:
            playlist_dir = str(Path(track_path).parent)

        playlist_name = str(raw.get("playlist_name") or "").strip()[:200]
        if not playlist_name and playlist_dir:
            playlist_name = Path(playlist_dir).name

        queue_out: list[dict[str, Any]] = []
        raw_queue = raw.get("queue")
        if isinstance(raw_queue, list):
            for entry in raw_queue[: self.MAX_PLAYBACK_QUEUE]:
                if not isinstance(entry, dict):
                    continue
                q_path_raw = str(entry.get("path") or "").strip()
                q_path = ""
                if q_path_raw:
                    try:
                        q_path = str(self._resolve_allowed_path(q_path_raw))
                    except ValueError:
                        if strict_paths:
                            raise
                        continue
                q_name = str(entry.get("name") or (Path(q_path).name if q_path else "")).strip()[:300]
                q_title = str(entry.get("title") or "").strip()[:300]
                q_tid = str(entry.get("track_id") or entry.get("video_id") or "").strip()[:64]
                if not q_tid and q_name:
                    m_id = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", Path(q_name).stem)
                    if m_id:
                        q_tid = m_id[-1]
                if not q_title and q_name:
                    q_title = re.sub(r"^\d+\s*[-._\s]*", "", Path(q_name).stem)
                    q_title = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", q_title).strip() or Path(q_name).stem
                idx_val = entry.get("index")
                q_idx = int(idx_val) if isinstance(idx_val, (int, float)) and int(idx_val) > 0 else None
                if not (q_path or q_name or q_tid):
                    continue
                queue_out.append({
                    "path": q_path,
                    "name": q_name,
                    "title": q_title,
                    "track_id": q_tid,
                    "index": q_idx,
                })

        try:
            queue_index = int(raw.get("queue_index", 0))
        except (TypeError, ValueError):
            queue_index = 0
        if queue_out:
            queue_index = max(0, min(len(queue_out) - 1, queue_index))
        else:
            queue_index = max(0, queue_index)

        try:
            position_sec = max(0.0, float(raw.get("position_sec", 0.0) or 0.0))
        except (TypeError, ValueError):
            position_sec = 0.0
        try:
            duration_sec = max(0.0, float(raw.get("duration_sec", 0.0) or 0.0))
        except (TypeError, ValueError):
            duration_sec = 0.0

        repeat_raw = str(raw.get("repeat") or "all").strip().lower()
        if repeat_raw not in ("off", "all", "one"):
            repeat_raw = "all"

        try:
            updated_at = float(raw.get("updated_at") or 0.0)
        except (TypeError, ValueError):
            updated_at = 0.0
        if updated_at <= 0.0:
            updated_at = time.time()

        if not track_name and track_path:
            track_name = Path(track_path).name
        if not track_id and track_name:
            m_id = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", Path(track_name).stem)
            if m_id:
                track_id = m_id[-1]
        if not track_title and track_name:
            clean_t = re.sub(r"^\d+\s*[-._\s]*", "", Path(track_name).stem)
            track_title = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", clean_t).strip() or Path(track_name).stem

        return {
            "device_id": device_id,
            "device_name": device_name,
            "track_id": track_id,
            "track_title": track_title,
            "track_name": track_name,
            "track_path": track_path,
            "playlist_dir": playlist_dir,
            "playlist_name": playlist_name,
            "queue": queue_out,
            "queue_index": queue_index,
            "position_sec": round(position_sec, 2),
            "duration_sec": round(duration_sec, 2),
            "is_playing": bool(raw.get("is_playing", False)),
            "shuffle": bool(raw.get("shuffle", False)),
            "repeat": repeat_raw,
            "updated_at": round(updated_at, 3),
        }

    def get_playback_state(self) -> dict[str, Any]:
        with self._lock:
            return self._copy_playback_locked()

    def update_playback_state(self, payload: dict[str, Any]) -> tuple[bool, str, dict[str, Any] | None]:
        if not isinstance(payload, dict):
            return False, "Playback payload must be a JSON object.", None

        command_in = str(payload.get("command") or "").strip().lower()
        target_dev = str(payload.get("command_target_device_id") or "").strip()

        # Lightweight remote pause command without replacing track metadata
        if command_in == "pause" and not payload.get("track_path") and not payload.get("track_id"):
            with self._lock:
                if not target_dev:
                    target_dev = str(self._playback.get("device_id") or "")
                if target_dev and self._playback.get("device_id") == target_dev:
                    self._playback["is_playing"] = False
                    self._playback["updated_at"] = round(time.time(), 3)
                    self._persist_locked()
                event_payload = self._copy_playback_locked()
                event_payload["command"] = "pause"
                event_payload["command_target_device_id"] = target_dev
            self._broadcast("playback", event_payload)
            return True, "Pause command sent.", event_payload

        device_id = str(payload.get("device_id") or "").strip()
        if not device_id:
            return False, "device_id is required.", None

        try:
            sanitized = self._sanitize_playback_payload(payload, strict_paths=True)
        except ValueError as e:
            return False, str(e), None

        takeover = bool(payload.get("takeover", False))
        force_persist = bool(payload.get("force_persist", False))
        now_server = round(time.time(), 3)
        # Keep server clock monotonic so devices with slight clock skew don't fight
        sanitized["updated_at"] = now_server

        with self._lock:
            prev = self._playback
            prev_dev = str(prev.get("device_id") or "")
            prev_playing = bool(prev.get("is_playing", False))

            # If a non-playing stale update comes from another device while current device is playing, ignore unless takeover
            if (
                prev_dev
                and prev_dev != device_id
                and prev_playing
                and not sanitized["is_playing"]
                and not takeover
            ):
                return True, "Ignored inactive update while another device is playing.", self._copy_playback_locked()

            # Preserve existing queue if client sent a lightweight position tick omitting queue for same playlist
            if (
                not sanitized["queue"]
                and prev.get("queue")
                and (
                    (sanitized["playlist_dir"] and sanitized["playlist_dir"] == prev.get("playlist_dir"))
                    or (sanitized["track_path"] and sanitized["track_path"] == prev.get("track_path"))
                )
            ):
                sanitized["queue"] = [dict(x) for x in prev["queue"]]
                if sanitized["queue_index"] >= len(sanitized["queue"]):
                    sanitized["queue_index"] = min(int(prev.get("queue_index", 0)), len(sanitized["queue"]) - 1)

            significant = (
                force_persist
                or takeover
                or prev_dev != device_id
                or prev.get("track_path") != sanitized["track_path"]
                or prev.get("track_id") != sanitized["track_id"]
                or prev_playing != sanitized["is_playing"]
                or prev.get("shuffle") != sanitized["shuffle"]
                or prev.get("repeat") != sanitized["repeat"]
                or len(prev.get("queue") or []) != len(sanitized["queue"])
                or abs(float(prev.get("position_sec") or 0.0) - sanitized["position_sec"]) > 15.0
            )

            self._playback = sanitized
            self._playback_dirty = True

            now_mono = time.monotonic()
            if significant or (now_mono - self._last_playback_persist_mono) >= self.PLAYBACK_PERSIST_INTERVAL_SEC:
                self._persist_locked()

            event_payload = self._copy_playback_locked()
            if prev_dev and prev_dev != device_id and (takeover or (sanitized["is_playing"] and prev_playing)):
                event_payload["command"] = "pause"
                event_payload["command_target_device_id"] = prev_dev
            else:
                event_payload["command"] = ""
                event_payload["command_target_device_id"] = ""

        self._broadcast("playback", event_payload)
        return True, "Playback state updated.", event_payload

    def _sanitize_saved_playlist(self, raw: dict[str, Any]) -> dict[str, Any] | None:
        url = clean_url(str(raw.get("url") or ""))
        out_dir = str(raw.get("output_dir") or "").strip()
        if not url or not is_valid_url(url) or not out_dir:
            return None
        try:
            resolved_dir = str(self._resolve_allowed_path(out_dir))
        except ValueError:
            return None
        fmt = str(raw.get("format_choice") or "").strip()
        if fmt not in FORMAT_OPTIONS:
            fmt = self._settings["default_format"]
        pid = str(raw.get("id") or "").strip() or uuid.uuid4().hex[:8]
        name = str(raw.get("name") or "").strip() or Path(resolved_dir).name or "Playlist"
        return {
            "id": pid,
            "name": name,
            "url": url,
            "output_dir": resolved_dir,
            "format_choice": fmt,
            "prune_removed": bool(raw.get("prune_removed", True)),
            "enabled": bool(raw.get("enabled", True)),
            "last_synced_at": str(raw.get("last_synced_at") or ""),
            "last_status": str(raw.get("last_status") or ""),
            "last_ok": raw.get("last_ok") if isinstance(raw.get("last_ok"), bool) else None,
        }

    @staticmethod
    def _format_ts(epoch_ts: float | None) -> str:
        if epoch_ts is None:
            return ""
        return datetime.fromtimestamp(epoch_ts).strftime("%Y-%m-%d %H:%M:%S")

    def _persist_locked(self) -> None:
        self._last_playback_persist_mono = time.monotonic()
        self._playback_dirty = False
        save_app_state(
            self._config_path,
            {
                "last_output_dir": self._state["last_output_dir"],
                "last_url": self._state["last_url"],
                "last_format": self._state["last_format"],
                "settings": dict(self._settings),
                "managed_playlists": [dict(p) for p in self._managed_playlists],
                "playback": self._copy_playback_locked(),
            },
        )

    def _managed_cookies_path(self) -> Path:
        return self._config_path.parent / "cookies.txt"

    def _build_cookies_info_locked(self) -> dict[str, Any]:
        c_file = str(self._settings.get("cookies_file") or "").strip()
        c_browser = str(self._settings.get("cookies_browser") or "none").strip() or "none"
        file_exists = False
        total_count = 0
        yt_count = 0
        file_name = ""
        managed_upload = False

        if c_file:
            p = Path(c_file).expanduser()
            file_name = p.name
            try:
                managed_upload = p.resolve() == self._managed_cookies_path().resolve()
            except Exception:
                managed_upload = False
            file_exists, total_count, yt_count = inspect_cookies_file(p)

        if file_exists:
            active = True
            mode = "file"
        elif c_browser.lower() not in ("", "none", "off"):
            active = True
            mode = "browser"
        else:
            active = False
            mode = "none"

        return {
            "active": active,
            "mode": mode,
            "browser": c_browser,
            "file_path": c_file,
            "file_name": file_name,
            "file_exists": file_exists,
            "managed_upload": managed_upload,
            "total_cookie_count": total_count,
            "yt_cookie_count": yt_count,
            "browser_options": [{"label": lbl, "value": val} for lbl, val in COOKIE_BROWSER_OPTIONS],
        }

    def _build_state_payload_locked(self) -> dict[str, Any]:
        payload = dict(self._state)
        payload["settings"] = dict(self._settings)
        payload["cookies_info"] = self._build_cookies_info_locked()
        payload["managed_playlists"] = [dict(p) for p in self._managed_playlists]
        payload["active_playlist_id"] = self._active_playlist_id or ""
        payload["queue_remaining"] = len(self._pending_queue)
        payload["next_auto_sync_at"] = self._format_ts(self._next_auto_sync_ts)
        return payload

    def _recompute_next_schedule_locked(self) -> None:
        has_enabled = any(p.get("enabled") for p in self._managed_playlists)
        if self._settings["auto_sync_enabled"] and has_enabled:
            self._next_auto_sync_ts = time.time() + (self._settings["interval_minutes"] * 60)
        else:
            self._next_auto_sync_ts = None

    def _scheduler_loop(self) -> None:
        while not self._stop_event.is_set():
            with self._lock:
                enabled = bool(self._settings["auto_sync_enabled"])
                has_playlists = any(p.get("enabled") for p in self._managed_playlists)
                next_ts = self._next_auto_sync_ts
                running = self._active_job is not None and self._active_job.is_running()

            if not enabled or not has_playlists or next_ts is None:
                self._sched_wake.wait(timeout=30.0)
                self._sched_wake.clear()
                continue

            remaining = next_ts - time.time()
            if remaining > 0:
                self._sched_wake.wait(timeout=min(remaining, 30.0))
                self._sched_wake.clear()
                continue

            if running:
                self._sched_wake.wait(timeout=5.0)
                self._sched_wake.clear()
                continue

            # Due now: trigger batch sync of all enabled managed playlists
            self.sync_managed_playlists(all_enabled=True, trigger="auto")
            with self._lock:
                self._recompute_next_schedule_locked()
                snapshot_state = self._build_state_payload_locked()
            self._broadcast("state", snapshot_state)

    # -------------------------------------------------------------------
    # Path Sandboxing Helper (Optional --root-dir confinement)
    # -------------------------------------------------------------------
    def _resolve_allowed_path(self, raw_path: str, fallback: Path | None = None) -> Path:
        expanded = Path(raw_path).expanduser()
        try:
            resolved = expanded.resolve()
        except Exception:
            resolved = expanded
        if self._root_dir is not None:
            if resolved != self._root_dir and self._root_dir not in resolved.parents:
                if fallback is not None:
                    return fallback
                raise ValueError(f"Path must stay within root directory: {self._root_dir}")
        return resolved

    # -------------------------------------------------------------------
    # SSE Pub/Sub
    # -------------------------------------------------------------------
    def subscribe(self) -> queue.Queue[tuple[str, dict[str, Any]]]:
        q: queue.Queue[tuple[str, dict[str, Any]]] = queue.Queue(maxsize=256)
        with self._lock:
            self._subscribers.add(q)
        return q

    def unsubscribe(self, q: queue.Queue[tuple[str, dict[str, Any]]]) -> None:
        with self._lock:
            self._subscribers.discard(q)

    def _broadcast(self, event_name: str, payload: dict[str, Any]) -> None:
        with self._lock:
            subs = list(self._subscribers)
        dead: list[queue.Queue[tuple[str, dict[str, Any]]]] = []
        for q in subs:
            try:
                q.put_nowait((event_name, payload))
            except queue.Full:
                try:
                    q.get_nowait()
                    q.put_nowait((event_name, payload))
                except Exception:
                    dead.append(q)
        if dead:
            with self._lock:
                for q in dead:
                    self._subscribers.discard(q)

    def _append_log(self, level: str, text: str) -> None:
        ts = datetime.now().strftime("%H:%M:%S")
        with self._lock:
            self._log_seq += 1
            entry = {
                "seq": self._log_seq,
                "ts": ts,
                "level": level,
                "text": text,
            }
            self._logs.append(entry)
        self._broadcast("log", entry)

    # -------------------------------------------------------------------
    # State Snapshot & Controls
    # -------------------------------------------------------------------
    def get_snapshot(self) -> dict[str, Any]:
        with self._lock:
            return {
                "state": self._build_state_payload_locked(),
                "logs": list(self._logs),
                "playback": self._copy_playback_locked(),
            }

    def clear_logs(self) -> None:
        with self._lock:
            self._logs.clear()
        self._broadcast("logs_cleared", {})

    def _launch_job_locked(
        self,
        *,
        url: str,
        output_dir: str,
        format_choice: str,
        download_playlist: bool,
        number_playlist: bool,
        sync_mode: bool,
        prune_removed: bool = True,
        playlist_id: str | None = None,
    ) -> DownloadJob:
        has_ffmpeg, ffmpeg_msg = check_ffmpeg_available()
        self._active_playlist_id = playlist_id
        self._state.update({
            "running": True,
            "percent": 0.0,
            "speed": "-- MB/s",
            "eta": "--:--",
            "status": "Connecting…",
            "status_kind": "active",
            "title": "",
            "last_url": url,
            "last_output_dir": output_dir,
            "last_format": format_choice,
            "download_playlist": download_playlist,
            "number_playlist": number_playlist,
            "sync_mode": sync_mode,
            "ffmpeg_ok": has_ffmpeg,
            "ffmpeg_msg": ffmpeg_msg,
        })

        job = DownloadJob(
            url=url,
            output_dir=output_dir,
            format_choice=format_choice,
            download_playlist=download_playlist,
            number_playlist=number_playlist,
            sync_mode=sync_mode,
            prune_removed=prune_removed,
            cookies_browser=str(self._settings.get("cookies_browser") or ""),
            cookies_file=str(self._settings.get("cookies_file") or ""),
            on_progress=self._on_job_progress,
            on_log=self._append_log,
            on_metadata=self._on_job_metadata,
            on_finished=self._on_job_finished,
        )
        self._active_job = job
        return job

    def start_download(
        self,
        url: str,
        output_dir: str,
        format_choice: str,
        download_playlist: bool = True,
        number_playlist: bool = True,
        sync_mode: bool = True,
    ) -> tuple[bool, str]:
        cleaned_url = clean_url(url)
        if not cleaned_url:
            return False, "Please enter a media URL."
        if not is_valid_url(cleaned_url):
            return False, "Invalid URL format. Expected http:// or https://..."

        dest_raw = (output_dir or "").strip()
        if not dest_raw:
            return False, "Please specify a destination folder."

        try:
            dest_resolved = self._resolve_allowed_path(dest_raw)
        except ValueError as e:
            return False, str(e)

        if format_choice not in FORMAT_OPTIONS:
            return False, f"Unsupported format profile: {format_choice}"

        has_ffmpeg, _ = check_ffmpeg_available()
        if format_choice in FFMPEG_TRANSCODE_FORMATS and not has_ffmpeg:
            return False, f"FFmpeg is required for '{format_choice}'. Select 'Best Audio (Native / No Re-encode)'."

        if sync_mode:
            download_playlist = True
            number_playlist = True

        with self._lock:
            if self._active_job is not None and self._active_job.is_running():
                return False, "A download is already in progress."

            job = self._launch_job_locked(
                url=cleaned_url,
                output_dir=str(dest_resolved),
                format_choice=format_choice,
                download_playlist=download_playlist,
                number_playlist=number_playlist,
                sync_mode=sync_mode,
                prune_removed=True,
                playlist_id=None,
            )
            snapshot_state = self._build_state_payload_locked()

        self._broadcast("state", snapshot_state)
        job.start()
        return True, "Download started."

    def cancel_download(self) -> tuple[bool, str]:
        with self._lock:
            cleared = len(self._pending_queue)
            self._pending_queue.clear()
            if self._active_job is None or not self._active_job.is_running():
                return False, "No active download to cancel."
            self._active_job.cancel()
            self._state["status"] = "Cancelling download…"
            snapshot_state = self._build_state_payload_locked()
        if cleared:
            self._append_log("warning", f"[ui] Cancellation requested (cleared {cleared} queued playlist(s)).")
        else:
            self._append_log("warning", "[ui] Cancellation requested by client.")
        self._broadcast("state", snapshot_state)
        return True, "Cancellation requested."

    # -------------------------------------------------------------------
    # Management Settings & Watchlist CRUD
    # -------------------------------------------------------------------
    def update_settings(
        self,
        *,
        auto_sync_enabled: Any = None,
        interval_minutes: Any = None,
        default_format: Any = None,
        default_dir: Any = None,
        cookies_browser: Any = None,
        cookies_file: Any = None,
    ) -> tuple[bool, str]:
        with self._lock:
            if auto_sync_enabled is not None:
                self._settings["auto_sync_enabled"] = bool(auto_sync_enabled)

            if interval_minutes is not None:
                try:
                    mins = int(interval_minutes)
                except (TypeError, ValueError):
                    return False, "Check interval must be a whole number of minutes."
                if mins < self.MIN_INTERVAL_MINUTES or mins > self.MAX_INTERVAL_MINUTES:
                    return False, f"Interval must be between {self.MIN_INTERVAL_MINUTES} and {self.MAX_INTERVAL_MINUTES} minutes."
                self._settings["interval_minutes"] = mins

            if default_format is not None:
                fmt = str(default_format).strip()
                if fmt not in FORMAT_OPTIONS:
                    return False, f"Unsupported format profile: {fmt}"
                self._settings["default_format"] = fmt

            if default_dir is not None:
                raw_dir = str(default_dir).strip()
                if not raw_dir:
                    return False, "Default folder cannot be empty."
                try:
                    resolved = str(self._resolve_allowed_path(raw_dir))
                except ValueError as e:
                    return False, str(e)
                self._settings["default_dir"] = resolved

            if cookies_browser is not None:
                cb = str(cookies_browser).strip()
                lower_cb = cb.lower()
                if lower_cb in ("", "none", "off"):
                    self._settings["cookies_browser"] = "none"
                elif lower_cb == "auto":
                    self._settings["cookies_browser"] = "auto"
                elif parse_cookies_browser_spec(cb) is not None:
                    self._settings["cookies_browser"] = cb
                else:
                    return False, f"Unsupported cookies browser: {cb}"

            if cookies_file is not None:
                cf = str(cookies_file).strip()
                if not cf:
                    self._settings["cookies_file"] = ""
                else:
                    expanded = Path(cf).expanduser()
                    try:
                        resolved_cf = expanded.resolve()
                    except Exception:
                        resolved_cf = expanded
                    managed_path = self._managed_cookies_path()
                    try:
                        is_managed = resolved_cf == managed_path.resolve()
                    except Exception:
                        is_managed = False
                    if self._root_dir is not None and not is_managed:
                        if resolved_cf != self._root_dir and self._root_dir not in resolved_cf.parents:
                            return False, "Upload cookies.txt or place it within the server root directory."
                    self._settings["cookies_file"] = str(resolved_cf)

            self._recompute_next_schedule_locked()
            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._sched_wake.set()
        self._broadcast("state", snapshot_state)
        return True, "Settings saved."

    def save_uploaded_cookies(self, content: str, filename: str = "cookies.txt") -> tuple[bool, str]:
        """Validate and securely store an uploaded Netscape cookies.txt on the server."""
        valid, total, yt_count, err = validate_netscape_cookies_text(content)
        if not valid:
            return False, err

        target = self._managed_cookies_path()
        try:
            target.parent.mkdir(parents=True, exist_ok=True)
            tmp = target.with_suffix(".tmp")
            tmp.write_text(content, encoding="utf-8")
            try:
                os.chmod(tmp, 0o600)
            except OSError:
                pass
            tmp.replace(target)
            try:
                os.chmod(target, 0o600)
            except OSError:
                pass
        except OSError as e:
            return False, f"Could not save cookies file: {e}"

        with self._lock:
            self._settings["cookies_file"] = str(target)
            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._append_log(
            "info",
            f"[auth] Uploaded {Path(filename or 'cookies.txt').name} ({total} cookies, {yt_count} YouTube).",
        )
        self._broadcast("state", snapshot_state)
        return True, f"Saved cookies.txt ({yt_count} YouTube / {total} total cookies)."

    def clear_cookies_file(self) -> tuple[bool, str]:
        """Clear the configured cookies.txt setting and remove the managed upload if present."""
        managed = self._managed_cookies_path()
        try:
            if managed.is_file():
                managed.unlink()
        except OSError:
            pass

        with self._lock:
            self._settings["cookies_file"] = ""
            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._append_log("info", "[auth] Cleared cookies.txt.")
        self._broadcast("state", snapshot_state)
        return True, "Cookies file cleared."

    def add_managed_playlist(
        self,
        *,
        name: str,
        url: str,
        output_dir: str,
        format_choice: str,
        prune_removed: bool = True,
        enabled: bool = True,
    ) -> tuple[bool, str, dict[str, Any] | None]:
        cleaned_url = clean_url(url)
        if not cleaned_url or not is_valid_url(cleaned_url):
            return False, "Enter a valid playlist URL (http:// or https://).", None

        dest_raw = (output_dir or "").strip()
        if not dest_raw:
            return False, "Specify a destination folder on the server.", None
        try:
            resolved_dir = str(self._resolve_allowed_path(dest_raw))
        except ValueError as e:
            return False, str(e), None

        fmt = (format_choice or "").strip() or self._settings["default_format"]
        if fmt not in FORMAT_OPTIONS:
            return False, f"Unsupported format profile: {fmt}", None

        clean_name = (name or "").strip() or Path(resolved_dir).name or "Playlist"
        entry: dict[str, Any] = {
            "id": uuid.uuid4().hex[:8],
            "name": clean_name,
            "url": cleaned_url,
            "output_dir": resolved_dir,
            "format_choice": fmt,
            "prune_removed": bool(prune_removed),
            "enabled": bool(enabled),
            "last_synced_at": "",
            "last_status": "Not synced yet",
            "last_ok": None,
        }

        with self._lock:
            self._managed_playlists.append(entry)
            self._recompute_next_schedule_locked()
            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._sched_wake.set()
        self._broadcast("state", snapshot_state)
        return True, f"Added '{clean_name}'.", dict(entry)

    def update_managed_playlist(self, playlist_id: str, updates: dict[str, Any]) -> tuple[bool, str]:
        pid = (playlist_id or "").strip()
        with self._lock:
            target = next((p for p in self._managed_playlists if p["id"] == pid), None)
            if target is None:
                return False, "Managed playlist not found."

            if "url" in updates:
                u = clean_url(str(updates["url"] or ""))
                if not u or not is_valid_url(u):
                    return False, "Invalid URL format."
                target["url"] = u

            if "output_dir" in updates:
                d = str(updates["output_dir"] or "").strip()
                if not d:
                    return False, "Destination folder cannot be empty."
                try:
                    target["output_dir"] = str(self._resolve_allowed_path(d))
                except ValueError as e:
                    return False, str(e)

            if "format_choice" in updates:
                fmt = str(updates["format_choice"] or "").strip()
                if fmt not in FORMAT_OPTIONS:
                    return False, f"Unsupported format profile: {fmt}"
                target["format_choice"] = fmt

            if "name" in updates:
                nm = str(updates["name"] or "").strip()
                target["name"] = nm or Path(target["output_dir"]).name or "Playlist"

            if "prune_removed" in updates:
                target["prune_removed"] = bool(updates["prune_removed"])

            if "enabled" in updates:
                target["enabled"] = bool(updates["enabled"])

            self._recompute_next_schedule_locked()
            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._sched_wake.set()
        self._broadcast("state", snapshot_state)
        return True, "Playlist updated."

    def delete_managed_playlist(self, playlist_id: str) -> tuple[bool, str]:
        pid = (playlist_id or "").strip()
        with self._lock:
            before = len(self._managed_playlists)
            self._managed_playlists = [p for p in self._managed_playlists if p["id"] != pid]
            if len(self._managed_playlists) == before:
                return False, "Managed playlist not found."
            self._pending_queue = deque(p for p in self._pending_queue if p["id"] != pid)
            self._recompute_next_schedule_locked()
            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._sched_wake.set()
        self._broadcast("state", snapshot_state)
        return True, "Playlist removed."

    def sync_managed_playlists(
        self,
        *,
        playlist_id: str | None = None,
        all_enabled: bool = False,
        trigger: str = "manual",
    ) -> tuple[bool, str]:
        has_ffmpeg, _ = check_ffmpeg_available()
        with self._lock:
            if playlist_id:
                items = [p for p in self._managed_playlists if p["id"] == playlist_id]
                if not items:
                    return False, "Managed playlist not found."
            elif all_enabled:
                items = [p for p in self._managed_playlists if p.get("enabled")]
                if not items:
                    return False, "No enabled playlists to sync."
            else:
                return False, "Specify a playlist id or all=true."

            for item in items:
                if item["format_choice"] in FFMPEG_TRANSCODE_FORMATS and not has_ffmpeg:
                    return False, f"FFmpeg is required for '{item['format_choice']}' ({item['name']})."

            already_queued = {p["id"] for p in self._pending_queue}
            if self._active_playlist_id:
                already_queued.add(self._active_playlist_id)

            enqueued = [dict(p) for p in items if p["id"] not in already_queued]
            if not enqueued:
                return False, "Selected playlist(s) are already running or queued."

            for p in enqueued:
                self._pending_queue.append(p)

            started_job: DownloadJob | None = None
            if self._active_job is None or not self._active_job.is_running():
                first = self._pending_queue.popleft()
                started_job = self._launch_job_locked(
                    url=first["url"],
                    output_dir=first["output_dir"],
                    format_choice=first["format_choice"],
                    download_playlist=True,
                    number_playlist=True,
                    sync_mode=True,
                    prune_removed=bool(first.get("prune_removed", True)),
                    playlist_id=first["id"],
                )

            snapshot_state = self._build_state_payload_locked()

        self._append_log(
            "info",
            f"[manage:{trigger}] Queued {len(enqueued)} playlist(s) for sync.",
        )
        self._broadcast("state", snapshot_state)
        if started_job is not None:
            started_job.start()
        return True, f"Queued {len(enqueued)} playlist(s)."

    # -------------------------------------------------------------------
    # Job Lifecycle Callbacks
    # -------------------------------------------------------------------
    def _on_job_progress(self, percent: float, speed: str, eta: str, status: str) -> None:
        with self._lock:
            self._state["percent"] = round(max(0.0, min(100.0, percent)), 2)
            self._state["speed"] = speed or "-- MB/s"
            self._state["eta"] = eta or "--:--"
            self._state["status"] = status
            snapshot_state = self._build_state_payload_locked()
        self._broadcast("state", snapshot_state)

    def _on_job_metadata(self, info: dict[str, Any]) -> None:
        title = str(info.get("title") or "")
        uploader = str(info.get("uploader") or "")
        entries = info.get("entries")
        if info.get("_type") == "playlist" or entries is not None:
            count = len([e for e in (entries or []) if e])
            meta = f"{title} ({count} tracks)" if count else title
        elif uploader:
            meta = f"{title} — {uploader}"
        else:
            meta = title
        with self._lock:
            self._state["title"] = meta
            if self._active_playlist_id and title:
                for p in self._managed_playlists:
                    if p["id"] == self._active_playlist_id and p["name"] in ("Playlist", ""):
                        p["name"] = title
                        break
            snapshot_state = self._build_state_payload_locked()
        self._broadcast("state", snapshot_state)

    def _on_job_finished(self, success: bool, message: str, _target_path: str) -> None:
        next_job: DownloadJob | None = None
        with self._lock:
            job = self._active_job
            finished_pid = self._active_playlist_id
            self._active_job = None
            self._active_playlist_id = None

            if finished_pid:
                now_str = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
                for p in self._managed_playlists:
                    if p["id"] == finished_pid:
                        p["last_synced_at"] = now_str
                        p["last_status"] = message
                        p["last_ok"] = success
                        break

            if success and job is not None:
                self._state["last_output_dir"] = job.output_dir.strip()
                self._state["last_url"] = clean_url(job.url)
                self._state["last_format"] = job.format_choice.strip()

            # Start next queued managed playlist if any remain
            if self._pending_queue:
                nxt = self._pending_queue.popleft()
                next_job = self._launch_job_locked(
                    url=nxt["url"],
                    output_dir=nxt["output_dir"],
                    format_choice=nxt["format_choice"],
                    download_playlist=True,
                    number_playlist=True,
                    sync_mode=True,
                    prune_removed=bool(nxt.get("prune_removed", True)),
                    playlist_id=nxt["id"],
                )
            else:
                self._state["running"] = False
                self._state["speed"] = "-- MB/s"
                self._state["eta"] = "00:00" if success else "--:--"
                if success:
                    self._state["percent"] = 100.0
                    self._state["status"] = message
                    self._state["status_kind"] = "success"
                else:
                    self._state["status"] = message
                    self._state["status_kind"] = "error"

            self._persist_locked()
            snapshot_state = self._build_state_payload_locked()

        self._broadcast("state", snapshot_state)
        if next_job is not None:
            next_job.start()

    # -------------------------------------------------------------------
    # Server Directory Browsing & Media Listing
    # -------------------------------------------------------------------
    def list_directory(self, raw_path: str | None) -> dict[str, Any]:
        target_str = (raw_path or "").strip() or self._state["last_output_dir"] or DEFAULT_DESTINATION
        target = self._resolve_allowed_path(target_str)

        browse_path = target
        while not browse_path.is_dir() and browse_path != browse_path.parent:
            browse_path = browse_path.parent
        if self._root_dir is not None and browse_path != self._root_dir and self._root_dir not in browse_path.parents:
            browse_path = self._root_dir

        dirs: list[dict[str, str]] = []
        files: list[dict[str, Any]] = []
        try:
            for entry in sorted(browse_path.iterdir(), key=lambda p: (not p.is_dir(), p.name.lower())):
                if entry.name.startswith("."):
                    continue
                try:
                    if entry.is_dir():
                        dirs.append({"name": entry.name, "path": str(entry)})
                    elif entry.is_file() and entry.suffix.lower() in SUPPORTED_EXTENSIONS:
                        st = entry.stat()
                        stem = entry.stem
                        id_matches = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", stem)
                        track_id = id_matches[-1] if id_matches else ""
                        idx_m = re.match(r"^(\d+)\s*[-._\s]+", stem)
                        track_idx = int(idx_m.group(1)) if idx_m else None
                        clean_title = re.sub(r"^\d+\s*[-._\s]*", "", stem)
                        clean_title = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", clean_title).strip() or stem
                        files.append({
                            "name": entry.name,
                            "path": str(entry),
                            "title": clean_title,
                            "track_id": track_id,
                            "ext": entry.suffix.lower(),
                            "index": track_idx,
                            "size": st.st_size,
                            "mtime": int(st.st_mtime),
                        })
                except OSError:
                    continue
        except PermissionError:
            raise PermissionError(f"Permission denied reading {browse_path}")

        parent_path: str | None = None
        if browse_path != browse_path.parent:
            cand_parent = browse_path.parent
            if self._root_dir is None or cand_parent == self._root_dir or self._root_dir in cand_parent.parents:
                parent_path = str(cand_parent)

        return {
            "path": str(browse_path),
            "parent": parent_path,
            "dirs": dirs,
            "files": files,
        }

    def create_directory(self, parent_raw: str, name: str) -> dict[str, str]:
        clean_name = name.strip()
        if not clean_name or "/" in clean_name or "\\" in clean_name or clean_name in (".", ".."):
            raise ValueError("Invalid folder name.")
        parent = self._resolve_allowed_path(parent_raw)
        new_dir = self._resolve_allowed_path(str(parent / clean_name))
        new_dir.mkdir(parents=True, exist_ok=True)
        return {"name": new_dir.name, "path": str(new_dir)}

    def resolve_media_file(self, raw_path: str) -> Path:
        p = self._resolve_allowed_path(raw_path)
        if not p.is_file() or p.suffix.lower() not in SUPPORTED_EXTENSIONS:
            raise FileNotFoundError("Media file not found.")
        return p

    # -------------------------------------------------------------------
    # Server Library Index for Desktop & Android Server-First Sync
    # -------------------------------------------------------------------
    @staticmethod
    def _extract_playlist_id(url: str) -> str:
        try:
            qs = urllib.parse.parse_qs(urllib.parse.urlparse(clean_url(url)).query)
            return (qs.get("list") or [""])[0].strip()
        except Exception:
            return ""

    @staticmethod
    def _scan_media_dir(directory: Path) -> list[dict[str, Any]]:
        if not directory.is_dir():
            return []
        entries: list[dict[str, Any]] = []
        try:
            for p in directory.iterdir():
                if not p.is_file() or p.name.startswith("__tmp_sync_"):
                    continue
                ext = p.suffix.lower()
                if ext not in SUPPORTED_EXTENSIONS:
                    continue
                try:
                    st = p.stat()
                except OSError:
                    continue

                stem = p.stem
                idx_match = re.match(r"^(\d+)\s*[-._]\s*", stem)
                track_idx = int(idx_match.group(1)) if idx_match else None
                id_matches = re.findall(r"[\[\(]([a-zA-Z0-9_-]{11})[\]\)]", stem)
                video_id = id_matches[-1] if id_matches else ""

                clean_title = re.sub(r"^\d+\s*[-._\s]*", "", stem)
                clean_title = re.sub(r"\s*\[[a-zA-Z0-9_-]{11}\]\s*$", "", clean_title).strip()

                entries.append({
                    "name": p.name,
                    "path": str(p),
                    "dir": str(directory),
                    "title": clean_title or stem,
                    "video_id": video_id,
                    "index": track_idx,
                    "ext": ext,
                    "size": st.st_size,
                    "mtime": int(st.st_mtime),
                })
        except OSError:
            return []

        entries.sort(key=lambda e: (e["index"] is None, e["index"] or 0, e["name"].lower()))
        return entries

    def get_library_index(self, query_url: str = "") -> dict[str, Any]:
        """
        Return all managed playlists (with their current on-disk media files),
        an optional `matched_playlist` matching `query_url`, and a `by_id` map
        indexing all media files with YouTube video IDs across server folders.
        """
        cleaned_query = clean_url(query_url) if query_url else ""
        query_list_id = self._extract_playlist_id(cleaned_query) if cleaned_query else ""

        with self._lock:
            managed = [dict(p) for p in self._managed_playlists]
            last_url = str(self._state.get("last_url") or "")
            last_dir = str(self._state.get("last_output_dir") or "")
            last_fmt = str(self._state.get("last_format") or "")
            default_dir = str(self._settings.get("default_dir") or "")
            root_dir = self._root_dir

        playlists_out: list[dict[str, Any]] = []
        matched_playlist: dict[str, Any] | None = None
        scan_dirs: list[Path] = []
        seen_dirs: set[Path] = set()

        def _add_scan_dir(d: Path) -> None:
            try:
                r = d.resolve()
            except Exception:
                r = d
            if r.is_dir() and r not in seen_dirs:
                seen_dirs.add(r)
                scan_dirs.append(r)

        for p in managed:
            out_dir = Path(p["output_dir"])
            files = self._scan_media_dir(out_dir)
            _add_scan_dir(out_dir)
            pl_obj = {
                **p,
                "file_count": len(files),
                "files": files,
            }
            playlists_out.append(pl_obj)

            if cleaned_query and matched_playlist is None:
                p_list_id = self._extract_playlist_id(p["url"])
                if (query_list_id and p_list_id and query_list_id == p_list_id) or (
                    normalize_playlist_url(cleaned_query) == normalize_playlist_url(p["url"])
                ):
                    matched_playlist = pl_obj

        # Also match the server's last synced playlist folder if not yet in managed_playlists
        if cleaned_query and matched_playlist is None and last_url and last_dir:
            last_list_id = self._extract_playlist_id(last_url)
            if (query_list_id and last_list_id and query_list_id == last_list_id) or (
                normalize_playlist_url(cleaned_query) == normalize_playlist_url(last_url)
            ):
                last_path = Path(last_dir)
                files = self._scan_media_dir(last_path)
                if files:
                    matched_playlist = {
                        "id": "last",
                        "name": last_path.name or "Playlist",
                        "url": last_url,
                        "output_dir": str(last_path),
                        "format_choice": last_fmt,
                        "file_count": len(files),
                        "files": files,
                    }

        # Scan default_dir, last_dir, and root_dir (plus 1 level of subfolders) for by_id lookup
        for base_raw in (last_dir, default_dir, str(root_dir) if root_dir else ""):
            if not base_raw:
                continue
            base_p = Path(base_raw)
            _add_scan_dir(base_p)
            if base_p.is_dir():
                try:
                    for sub in base_p.iterdir():
                        if sub.is_dir() and not sub.name.startswith("."):
                            _add_scan_dir(sub)
                except OSError:
                    pass

        by_id: dict[str, list[dict[str, Any]]] = {}
        seen_file_paths: set[str] = set()
        for d in scan_dirs:
            for item in self._scan_media_dir(d):
                if item["path"] in seen_file_paths:
                    continue
                seen_file_paths.add(item["path"])
                vid = item["video_id"]
                if vid:
                    by_id.setdefault(vid, []).append(item)

        return {
            "matched_playlist": matched_playlist,
            "playlists": playlists_out,
            "by_id": by_id,
        }
