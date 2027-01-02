#!/usr/bin/env python3
"""
Vibe-Coded Release Automation CLI (`scripts/release.py`)

Builds distributable artifacts (.apk, .deb, .app/.zip, .exe, .vsix), computes
SHA-256 checksums, publishes assets to GitHub Releases via `gh release upload --clobber`,
updates `catalog.json`, and commits + pushes updated metadata safely.

Examples:
  ./scripts/release.py Android/fx-991de-x --bump minor
  ./scripts/release.py --all --dry-run
  ./scripts/release.py Linux/Notepad --build-only
  ./scripts/release.py --verify-catalog
"""

from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
import plistlib
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Optional

REPO_ROOT = Path(__file__).resolve().parent.parent
CATALOG_PATH = REPO_ROOT / "catalog.json"
DEFAULT_REPO = "naveenchakravarthy312/Vibe-Coded"
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")
VALID_PLATFORMS = {"android", "linux", "macos", "windows", "vscode"}


@dataclass(frozen=True)
class BuildRecipe:
    entry_id: str
    entrypoint: str
    bin_name: str = ""
    extra_bins: tuple[str, ...] = ()
    desktop_wm_class: str = ""
    desktop_categories: str = "Utility;"
    mime_types: str = ""
    icon_rel: str = ""
    depends: tuple[str, ...] = ("python3", "python3-pyqt6")
    bundle_fonts: bool = False
    systemd_daemon: str = ""
    systemd_unit_name: str = ""
    systemd_extras: tuple[str, ...] = ()
    mac_bundle_name: str = ""
    mac_exec_name: str = ""
    win_add_data: tuple[str, ...] = ()
    extra_sources: tuple[str, ...] = ()


RECIPES: dict[str, BuildRecipe] = {
    # Linux
    "autoclicker-linux": BuildRecipe(
        entry_id="autoclicker-linux",
        entrypoint="autoclicker.py",
        bin_name="vibe-autoclicker",
        desktop_wm_class="Auto Clicker",
        desktop_categories="Utility;",
        icon_rel="icon.png",
        depends=("python3", "python3-tk", "python3-evdev"),
    ),
    "megapad-linux": BuildRecipe(
        entry_id="megapad-linux",
        entrypoint="megapad.py",
        bin_name="vibe-megapad",
        desktop_wm_class="megapad",
        desktop_categories="Utility;TextEditor;",
        mime_types="text/plain;text/markdown;",
        icon_rel="icon.png",
        depends=("python3", "python3-pyqt6"),
    ),
    "music-player-linux": BuildRecipe(
        entry_id="music-player-linux",
        entrypoint="music_player.py",
        bin_name="vibe-music-player",
        desktop_wm_class="Minimal Music Player",
        desktop_categories="AudioVideo;Audio;Player;",
        mime_types="audio/mpeg;audio/flac;audio/ogg;audio/opus;audio/mp4;audio/x-wav;audio/x-mpegurl;application/vnd.apple.mpegurl;inode/directory;",
        icon_rel="icon.svg",
        depends=(
            "python3",
            "python3-pyqt6",
            "python3-pyqt6.qtmultimedia",
            "python3-pyqt6.qtsvg",
            "python3-mutagen",
        ),
    ),
    "notepad-linux": BuildRecipe(
        entry_id="notepad-linux",
        entrypoint="ephemeral_pad.py",
        bin_name="vibe-notepad",
        extra_bins=("scratchpad-editor",),
        desktop_wm_class="ephemeral_pad",
        desktop_categories="Utility;TextEditor;",
        mime_types="text/plain;text/markdown;",
        icon_rel="icon.png",
        depends=("python3", "python3-pyqt6"),
        bundle_fonts=True,
    ),
    "omnicalc-linux": BuildRecipe(
        entry_id="omnicalc-linux",
        entrypoint="omnicalc.py",
        bin_name="vibe-omnicalc",
        desktop_wm_class="omnicalc",
        desktop_categories="Utility;Calculator;",
        icon_rel="icon.png",
        depends=("python3", "python3-pyqt6"),
        bundle_fonts=True,
    ),
    "vibemail-linux": BuildRecipe(
        entry_id="vibemail-linux",
        entrypoint="main.py",
        bin_name="vibe-mail",
        desktop_wm_class="VibeMail",
        desktop_categories="Network;Email;Qt;",
        icon_rel="icon.svg",
        depends=(
            "python3",
            "python3-pyqt6",
            "python3-pyqt6.qtsvg",
            "python3-keyring",
            "python3-html2text",
        ),
    ),
    "viberoutines-linux": BuildRecipe(
        entry_id="viberoutines-linux",
        entrypoint="ui.py",
        bin_name="vibe-routines",
        desktop_wm_class="VibeRoutines",
        desktop_categories="Utility;Settings;Qt;",
        icon_rel="icon.svg",
        depends=(
            "python3",
            "python3-pyqt6",
            "python3-pyqt6.qtsvg",
            "python3-psutil",
            "python3-pyudev",
        ),
        systemd_daemon="daemon.py",
        systemd_unit_name="viberoutines.service",
        systemd_extras=("Nice=5",),
    ),
    "vibewatch-linux": BuildRecipe(
        entry_id="vibewatch-linux",
        entrypoint="dashboard.py",
        bin_name="vibe-watch",
        desktop_wm_class="VibeWatch",
        desktop_categories="Utility;Monitor;Qt;",
        icon_rel="",
        depends=("python3", "python3-pyqt6", "python3-dbus-next", "python3-psutil"),
        systemd_daemon="daemon.py",
        systemd_unit_name="vibewatch.service",
        systemd_extras=("Nice=10", "MemoryMax=128M"),
    ),
    "yt-downloader-linux": BuildRecipe(
        entry_id="yt-downloader-linux",
        entrypoint="yt_downloader.py",
        bin_name="vibe-yt-downloader",
        desktop_wm_class="YT-DLP Downloader",
        desktop_categories="AudioVideo;Network;",
        icon_rel="icon.png",
        depends=("python3", "python3-pyqt6", "yt-dlp", "ffmpeg"),
    ),
    "yt-downloader-web-linux": BuildRecipe(
        entry_id="yt-downloader-web-linux",
        entrypoint="server.py",
        bin_name="vibe-yt-downloader-web",
        desktop_wm_class="YT-Downloader Web",
        desktop_categories="AudioVideo;Network;",
        icon_rel="static/icon.png",
        depends=("python3", "yt-dlp", "ffmpeg"),
    ),
    "prodesk-relay-linux": BuildRecipe(
        entry_id="prodesk-relay-linux",
        entrypoint="app/relay_app.py",
        bin_name="vibe-prodesk-relay",
        desktop_wm_class="ProDesk Relay",
        desktop_categories="Network;Utility;",
        icon_rel="app/icon.svg",
        depends=("python3", "python3-pyqt6", "wl-clipboard", "libnotify-bin"),
    ),
    "vibestore-linux": BuildRecipe(
        entry_id="vibestore-linux",
        entrypoint="vibestore.py",
        bin_name="vibestore",
        desktop_wm_class="vibe-store",
        desktop_categories="System;PackageManager;Qt;",
        icon_rel="icon.png",
        depends=("python3", "python3-pyqt6", "python3-pyqt6.qtsvg"),
        bundle_fonts=True,
    ),
    "rally-sync-linux": BuildRecipe(
        entry_id="rally-sync-linux",
        entrypoint="rally_sync.py",
        bin_name="vibe-rally-sync",
        desktop_wm_class="vibe-rally-sync",
        desktop_categories="Utility;Game;Qt;",
        icon_rel="icon.png",
        depends=("python3", "python3-pyqt6", "python3-psutil", "tesseract-ocr", "tesseract-ocr-eng"),
        bundle_fonts=True,
    ),
    # macOS
    "music-player-macos": BuildRecipe(
        entry_id="music-player-macos",
        entrypoint="music_player.py",
        mac_bundle_name="Minimal Music Player.app",
        mac_exec_name="MinimalMusicPlayer",
        icon_rel="icon.png",
    ),
    "notepad-macos": BuildRecipe(
        entry_id="notepad-macos",
        entrypoint="ephemeral_pad.py",
        mac_bundle_name="Scratchpad.app",
        mac_exec_name="Scratchpad",
        icon_rel="icon.png",
        bundle_fonts=True,
    ),
    "omnicalc-macos": BuildRecipe(
        entry_id="omnicalc-macos",
        entrypoint="omnicalc.py",
        mac_bundle_name="OmniCalc.app",
        mac_exec_name="OmniCalc",
        icon_rel="icon.png",
        bundle_fonts=True,
    ),
    "prodesk-relay-macos": BuildRecipe(
        entry_id="prodesk-relay-macos",
        entrypoint="relay_app.py",
        mac_bundle_name="ProDesk Relay.app",
        mac_exec_name="prodesk-relay",
        icon_rel="icon.png",
        extra_sources=(
            "Linux/ProDesk-Relay/app/relay_app.py",
            "Linux/ProDesk-Relay/app/clipboard_detect.py",
            "Linux/ProDesk-Relay/app/icon.svg",
            "Linux/ProDesk-Relay/agent/relay_agent.py",
        ),
    ),
    "vibestore-macos": BuildRecipe(
        entry_id="vibestore-macos",
        entrypoint="vibestore.py",
        mac_bundle_name="VibeStore.app",
        mac_exec_name="VibeStore",
        icon_rel="icon.png",
        bundle_fonts=True,
    ),
    "yt-downloader-macos": BuildRecipe(
        entry_id="yt-downloader-macos",
        entrypoint="yt_downloader.py",
        mac_bundle_name="YT-Downloader.app",
        mac_exec_name="YTDownloader",
        icon_rel="icon.png",
        bundle_fonts=True,
    ),
    # Windows
    "notepad-windows": BuildRecipe(
        entry_id="notepad-windows",
        entrypoint="ephemeral_pad.py",
        icon_rel="icon.ico",
        bundle_fonts=True,
    ),
    "winfix-windows": BuildRecipe(
        entry_id="winfix-windows",
        entrypoint="main.py",
        icon_rel="",
        win_add_data=("apps.json;.",),
    ),
    "vibestore-windows": BuildRecipe(
        entry_id="vibestore-windows",
        entrypoint="vibestore.py",
        icon_rel="icon.ico",
        bundle_fonts=True,
    ),
    "rally-sync-windows": BuildRecipe(
        entry_id="rally-sync-windows",
        entrypoint="rally_sync.py",
        icon_rel="icon.ico",
        bundle_fonts=True,
    ),
}


