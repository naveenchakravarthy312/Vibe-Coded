"""Cross-platform clipboard & shared-file detector for ProDesk Relay Desktop.

Detects, in priority order:
  1. Explicit file paths passed via CLI / OS share menu / drag-and-drop
  2. Files copied in file manager (Dolphin / Nautilus / Finder) via text/uri-list
     or macOS «class furl»
  3. Clipboard images / screenshots (PNG / JPEG / WebP)
  4. HTTP/HTTPS URLs (including YouTube / YT Music detection)
  5. Plain text snippets

Zero GUI or pip dependencies — works cleanly under Wayland (wl-paste), X11
(xclip / xsel), and macOS (pbpaste / osascript) with zero TCC permissions.
"""

from __future__ import annotations

import os
import platform
import re
import shutil
import subprocess
import tempfile
import urllib.parse
from dataclasses import dataclass, field
from pathlib import Path

URL_ONLY_RE = re.compile(r"^https?://[^\s<>]+$", re.IGNORECASE)
YOUTUBE_HOSTS = frozenset({
    "youtube.com",
    "www.youtube.com",
    "m.youtube.com",
    "music.youtube.com",
    "youtu.be",
})
IMAGE_MIME_PRIORITY = (
    ("image/png", ".png"),
    ("image/jpeg", ".jpg"),
    ("image/webp", ".webp"),
)


