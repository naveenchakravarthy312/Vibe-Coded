#!/usr/bin/env python3
"""
VibeStore Core — Catalog sync, SHA-256 verification, version detection, and native
install/update engine for Linux, macOS, Windows, and VS Code extensions.
"""

from __future__ import annotations

import hashlib
import json
import os
import platform
import plistlib
import re
import shutil
import subprocess
import sys
import tempfile
import urllib.error
import urllib.parse
import urllib.request
import zipfile
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Any, Callable, Optional

APP_NAME = "VibeStore"
APP_VERSION = "1.0.1"
DEFAULT_REPO = "naveenchakravarthy312/Vibe-Coded"
DEFAULT_CATALOG_URL = (
    f"https://raw.githubusercontent.com/{DEFAULT_REPO}/main/catalog.json"
)
VALID_PLATFORMS = ("android", "linux", "macos", "windows", "vscode")
SHA256_HEX_RE = re.compile(r"^[0-9a-fA-F]{64}$")
USER_AGENT = f"VibeStore/{APP_VERSION}"


class VibeStoreError(RuntimeError):
    """Base error for VibeStore sync, verification, or installation failures."""


class ChecksumError(VibeStoreError):
    """Raised when SHA-256 verification fails or checksum metadata is invalid."""


@dataclass(frozen=True)
class CatalogApp:
    id: str
    name: str
    platform: str
    version: str
    package_id: str
    summary: str
    asset_name: str
    download_url: str
    sha256: str
    updated_at: str
    source_path: str = ""
    version_code: Optional[int] = None
    bundle_name: str = ""
    bin_name: str = ""
    desktop_exec: str = ""
    depends: tuple[str, ...] = ()

    @classmethod
    def from_dict(cls, raw: dict[str, Any]) -> "CatalogApp":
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
        missing = [key for key in required if key not in raw]
        if missing:
            raise VibeStoreError(f"Catalog entry missing required fields: {missing}")

        plat = str(raw["platform"]).strip().lower()
        if plat not in VALID_PLATFORMS:
            raise VibeStoreError(f"Unsupported platform '{plat}' in entry '{raw.get('id')}'")

        depends_raw = raw.get("depends") or ()
        if isinstance(depends_raw, str):
            depends_tuple = tuple(x.strip() for x in depends_raw.split(",") if x.strip())
        else:
            depends_tuple = tuple(str(x).strip() for x in depends_raw if str(x).strip())

        vc = raw.get("version_code")
        return cls(
            id=str(raw["id"]).strip(),
            name=str(raw["name"]).strip(),
            platform=plat,
            version=str(raw["version"]).strip(),
            package_id=str(raw["package_id"]).strip(),
            summary=str(raw["summary"]).strip(),
            asset_name=str(raw["asset_name"]).strip(),
            download_url=str(raw["download_url"]).strip(),
            sha256=str(raw["sha256"] or "").strip().lower(),
            updated_at=str(raw["updated_at"]).strip(),
            source_path=str(raw.get("source_path") or "").strip(),
            version_code=int(vc) if vc is not None else None,
            bundle_name=str(raw.get("bundle_name") or "").strip(),
            bin_name=str(raw.get("bin_name") or "").strip(),
            desktop_exec=str(raw.get("desktop_exec") or "").strip(),
            depends=depends_tuple,
        )


@dataclass(frozen=True)
class Catalog:
    schema_version: int
    repo: str
    updated_at: str
    apps: list[CatalogApp]
    github_raw_url: str = DEFAULT_CATALOG_URL
    release_tag: str = "latest"

    @classmethod
    def from_dict(cls, raw: dict[str, Any]) -> "Catalog":
        if isinstance(raw, list):
            apps = [CatalogApp.from_dict(item) for item in raw]
            return cls(
                schema_version=1,
                repo=DEFAULT_REPO,
                updated_at="",
                apps=apps,
            )
        if not isinstance(raw, dict) or not isinstance(raw.get("apps"), list):
            raise VibeStoreError("Invalid catalog.json: expected object with 'apps' array")
        apps = [CatalogApp.from_dict(item) for item in raw["apps"]]
        return cls(
            schema_version=int(raw.get("schema_version", 1)),
            repo=str(raw.get("repo") or DEFAULT_REPO),
            updated_at=str(raw.get("updated_at") or ""),
            apps=apps,
            github_raw_url=str(raw.get("github_raw_url") or DEFAULT_CATALOG_URL),
            release_tag=str(raw.get("release_tag") or "latest"),
        )


@dataclass(frozen=True)
class InstalledInfo:
    version: str
    source: str
    location: str = ""


@dataclass(frozen=True)
class AppStatus:
    app: CatalogApp
    status: str  # "installed" | "update_available" | "not_installed"
    installed_version: Optional[str] = None
    install_source: str = ""
    install_location: str = ""

    @property
    def status_label(self) -> str:
        if self.status == "update_available" and self.installed_version:
            return f"Update Available (v{self.installed_version} -> v{self.app.version})"
        if self.status == "installed":
            return f"Installed (v{self.installed_version or self.app.version})"
        return "Not Installed"


@dataclass
class StoreConfig:
    catalog_url: str = DEFAULT_CATALOG_URL
    github_token: str = ""
    theme_mode: str = "dark"  # "dark" | "light"
    show_all_platforms: bool = False