def utc_now_iso() -> str:
    return dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat().replace("+00:00", "Z")


def compute_sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        while chunk := fh.read(65536):
            h.update(chunk)
    return h.hexdigest().lower()


def bump_semver(current: str, part: str) -> str:
    clean = current.strip().lstrip("vV")
    nums = [int(x) for x in re.findall(r"\d+", clean)[:3]]
    while len(nums) < 3:
        nums.append(0)
    major, minor, patch = nums
    if part == "major":
        return f"{major + 1}.0.0"
    if part == "minor":
        return f"{major}.{minor + 1}.0"
    if part == "patch":
        return f"{major}.{minor}.{patch + 1}"
    raise ValueError(f"Unsupported bump type: {part}")


def load_catalog(path: Path = CATALOG_PATH) -> dict[str, Any]:
    return json.loads(path.read_text(encoding="utf-8"))


def save_catalog(data: dict[str, Any], path: Path = CATALOG_PATH) -> None:
    tmp = path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, path)


def validate_catalog(data: dict[str, Any], require_hashes: bool = False) -> list[str]:
    errors: list[str] = []
    if not isinstance(data, dict) or not isinstance(data.get("apps"), list):
        return ["catalog.json must be an object containing an 'apps' array"]

    required = (
        "id",
        "name",
        "platform",
        "version",
        "package_id",
        "summary",
        "asset_name",
        "download_url",
        "sha256",
        "updated_at",
    )
    seen_ids: set[str] = set()
    repo = str(data.get("repo") or DEFAULT_REPO)
    for idx, entry in enumerate(data["apps"]):
        if not isinstance(entry, dict):
            errors.append(f"apps[{idx}] is not an object")
            continue
        for k in required:
            if k not in entry or (k != "sha256" and not str(entry[k]).strip()):
                errors.append(f"apps[{idx}] ({entry.get('id', '?')}) missing/empty '{k}'")
        eid = str(entry.get("id", "")).strip()
        if eid in seen_ids:
            errors.append(f"Duplicate id '{eid}'")
        seen_ids.add(eid)
        plat = str(entry.get("platform", "")).strip()
        if plat not in VALID_PLATFORMS:
            errors.append(f"{eid}: invalid platform '{plat}'")
        expected_url = f"https://github.com/{repo}/releases/latest/download/{entry.get('asset_name', '')}"
        if entry.get("download_url") != expected_url:
            errors.append(f"{eid}: download_url '{entry.get('download_url')}' != '{expected_url}'")
        sha = str(entry.get("sha256", "")).strip()
        if require_hashes:
            if not SHA256_RE.match(sha):
                errors.append(f"{eid}: invalid sha256 '{sha}'")
        elif sha and not SHA256_RE.match(sha):
            errors.append(f"{eid}: malformed sha256 '{sha}'")
        src_rel = str(entry.get("source_path") or "").strip()
        if src_rel and not (REPO_ROOT / src_rel).is_dir():
            errors.append(f"{eid}: source_path '{src_rel}' does not exist")
    return errors