@dataclass
class ClipboardPayload:
    kind: str = "empty"  # "files" | "image" | "url" | "text" | "empty"
    text: str = ""
    file_paths: list[Path] = field(default_factory=list)
    image_bytes: bytes = b""
    image_mime: str = "image/png"
    image_ext: str = ".png"
    source: str = ""

    @property
    def is_empty(self) -> bool:
        if self.kind == "files":
            return len(self.file_paths) == 0
        if self.kind == "image":
            return len(self.image_bytes) == 0
        if self.kind in ("url", "text"):
            return not self.text.strip()
        return True

    @property
    def is_youtube(self) -> bool:
        if self.kind != "url":
            return False
        host = (urllib.parse.urlparse(self.text.strip()).hostname or "").lower()
        return host in YOUTUBE_HOSTS

    def summary(self) -> str:
        if self.kind == "files":
            if len(self.file_paths) == 1:
                p = self.file_paths[0]
                return f"File: {p.name}"
            return f"{len(self.file_paths)} files: " + ", ".join(p.name for p in self.file_paths[:3])
        if self.kind == "image":
            kb = max(1, len(self.image_bytes) // 1024)
            return f"Clipboard image ({kb} KB {self.image_ext.lstrip('.').upper()})"
        if self.kind == "url":
            return self.text.strip()
        if self.kind == "text":
            one_line = " ".join(self.text.strip().split())
            return one_line[:140] + ("…" if len(one_line) > 140 else "")
        return "Clipboard is empty"


def is_http_url(text: str) -> bool:
    raw = (text or "").strip()
    if not URL_ONLY_RE.match(raw):
        return False
    parsed = urllib.parse.urlparse(raw)
    return parsed.scheme.lower() in ("http", "https") and bool(parsed.netloc)


def parse_uri_list(raw: str, *, require_exists: bool = True) -> list[Path]:
    """Parse RFC 2483 text/uri-list or x-special/gnome-copied-files into local Paths."""
    paths: list[Path] = []
    seen: set[str] = set()
    for line in (raw or "").splitlines():
        item = line.strip()
        if not item or item.startswith("#") or item in ("copy", "cut"):
            continue
        if item.lower().startswith("file://"):
            parsed = urllib.parse.urlparse(item)
            if parsed.netloc not in ("", "localhost"):
                continue
            fs_path = urllib.parse.unquote(parsed.path)
        elif item.startswith("/"):
            fs_path = item
        else:
            continue

        if not fs_path:
            continue
        p = Path(fs_path)
        if require_exists and not p.exists():
            continue
        key = str(p)
        if key not in seen:
            seen.add(key)
            paths.append(p)
    return paths


def payload_from_paths(paths: list[Path], note: str = "", source: str = "args") -> ClipboardPayload:
    valid = [p.expanduser() for p in paths if p and str(p).strip() and p.expanduser().exists()]
    if not valid:
        return ClipboardPayload(kind="empty", source=source)
    return ClipboardPayload(kind="files", text=note.strip(), file_paths=valid, source=source)


def payload_from_text(text: str, source: str = "clipboard") -> ClipboardPayload:
    cleaned = (text or "").strip()
    if not cleaned:
        return ClipboardPayload(kind="empty", source=source)
    # If plain text happens to be solely a file:// URI (or list of existing file paths)
    if cleaned.lower().startswith("file://"):
        uris = parse_uri_list(cleaned, require_exists=True)
        if uris:
            return ClipboardPayload(kind="files", file_paths=uris, source=source)
    kind = "url" if is_http_url(cleaned) else "text"
    return ClipboardPayload(kind=kind, text=cleaned, source=source)


def _run_bytes(args: list[str], timeout: float = 2.5) -> tuple[int, bytes]:
    try:
        res = subprocess.run(
            args,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            timeout=timeout,
            check=False,
        )
        return res.returncode, res.stdout
    except (OSError, subprocess.SubprocessError):
        return 1, b""


def _detect_linux_wayland() -> ClipboardPayload | None:
    if not (os.environ.get("WAYLAND_DISPLAY") and shutil.which("wl-paste")):
        return None
    rc, raw_types = _run_bytes(["wl-paste", "--list-types"], timeout=1.5)
    if rc != 0:
        return None
    types = {line.strip().lower() for line in raw_types.decode("utf-8", errors="replace").splitlines() if line.strip()}
    if not types:
        return ClipboardPayload(kind="empty", source="wl-paste")

    # 1. Copied files (Dolphin / Nautilus / Thunar)
    for uri_type in ("text/uri-list", "x-special/gnome-copied-files"):
        if uri_type in types:
            rc_u, raw_u = _run_bytes(["wl-paste", "--no-newline", "--type", uri_type])
            if rc_u == 0 and raw_u:
                files = parse_uri_list(raw_u.decode("utf-8", errors="replace"))
                if files:
                    return ClipboardPayload(kind="files", file_paths=files, source="wl-paste")

    # 2. Clipboard image / screenshot (only prefer over text when no plain URL/note or when image/png is present)
    has_text = any(t in types for t in ("text/plain;charset=utf-8", "text/plain", "utf8_string", "text"))
    text_val = ""
    if has_text:
        rc_t, raw_t = _run_bytes(["wl-paste", "--no-newline", "--type", "text"])
        if rc_t == 0 and raw_t:
            text_val = raw_t.decode("utf-8", errors="replace").strip()

    for mime, ext in IMAGE_MIME_PRIORITY:
        if mime in types:
            rc_i, raw_i = _run_bytes(["wl-paste", "--no-newline", "--type", mime], timeout=4.0)
            if rc_i == 0 and raw_i:
                return ClipboardPayload(
                    kind="image",
                    text="",
                    image_bytes=raw_i,
                    image_mime=mime,
                    image_ext=ext,
                    source="wl-paste",
                )

    if text_val:
        return payload_from_text(text_val, source="wl-paste")
    return ClipboardPayload(kind="empty", source="wl-paste")


def _detect_linux_x11() -> ClipboardPayload | None:
    if shutil.which("xclip"):
        rc, raw_types = _run_bytes(["xclip", "-selection", "clipboard", "-t", "TARGETS", "-o"], timeout=1.5)
        types = {line.strip().lower() for line in raw_types.decode("utf-8", errors="replace").splitlines() if line.strip()} if rc == 0 else set()

        for uri_type in ("text/uri-list", "x-special/gnome-copied-files"):
            if uri_type in types:
                rc_u, raw_u = _run_bytes(["xclip", "-selection", "clipboard", "-t", uri_type, "-o"])
                if rc_u == 0 and raw_u:
                    files = parse_uri_list(raw_u.decode("utf-8", errors="replace"))
                    if files:
                        return ClipboardPayload(kind="files", file_paths=files, source="xclip")

        for mime, ext in IMAGE_MIME_PRIORITY:
            if mime in types:
                rc_i, raw_i = _run_bytes(["xclip", "-selection", "clipboard", "-t", mime, "-o"], timeout=4.0)
                if rc_i == 0 and raw_i:
                    return ClipboardPayload(
                        kind="image",
                        image_bytes=raw_i,
                        image_mime=mime,
                        image_ext=ext,
                        source="xclip",
                    )

        rc_t, raw_t = _run_bytes(["xclip", "-selection", "clipboard", "-o"])
        if rc_t == 0 and raw_t:
            return payload_from_text(raw_t.decode("utf-8", errors="replace"), source="xclip")

    if shutil.which("xsel"):
        rc_t, raw_t = _run_bytes(["xsel", "--clipboard", "--output"])
        if rc_t == 0 and raw_t:
            return payload_from_text(raw_t.decode("utf-8", errors="replace"), source="xsel")
    return None


def _detect_macos() -> ClipboardPayload:
    osa = shutil.which("osascript")
    if osa:
        # 1. Check Finder-copied file(s) via «class furl» (zero TCC permissions required)
        furl_script = (
            "try\n"
            "  set infoStr to (clipboard info) as text\n"
            "  if infoStr contains \"furl\" then\n"
            "    set itemsVal to the clipboard as «class furl»\n"
            "    return POSIX path of itemsVal\n"
            "  end if\n"
            "end try\n"
            "return \"\"\n"
        )
        rc, raw = _run_bytes([osa, "-e", furl_script], timeout=2.5)
        if rc == 0 and raw:
            lines = [ln.strip() for ln in raw.decode("utf-8", errors="replace").splitlines() if ln.strip()]
            files = [Path(ln) for ln in lines if Path(ln).exists()]
            if files:
                return ClipboardPayload(kind="files", file_paths=files, source="osascript")

        # 2. Check clipboard PNG image (Cmd+Ctrl+Shift+4 screenshots, Preview copies, etc.)
        info_rc, info_raw = _run_bytes([osa, "-e", "clipboard info"], timeout=1.5)
        info_txt = info_raw.decode("utf-8", errors="replace") if info_rc == 0 else ""
        if "PNGf" in info_txt:
            fd, tmp_name = tempfile.mkstemp(prefix="relay-clip-", suffix=".png")
            os.close(fd)
            tmp_path = Path(tmp_name)
            try:
                img_script = (
                    "on run argv\n"
                    "  set outPath to POSIX file (item 1 of argv)\n"
                    "  set refNum to open for access outPath with write permission\n"
                    "  set eof refNum to 0\n"
                    "  write (the clipboard as «class PNGf») to refNum\n"
                    "  close access refNum\n"
                    "end run\n"
                )
                rc_img, _ = _run_bytes([osa, "-e", img_script, str(tmp_path)], timeout=4.0)
                if rc_img == 0 and tmp_path.is_file() and tmp_path.stat().st_size > 0:
                    return ClipboardPayload(
                        kind="image",
                        image_bytes=tmp_path.read_bytes(),
                        image_mime="image/png",
                        image_ext=".png",
                        source="osascript",
                    )
            finally:
                try:
                    tmp_path.unlink(missing_ok=True)
                except OSError:
                    pass

    # 3. Plain text / URL via pbpaste
    if shutil.which("pbpaste"):
        rc_t, raw_t = _run_bytes(["pbpaste"])
        if rc_t == 0 and raw_t:
            return payload_from_text(raw_t.decode("utf-8", errors="replace"), source="pbpaste")

    return ClipboardPayload(kind="empty", source="macos")


def detect_clipboard_payload(explicit_paths: list[Path] | None = None) -> ClipboardPayload:
    """Inspect explicit paths or current OS clipboard and return a structured payload."""
    if explicit_paths:
        p = payload_from_paths(explicit_paths, source="args")
        if not p.is_empty:
            return p

    system = platform.system()
    if system == "Darwin":
        return _detect_macos()

    # Linux: Wayland first, then X11 fallbacks
    if system == "Linux":
        res = _detect_linux_wayland()
        if res is not None and not res.is_empty:
            return res
        res_x = _detect_linux_x11()
        if res_x is not None and not res_x.is_empty:
            return res_x

    return ClipboardPayload(kind="empty", source=system.lower())