@dataclass(frozen=True)
class InstallResult:
    app: CatalogApp
    success: bool
    message: str
    artifact_path: Optional[Path] = None
    dry_run: bool = False


# ---------------------------------------------------------------------------
# Paths & Configuration
# ---------------------------------------------------------------------------
def get_cache_dir() -> Path:
    if sys.platform == "win32":
        base = Path(os.environ.get("LOCALAPPDATA") or (Path.home() / "AppData" / "Local"))
        return base / "VibeStore" / "cache"
    xdg = os.environ.get("XDG_CACHE_HOME")
    base = Path(xdg) if xdg else (Path.home() / ".cache")
    return base / "vibestore"


def get_config_dir() -> Path:
    if sys.platform == "win32":
        base = Path(os.environ.get("LOCALAPPDATA") or (Path.home() / "AppData" / "Local"))
        return base / "VibeStore" / "config"
    xdg = os.environ.get("XDG_CONFIG_HOME")
    base = Path(xdg) if xdg else (Path.home() / ".config")
    return base / "vibestore"


def get_data_dir() -> Path:
    if sys.platform == "win32":
        base = Path(os.environ.get("LOCALAPPDATA") or (Path.home() / "AppData" / "Local"))
        return base / "VibeStore"
    if sys.platform == "darwin":
        return Path.home() / "Library" / "Application Support" / "VibeStore"
    xdg = os.environ.get("XDG_DATA_HOME")
    base = Path(xdg) if xdg else (Path.home() / ".local" / "share")
    return base / "vibestore"


def get_cache_catalog_path() -> Path:
    return get_cache_dir() / "catalog.json"


def get_config_path() -> Path:
    return get_config_dir() / "config.json"


def get_manifest_path() -> Path:
    return get_data_dir() / "manifest.json"


def load_config(config_path: Optional[Path] = None) -> StoreConfig:
    path = config_path or get_config_path()
    if not path.is_file():
        return StoreConfig()
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
        return StoreConfig(
            catalog_url=str(data.get("catalog_url") or DEFAULT_CATALOG_URL).strip(),
            github_token=str(data.get("github_token") or "").strip(),
            theme_mode=str(data.get("theme_mode") or "dark").strip().lower(),
            show_all_platforms=bool(data.get("show_all_platforms", False)),
        )
    except Exception:
        return StoreConfig()


def save_config(cfg: StoreConfig, config_path: Optional[Path] = None) -> None:
    path = config_path or get_config_path()
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(asdict(cfg), indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, path)
    if sys.platform != "win32":
        try:
            os.chmod(path, 0o600)
        except OSError:
            pass


def resolve_github_token(explicit_token: str = "", config: Optional[StoreConfig] = None) -> str:
    """Resolve GitHub token from CLI arg -> config -> env vars -> `gh auth token`."""
    if explicit_token.strip():
        return explicit_token.strip()
    if config and config.github_token.strip():
        return config.github_token.strip()
    for env_key in ("VIBESTORE_GITHUB_TOKEN", "GH_TOKEN", "GITHUB_TOKEN"):
        val = os.environ.get(env_key, "").strip()
        if val:
            return val
    gh_bin = shutil.which("gh")
    if gh_bin:
        try:
            res = subprocess.run(
                [gh_bin, "auth", "token"],
                capture_output=True,
                text=True,
                timeout=3,
                check=False,
            )
            if res.returncode == 0 and res.stdout.strip():
                return res.stdout.strip()
        except Exception:
            pass
    return ""


# ---------------------------------------------------------------------------
# Version Parsing & Comparison
# ---------------------------------------------------------------------------
_VER_SPLIT_RE = re.compile(r"[._+-]")


def parse_version(version_str: str) -> tuple[tuple[int, ...], str]:
    """
    Parse version strings like '1.0', '1.2.3', 'v1.4.0-1', '1.2.0-beta.1'
    into ((major, minor, patch, ...), prerelease_suffix).
    Strips trailing Debian package revision '-N' if purely numeric after base semver.
    """
    raw = (version_str or "").strip()
    if raw.lower().startswith("v"):
        raw = raw[1:]
    # Strip epoch if present (e.g., 1:1.0.0)
    if ":" in raw:
        raw = raw.split(":", 1)[1]

    # Separate Debian revision or prerelease suffix
    pre = ""
    base = raw
    if "-" in raw:
        left, right = raw.split("-", 1)
        if not right.isdigit():
            pre = right
        base = left

    nums: list[int] = []
    for part in _VER_SPLIT_RE.split(base):
        if not part:
            continue
        m = re.match(r"^(\d+)", part)
        if m:
            nums.append(int(m.group(1)))
        else:
            break
    while len(nums) < 3:
        nums.append(0)
    return tuple(nums), pre


def compare_versions(installed: str, remote: str) -> int:
    """Return -1 if installed < remote, 0 if equal, 1 if installed > remote."""
    a_nums, a_pre = parse_version(installed)
    b_nums, b_pre = parse_version(remote)
    max_len = max(len(a_nums), len(b_nums))
    a_pad = a_nums + (0,) * (max_len - len(a_nums))
    b_pad = b_nums + (0,) * (max_len - len(b_nums))
    if a_pad < b_pad:
        return -1
    if a_pad > b_pad:
        return 1
    # Release > prerelease for same numeric version
    if a_pre and not b_pre:
        return -1
    if not a_pre and b_pre:
        return 1
    if a_pre < b_pre:
        return -1
    if a_pre > b_pre:
        return 1
    return 0