def resolve_targets(
    catalog: dict[str, Any],
    targets: list[str],
    select_all: bool,
    platform_filter: Optional[str] = None,
) -> list[dict[str, Any]]:
    apps: list[dict[str, Any]] = catalog["apps"]
    if select_all:
        selected = list(apps)
    else:
        if not targets:
            raise SystemExit("Specify one or more app paths/IDs or pass --all.")
        selected = []
        seen: set[str] = set()
        for raw_t in targets:
            norm = raw_t.strip().rstrip("/")
            # Accept absolute or repo-relative paths as well as IDs
            try:
                p = Path(norm)
                if p.is_absolute():
                    norm = str(p.resolve().relative_to(REPO_ROOT.resolve())).replace("\\", "/")
            except ValueError:
                pass
            matches = [
                a for a in apps
                if a["id"] == norm
                or a.get("source_path", "").rstrip("/") == norm
                or a["package_id"] == norm
            ]
            if not matches:
                raise SystemExit(f"No catalog entry matches target '{raw_t}'.")
            for m in matches:
                if m["id"] not in seen:
                    selected.append(m)
                    seen.add(m["id"])

    if platform_filter:
        selected = [a for a in selected if a["platform"] == platform_filter]
    return selected


# ---------------------------------------------------------------------------
# Version Bumping Helpers
# ---------------------------------------------------------------------------
def update_app_version_files(entry: dict[str, Any], new_version: str, dry_run: bool) -> list[Path]:
    touched: list[Path] = []
    src_dir = REPO_ROOT / entry["source_path"]
    plat = entry["platform"]

    if plat == "android":
        gradle_kts = src_dir / "app" / "build.gradle.kts"
        content = gradle_kts.read_text(encoding="utf-8")
        vc_match = re.search(r"versionCode\s*=\s*(\d+)", content)
        old_vc = int(vc_match.group(1)) if vc_match else int(entry.get("version_code") or 1)
        new_vc = old_vc + 1
        updated = re.sub(r"versionCode\s*=\s*\d+", f"versionCode = {new_vc}", content, count=1)
        updated = re.sub(r'versionName\s*=\s*"[^"]+"', f'versionName = "{new_version}"', updated, count=1)
        if not dry_run:
            gradle_kts.write_text(updated, encoding="utf-8")
            entry["version_code"] = new_vc
        touched.append(gradle_kts)

    elif plat == "vscode":
        pkg_json = src_dir / "package.json"
        pkg = json.loads(pkg_json.read_text(encoding="utf-8"))
        pkg["version"] = new_version
        if not dry_run:
            pkg_json.write_text(json.dumps(pkg, indent=2) + "\n", encoding="utf-8")
        touched.append(pkg_json)

    elif plat == "macos":
        recipe = RECIPES[entry["id"]]
        plist_path = src_dir / recipe.mac_bundle_name / "Contents" / "Info.plist"
        if plist_path.is_file():
            if not dry_run:
                with plist_path.open("rb") as fh:
                    pl = plistlib.load(fh)
                pl["CFBundleVersion"] = new_version
                pl["CFBundleShortVersionString"] = new_version
                with plist_path.open("wb") as fh:
                    plistlib.dump(pl, fh)
            touched.append(plist_path)

    if entry["source_path"] == "Cross-Platform/VibeStore":
        core_py = src_dir / "vibestore_core.py"
        text = core_py.read_text(encoding="utf-8")
        new_text = re.sub(r'APP_VERSION\s*=\s*"[^"]+"', f'APP_VERSION = "{new_version}"', text, count=1)
        if new_text != text:
            if not dry_run:
                core_py.write_text(new_text, encoding="utf-8")
            touched.append(core_py)
    elif entry["source_path"] == "Cross-Platform/Rally-Sync":
        sync_py = src_dir / "rally_sync.py"
        text = sync_py.read_text(encoding="utf-8")
        new_text = re.sub(r'APP_VERSION\s*=\s*"[^"]+"', f'APP_VERSION = "{new_version}"', text, count=1)
        if new_text != text:
            if not dry_run:
                sync_py.write_text(new_text, encoding="utf-8")
            touched.append(sync_py)

    return touched


# ---------------------------------------------------------------------------
# Artifact Builders
# ---------------------------------------------------------------------------
def _copy_bundled_fonts(dest_fonts_dir: Path) -> None:
    src_fonts = REPO_ROOT / "Android" / "scratchpad" / "app" / "src" / "main" / "res" / "font"
    if not src_fonts.is_dir():
        return
    dest_fonts_dir.mkdir(parents=True, exist_ok=True)
    for ttf in sorted(src_fonts.glob("*.ttf")):
        shutil.copy2(ttf, dest_fonts_dir / ttf.name)


def _find_android_sdk() -> Optional[Path]:
    for key in ("ANDROID_HOME", "ANDROID_SDK_ROOT"):
        val = os.environ.get(key)
        if val and Path(val).is_dir():
            return Path(val)
    for cand in (
        Path("/mnt/BA5EF38D5EF340A5/Android-Studio"),
        Path.home() / "Android" / "Sdk",
    ):
        if cand.is_dir():
            return cand
    return None


def build_android_apk(entry: dict[str, Any], out_dir: Path) -> Path:
    src_dir = REPO_ROOT / entry["source_path"]
    gradlew = src_dir / ("gradlew.bat" if sys.platform == "win32" else "gradlew")
    if not gradlew.exists():
        raise RuntimeError(f"Missing Gradle wrapper in {src_dir}")
    if sys.platform != "win32":
        gradlew.chmod(0o755)

    env = os.environ.copy()
    sdk = _find_android_sdk()
    if sdk is not None:
        env.setdefault("ANDROID_HOME", str(sdk))
        env.setdefault("ANDROID_SDK_ROOT", str(sdk))
        local_props = src_dir / "local.properties"
        if not local_props.exists():
            local_props.write_text(f"sdk.dir={sdk}\n", encoding="utf-8")

    subprocess.run(
        [str(gradlew), "assembleRelease", "--no-daemon"],
        cwd=str(src_dir),
        env=env,
        check=True,
    )
    release_dir = src_dir / "app" / "build" / "outputs" / "apk" / "release"
    apks = sorted(release_dir.glob("*.apk"))
    if not apks:
        raise RuntimeError(f"No release APK produced under {release_dir}")
    # Prefer signed app-release.apk over unsigned if multiple exist
    chosen = next((p for p in apks if "unsigned" not in p.name), apks[0])
    dest = out_dir / entry["asset_name"]
    shutil.copy2(chosen, dest)
    return dest