# ---------------------------------------------------------------------------
# Catalog Sync & Cache
# ---------------------------------------------------------------------------
def _make_request(url: str, token: str = "", accept: str = "") -> urllib.request.Request:
    headers = {"User-Agent": USER_AGENT}
    if accept:
        headers["Accept"] = accept
    if token:
        headers["Authorization"] = f"Bearer {token}"
    return urllib.request.Request(url, headers=headers)


def load_cached_catalog(cache_path: Optional[Path] = None) -> Optional[Catalog]:
    path = cache_path or get_cache_catalog_path()
    if not path.is_file():
        return None
    data = json.loads(path.read_text(encoding="utf-8"))
    return Catalog.from_dict(data)


def save_cached_catalog(raw_bytes: bytes, cache_path: Optional[Path] = None) -> Path:
    path = cache_path or get_cache_catalog_path()
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(".json.tmp")
    tmp.write_bytes(raw_bytes)
    os.replace(tmp, path)
    return path


def sync_catalog(
    catalog_url: str = DEFAULT_CATALOG_URL,
    token: str = "",
    cache_path: Optional[Path] = None,
    offline: bool = False,
    timeout: int = 15,
) -> tuple[Catalog, bool, str]:
    """
    Fetch catalog.json from GitHub raw URL (falling back to local offline cache).
    Returns (Catalog, used_cache, warning_or_status_message).
    """
    cache_file = cache_path or get_cache_catalog_path()
    if offline:
        cached = load_cached_catalog(cache_file)
        if cached is not None:
            return cached, True, f"Loaded offline cache ({cache_file})"
        raise VibeStoreError(f"Offline mode requested, but no cache exists at {cache_file}")

    try:
        req = _make_request(catalog_url, token=token, accept="application/json")
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            raw_bytes = resp.read()
        parsed = Catalog.from_dict(json.loads(raw_bytes.decode("utf-8")))
        save_cached_catalog(raw_bytes, cache_file)
        return parsed, False, "Synced from GitHub"
    except Exception as exc:
        cached = load_cached_catalog(cache_file)
        if cached is not None:
            return cached, True, f"Offline cache fallback ({exc})"
        # Check repo-local catalog.json as a development convenience if running inside repo
        repo_local = Path(__file__).resolve().parent.parent.parent / "catalog.json"
        if repo_local.is_file():
            raw_bytes = repo_local.read_bytes()
            parsed = Catalog.from_dict(json.loads(raw_bytes.decode("utf-8")))
            return parsed, True, f"Repo fallback ({exc})"
        raise VibeStoreError(f"Failed to fetch catalog from {catalog_url}: {exc}") from exc


# ---------------------------------------------------------------------------
# Host Platform & Version Detection
# ---------------------------------------------------------------------------
def detect_host_platform() -> str:
    if sys.platform.startswith("linux"):
        return "linux"
    if sys.platform == "darwin":
        return "macos"
    if sys.platform == "win32":
        return "windows"
    return "linux"


def find_vscode_cli() -> Optional[str]:
    direct = shutil.which("code")
    if direct:
        return direct
    if sys.platform == "darwin":
        mac_code = Path("/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")
        if mac_code.is_file():
            return str(mac_code)
    if sys.platform == "win32":
        local_app = Path(os.environ.get("LOCALAPPDATA") or (Path.home() / "AppData" / "Local"))
        candidates = [
            local_app / "Programs" / "Microsoft VS Code" / "bin" / "code.cmd",
            Path(os.environ.get("ProgramFiles", r"C:\Program Files"))
            / "Microsoft VS Code"
            / "bin"
            / "code.cmd",
        ]
        for cand in candidates:
            if cand.is_file():
                return str(cand)
    return None


def filter_host_apps(
    apps: list[CatalogApp],
    host_platform: Optional[str] = None,
    include_vscode: Optional[bool] = None,
    show_all: bool = False,
) -> list[CatalogApp]:
    if show_all:
        return list(apps)
    host = host_platform or detect_host_platform()
    if include_vscode is None:
        include_vscode = find_vscode_cli() is not None
    allowed = {host}
    if include_vscode:
        allowed.add("vscode")
    return [app for app in apps if app.platform in allowed]


def load_local_manifest(manifest_path: Optional[Path] = None) -> dict[str, dict[str, Any]]:
    path = manifest_path or get_manifest_path()
    if not path.is_file():
        return {}
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
        return data if isinstance(data, dict) else {}
    except Exception:
        return {}


def save_local_manifest_entry(
    app: CatalogApp,
    location: str = "",
    manifest_path: Optional[Path] = None,
) -> None:
    path = manifest_path or get_manifest_path()
    path.parent.mkdir(parents=True, exist_ok=True)
    manifest = load_local_manifest(path)
    manifest[app.id] = {
        "id": app.id,
        "name": app.name,
        "platform": app.platform,
        "package_id": app.package_id,
        "version": app.version,
        "sha256": app.sha256,
        "location": location,
        "updated_at": app.updated_at,
    }
    tmp = path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, path)


def parse_dpkg_query_output(output: str) -> dict[str, InstalledInfo]:
    """Parse `dpkg-query -W -f='${Package}\t${db:Status-Status}\t${Version}\n'` output."""
    installed: dict[str, InstalledInfo] = {}
    for line in output.splitlines():
        parts = line.strip().split("\t")
        if len(parts) >= 3 and parts[1] == "installed" and parts[2]:
            installed[parts[0]] = InstalledInfo(
                version=parts[2],
                source="dpkg",
                location=f"dpkg:{parts[0]}",
            )
    return installed


def parse_vscode_extensions_output(output: str) -> dict[str, InstalledInfo]:
    """Parse `code --list-extensions --show-versions` lines (`publisher.name@1.0.0`)."""
    installed: dict[str, InstalledInfo] = {}
    for line in output.splitlines():
        raw = line.strip()
        if "@" not in raw:
            continue
        ext_id, ver = raw.rsplit("@", 1)
        installed[ext_id.lower()] = InstalledInfo(
            version=ver.strip(),
            source="vscode",
            location=ext_id.strip(),
        )
    return installed


def _query_linux_dpkg(package_ids: list[str]) -> dict[str, InstalledInfo]:
    if not package_ids or not shutil.which("dpkg-query"):
        return {}
    try:
        res = subprocess.run(
            [
                "dpkg-query",
                "-W",
                "-f=${Package}\t${db:Status-Status}\t${Version}\n",
                *package_ids,
            ],
            capture_output=True,
            text=True,
            timeout=5,
            check=False,
        )
        return parse_dpkg_query_output(res.stdout)
    except Exception:
        return {}


def _query_vscode_extensions(code_bin: Optional[str] = None) -> dict[str, InstalledInfo]:
    exe = code_bin or find_vscode_cli()
    if not exe:
        return {}
    try:
        res = subprocess.run(
            [exe, "--list-extensions", "--show-versions"],
            capture_output=True,
            text=True,
            timeout=8,
            check=False,
        )
        if res.returncode != 0:
            return {}
        return parse_vscode_extensions_output(res.stdout)
    except Exception:
        return {}


def _read_macos_bundle_version(app: CatalogApp) -> Optional[InstalledInfo]:
    bundle_name = app.bundle_name or f"{app.name}.app"
    search_roots = [Path.home() / "Applications", Path("/Applications")]
    candidates: list[Path] = [root / bundle_name for root in search_roots]
    # Also scan top-level .app bundles in ~/Applications matching CFBundleIdentifier
    user_apps = Path.home() / "Applications"
    if user_apps.is_dir():
        candidates.extend(sorted(user_apps.glob("*.app")))

    seen: set[Path] = set()
    for bundle in candidates:
        if bundle in seen or not bundle.is_dir():
            continue
        seen.add(bundle)
        plist_path = bundle / "Contents" / "Info.plist"
        if not plist_path.is_file():
            continue
        try:
            with plist_path.open("rb") as fh:
                info = plistlib.load(fh)
            bid = str(info.get("CFBundleIdentifier") or "").strip()
            if bid == app.package_id or bundle.name == bundle_name:
                ver = str(
                    info.get("CFBundleShortVersionString")
                    or info.get("CFBundleVersion")
                    or ""
                ).strip()
                if ver:
                    return InstalledInfo(
                        version=ver,
                        source="macos-bundle",
                        location=str(bundle),
                    )
        except Exception:
            continue
    return None


def _get_windows_bin_dir() -> Path:
    local_app = Path(os.environ.get("LOCALAPPDATA") or (Path.home() / "AppData" / "Local"))
    return local_app / "VibeStore" / "bin"


def _safe_child_path(base_dir: Path, filename: str, field_name: str = "filename") -> Path:
    """Validate that `filename` is a single safe path component inside `base_dir`."""
    raw = str(filename or "").strip()
    if not raw or raw in (".", "..") or "/" in raw or "\\" in raw or Path(raw).name != raw:
        raise VibeStoreError(f"Unsafe {field_name} path component: {filename!r}")
    base_resolved = base_dir.resolve()
    candidate = (base_resolved / raw).resolve()
    if candidate.parent != base_resolved:
        raise VibeStoreError(f"Path traversal detected for {field_name}: {filename!r}")
    return candidate


class _AuthStrippingRedirectHandler(urllib.request.HTTPRedirectHandler):
    """Strip Authorization headers when redirected to a different host (e.g. GitHub -> S3/Azure CDN)."""

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        new_req = super().redirect_request(req, fp, code, msg, headers, newurl)
        if new_req is not None:
            orig_host = urllib.parse.urlparse(req.full_url).hostname or ""
            next_host = urllib.parse.urlparse(new_req.full_url).hostname or ""
            if next_host.lower() != orig_host.lower() or next_host.lower() not in ("github.com", "api.github.com"):
                for key in list(new_req.headers.keys()):
                    if key.lower() == "authorization":
                        del new_req.headers[key]
                for key in list(new_req.unredirected_hdrs.keys()):
                    if key.lower() == "authorization":
                        del new_req.unredirected_hdrs[key]
        return new_req


_SAFE_URL_OPENER = urllib.request.build_opener(_AuthStrippingRedirectHandler())