def build_linux_deb(entry: dict[str, Any], out_dir: Path) -> Path:
    if not shutil.which("dpkg-deb"):
        raise RuntimeError("dpkg-deb not found on PATH; cannot build .deb package on this host.")
    out_dir.mkdir(parents=True, exist_ok=True)
    recipe = RECIPES[entry["id"]]
    src_dir = REPO_ROOT / entry["source_path"]
    pkg_id = entry["package_id"]
    deb_ver = entry["version"].lstrip("vV")

    with tempfile.TemporaryDirectory(prefix=f"deb_{pkg_id}_") as tmp:
        root = Path(tmp)
        debian_dir = root / "DEBIAN"
        opt_app = root / "opt" / "vibestore" / pkg_id
        usr_bin = root / "usr" / "bin"
        usr_apps = root / "usr" / "share" / "applications"
        debian_dir.mkdir(parents=True)
        opt_app.mkdir(parents=True)
        usr_bin.mkdir(parents=True)
        usr_apps.mkdir(parents=True)

        # Copy runtime Python scripts, icons, and requirements (excluding dev/build artifacts)
        for item in src_dir.iterdir():
            if item.name in (
                ".venv",
                "venv",
                "__pycache__",
                ".git",
                ".aistudio",
                "build",
                "dist",
                ".gitignore",
                ".env.example",
                "install.sh",
            ):
                continue
            if item.name.startswith("test_") or item.name in recipe.extra_bins:
                continue
            if item.suffix in (".deb", ".zip", ".exe", ".pyc", ".desktop"):
                continue
            if item.is_file():
                shutil.copy2(item, opt_app / item.name)
            elif item.is_dir() and item.name in ("fonts", "core", "ui", "static", "agent", "app"):
                shutil.copytree(item, opt_app / item.name, ignore=shutil.ignore_patterns("__pycache__", "*.pyc", "test_*"))

        if recipe.bundle_fonts:
            _copy_bundled_fonts(opt_app / "fonts")

        # Primary binary wrapper in /usr/bin/
        bin_path = usr_bin / recipe.bin_name
        bin_path.write_text(
            "#!/usr/bin/env bash\n"
            f'exec /usr/bin/python3 "/opt/vibestore/{pkg_id}/{recipe.entrypoint}" "$@"\n',
            encoding="utf-8",
        )
        bin_path.chmod(0o755)

        for extra in recipe.extra_bins:
            extra_path = usr_bin / extra
            if (src_dir / extra).is_file():
                extra_text = (src_dir / extra).read_text(encoding="utf-8")
                extra_text = re.sub(
                    r'^APP="[^"]+"',
                    f'APP="/opt/vibestore/{pkg_id}/{recipe.entrypoint}"',
                    extra_text,
                    flags=re.MULTILINE,
                )
                extra_text = re.sub(
                    r'^VENV_PY="[^"]+"',
                    'VENV_PY=""',
                    extra_text,
                    flags=re.MULTILINE,
                )
                extra_text = re.sub(
                    r'^PY_BIN="[^"]+"',
                    'PY_BIN="/usr/bin/python3"',
                    extra_text,
                    flags=re.MULTILINE,
                )
                extra_path.write_text(extra_text, encoding="utf-8")
            else:
                extra_path.write_text(
                    "#!/usr/bin/env bash\n"
                    f'exec "/usr/bin/{recipe.bin_name}" "$@"\n',
                    encoding="utf-8",
                )
            extra_path.chmod(0o755)

        # Optional systemd user unit for daemons (VibeRoutines, VibeWatch)
        if recipe.systemd_daemon and recipe.systemd_unit_name:
            unit_dir = root / "usr" / "lib" / "systemd" / "user"
            unit_dir.mkdir(parents=True)
            service_lines = [
                "[Unit]",
                f"Description={entry['name']} Background Service",
                "PartOf=graphical-session.target",
                "After=graphical-session.target plasma-kwin_wayland.service",
                "",
                "[Service]",
                "Type=simple",
                f"WorkingDirectory=/opt/vibestore/{pkg_id}",
                f"ExecStart=/usr/bin/python3 /opt/vibestore/{pkg_id}/{recipe.systemd_daemon}",
                "Restart=on-failure",
                "RestartSec=3",
                "Environment=PYTHONUNBUFFERED=1",
                *recipe.systemd_extras,
                "",
                "[Install]",
                "WantedBy=graphical-session.target",
            ]
            (unit_dir / recipe.systemd_unit_name).write_text(
                "\n".join(service_lines) + "\n",
                encoding="utf-8",
            )

        # Desktop entry
        icon_value = (
            f"/opt/vibestore/{pkg_id}/{recipe.icon_rel}"
            if recipe.icon_rel
            else "utilities-system-monitor"
        )
        desktop_lines = [
            "[Desktop Entry]",
            "Type=Application",
            "Version=1.0",
            f"Name={entry['name']}",
            f"Comment={entry['summary']}",
            f"Exec=/usr/bin/{recipe.bin_name} %F",
            f"Icon={icon_value}",
            "Terminal=false",
            f"Categories={recipe.desktop_categories}",
        ]
        if recipe.mime_types:
            desktop_lines.append(f"MimeType={recipe.mime_types}")
        desktop_lines.append(f"StartupWMClass={recipe.desktop_wm_class}")
        desktop_file = usr_apps / f"{pkg_id}.desktop"
        desktop_file.write_text("\n".join(desktop_lines) + "\n", encoding="utf-8")

        # Refresh desktop database cleanly on install/remove
        hook_script = (
            "#!/usr/bin/env sh\n"
            "set -e\n"
            "if command -v update-desktop-database >/dev/null 2>&1; then\n"
            "    update-desktop-database -q /usr/share/applications || true\n"
            "fi\n"
        )
        for hook_name in ("postinst", "postrm"):
            hook_path = debian_dir / hook_name
            hook_path.write_text(hook_script, encoding="utf-8")
            hook_path.chmod(0o755)

        # DEBIAN/control
        depends_str = ", ".join(recipe.depends)
        (debian_dir / "control").write_text(
            f"Package: {pkg_id}\n"
            f"Version: {deb_ver}\n"
            "Section: utils\n"
            "Priority: optional\n"
            "Architecture: all\n"
            "Maintainer: Naveen Chakravarthy <naveenchakravarthy312@users.noreply.github.com>\n"
            f"Depends: {depends_str}\n"
            f"Description: {entry['summary']}\n",
            encoding="utf-8",
        )

        dest = out_dir / entry["asset_name"]
        subprocess.run(
            ["dpkg-deb", "--build", "--root-owner-group", str(root), str(dest)],
            check=True,
        )
        return dest