def detect_app_statuses(
    apps: list[CatalogApp],
    manifest_path: Optional[Path] = None,
) -> list[AppStatus]:
    manifest = load_local_manifest(manifest_path)

    linux_pkgs = [a.package_id for a in apps if a.platform == "linux"]
    dpkg_map = _query_linux_dpkg(linux_pkgs) if sys.platform.startswith("linux") else {}

    vscode_needed = any(a.platform == "vscode" for a in apps)
    vscode_map = _query_vscode_extensions() if vscode_needed else {}

    statuses: list[AppStatus] = []
    for app in apps:
        installed: Optional[InstalledInfo] = None

        if app.platform == "linux":
            installed = dpkg_map.get(app.package_id)
            if installed is None and app.id in manifest:
                rec = manifest[app.id]
                loc = str(rec.get("location") or "")
                if loc and Path(loc).exists():
                    installed = InstalledInfo(
                        version=str(rec.get("version") or ""),
                        source="manifest",
                        location=loc,
                    )
        elif app.platform == "macos":
            if sys.platform == "darwin":
                installed = _read_macos_bundle_version(app)
            if installed is None and app.id in manifest:
                rec = manifest[app.id]
                loc = str(rec.get("location") or "")
                if not loc or Path(loc).exists():
                    installed = InstalledInfo(
                        version=str(rec.get("version") or ""),
                        source="manifest",
                        location=loc,
                    )
        elif app.platform == "windows":
            try:
                bin_exe = _safe_child_path(_get_windows_bin_dir(), app.package_id, "package_id")
            except VibeStoreError:
                bin_exe = None
            rec = manifest.get(app.id)
            if rec and ((bin_exe is not None and bin_exe.is_file()) or (rec.get("location") and Path(rec["location"]).is_file())):
                installed = InstalledInfo(
                    version=str(rec.get("version") or ""),
                    source="windows-manifest",
                    location=str(rec.get("location") or (bin_exe or "")),
                )
            elif bin_exe is not None and bin_exe.is_file():
                installed = InstalledInfo(
                    version="0.0.0",
                    source="windows-bin",
                    location=str(bin_exe),
                )
        elif app.platform == "vscode":
            installed = vscode_map.get(app.package_id.lower())

        if installed and installed.version:
            cmp_res = compare_versions(installed.version, app.version)
            state = "update_available" if cmp_res < 0 else "installed"
            statuses.append(
                AppStatus(
                    app=app,
                    status=state,
                    installed_version=installed.version,
                    install_source=installed.source,
                    install_location=installed.location,
                )
            )
        else:
            statuses.append(AppStatus(app=app, status="not_installed"))

    return statuses


# ---------------------------------------------------------------------------
# Download & SHA-256 Verification
# ---------------------------------------------------------------------------
def compute_sha256(file_path: Path) -> str:
    h = hashlib.sha256()
    with file_path.open("rb") as fh:
        while chunk := fh.read(65536):
            h.update(chunk)
    return h.hexdigest().lower()


def _parse_github_release_download(url: str) -> Optional[tuple[str, str, str]]:
    """
    Parse GitHub release URLs like:
      https://github.com/<owner>/<repo>/releases/latest/download/<asset>
      https://github.com/<owner>/<repo>/releases/download/<tag>/<asset>
    Returns (owner_repo, tag_or_latest, asset_name) or None.
    """
    parsed = urllib.parse.urlparse(url)
    if parsed.netloc.lower() != "github.com":
        return None
    parts = [p for p in parsed.path.split("/") if p]
    if len(parts) >= 6 and parts[2] == "releases":
        owner_repo = f"{parts[0]}/{parts[1]}"
        if parts[3] == "latest" and parts[4] == "download":
            return owner_repo, "latest", parts[5]
        if parts[3] == "download":
            return owner_repo, parts[4], parts[5]
    return None


def _resolve_private_release_asset_url(
    owner_repo: str, tag: str, asset_name: str, token: str
) -> str:
    api_path = (
        f"https://api.github.com/repos/{owner_repo}/releases/latest"
        if tag == "latest"
        else f"https://api.github.com/repos/{owner_repo}/releases/tags/{urllib.parse.quote(tag)}"
    )
    req = _make_request(api_path, token=token, accept="application/vnd.github+json")
    with _SAFE_URL_OPENER.open(req, timeout=15) as resp:
        rel = json.loads(resp.read().decode("utf-8"))
    for asset in rel.get("assets", []):
        if asset.get("name") == asset_name and asset.get("url"):
            return str(asset["url"])
    raise VibeStoreError(f"Asset '{asset_name}' not found in release '{tag}' of {owner_repo}")


def download_and_verify(
    app: CatalogApp,
    token: str = "",
    dest_dir: Optional[Path] = None,
    progress_cb: Optional[Callable[[int, int], None]] = None,
) -> Path:
    """
    Download release artifact and strictly verify its SHA-256 hash against catalog.json
    before touching the host system.
    """
    if not SHA256_HEX_RE.match(app.sha256):
        raise ChecksumError(
            f"{app.name} ({app.id}) has no valid release sha256 in catalog.json yet. "
            "Publish a release via scripts/release.py or GitHub Actions first."
        )

    downloads_dir = dest_dir or (get_cache_dir() / "downloads")
    downloads_dir.mkdir(parents=True, exist_ok=True)
    target_path = _safe_child_path(downloads_dir, app.asset_name, "asset_name")
    part_path = _safe_child_path(downloads_dir, f"{app.asset_name}.part", "asset_name")

    def _stream_url(url: str, req_token: str, accept: str) -> None:
        req = _make_request(url, token=req_token, accept=accept)
        try:
            with _SAFE_URL_OPENER.open(req, timeout=60) as resp:
                total = int(resp.headers.get("Content-Length") or 0)
                done = 0
                hasher = hashlib.sha256()
                with part_path.open("wb") as out:
                    while chunk := resp.read(65536):
                        out.write(chunk)
                        hasher.update(chunk)
                        done += len(chunk)
                        if progress_cb:
                            progress_cb(done, total)
        except BaseException:
            try:
                if part_path.exists():
                    part_path.unlink()
            except OSError:
                pass
            raise
        digest = hasher.hexdigest().lower()
        if digest != app.sha256:
            try:
                part_path.unlink()
            except OSError:
                pass
            raise ChecksumError(
                f"SHA-256 mismatch for {app.asset_name}: expected {app.sha256}, got {digest}"
            )
        os.replace(part_path, target_path)

    gh_info = _parse_github_release_download(app.download_url)
    used_api_first = bool(token and gh_info is not None)
    # Use GitHub REST asset API first if a token is set and URL points to GitHub Releases
    # (required for private repos where browser download redirects fail with 404 without session).
    try:
        if used_api_first and gh_info is not None:
            owner_repo, tag, asset_name = gh_info
            api_asset_url = _resolve_private_release_asset_url(
                owner_repo, tag, asset_name, token
            )
            _stream_url(api_asset_url, req_token=token, accept="application/octet-stream")
        else:
            _stream_url(app.download_url, req_token=token, accept="application/octet-stream")
    except ChecksumError:
        raise
    except urllib.error.HTTPError as exc:
        if exc.code == 404 and "/releases/latest/download/" in app.download_url:
            fallback_url = app.download_url.replace(
                "/releases/latest/download/",
                "/releases/download/latest/",
            )
            try:
                _stream_url(fallback_url, req_token=token, accept="application/octet-stream")
            except ChecksumError:
                raise
            except Exception as fb_exc:
                raise VibeStoreError(f"Download failed for {app.asset_name}: {fb_exc}") from fb_exc
        else:
            raise VibeStoreError(
                f"Download failed for {app.asset_name} (HTTP {exc.code}): {exc.reason}"
            ) from exc
    except Exception as exc:
        raise VibeStoreError(f"Download failed for {app.asset_name}: {exc}") from exc

    return target_path


# ---------------------------------------------------------------------------
# Native Installers (Linux, macOS, Windows, VS Code)
# ---------------------------------------------------------------------------
def _safe_extract_zip(zip_path: Path, dest_dir: Path) -> None:
    dest_resolved = dest_dir.resolve()
    with zipfile.ZipFile(zip_path, "r") as zf:
        for info in zf.infolist():
            member_path = (dest_dir / info.filename).resolve()
            if member_path != dest_resolved and dest_resolved not in member_path.parents:
                raise VibeStoreError(f"Unsafe path in archive: {info.filename}")
            if info.is_dir():
                member_path.mkdir(parents=True, exist_ok=True)
                continue
            member_path.parent.mkdir(parents=True, exist_ok=True)
            with zf.open(info, "r") as src, member_path.open("wb") as dst:
                shutil.copyfileobj(src, dst)
            # Restore Unix executable permissions stored in zip external_attr
            unix_mode = (info.external_attr >> 16) & 0o777
            if unix_mode:
                os.chmod(member_path, unix_mode)


def _install_linux_deb(app: CatalogApp, deb_path: Path, dry_run: bool = False) -> InstallResult:
    abs_deb = str(deb_path.resolve())
    interactive_sudo = False
    if os.geteuid() == 0:
        cmd = ["apt-get", "install", "-y", "--reinstall", abs_deb]
    elif shutil.which("pkexec") and (
        os.environ.get("DISPLAY") or os.environ.get("WAYLAND_DISPLAY")
    ):
        cmd = ["pkexec", "apt", "install", "-y", "--reinstall", abs_deb]
    elif shutil.which("sudo"):
        if sys.stdin.isatty():
            cmd = ["sudo", "apt", "install", "-y", "--reinstall", abs_deb]
            interactive_sudo = True
        else:
            cmd = ["sudo", "-n", "apt", "install", "-y", "--reinstall", abs_deb]
    else:
        raise VibeStoreError("Neither pkexec nor sudo is available to install .deb packages.")

    if dry_run:
        return InstallResult(
            app=app,
            success=True,
            message=f"[dry-run] Would run: {' '.join(cmd)}",
            artifact_path=deb_path,
            dry_run=True,
        )

    if interactive_sudo:
        res = subprocess.run(cmd, check=False)
        detail = ""
    else:
        res = subprocess.run(cmd, capture_output=True, text=True, check=False)
        detail = (res.stderr or res.stdout or "").strip()
    if res.returncode != 0:
        raise VibeStoreError(f"apt install failed (exit {res.returncode}): {detail}")

    save_local_manifest_entry(app, location=f"dpkg:{app.package_id}")
    return InstallResult(
        app=app,
        success=True,
        message=f"Installed {app.name} v{app.version} via apt",
        artifact_path=deb_path,
    )