def _zip_directory_with_modes(src_root: Path, archive_path: Path) -> None:
    base_parent = src_root.parent
    with zipfile.ZipFile(archive_path, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for path in sorted(src_root.rglob("*")):
            rel = path.relative_to(base_parent).as_posix()
            if path.is_dir():
                info = zipfile.ZipInfo(rel + "/")
                info.external_attr = (0o40755) << 16
                zf.writestr(info, b"")
            else:
                info = zipfile.ZipInfo(rel)
                mode = path.stat().st_mode & 0o777
                info.external_attr = (0o100000 | mode) << 16
                zf.writestr(info, path.read_bytes())


def build_macos_zip(entry: dict[str, Any], out_dir: Path) -> Path:
    recipe = RECIPES[entry["id"]]
    src_dir = REPO_ROOT / entry["source_path"]
    bundle_name = recipe.mac_bundle_name or f"{entry['name']}.app"
    exec_name = recipe.mac_exec_name or entry["name"].replace(" ", "")
    version = entry["version"].lstrip("vV")

    with tempfile.TemporaryDirectory(prefix="macpkg_") as tmp:
        stage = Path(tmp)
        bundle_dir = stage / bundle_name
        existing_bundle = src_dir / bundle_name
        if existing_bundle.is_dir():
            shutil.copytree(
                existing_bundle,
                bundle_dir,
                symlinks=True,
                ignore=shutil.ignore_patterns("__pycache__", "*.pyc", ".DS_Store"),
            )
        else:
            (bundle_dir / "Contents" / "MacOS").mkdir(parents=True)
            (bundle_dir / "Contents" / "Resources").mkdir(parents=True)

        contents = bundle_dir / "Contents"
        macos_dir = contents / "MacOS"
        res_dir = contents / "Resources"
        macos_dir.mkdir(parents=True, exist_ok=True)
        res_dir.mkdir(parents=True, exist_ok=True)

        # Sync latest Python sources, icons, requirements, and fonts into Contents/Resources
        for py_file in src_dir.glob("*.py"):
            if not py_file.name.startswith("test_"):
                shutil.copy2(py_file, res_dir / py_file.name)
        for asset_name in ("requirements.txt", "icon.png", "icon.svg", "icon.icns"):
            candidate = src_dir / asset_name
            if candidate.is_file():
                shutil.copy2(candidate, res_dir / asset_name)
        for extra_rel in recipe.extra_sources:
            extra_src = REPO_ROOT / extra_rel
            if extra_src.is_file():
                shutil.copy2(extra_src, res_dir / extra_src.name)
        if recipe.bundle_fonts:
            _copy_bundled_fonts(res_dir / "fonts")

        # Update or write Info.plist
        plist_path = contents / "Info.plist"
        if plist_path.is_file():
            with plist_path.open("rb") as fh:
                plist_data = plistlib.load(fh)
        else:
            plist_data = {
                "CFBundleName": entry["name"],
                "CFBundleDisplayName": entry["name"],
                "CFBundleIdentifier": entry["package_id"],
                "CFBundlePackageType": "APPL",
                "CFBundleExecutable": exec_name,
                "CFBundleIconFile": "icon.png",
                "NSHighResolutionCapable": True,
                "LSMinimumSystemVersion": "12.0",
            }
        plist_data["CFBundleVersion"] = version
        plist_data["CFBundleShortVersionString"] = version

        # On macOS build runners, convert icon.png -> icon.icns cleanly if tools exist
        icon_png = res_dir / "icon.png"
        if sys.platform == "darwin" and icon_png.is_file() and shutil.which("sips") and shutil.which("iconutil"):
            iconset = stage / "icon.iconset"
            iconset.mkdir(exist_ok=True)
            for size in (16, 32, 64, 128, 256, 512):
                subprocess.run(
                    ["sips", "-z", str(size), str(size), str(icon_png), "--out", str(iconset / f"icon_{size}x{size}.png")],
                    stdin=subprocess.DEVNULL,
                    capture_output=True,
                    timeout=30,
                    check=False,
                )
            icns_out = res_dir / "icon.icns"
            icns_res = subprocess.run(
                ["iconutil", "-c", "icns", str(iconset), "-o", str(icns_out)],
                stdin=subprocess.DEVNULL,
                capture_output=True,
                timeout=30,
                check=False,
            )
            if icns_res.returncode == 0 and icns_out.is_file():
                plist_data["CFBundleIconFile"] = "icon.icns"

        with plist_path.open("wb") as fh:
            plistlib.dump(plist_data, fh)

        # Self-healing MacOS launcher executable inside bundle
        launcher = macos_dir / exec_name
        launcher.write_text(
            "#!/usr/bin/env bash\n"
            "set -euo pipefail\n"
            'export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"\n'
            'BUNDLE_MACOS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"\n'
            'BUNDLE_RESOURCES_DIR="$(cd "$BUNDLE_MACOS_DIR/../Resources" && pwd)"\n'
            'APP_ROOT_DIR="$(cd "$BUNDLE_MACOS_DIR/../../.." && pwd)"\n'
            f'TARGET_SCRIPT="$BUNDLE_RESOURCES_DIR/{recipe.entrypoint}"\n'
            f'if [[ -f "$APP_ROOT_DIR/{recipe.entrypoint}" ]]; then\n'
            f'    TARGET_SCRIPT="$APP_ROOT_DIR/{recipe.entrypoint}"\n'
            "fi\n"
            f'VENV_SUPPORT="$HOME/Library/Application Support/VibeStore/venvs/{entry["package_id"]}/bin/python3"\n'
            'if [[ -x "$BUNDLE_RESOURCES_DIR/.venv/bin/python3" ]]; then\n'
            '    exec "$BUNDLE_RESOURCES_DIR/.venv/bin/python3" "$TARGET_SCRIPT" "$@"\n'
            'elif [[ -x "$VENV_SUPPORT" ]]; then\n'
            '    exec "$VENV_SUPPORT" "$TARGET_SCRIPT" "$@"\n'
            'elif [[ -x "$APP_ROOT_DIR/.venv/bin/python3" ]]; then\n'
            '    exec "$APP_ROOT_DIR/.venv/bin/python3" "$TARGET_SCRIPT" "$@"\n'
            "fi\n"
            'exec /usr/bin/env python3 "$TARGET_SCRIPT" "$@"\n',
            encoding="utf-8",
        )
        launcher.chmod(0o755)

        if sys.platform == "darwin" and shutil.which("codesign"):
            subprocess.run(
                ["codesign", "--force", "--deep", "--sign", "-", str(bundle_dir)],
                stdin=subprocess.DEVNULL,
                capture_output=True,
                timeout=60,
                check=False,
            )

        dest = out_dir / entry["asset_name"]
        if sys.platform == "darwin" and shutil.which("ditto"):
            subprocess.run(
                ["ditto", "-c", "-k", "--sequesterRsrc", "--keepParent", str(bundle_dir), str(dest)],
                stdin=subprocess.DEVNULL,
                timeout=60,
                check=True,
            )
        else:
            _zip_directory_with_modes(bundle_dir, dest)
        return dest


def build_windows_exe(entry: dict[str, Any], out_dir: Path) -> Path:
    if sys.platform != "win32":
        raise RuntimeError(
            f"Building Windows PyInstaller binary ({entry['asset_name']}) requires a Windows host "
            "or GitHub Actions windows-latest runner."
        )
    recipe = RECIPES[entry["id"]]
    src_dir = REPO_ROOT / entry["source_path"]
    exe_stem = Path(entry["asset_name"]).stem

    with tempfile.TemporaryDirectory(prefix=f"pyi_{exe_stem}_") as tmp:
        stage = Path(tmp)
        dist_dir = stage / "dist"
        work_dir = stage / "build"
        spec_dir = stage / "spec"
        cmd = [
            sys.executable,
            "-m",
            "PyInstaller",
            "--noconfirm",
            "--clean",
            "--onefile",
            "--windowed",
            "--name",
            exe_stem,
            "--distpath",
            str(dist_dir),
            "--workpath",
            str(work_dir),
            "--specpath",
            str(spec_dir),
        ]
        if recipe.icon_rel and (src_dir / recipe.icon_rel).is_file():
            cmd.extend(["--icon", str(src_dir / recipe.icon_rel)])
        for data_spec in recipe.win_add_data:
            cmd.extend(["--add-data", data_spec])
        if recipe.bundle_fonts:
            fonts_stage = stage / "fonts"
            _copy_bundled_fonts(fonts_stage)
            if fonts_stage.is_dir():
                cmd.extend(["--add-data", f"{fonts_stage};fonts"])
        for asset in ("icon.ico", "icon.png", "icon.svg"):
            if (src_dir / asset).is_file():
                cmd.extend(["--add-data", f"{src_dir / asset};."])

        cmd.append(str(src_dir / recipe.entrypoint))
        for _i, _arg in enumerate(cmd[:-1]):
            if _arg == "--add-data":
                _sep = ";" if ";" in cmd[_i + 1] else ":"
                if _sep in cmd[_i + 1]:
                    _src, _dst = cmd[_i + 1].split(_sep, 1)
                    if not Path(_src).is_absolute():
                        cmd[_i + 1] = f"{(src_dir / _src).resolve()}{_sep}{_dst}"
        subprocess.run(cmd, cwd=str(src_dir), check=True)
        built_exe = dist_dir / f"{exe_stem}.exe"
        dest = out_dir / entry["asset_name"]
        shutil.copy2(built_exe, dest)
        return dest


def build_vscode_vsix(entry: dict[str, Any], out_dir: Path) -> Path:
    src_dir = REPO_ROOT / entry["source_path"]
    env = os.environ.copy()
    corepack_shims = "/usr/share/nodejs/corepack/shims"
    if Path(corepack_shims).is_dir() and corepack_shims not in env.get("PATH", ""):
        env["PATH"] = f"{corepack_shims}:{env.get('PATH', '')}"

    npm_bin = shutil.which("npm", path=env.get("PATH"))
    npx_bin = shutil.which("npx", path=env.get("PATH"))
    if not npm_bin or not npx_bin:
        raise RuntimeError("npm/npx not found on PATH; cannot build VS Code .vsix extension.")

    if not (src_dir / "node_modules").is_dir():
        subprocess.run([npm_bin, "install", "--no-audit", "--no-fund"], cwd=str(src_dir), env=env, check=True)
    subprocess.run([npm_bin, "run", "compile"], cwd=str(src_dir), env=env, check=True)
    subprocess.run([npm_bin, "test"], cwd=str(src_dir), env=env, check=True)

    dest = (out_dir / entry["asset_name"]).resolve()
    subprocess.run(
        [
            npx_bin,
            "vsce",
            "package",
            "--no-dependencies",
            "--allow-missing-repository",
            "-o",
            str(dest),
        ],
        cwd=str(src_dir),
        env=env,
        check=True,
    )
    return dest


def build_artifact(entry: dict[str, Any], out_dir: Path) -> Path:
    out_dir.mkdir(parents=True, exist_ok=True)
    plat = entry["platform"]
    if plat == "android":
        return build_android_apk(entry, out_dir)
    if plat == "linux":
        return build_linux_deb(entry, out_dir)
    if plat == "macos":
        return build_macos_zip(entry, out_dir)
    if plat == "windows":
        return build_windows_exe(entry, out_dir)
    if plat == "vscode":
        return build_vscode_vsix(entry, out_dir)
    raise RuntimeError(f"Unsupported platform: {plat}")


# ---------------------------------------------------------------------------
# GitHub Release & Git Commit Helpers
# ---------------------------------------------------------------------------
def ensure_gh_release_exists(
    repo: str,
    tag: str,
    title: str,
    dry_run: bool,
    is_latest: Optional[bool] = None,
) -> None:
    if dry_run:
        print(f"[dry-run] gh release view {tag} -R {repo} || gh release create {tag} -R {repo}")
        return
    view = subprocess.run(
        ["gh", "release", "view", tag, "-R", repo],
        capture_output=True,
        text=True,
        check=False,
    )
    if view.returncode != 0:
        cmd = [
            "gh",
            "release",
            "create",
            tag,
            "-R",
            repo,
            "--title",
            title,
            "--notes",
            f"Automated VibeStore release ({tag})",
        ]
        if is_latest is True:
            cmd.append("--latest")
        elif is_latest is False:
            cmd.append("--latest=false")
        subprocess.run(cmd, check=True)
    elif is_latest is True:
        subprocess.run(["gh", "release", "edit", tag, "-R", repo, "--latest"], check=True)


def list_existing_release_assets(repo: str, tag: str) -> set[str]:
    view = subprocess.run(
        ["gh", "release", "view", tag, "-R", repo, "--json", "assets"],
        capture_output=True,
        text=True,
        check=False,
    )
    if view.returncode != 0:
        return set()
    try:
        payload = json.loads(view.stdout)
        return {
            str(a.get("name", "")).strip()
            for a in payload.get("assets", [])
            if a.get("name")
        }
    except (ValueError, TypeError):
        return set()


def upload_release_assets(
    repo: str,
    tag: str,
    assets: list[Path],
    dry_run: bool,
    is_latest: Optional[bool] = None,
    skip_existing: bool = False,
) -> None:
    if not assets:
        return
    to_upload = list(assets)
    if skip_existing and not dry_run:
        existing = list_existing_release_assets(repo, tag)
        skipped = [a.name for a in to_upload if a.name in existing]
        to_upload = [a for a in to_upload if a.name not in existing]
        for name in skipped:
            print(f"    [skip-existing] {name} already exists in release '{tag}'")
        if not to_upload:
            return
    cmd = ["gh", "release", "upload", tag, *[str(a) for a in to_upload], "-R", repo, "--clobber"]
    if dry_run:
        suffix = " (skipping already uploaded assets)" if skip_existing else ""
        print(f"[dry-run] {' '.join(cmd)}{suffix}")
        return
    ensure_gh_release_exists(repo, tag, f"Vibe-Coded ({tag})", dry_run=False, is_latest=is_latest)
    subprocess.run(cmd, check=True)


def commit_and_push_catalog(
    paths_to_stage: list[Path],
    summary_msg: str,
    push: bool,
    dry_run: bool,
) -> None:
    rel_paths = sorted({str(p.resolve().relative_to(REPO_ROOT.resolve())) for p in paths_to_stage})
    if dry_run:
        print(f"[dry-run] git add {' '.join(rel_paths)}")
        print(f"[dry-run] git commit -m {summary_msg!r}")
        if push:
            print("[dry-run] git push")
        return

    subprocess.run(["git", "add", "--", *rel_paths], cwd=str(REPO_ROOT), check=True)
    diff_res = subprocess.run(
        ["git", "diff", "--cached", "--quiet"],
        cwd=str(REPO_ROOT),
        check=False,
    )
    if diff_res.returncode == 0:
        print("[git] No catalog/version changes to commit.")
        return
    subprocess.run(["git", "commit", "-m", summary_msg], cwd=str(REPO_ROOT), check=True)
    if push:
        subprocess.run(["git", "push"], cwd=str(REPO_ROOT), check=True)


# ---------------------------------------------------------------------------
# GitHub Actions CI Matrix & Metadata Merge Helpers
# ---------------------------------------------------------------------------
def build_ci_matrices(
    catalog: dict[str, Any],
    changed_paths: list[str],
    targets_input: str = "",
    bump: str = "none",
) -> dict[str, list[dict[str, str]]]:
    apps: list[dict[str, Any]] = catalog["apps"]
    selected: list[dict[str, Any]] = []
    seen: set[str] = set()

    clean_targets = targets_input.strip()
    if clean_targets:
        if clean_targets.lower() == "all":
            selected = list(apps)
        else:
            raw_list = [t.strip() for t in clean_targets.split(",") if t.strip()]
            selected = resolve_targets(catalog, raw_list, select_all=False)
    else:
        norm_changed = [p.strip().replace("\\", "/") for p in changed_paths if p.strip()]
        for entry in apps:
            src = entry.get("source_path", "").rstrip("/")
            if not src:
                continue
            if any(p == src or p.startswith(src + "/") for p in norm_changed):
                if entry["id"] not in seen:
                    selected.append(entry)
                    seen.add(entry["id"])

    by_platform: dict[str, list[dict[str, str]]] = {p: [] for p in sorted(VALID_PLATFORMS)}
    for entry in selected:
        ver = entry["version"]
        if bump in ("major", "minor", "patch"):
            ver = bump_semver(ver, bump)
        by_platform[entry["platform"]].append(
            {
                "id": entry["id"],
                "name": entry["name"],
                "source_path": entry["source_path"],
                "version": ver,
                "asset_name": entry["asset_name"],
            }
        )
    return by_platform


def apply_release_metadata(catalog: dict[str, Any], meta_dir: Path) -> list[Path]:
    touched: list[Path] = [CATALOG_PATH]
    by_id = {entry["id"]: entry for entry in catalog["apps"]}
    newest_ts = catalog.get("updated_at", "")
    for meta_file in sorted(meta_dir.rglob("*.meta.json")):
        meta = json.loads(meta_file.read_text(encoding="utf-8"))
        entry = by_id.get(meta["id"])
        if not entry:
            continue
        if meta["version"] != entry["version"]:
            touched.extend(update_app_version_files(entry, meta["version"], dry_run=False))
            entry["version"] = meta["version"]
        if meta.get("version_code") is not None:
            entry["version_code"] = int(meta["version_code"])
        entry["sha256"] = meta["sha256"]
        entry["updated_at"] = meta["updated_at"]
        if meta["updated_at"] > newest_ts:
            newest_ts = meta["updated_at"]
    catalog["updated_at"] = newest_ts or utc_now_iso()
    save_catalog(catalog)
    return touched


# ---------------------------------------------------------------------------
# Main CLI
# ---------------------------------------------------------------------------
def main() -> int:
    parser = argparse.ArgumentParser(
        description="Build, hash, publish to GitHub Releases, and update catalog.json."
    )
    parser.add_argument("targets", nargs="*", help="App folder paths (e.g. Android/fx-991de-x) or catalog IDs.")
    parser.add_argument("--all", action="store_true", help="Target every entry in catalog.json.")
    parser.add_argument("--platform", choices=sorted(VALID_PLATFORMS), help="Filter targets to a single platform.")
    parser.add_argument("--bump", choices=("major", "minor", "patch", "none"), help="Increment semantic version before building.")
    parser.add_argument("--set-version", default="", help="Explicitly set version string before building.")
    parser.add_argument("--out-dir", default="dist", help="Output directory for built artifacts (default: dist/).")
    parser.add_argument("--tag", default="latest", help="GitHub Release tag for rolling download URLs (default: latest).")
    parser.add_argument("--version-tag", action="store_true", help="Also create/upload per-app versioned tag (<id>-v<version>).")
    parser.add_argument("--build-only", action="store_true", help="Build artifacts and update catalog.json without gh upload or git commit.")
    parser.add_argument("--no-catalog", action="store_true", help="Do not modify catalog.json (useful for local-only builds).")
    parser.add_argument("--skip-existing", action="store_true", help="Skip uploading assets that already exist in the target GitHub Release.")
    parser.add_argument("--no-commit", action="store_true", help="Skip git commit/push after release upload.")
    parser.add_argument("--no-push", action="store_true", help="Commit updated catalog.json locally without git push.")
    parser.add_argument("--dry-run", action="store_true", help="Preview version bumps, builds, uploads, and git actions without changes.")
    parser.add_argument("--verify-catalog", action="store_true", help="Validate catalog.json schema and exit.")
    parser.add_argument("--ci-matrix", action="store_true", help="Emit JSON build matrices for GitHub Actions.")
    parser.add_argument("--changed-files", default="", help="File containing newline-separated changed repo paths for --ci-matrix.")
    parser.add_argument("--targets-input", default="", help="Comma-separated workflow_dispatch targets or 'all' for --ci-matrix.")
    parser.add_argument("--apply-meta", default="", help="Directory of *.meta.json files to merge into catalog.json.")
    args = parser.parse_args()

    catalog = load_catalog()
    schema_errors = validate_catalog(catalog, require_hashes=False)
    if schema_errors:
        for err in schema_errors:
            print(f"[catalog error] {err}", file=sys.stderr)
        return 1

    if args.verify_catalog:
        print(f"catalog.json valid ({len(catalog['apps'])} entries).")
        return 0

    if args.ci_matrix:
        changed: list[str] = []
        if args.changed_files and Path(args.changed_files).is_file():
            changed = Path(args.changed_files).read_text(encoding="utf-8").splitlines()
        matrices = build_ci_matrices(
            catalog,
            changed_paths=changed,
            targets_input=args.targets_input,
            bump=args.bump or "none",
        )
        print(json.dumps(matrices))
        return 0

    if args.apply_meta:
        touched = apply_release_metadata(catalog, Path(args.apply_meta))
        print(f"Updated catalog.json and {len(touched) - 1} version file(s).")
        return 0

    if args.bump == "none":
        args.bump = None

    selected = resolve_targets(catalog, args.targets, args.all, platform_filter=args.platform)
    if not selected:
        print("No matching targets selected.")
        return 0

    out_dir = (REPO_ROOT / args.out_dir).resolve()
    repo = str(catalog.get("repo") or DEFAULT_REPO)
    now_iso = utc_now_iso()
    built_assets: list[Path] = []
    staged_files: list[Path] = [CATALOG_PATH]
    release_meta: list[dict[str, Any]] = []

    for entry in selected:
        old_ver = entry["version"]
        if args.set_version:
            new_ver = args.set_version.strip()
        elif args.bump:
            new_ver = bump_semver(old_ver, args.bump)
        else:
            new_ver = old_ver

        print(f"==> {entry['id']} ({entry['platform']}): {entry['source_path']} v{old_ver} -> v{new_ver}")
        if args.dry_run:
            if new_ver != old_ver:
                touched = update_app_version_files(entry, new_ver, dry_run=True)
                print(f"    [dry-run] would bump version files: {[p.name for p in touched]}")
            print(f"    [dry-run] would build {entry['asset_name']} into {out_dir}")
            if not args.no_catalog:
                print(f"    [dry-run] would compute sha256 and update catalog.json")
            continue

        if new_ver != old_ver:
            touched = update_app_version_files(entry, new_ver, dry_run=False)
            staged_files.extend(touched)
            entry["version"] = new_ver

        artifact = build_artifact(entry, out_dir)
        sha = compute_sha256(artifact)
        entry["sha256"] = sha
        entry["updated_at"] = now_iso
        built_assets.append(artifact)
        meta = {
            "id": entry["id"],
            "version": entry["version"],
            "version_code": entry.get("version_code"),
            "asset_name": entry["asset_name"],
            "sha256": sha,
            "updated_at": now_iso,
        }
        release_meta.append(meta)
        (out_dir / f"{entry['id']}.meta.json").write_text(
            json.dumps(meta, indent=2) + "\n", encoding="utf-8"
        )
        print(f"    built: {artifact.name} (sha256: {sha})")

    if args.dry_run:
        if not args.build_only:
            ensure_gh_release_exists(repo, args.tag, f"Vibe-Coded ({args.tag})", dry_run=True)
            upload_release_assets(
                repo,
                args.tag,
                [out_dir / e["asset_name"] for e in selected],
                dry_run=True,
                skip_existing=args.skip_existing,
            )
            if not args.no_commit:
                commit_and_push_catalog(
                    staged_files,
                    f"release: update catalog for {', '.join(e['id'] for e in selected)}",
                    push=not args.no_push,
                    dry_run=True,
                )
        print(f"[dry-run] Verified {len(selected)} target(s).")
        return 0

    if not args.no_catalog:
        catalog["updated_at"] = now_iso
        save_catalog(catalog)

    if args.build_only:
        print(f"Build-only complete ({len(built_assets)} artifact(s) in {out_dir}).")
        return 0

    if not shutil.which("gh"):
        raise SystemExit("GitHub CLI (`gh`) not found on PATH.")

    upload_release_assets(
        repo,
        args.tag,
        built_assets,
        dry_run=False,
        is_latest=(args.tag == "latest"),
        skip_existing=args.skip_existing,
    )
    if args.version_tag:
        for entry, artifact in zip(selected, built_assets):
            vtag = f"{entry['id']}-v{entry['version']}"
            ensure_gh_release_exists(
                repo, vtag, f"{entry['name']} v{entry['version']}", dry_run=False, is_latest=False
            )
            upload_release_assets(
                repo,
                vtag,
                [artifact],
                dry_run=False,
                is_latest=False,
                skip_existing=args.skip_existing,
            )
        if args.tag == "latest":
            ensure_gh_release_exists(repo, "latest", "Vibe-Coded (latest)", dry_run=False, is_latest=True)

    if not args.no_commit and not args.no_catalog:
        summary = f"release: publish {', '.join(e['id'] + '@' + e['version'] for e in selected)}"
        commit_and_push_catalog(staged_files, summary, push=not args.no_push, dry_run=False)

    return 0


if __name__ == "__main__":
    sys.exit(main())