def _ensure_macos_app_venv(app: CatalogApp, bundle_dst: Path) -> None:
    req_file = bundle_dst / "Contents" / "Resources" / "requirements.txt"
    if not req_file.is_file():
        return
    py3 = shutil.which("python3") or "/usr/bin/python3"
    # Check if host Python already satisfies PyQt6 (and optional extra modules)
    check_imports = ["PyQt6"]
    req_lines = [
        line.strip()
        for line in req_file.read_text(encoding="utf-8").splitlines()
        if line.strip() and not line.strip().startswith("#")
    ]
    for line in req_lines:
        pkg = re.split(r"[<>=!~]", line, 1)[0].strip().lower()
        if pkg == "mutagen":
            check_imports.append("mutagen")
    check_code = "; ".join(f"import {mod}" for mod in check_imports)
    probe = subprocess.run([py3, "-c", check_code], capture_output=True, check=False)
    if probe.returncode == 0:
        return

    venvs_root = get_data_dir() / "venvs"
    venvs_root.mkdir(parents=True, exist_ok=True)
    venv_dir = _safe_child_path(venvs_root, app.package_id, "package_id")
    venv_py = venv_dir / "bin" / "python3"
    if not venv_py.exists():
        subprocess.run([py3, "-m", "venv", str(venv_dir)], check=True)
    subprocess.run(
        [str(venv_py), "-m", "pip", "install", "--quiet", "-r", str(req_file)],
        check=True,
    )


def _install_macos_bundle(
    app: CatalogApp, archive_path: Path, dry_run: bool = False
) -> InstallResult:
    apps_dir = Path.home() / "Applications"
    expected_bundle_name = app.bundle_name or f"{app.name}.app"
    dest_bundle = _safe_child_path(apps_dir, expected_bundle_name, "bundle_name")

    if dry_run:
        return InstallResult(
            app=app,
            success=True,
            message=f"[dry-run] Would extract {archive_path.name} into {dest_bundle} and clear quarantine",
            artifact_path=archive_path,
            dry_run=True,
        )

    apps_dir.mkdir(parents=True, exist_ok=True)
    suffix = archive_path.suffix.lower()

    with tempfile.TemporaryDirectory(prefix="vibestore_mac_") as tmp:
        stage = Path(tmp)
        mount_point: Optional[Path] = None
        try:
            if suffix == ".zip":
                if shutil.which("ditto"):
                    subprocess.run(
                        ["ditto", "-x", "-k", str(archive_path), str(stage)],
                        check=True,
                    )
                else:
                    _safe_extract_zip(archive_path, stage)
                found_bundles = sorted(stage.rglob("*.app"))
            elif suffix == ".dmg":
                mount_point = stage / "mnt"
                mount_point.mkdir(parents=True, exist_ok=True)
                subprocess.run(
                    [
                        "hdiutil",
                        "attach",
                        "-nobrowse",
                        "-readonly",
                        "-mountpoint",
                        str(mount_point),
                        str(archive_path),
                    ],
                    check=True,
                )
                found_bundles = sorted(mount_point.glob("*.app"))
            else:
                raise VibeStoreError(f"Unsupported macOS archive format: {archive_path.name}")

            if not found_bundles:
                raise VibeStoreError(f"No .app bundle found inside {archive_path.name}")

            src_bundle = found_bundles[0]
            dest_bundle = _safe_child_path(apps_dir, src_bundle.name, "bundle_name")
            tmp_dest = _safe_child_path(apps_dir, f".{src_bundle.name}.staging", "bundle_name")
            if tmp_dest.exists():
                shutil.rmtree(tmp_dest)
            shutil.copytree(src_bundle, tmp_dest, symlinks=True)
            if dest_bundle.exists():
                shutil.rmtree(dest_bundle)
            os.replace(tmp_dest, dest_bundle)
        finally:
            if mount_point is not None and mount_point.exists():
                subprocess.run(
                    ["hdiutil", "detach", str(mount_point), "-quiet"],
                    check=False,
                )

    if shutil.which("xattr"):
        subprocess.run(
            ["xattr", "-dr", "com.apple.quarantine", str(dest_bundle)],
            capture_output=True,
            check=False,
        )

    _ensure_macos_app_venv(app, dest_bundle)
    save_local_manifest_entry(app, location=str(dest_bundle))
    return InstallResult(
        app=app,
        success=True,
        message=f"Installed {dest_bundle.name} v{app.version} to ~/Applications/",
        artifact_path=archive_path,
    )


def _create_windows_shortcut(app: CatalogApp, target_exe: Path) -> None:
    appdata = Path(os.environ.get("APPDATA") or (Path.home() / "AppData" / "Roaming"))
    menu_dir = appdata / "Microsoft" / "Windows" / "Start Menu" / "Programs" / "VibeStore"
    menu_dir.mkdir(parents=True, exist_ok=True)
    safe_label = re.sub(r'[<>:"/\\|?*]+', "_", app.name).strip(" .") or app.id
    lnk_path = _safe_child_path(menu_dir, f"{safe_label}.lnk", "name")

    def _ps_quote(s: str) -> str:
        return "'" + s.replace("'", "''") + "'"

    ps_script = (
        "$ws = New-Object -ComObject WScript.Shell; "
        f"$sc = $ws.CreateShortcut({_ps_quote(str(lnk_path))}); "
        f"$sc.TargetPath = {_ps_quote(str(target_exe))}; "
        f"$sc.WorkingDirectory = {_ps_quote(str(target_exe.parent))}; "
        f"$sc.Description = {_ps_quote(app.summary)}; "
        f"$sc.IconLocation = {_ps_quote(str(target_exe) + ',0')}; "
        "$sc.Save()"
    )
    subprocess.run(
        [
            "powershell",
            "-NoProfile",
            "-NonInteractive",
            "-ExecutionPolicy",
            "Bypass",
            "-Command",
            ps_script,
        ],
        capture_output=True,
        text=True,
        check=True,
    )


def _install_windows_exe(
    app: CatalogApp, exe_path: Path, dry_run: bool = False
) -> InstallResult:
    bin_dir = _get_windows_bin_dir()
    dest_exe = _safe_child_path(bin_dir, app.package_id, "package_id")
    if dry_run:
        return InstallResult(
            app=app,
            success=True,
            message=f"[dry-run] Would copy {exe_path.name} -> {dest_exe} and create Start Menu shortcut",
            artifact_path=exe_path,
            dry_run=True,
        )

    bin_dir.mkdir(parents=True, exist_ok=True)
    tmp_dest = _safe_child_path(bin_dir, f"{app.package_id}.new", "package_id")
    shutil.copy2(exe_path, tmp_dest)
    if dest_exe.exists():
        old_backup = _safe_child_path(bin_dir, f"{app.package_id}.old", "package_id")
        try:
            if old_backup.exists():
                old_backup.unlink()
            os.replace(dest_exe, old_backup)
        except OSError:
            pass
    os.replace(tmp_dest, dest_exe)

    if sys.platform == "win32":
        _create_windows_shortcut(app, dest_exe)

    save_local_manifest_entry(app, location=str(dest_exe))
    return InstallResult(
        app=app,
        success=True,
        message=f"Installed {app.name} v{app.version} to {dest_exe}",
        artifact_path=exe_path,
    )


def _install_vscode_extension(
    app: CatalogApp, vsix_path: Path, dry_run: bool = False
) -> InstallResult:
    code_bin = find_vscode_cli()
    if not code_bin:
        raise VibeStoreError("VS Code CLI (`code`) was not found on PATH.")
    cmd = [code_bin, "--install-extension", str(vsix_path), "--force"]
    if dry_run:
        return InstallResult(
            app=app,
            success=True,
            message=f"[dry-run] Would run: {' '.join(cmd)}",
            artifact_path=vsix_path,
            dry_run=True,
        )
    res = subprocess.run(cmd, capture_output=True, text=True, check=False)
    if res.returncode != 0:
        detail = (res.stderr or res.stdout or "").strip()
        raise VibeStoreError(f"VS Code extension install failed: {detail}")
    save_local_manifest_entry(app, location=app.package_id)
    return InstallResult(
        app=app,
        success=True,
        message=f"Installed VS Code extension {app.name} v{app.version}",
        artifact_path=vsix_path,
    )


def install_artifact(app: CatalogApp, artifact_path: Path, dry_run: bool = False) -> InstallResult:
    if app.platform == "linux":
        return _install_linux_deb(app, artifact_path, dry_run=dry_run)
    if app.platform == "macos":
        return _install_macos_bundle(app, artifact_path, dry_run=dry_run)
    if app.platform == "windows":
        return _install_windows_exe(app, artifact_path, dry_run=dry_run)
    if app.platform == "vscode":
        return _install_vscode_extension(app, artifact_path, dry_run=dry_run)
    raise VibeStoreError(
        f"Desktop VibeStore cannot directly install '{app.platform}' package ({app.asset_name})."
    )


def install_or_update_app(
    app: CatalogApp,
    token: str = "",
    dry_run: bool = False,
    progress_cb: Optional[Callable[[int, int], None]] = None,
) -> InstallResult:
    if dry_run:
        return install_artifact(app, get_cache_dir() / "downloads" / app.asset_name, dry_run=True)
    artifact = download_and_verify(app, token=token, progress_cb=progress_cb)
    return install_artifact(app, artifact, dry_run=False)


def launch_installed_app(status: AppStatus) -> bool:
    """Launch an installed desktop app when possible."""
    app = status.app
    if app.platform == "linux":
        exe = app.desktop_exec or app.package_id
        if shutil.which(exe):
            subprocess.Popen([exe], start_new_session=True)
            return True
    elif app.platform == "macos":
        bundle = Path(status.install_location) if status.install_location else (
            Path.home() / "Applications" / (app.bundle_name or f"{app.name}.app")
        )
        if bundle.exists() and shutil.which("open"):
            subprocess.Popen(["open", str(bundle)], start_new_session=True)
            return True
    elif app.platform == "windows":
        exe_path = Path(status.install_location) if status.install_location else (
            _get_windows_bin_dir() / app.package_id
        )
        if exe_path.is_file():
            subprocess.Popen([str(exe_path)], cwd=str(exe_path.parent))
            return True
    return False
