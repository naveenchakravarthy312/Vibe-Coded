#!/usr/bin/env python3
"""
VibeStore — Unified zero-chrome personal app store GUI & CLI for Linux, macOS,
Windows, and VS Code extensions.

Adheres strictly to DESKTOP-STYLE.md:
- Pure flat matte dark canvas (#141414) toggleable to soft light (#f2f2f0) via Ctrl+Shift+D
- Zero native menu bars, toolbars, dividers, or bevels
- 24px internal viewport padding around all four edges
- Whisper-quiet bottom-right telemetry anchor (#585858)
- Keyboard-first workflow: Ctrl+U (Update All), Ctrl+R (Sync), Ctrl+F (Filter),
  Ctrl+, (Settings), F11/Ctrl+Shift+F (Frameless), Esc / Ctrl+Q (Exit)
- Headless CLI mode: `vibestore --check` / `vibestore --update-all`
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path
from typing import Any, Optional

APP_DIR = Path(__file__).resolve().parent
if str(APP_DIR) not in sys.path:
    sys.path.insert(0, str(APP_DIR))

from vibestore_core import (  # noqa: E402
    APP_NAME,
    APP_VERSION,
    AppStatus,
    Catalog,
    CatalogApp,
    StoreConfig,
    VibeStoreError,
    detect_app_statuses,
    detect_host_platform,
    filter_host_apps,
    install_or_update_app,
    launch_installed_app,
    load_config,
    resolve_github_token,
    save_config,
    sync_catalog,
)


# ---------------------------------------------------------------------------
# Headless CLI Entrypoint (Zero PyQt6 dependency)
# ---------------------------------------------------------------------------
def _build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="vibestore",
        description="VibeStore — Zero-chrome personal app store GUI & CLI.",
    )
    parser.add_argument("--check", action="store_true", help="Check installed vs remote versions and exit.")
    parser.add_argument("--list", action="store_true", help="List catalog apps for this host and exit.")
    parser.add_argument("--sync", action="store_true", help="Force sync catalog.json cache and exit.")
    parser.add_argument("--update-all", action="store_true", help="Download, verify, and install all outdated apps.")
    parser.add_argument("--install", metavar="APP", help="Install a specific app by id, name, or package_id.")
    parser.add_argument("--update", metavar="APP", help="Update a specific app by id, name, or package_id.")
    parser.add_argument("--all-platforms", action="store_true", help="Show apps across all platforms (not just host + VS Code).")
    parser.add_argument("--offline", action="store_true", help="Use local ~/.cache/vibestore/catalog.json without network.")
    parser.add_argument("--dry-run", action="store_true", help="Preview install/update actions without modifying the system.")
    parser.add_argument("--json", action="store_true", help="Emit JSON output in CLI modes.")
    parser.add_argument("--catalog-url", default="", help="Override catalog.json raw GitHub URL.")
    parser.add_argument("--token", default="", help="Optional GitHub token for private repositories.")
    parser.add_argument("--frameless", action="store_true", help="Start GUI in frameless mode.")
    parser.add_argument("--smoke-test", action="store_true", help="Instantiate GUI, run one tick, and exit cleanly (for testing).")
    parser.add_argument("--version", action="version", version=f"{APP_NAME} {APP_VERSION}")
    return parser


def _find_target_status(statuses: list[AppStatus], query: str, host_platform: Optional[str] = None) -> AppStatus:
    q = query.strip().lower()
    host = host_platform or detect_host_platform()
    # 1. Exact id or package_id match (prefer host platform if multiple share a package_id)
    id_matches = [st for st in statuses if st.app.id.lower() == q or st.app.package_id.lower() == q]
    if id_matches:
        for st in id_matches:
            if st.app.platform == host:
                return st
        return id_matches[0]
    # 2. Exact name match (prefer host platform, then vscode, then any)
    name_matches = [st for st in statuses if st.app.name.lower() == q]
    if name_matches:
        for st in name_matches:
            if st.app.platform == host:
                return st
        for st in name_matches:
            if st.app.platform == "vscode":
                return st
        return name_matches[0]
    raise VibeStoreError(f"App '{query}' not found in catalog for active filter.")


def _run_cli(args: argparse.Namespace) -> int:
    cfg = load_config()
    catalog_url = args.catalog_url.strip() or cfg.catalog_url
    token = resolve_github_token(args.token, cfg)

    catalog, used_cache, sync_msg = sync_catalog(
        catalog_url=catalog_url,
        token=token,
        offline=args.offline,
    )
    all_apps = filter_host_apps(
        catalog.apps,
        show_all=args.all_platforms,
    )
    statuses = detect_app_statuses(all_apps)

    if args.sync and not (args.check or args.list or args.update_all or args.install or args.update):
        if args.json:
            print(json.dumps({"synced": not used_cache, "apps": len(catalog.apps), "message": sync_msg}, indent=2))
        else:
            print(f"[sync] {sync_msg} ({len(catalog.apps)} catalog entries)")
        return 0

    if args.check or args.list:
        visible = detect_app_statuses(
            filter_host_apps(catalog.apps, show_all=args.all_platforms)
        )
        if args.json:
            payload = [
                {
                    "id": s.app.id,
                    "name": s.app.name,
                    "platform": s.app.platform,
                    "package_id": s.app.package_id,
                    "remote_version": s.app.version,
                    "installed_version": s.installed_version,
                    "status": s.status,
                    "label": s.status_label,
                }
                for s in visible
            ]
            print(json.dumps(payload, indent=2))
        else:
            print(f"VibeStore ({detect_host_platform()}) — {sync_msg}")
            for s in visible:
                inst = s.installed_version or "-"
                print(
                    f"  {s.app.id:<24} {s.app.platform:<8} v{s.app.version:<8} "
                    f"(local: {inst:<8})  [{s.status_label}]"
                )
            updates = sum(1 for s in visible if s.status == "update_available")
            print(f"Total: {len(visible)} apps, {updates} update(s) available.")
        return 0

    if args.update_all:
        outdated = [
            s for s in detect_app_statuses(filter_host_apps(catalog.apps, show_all=args.all_platforms))
            if s.status == "update_available"
        ]
        if not outdated:
            if args.json:
                print(json.dumps({"updated": [], "message": "All installed apps are up to date."}, indent=2))
            else:
                print("All installed apps are up to date.")
            return 0
        results = []
        failed = 0
        for st in outdated:
            try:
                res = install_or_update_app(st.app, token=token, dry_run=args.dry_run)
                results.append({"id": st.app.id, "success": res.success, "message": res.message})
                if not args.json:
                    print(f"[ok] {res.message}")
            except Exception as exc:
                failed += 1
                results.append({"id": st.app.id, "success": False, "message": str(exc)})
                if not args.json:
                    print(f"[error] {st.app.id}: {exc}", file=sys.stderr)
        if args.json:
            print(json.dumps({"updated": results, "failed": failed}, indent=2))
        return 1 if failed else 0

    target_query = args.install or args.update
    if target_query:
        st = _find_target_status(statuses, target_query)
        res = install_or_update_app(st.app, token=token, dry_run=args.dry_run)
        if args.json:
            print(json.dumps({"id": st.app.id, "success": res.success, "message": res.message}, indent=2))
        else:
            print(res.message)
        return 0

    return 0


def _ensure_pyqt6_or_reexec() -> None:
    try:
        import PyQt6  # noqa: F401
        return
    except ModuleNotFoundError:
        candidates = (
            APP_DIR / ".venv",
            APP_DIR.parent.parent / "Linux" / "Notepad" / ".venv",
            APP_DIR.parent.parent / "Linux" / "VibeWatch" / ".venv",
        )
        for venv_dir in candidates:
            if sys.platform == "win32":
                py = venv_dir / "Scripts" / "python.exe"
            else:
                py = venv_dir / "bin" / "python3"
            if py.exists() and Path(sys.prefix).resolve() != venv_dir.resolve():
                os.execv(str(py), [str(py), *sys.argv])
        raise


def main() -> int:
    parser = _build_arg_parser()
    args = parser.parse_args()

    cli_mode = any(
        (
            args.check,
            args.list,
            args.sync,
            args.update_all,
            bool(args.install),
            bool(args.update),
        )
    )
    if cli_mode:
        try:
            return _run_cli(args)
        except Exception as exc:
            if args.json:
                print(json.dumps({"error": str(exc)}))
            else:
                print(f"vibestore error: {exc}", file=sys.stderr)
            return 1

    _ensure_pyqt6_or_reexec()
    return _launch_gui(args)


# ---------------------------------------------------------------------------
# GUI Implementation (PyQt6 — DESKTOP-STYLE.md)
# ---------------------------------------------------------------------------
def _launch_gui(args: argparse.Namespace) -> int:
    from PyQt6.QtCore import QEvent, QObject, QPoint, QRect, Qt, QThread, QTimer, pyqtSignal
    from PyQt6.QtGui import (
        QAction,
        QColor,
        QFont,
        QFontDatabase,
        QIcon,
        QKeySequence,
        QMouseEvent,
        QPainter,
        QShortcut,
        QWheelEvent,
    )
    from PyQt6.QtWidgets import (
        QApplication,
        QCheckBox,
        QFrame,
        QHBoxLayout,
        QLabel,
        QLineEdit,
        QMainWindow,
        QProgressBar,
        QPushButton,
        QScrollArea,
        QVBoxLayout,
        QWidget,
    )

    PALETTE_DARK = {
        "canvas": "#141414",
        "surface": "#1B1B1D",
        "surface_hover": "#242428",
        "border": "#2C2C30",
        "fg": "#e0e0e0",
        "sel_bg": "#323842",
        "sel_fg": "#ffffff",
        "meta": "#585858",
        "sub": "#8E8E93",
        "accent": "#88C0D0",
        "purple": "#826CB6",
        "success": "#98C379",
        "error": "#E06C75",
        "match_bg": "#242932",
    }

    PALETTE_LIGHT = {
        "canvas": "#f2f2f0",
        "surface": "#ffffff",
        "surface_hover": "#ebebf0",
        "border": "#d6d6dc",
        "fg": "#1e1e1e",
        "sel_bg": "#323842",
        "sel_fg": "#ffffff",
        "meta": "#888888",
        "sub": "#636366",
        "accent": "#28798D",
        "purple": "#624D94",
        "success": "#2F7D32",
        "error": "#C53B44",
        "match_bg": "#dcdcdc",
    }

    PREFERRED_MONO_FONTS = [
        "JetBrains Mono",
        "Fira Code",
        "Cascadia Code",
        "Iosevka",
        "Source Code Pro",
        "Ubuntu Mono",
        "DejaVu Sans Mono",
        "monospace",
    ]
    PREFERRED_SANS_FONTS = [
        "Roboto",
        "Inter",
        "Cantarell",
        "Ubuntu",
        "Noto Sans",
        "DejaVu Sans",
        "sans-serif",
    ]
    DEFAULT_FONT_SIZE = 13
    MIN_FONT_SIZE = 8
    MAX_FONT_SIZE = 48
    VIEWPORT_MARGIN = 24
    RESIZE_MARGIN = 8

    def load_bundled_fonts() -> None:
        font_dirs = (
            APP_DIR / "fonts",
            APP_DIR.parent.parent / "Android" / "scratchpad" / "app" / "src" / "main" / "res" / "font",
        )
        for folder in font_dirs:
            if folder.is_dir():
                for ttf in sorted(folder.glob("*.ttf")):
                    QFontDatabase.addApplicationFont(str(ttf))

    def probe_font(candidates: list[str], fallback: str) -> str:
        available = {f.lower(): f for f in QFontDatabase.families()}
        for cand in candidates:
            if cand.lower() in available:
                return available[cand.lower()]
        return fallback

    def load_app_icon() -> QIcon:
        for name in ("icon.png", "icon.svg", "icon.ico"):
            path = APP_DIR / name
            if path.is_file():
                ic = QIcon(str(path))
                if not ic.isNull():
                    return ic
        return QIcon()

    class SyncWorker(QThread):
        finished_sync = pyqtSignal(object, bool, str, list)
        failed_sync = pyqtSignal(str)

        def __init__(self, catalog_url: str, token: str, offline: bool) -> None:
            super().__init__()
            self.catalog_url = catalog_url
            self.token = token
            self.offline = offline

        def run(self) -> None:
            try:
                catalog, used_cache, msg = sync_catalog(
                    catalog_url=self.catalog_url,
                    token=self.token,
                    offline=self.offline,
                )
                statuses = detect_app_statuses(catalog.apps)
                self.finished_sync.emit(catalog, used_cache, msg, statuses)
            except Exception as exc:
                self.failed_sync.emit(str(exc))

    class InstallWorker(QThread):
        progress = pyqtSignal(str, int, int, str)  # app_id, done, total, stage
        completed = pyqtSignal(list)  # list[tuple[str, bool, str]]

        def __init__(self, apps: list[CatalogApp], token: str, dry_run: bool) -> None:
            super().__init__()
            self.apps = apps
            self.token = token
            self.dry_run = dry_run

        def run(self) -> None:
            results: list[tuple[str, bool, str]] = []
            for app in self.apps:
                try:
                    self.progress.emit(app.id, 0, 0, f"Downloading {app.asset_name}...")

                    def _cb(done: int, total: int, app_id: str = app.id, name: str = app.name) -> None:
                        self.progress.emit(app_id, done, total, f"Downloading {name}...")

                    res = install_or_update_app(
                        app,
                        token=self.token,
                        dry_run=self.dry_run,
                        progress_cb=_cb,
                    )
                    results.append((app.id, res.success, res.message))
                except Exception as exc:
                    results.append((app.id, False, str(exc)))
            self.completed.emit(results)

    class AppRowWidget(QFrame):
        action_clicked = pyqtSignal(str)
        launch_clicked = pyqtSignal(str)
        row_selected = pyqtSignal(str)

        def __init__(self, status: AppStatus, palette: dict[str, str], font_family: str, font_pt: int) -> None:
            super().__init__()
            self.status = status
            self.selected = False
            self._palette = palette
            self.setObjectName("AppRow")
            self.setCursor(Qt.CursorShape.PointingHandCursor)

            root = QHBoxLayout(self)
            root.setContentsMargins(14, 12, 14, 12)
            root.setSpacing(12)

            left = QVBoxLayout()
            left.setSpacing(3)

            title_row = QHBoxLayout()
            title_row.setSpacing(8)
            self.name_lbl = QLabel(status.app.name)
            self.plat_lbl = QLabel(status.app.platform)
            self.ver_lbl = QLabel(f"v{status.app.version}")
            title_row.addWidget(self.name_lbl)
            title_row.addWidget(self.plat_lbl)
            title_row.addWidget(self.ver_lbl)
            title_row.addStretch()
            left.addLayout(title_row)

            self.pkg_lbl = QLabel(status.app.package_id)
            self.sum_lbl = QLabel(status.app.summary)
            self.sum_lbl.setWordWrap(True)
            left.addWidget(self.pkg_lbl)
            left.addWidget(self.sum_lbl)
            root.addLayout(left, 1)

            right = QHBoxLayout()
            right.setSpacing(8)
            self.badge_lbl = QLabel(status.status_label)
            self.launch_btn = QPushButton("Launch")
            self.launch_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.launch_btn.clicked.connect(lambda: self.launch_clicked.emit(self.status.app.id))
            self.action_btn = QPushButton()
            self.action_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.action_btn.clicked.connect(lambda: self.action_clicked.emit(self.status.app.id))

            right.addWidget(self.badge_lbl)
            right.addWidget(self.launch_btn)
            right.addWidget(self.action_btn)
            root.addLayout(right)

            self.apply_style(palette, font_family, font_pt, False)

        def mousePressEvent(self, event: QMouseEvent) -> None:
            if event.button() == Qt.MouseButton.LeftButton:
                self.row_selected.emit(self.status.app.id)
            super().mousePressEvent(event)

        def apply_style(
            self,
            palette: dict[str, str],
            font_family: str,
            font_pt: int,
            selected: bool,
        ) -> None:
            self._palette = palette
            self.selected = selected
            bg = palette["sel_bg"] if selected else palette["surface"]
            border = palette["accent"] if selected else palette["border"]
            fg = palette["sel_fg"] if selected else palette["fg"]
            sub = palette["fg"] if selected else palette["sub"]

            self.setStyleSheet(
                f"QFrame#AppRow {{ background: {bg}; border: 1px solid {border}; border-radius: 6px; }}"
                f"QFrame#AppRow:hover {{ background: {palette['sel_bg'] if selected else palette['surface_hover']}; }}"
            )
            title_pt = font_pt
            meta_pt = max(MIN_FONT_SIZE, font_pt - 2)
            self.name_lbl.setFont(QFont(font_family, title_pt, QFont.Weight.DemiBold))
            self.name_lbl.setStyleSheet(f"color: {fg}; background: transparent; border: none;")

            self.plat_lbl.setFont(QFont(font_family, meta_pt))
            self.plat_lbl.setStyleSheet(
                f"color: {palette['purple']}; background: transparent; border: 1px solid {palette['border']}; "
                f"border-radius: 3px; padding: 1px 5px;"
            )
            self.ver_lbl.setFont(QFont(font_family, meta_pt))
            self.ver_lbl.setStyleSheet(f"color: {sub}; background: transparent; border: none;")

            self.pkg_lbl.setFont(QFont(font_family, meta_pt))
            self.pkg_lbl.setStyleSheet(f"color: {palette['meta']}; background: transparent; border: none;")

            self.sum_lbl.setFont(QFont(font_family, max(MIN_FONT_SIZE, font_pt - 1)))
            self.sum_lbl.setStyleSheet(f"color: {sub}; background: transparent; border: none;")

            st = self.status.status
            if st == "update_available":
                badge_color = palette["accent"]
                action_text = "Update"
                btn_bg = palette["accent"]
                btn_fg = palette["canvas"]
                show_launch = False
                can_act = True
            elif st == "installed":
                badge_color = palette["success"]
                action_text = "Reinstall"
                btn_bg = palette["surface_hover"]
                btn_fg = palette["sub"]
                show_launch = self.status.app.platform in ("linux", "macos", "windows")
                can_act = True
            else:
                badge_color = palette["sub"]
                action_text = "Install"
                btn_bg = palette["purple"]
                btn_fg = "#ffffff"
                show_launch = False
                can_act = self.status.app.platform != "android"

            if self.status.app.platform == "android":
                action_text = "APK (Android)"
                can_act = False

            self.badge_lbl.setFont(QFont(font_family, meta_pt))
            self.badge_lbl.setStyleSheet(
                f"color: {badge_color}; background: transparent; border: none;"
            )
            self.launch_btn.setVisible(show_launch)
            self.launch_btn.setFont(QFont(font_family, meta_pt))
            self.launch_btn.setStyleSheet(
                f"QPushButton {{ background: {palette['surface_hover']}; color: {fg}; "
                f"border: 1px solid {palette['border']}; border-radius: 4px; padding: 5px 10px; }}"
                f"QPushButton:hover {{ border-color: {palette['accent']}; }}"
            )
            self.action_btn.setText(action_text)
            self.action_btn.setEnabled(can_act)
            self.action_btn.setFont(QFont(font_family, meta_pt, QFont.Weight.DemiBold))
            self.action_btn.setStyleSheet(
                f"QPushButton {{ background: {btn_bg}; color: {btn_fg}; border: none; "
                f"border-radius: 4px; padding: 6px 12px; }}"
                f"QPushButton:disabled {{ background: {palette['surface_hover']}; color: {palette['meta']}; }}"
            )

    class VibeStoreWindow(QMainWindow):
        def __init__(self, cli_args: argparse.Namespace) -> None:
            super().__init__()
            self._cli_args = cli_args
            self._config = load_config()
            if cli_args.catalog_url.strip():
                self._config.catalog_url = cli_args.catalog_url.strip()

            self._is_dark = self._config.theme_mode != "light"
            self._is_mono = True
            self._font_size = DEFAULT_FONT_SIZE
            self._mono_family = probe_font(PREFERRED_MONO_FONTS, "monospace")
            self._sans_family = probe_font(PREFERRED_SANS_FONTS, "sans-serif")
            self._frameless = bool(cli_args.frameless)

            self._platform_filter = "all" if (cli_args.all_platforms or self._config.show_all_platforms) else "host"
            self._search_text = ""
            self._telemetry_mode = 0
            self._last_sync_msg = "Initializing..."
            self._preserve_action_status = False
            self._used_cache = False

            self._catalog: Optional[Catalog] = None
            self._all_statuses: list[AppStatus] = []
            self._visible_statuses: list[AppStatus] = []
            self._row_widgets: dict[str, AppRowWidget] = {}
            self._selected_id: Optional[str] = None
            self._sync_worker: Optional[SyncWorker] = None
            self._install_worker: Optional[InstallWorker] = None

            self._drag_active = False
            self._drag_offset = QPoint()

            self.setWindowTitle(APP_NAME)
            self.setMinimumSize(680, 480)
            self.resize(940, 660)
            icon = load_app_icon()
            if not icon.isNull():
                self.setWindowIcon(icon)

            if self._frameless:
                self.setWindowFlags(self.windowFlags() | Qt.WindowType.FramelessWindowHint)

            self._build_ui()
            self._bind_shortcuts()
            self._apply_theme()
            QApplication.instance().installEventFilter(self)

            QTimer.singleShot(20, self.refresh_catalog)

        def _palette(self) -> dict[str, str]:
            return PALETTE_DARK if self._is_dark else PALETTE_LIGHT

        def _font_family(self) -> str:
            return self._mono_family if self._is_mono else self._sans_family

        def _build_ui(self) -> None:
            central = QWidget()
            central.setObjectName("Canvas")
            self.setCentralWidget(central)

            outer = QVBoxLayout(central)
            outer.setContentsMargins(VIEWPORT_MARGIN, VIEWPORT_MARGIN, VIEWPORT_MARGIN, VIEWPORT_MARGIN)
            outer.setSpacing(12)

            # Top minimalist strip
            header = QHBoxLayout()
            header.setSpacing(10)
            self.title_lbl = QLabel(f"VibeStore  v{APP_VERSION}")
            header.addWidget(self.title_lbl)
            header.addSpacing(8)

            self.filter_btns: dict[str, QPushButton] = {}
            for key, label in (
                ("host", "Host"),
                ("all", "All"),
                ("linux", "Linux"),
                ("macos", "macOS"),
                ("windows", "Windows"),
                ("vscode", "VS Code"),
                ("android", "Android"),
            ):
                btn = QPushButton(label)
                btn.setCursor(Qt.CursorShape.PointingHandCursor)
                btn.clicked.connect(lambda _checked=False, k=key: self.set_platform_filter(k))
                self.filter_btns[key] = btn
                header.addWidget(btn)

            header.addStretch()

            self.sync_btn = QPushButton("Sync")
            self.sync_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.sync_btn.clicked.connect(self.refresh_catalog)

            self.update_all_btn = QPushButton("Update All")
            self.update_all_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.update_all_btn.clicked.connect(self.update_all_outdated)

            self.settings_btn = QPushButton("Settings")
            self.settings_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.settings_btn.clicked.connect(self.toggle_settings_bar)

            header.addWidget(self.sync_btn)
            header.addWidget(self.update_all_btn)
            header.addWidget(self.settings_btn)
            outer.addLayout(header)

            # Inline progress strip (hidden unless active)
            self.progress_bar = QProgressBar()
            self.progress_bar.setTextVisible(True)
            self.progress_bar.setFixedHeight(18)
            self.progress_bar.hide()
            outer.addWidget(self.progress_bar)

            # Scrollable app list
            self.scroll = QScrollArea()
            self.scroll.setWidgetResizable(True)
            self.scroll.setFrameShape(QFrame.Shape.NoFrame)
            self.scroll.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
            self.list_container = QWidget()
            self.list_layout = QVBoxLayout(self.list_container)
            self.list_layout.setContentsMargins(0, 0, 0, 0)
            self.list_layout.setSpacing(8)
            self.list_layout.addStretch()
            self.scroll.setWidget(self.list_container)
            outer.addWidget(self.scroll, 1)

            # Inline Search Strip (Ctrl+F / /)
            self.search_strip = QFrame()
            self.search_strip.setObjectName("InlineStrip")
            s_lay = QHBoxLayout(self.search_strip)
            s_lay.setContentsMargins(10, 6, 10, 6)
            s_lay.setSpacing(8)
            self.search_label = QLabel("Filter:")
            self.search_input = QLineEdit()
            self.search_input.setPlaceholderText("name, package id, or summary...")
            self.search_input.textChanged.connect(self._on_search_changed)
            s_lay.addWidget(self.search_label)
            s_lay.addWidget(self.search_input, 1)
            self.search_strip.hide()
            outer.addWidget(self.search_strip)

            # Inline Settings Strip (Ctrl+,)
            self.settings_strip = QFrame()
            self.settings_strip.setObjectName("InlineStrip")
            cfg_lay = QHBoxLayout(self.settings_strip)
            cfg_lay.setContentsMargins(10, 8, 10, 8)
            cfg_lay.setSpacing(8)
            self.url_input = QLineEdit(self._config.catalog_url)
            self.url_input.setPlaceholderText("Raw catalog.json URL")
            self.token_input = QLineEdit(self._config.github_token)
            self.token_input.setEchoMode(QLineEdit.EchoMode.Password)
            self.token_input.setPlaceholderText("GitHub token (optional for private repo)")
            self.all_plat_cb = QCheckBox("Default All Platforms")
            self.all_plat_cb.setChecked(self._config.show_all_platforms)
            self.save_cfg_btn = QPushButton("Save & Sync")
            self.save_cfg_btn.clicked.connect(self._save_settings)
            cfg_lay.addWidget(QLabel("Catalog:"))
            cfg_lay.addWidget(self.url_input, 2)
            cfg_lay.addWidget(QLabel("Token:"))
            cfg_lay.addWidget(self.token_input, 1)
            cfg_lay.addWidget(self.all_plat_cb)
            cfg_lay.addWidget(self.save_cfg_btn)
            self.settings_strip.hide()
            outer.addWidget(self.settings_strip)

            # Inline Help Overlay (F1 / Ctrl+/)
            self.help_strip = QFrame()
            self.help_strip.setObjectName("InlineStrip")
            h_lay = QVBoxLayout(self.help_strip)
            h_lay.setContentsMargins(12, 10, 12, 10)
            self.help_lbl = QLabel(
                "Ctrl+U Update All · Ctrl+R Sync · Ctrl+F Filter · Ctrl+, Settings · "
                "Up/Down Select · Enter Install/Update · Ctrl+Shift+D Theme · Ctrl+M Font · "
                "Ctrl+=/−/0 Zoom · F11 Frameless · Esc Close/Exit · Ctrl+Q Quit"
            )
            self.help_lbl.setWordWrap(True)
            h_lay.addWidget(self.help_lbl)
            self.help_strip.hide()
            outer.addWidget(self.help_strip)

            # Whisper-quiet bottom-right telemetry anchor
            footer = QHBoxLayout()
            footer.addStretch()
            self.telemetry_lbl = QLabel("")
            self.telemetry_lbl.setCursor(Qt.CursorShape.PointingHandCursor)
            footer.addWidget(self.telemetry_lbl)
            outer.addLayout(footer)

        def _bind_shortcuts(self) -> None:
            QShortcut(QKeySequence("Ctrl+Q"), self).activated.connect(self.close)
            QShortcut(QKeySequence("Escape"), self).activated.connect(self._handle_escape)
            QShortcut(QKeySequence("Ctrl+U"), self).activated.connect(self.update_all_outdated)
            QShortcut(QKeySequence("Ctrl+R"), self).activated.connect(self.refresh_catalog)
            QShortcut(QKeySequence("F5"), self).activated.connect(self.refresh_catalog)
            QShortcut(QKeySequence("Ctrl+F"), self).activated.connect(self.toggle_search_bar)
            QShortcut(QKeySequence("/"), self).activated.connect(self._open_search_if_unfocused)
            QShortcut(QKeySequence("Ctrl+,"), self).activated.connect(self.toggle_settings_bar)
            QShortcut(QKeySequence("Ctrl+Shift+D"), self).activated.connect(self.toggle_theme)
            QShortcut(QKeySequence("Ctrl+M"), self).activated.connect(self.toggle_font_family)
            QShortcut(QKeySequence("Ctrl+I"), self).activated.connect(self.cycle_telemetry)
            QShortcut(QKeySequence("F11"), self).activated.connect(self.toggle_frameless)
            QShortcut(QKeySequence("Ctrl+Shift+F"), self).activated.connect(self.toggle_frameless)
            QShortcut(QKeySequence("F1"), self).activated.connect(self.toggle_help)
            QShortcut(QKeySequence("Ctrl+/"), self).activated.connect(self.toggle_help)
            QShortcut(QKeySequence("Ctrl+="), self).activated.connect(lambda: self.adjust_font(1))
            QShortcut(QKeySequence("Ctrl++"), self).activated.connect(lambda: self.adjust_font(1))
            QShortcut(QKeySequence("Ctrl+-"), self).activated.connect(lambda: self.adjust_font(-1))
            QShortcut(QKeySequence("Ctrl+0"), self).activated.connect(self.reset_font)
            QShortcut(QKeySequence("Up"), self).activated.connect(lambda: self._move_selection(-1))
            QShortcut(QKeySequence("Down"), self).activated.connect(lambda: self._move_selection(1))
            QShortcut(QKeySequence("K"), self).activated.connect(lambda: self._move_selection_vim(-1))
            QShortcut(QKeySequence("J"), self).activated.connect(lambda: self._move_selection_vim(1))
            QShortcut(QKeySequence("Return"), self).activated.connect(self._activate_selected)
            QShortcut(QKeySequence("Enter"), self).activated.connect(self._activate_selected)

        def _open_search_if_unfocused(self) -> None:
            if not isinstance(self.focusWidget(), QLineEdit):
                self.toggle_search_bar(force_open=True)

        def _move_selection_vim(self, delta: int) -> None:
            if not isinstance(self.focusWidget(), QLineEdit):
                self._move_selection(delta)

        def _move_selection(self, delta: int) -> None:
            if not self._visible_statuses:
                return
            ids = [s.app.id for s in self._visible_statuses]
            if self._selected_id not in ids:
                self._selected_id = ids[0]
            else:
                idx = (ids.index(self._selected_id) + delta) % len(ids)
                self._selected_id = ids[idx]
            self._refresh_row_styles()
            row = self._row_widgets.get(self._selected_id)
            if row is not None:
                self.scroll.ensureWidgetVisible(row)

        def _activate_selected(self) -> None:
            if isinstance(self.focusWidget(), QLineEdit):
                return
            if not self._selected_id:
                return
            for st in self._visible_statuses:
                if st.app.id == self._selected_id:
                    if st.status == "installed" and st.app.platform in ("linux", "macos", "windows"):
                        if launch_installed_app(st):
                            return
                    if st.app.platform != "android":
                        self.install_single(st.app.id)
                    return

        def _handle_escape(self) -> None:
            if self.help_strip.isVisible():
                self.help_strip.hide()
                return
            if self.settings_strip.isVisible():
                self.settings_strip.hide()
                return
            if self.search_strip.isVisible():
                self.search_input.clear()
                self.search_strip.hide()
                return
            self.close()

        def toggle_search_bar(self, force_open: bool = False) -> None:
            if self.search_strip.isVisible() and not force_open:
                self.search_input.clear()
                self.search_strip.hide()
            else:
                self.search_strip.show()
                self.search_input.setFocus()

        def toggle_settings_bar(self) -> None:
            visible = not self.settings_strip.isVisible()
            self.settings_strip.setVisible(visible)
            if visible:
                self.url_input.setFocus()

        def toggle_help(self) -> None:
            self.help_strip.setVisible(not self.help_strip.isVisible())

        def toggle_theme(self) -> None:
            self._is_dark = not self._is_dark
            self._config.theme_mode = "dark" if self._is_dark else "light"
            save_config(self._config)
            self._apply_theme()

        def toggle_font_family(self) -> None:
            self._is_mono = not self._is_mono
            self._apply_theme()

        def cycle_telemetry(self) -> None:
            self._telemetry_mode = (self._telemetry_mode + 1) % 3
            self._update_telemetry()

        def adjust_font(self, delta: int) -> None:
            self._font_size = max(MIN_FONT_SIZE, min(MAX_FONT_SIZE, self._font_size + delta))
            self._apply_theme()

        def reset_font(self) -> None:
            self._font_size = DEFAULT_FONT_SIZE
            self._apply_theme()

        def toggle_frameless(self) -> None:
            self._frameless = not self._frameless
            was_max = self.isMaximized()
            self.setWindowFlag(Qt.WindowType.FramelessWindowHint, self._frameless)
            self.show()
            if was_max:
                self.showMaximized()

        def _save_settings(self) -> None:
            self._config.catalog_url = self.url_input.text().strip() or self._config.catalog_url
            self._config.github_token = self.token_input.text().strip()
            self._config.show_all_platforms = self.all_plat_cb.isChecked()
            save_config(self._config)
            self.settings_strip.hide()
            self.refresh_catalog()

        def set_platform_filter(self, key: str) -> None:
            self._platform_filter = key
            self._rebuild_list()
            self._apply_theme()

        def _on_search_changed(self, text: str) -> None:
            self._search_text = text.strip().lower()
            self._rebuild_list()

        def _apply_theme(self) -> None:
            pal = self._palette()
            fam = self._font_family()
            pt = self._font_size
            meta_pt = max(MIN_FONT_SIZE, pt - 2)

            self.setStyleSheet(
                f"QWidget#Canvas {{ background: {pal['canvas']}; color: {pal['fg']}; }}"
                f"QScrollArea, QScrollArea > QWidget > QWidget {{ background: {pal['canvas']}; border: none; }}"
                f"QFrame#InlineStrip {{ background: {pal['surface']}; border: 1px solid {pal['border']}; border-radius: 6px; }}"
                f"QLabel {{ color: {pal['fg']}; background: transparent; }}"
                f"QLineEdit {{ background: {pal['canvas']}; color: {pal['fg']}; border: 1px solid {pal['border']}; "
                f"border-radius: 4px; padding: 4px 8px; selection-background-color: {pal['sel_bg']}; selection-color: {pal['sel_fg']}; }}"
                f"QCheckBox {{ color: {pal['sub']}; background: transparent; }}"
                f"QProgressBar {{ background: {pal['surface']}; border: 1px solid {pal['border']}; border-radius: 4px; "
                f"color: {pal['fg']}; text-align: center; }}"
                f"QProgressBar::chunk {{ background: {pal['accent']}; border-radius: 3px; }}"
            )
            self.title_lbl.setFont(QFont(fam, pt + 1, QFont.Weight.Bold))
            self.title_lbl.setStyleSheet(f"color: {pal['fg']};")

            for key, btn in self.filter_btns.items():
                active = key == self._platform_filter
                btn.setFont(QFont(fam, meta_pt, QFont.Weight.DemiBold if active else QFont.Weight.Normal))
                btn.setStyleSheet(
                    f"QPushButton {{ background: {pal['sel_bg'] if active else 'transparent'}; "
                    f"color: {pal['sel_fg'] if active else pal['sub']}; "
                    f"border: 1px solid {pal['accent'] if active else 'transparent'}; "
                    f"border-radius: 4px; padding: 4px 8px; }}"
                    f"QPushButton:hover {{ color: {pal['fg']}; }}"
                )

            for btn in (self.sync_btn, self.settings_btn, self.save_cfg_btn):
                btn.setFont(QFont(fam, meta_pt))
                btn.setStyleSheet(
                    f"QPushButton {{ background: {pal['surface']}; color: {pal['fg']}; "
                    f"border: 1px solid {pal['border']}; border-radius: 4px; padding: 5px 10px; }}"
                    f"QPushButton:hover {{ border-color: {pal['accent']}; }}"
                )

            outdated_count = sum(1 for s in self._visible_statuses if s.status == "update_available")
            self.update_all_btn.setText(
                f"Update All ({outdated_count})" if outdated_count else "Update All"
            )
            self.update_all_btn.setEnabled(outdated_count > 0 and self._install_worker is None)
            self.update_all_btn.setFont(QFont(fam, meta_pt, QFont.Weight.DemiBold))
            self.update_all_btn.setStyleSheet(
                f"QPushButton {{ background: {pal['accent']}; color: {pal['canvas']}; border: none; "
                f"border-radius: 4px; padding: 5px 12px; }}"
                f"QPushButton:disabled {{ background: {pal['surface']}; color: {pal['meta']}; }}"
            )

            self.search_input.setFont(QFont(fam, meta_pt))
            self.url_input.setFont(QFont(fam, meta_pt))
            self.token_input.setFont(QFont(fam, meta_pt))
            self.help_lbl.setFont(QFont(fam, meta_pt))
            self.help_lbl.setStyleSheet(f"color: {pal['sub']};")

            self.telemetry_lbl.setFont(QFont(fam, max(MIN_FONT_SIZE, pt - 3)))
            self.telemetry_lbl.setStyleSheet(f"color: {pal['meta']};")
            self._refresh_row_styles()
            self._update_telemetry()

        def _refresh_row_styles(self) -> None:
            pal = self._palette()
            fam = self._font_family()
            for app_id, row in self._row_widgets.items():
                row.apply_style(pal, fam, self._font_size, app_id == self._selected_id)

        def refresh_catalog(self, preserve_status: bool = False) -> None:
            if self._sync_worker is not None and self._sync_worker.isRunning():
                return
            self._preserve_action_status = preserve_status
            if not preserve_status:
                self._last_sync_msg = "Syncing catalog..."
                self._update_telemetry()
            token = resolve_github_token(self._cli_args.token, self._config)
            worker = SyncWorker(
                catalog_url=self._config.catalog_url,
                token=token,
                offline=self._cli_args.offline,
            )
            self._sync_worker = worker
            worker.finished_sync.connect(self._on_sync_finished)
            worker.failed_sync.connect(self._on_sync_failed)
            worker.finished.connect(lambda w=worker: self._on_sync_thread_finished(w))
            worker.finished.connect(worker.deleteLater)
            worker.start()

        def _on_sync_thread_finished(self, worker: SyncWorker) -> None:
            if self._sync_worker is worker:
                self._sync_worker = None

        def _on_sync_finished(self, catalog: Catalog, used_cache: bool, msg: str, statuses: list[AppStatus]) -> None:
            self._catalog = catalog
            self._used_cache = used_cache
            if not self._preserve_action_status:
                self._last_sync_msg = msg
            self._preserve_action_status = False
            self._all_statuses = statuses
            self._rebuild_list()
            self._apply_theme()

        def _on_sync_failed(self, err: str) -> None:
            if not self._preserve_action_status:
                self._last_sync_msg = f"Sync error: {err}"
            self._preserve_action_status = False
            self._update_telemetry()

        def _rebuild_list(self) -> None:
            while self.list_layout.count() > 1:
                item = self.list_layout.takeAt(0)
                w = item.widget()
                if w is not None:
                    w.deleteLater()
            self._row_widgets.clear()

            if self._platform_filter == "host":
                allowed_ids = {a.id for a in filter_host_apps([s.app for s in self._all_statuses], show_all=False)}
                filtered = [s for s in self._all_statuses if s.app.id in allowed_ids]
            elif self._platform_filter == "all":
                filtered = list(self._all_statuses)
            else:
                filtered = [s for s in self._all_statuses if s.app.platform == self._platform_filter]

            if self._search_text:
                q = self._search_text
                filtered = [
                    s for s in filtered
                    if q in s.app.name.lower()
                    or q in s.app.id.lower()
                    or q in s.app.package_id.lower()
                    or q in s.app.summary.lower()
                ]

            # Sort: updates first, then installed, then not installed, then name
            order = {"update_available": 0, "installed": 1, "not_installed": 2}
            filtered.sort(key=lambda s: (order.get(s.status, 9), s.app.name.lower()))
            self._visible_statuses = filtered

            if filtered and self._selected_id not in {s.app.id for s in filtered}:
                self._selected_id = filtered[0].app.id

            pal = self._palette()
            fam = self._font_family()
            for idx, st in enumerate(filtered):
                row = AppRowWidget(st, pal, fam, self._font_size)
                row.action_clicked.connect(self.install_single)
                row.launch_clicked.connect(self._launch_by_id)
                row.row_selected.connect(self._select_row)
                self._row_widgets[st.app.id] = row
                self.list_layout.insertWidget(idx, row)
            self._refresh_row_styles()
            self._update_telemetry()

        def _select_row(self, app_id: str) -> None:
            self._selected_id = app_id
            self._refresh_row_styles()

        def _launch_by_id(self, app_id: str) -> None:
            for st in self._all_statuses:
                if st.app.id == app_id:
                    launch_installed_app(st)
                    return

        def install_single(self, app_id: str) -> None:
            for st in self._all_statuses:
                if st.app.id == app_id:
                    self._start_install([st.app])
                    return

        def update_all_outdated(self) -> None:
            apps = [s.app for s in self._visible_statuses if s.status == "update_available"]
            if apps:
                self._start_install(apps)

        def _start_install(self, apps: list[CatalogApp]) -> None:
            if self._install_worker is not None and self._install_worker.isRunning():
                return
            token = resolve_github_token(self._cli_args.token, self._config)
            self.progress_bar.setRange(0, 0)
            self.progress_bar.setFormat(f"Preparing {len(apps)} package(s)...")
            self.progress_bar.show()
            self.update_all_btn.setEnabled(False)

            worker = InstallWorker(apps, token=token, dry_run=self._cli_args.dry_run)
            self._install_worker = worker
            worker.progress.connect(self._on_install_progress)
            worker.completed.connect(self._on_install_completed)
            worker.finished.connect(lambda w=worker: self._on_install_thread_finished(w))
            worker.finished.connect(worker.deleteLater)
            worker.start()

        def _on_install_thread_finished(self, worker: InstallWorker) -> None:
            if self._install_worker is worker:
                self._install_worker = None

        def _on_install_progress(self, _app_id: str, done: int, total: int, stage: str) -> None:
            if total > 0:
                self.progress_bar.setRange(0, 100)
                pct = int((done * 100) / total)
                self.progress_bar.setValue(pct)
                self.progress_bar.setFormat(f"{stage} ({pct}%)")
            else:
                self.progress_bar.setRange(0, 0)
                self.progress_bar.setFormat(stage)

        def _on_install_completed(self, results: list[tuple[str, bool, str]]) -> None:
            self.progress_bar.hide()
            ok = sum(1 for _, s, _ in results if s)
            errs = [m for _, s, m in results if not s]
            if errs:
                self._last_sync_msg = f"Error: {errs[0]}"
            else:
                self._last_sync_msg = results[-1][2] if results else f"Completed {ok} action(s)"
            self._update_telemetry()
            self.refresh_catalog(preserve_status=True)

        def _update_telemetry(self) -> None:
            total = len(self._visible_statuses)
            updates = sum(1 for s in self._visible_statuses if s.status == "update_available")
            installed = sum(1 for s in self._visible_statuses if s.status == "installed")
            if self._telemetry_mode == 0:
                text = f"{total} apps · {updates} updates · {installed} installed · {self._last_sync_msg}"
            elif self._telemetry_mode == 1:
                src = "cache" if self._used_cache else "github"
                text = f"{detect_host_platform()} · {src} · {self._font_size}pt · {self._font_family()} · F1 shortcuts"
            else:
                text = f"{total} visible · {len(self._all_statuses)} catalog · Ctrl+U update all · Ctrl+F filter"
            self.telemetry_lbl.setText(text)

        def wheelEvent(self, event: QWheelEvent) -> None:
            if event.modifiers() & Qt.KeyboardModifier.ControlModifier:
                delta = 1 if event.angleDelta().y() > 0 else -1
                self.adjust_font(delta)
                event.accept()
                return
            super().wheelEvent(event)

        def eventFilter(self, watched: QObject, event: QEvent) -> bool:
            if isinstance(event, QMouseEvent):
                et = event.type()
                if et == QEvent.Type.MouseButtonPress and event.button() == Qt.MouseButton.LeftButton:
                    gpos = event.globalPosition().toPoint()
                    lpos = self.mapFromGlobal(gpos)
                    edges = self._hit_edges(lpos) if self._frameless else Qt.Edge(0)
                    if edges:
                        wh = self.windowHandle()
                        if wh is not None and wh.startSystemResize(edges):
                            return True
                    in_margin = (
                        lpos.x() < VIEWPORT_MARGIN
                        or lpos.x() > self.width() - VIEWPORT_MARGIN
                        or lpos.y() < VIEWPORT_MARGIN
                        or lpos.y() > self.height() - VIEWPORT_MARGIN
                    )
                    alt_held = bool(event.modifiers() & Qt.KeyboardModifier.AltModifier)
                    if alt_held or (self._frameless and in_margin):
                        wh = self.windowHandle()
                        if wh is not None and wh.startSystemMove():
                            return True
                        self._drag_active = True
                        self._drag_offset = gpos - self.frameGeometry().topLeft()
                        return True
                elif et == QEvent.Type.MouseMove and self._drag_active:
                    self.move(event.globalPosition().toPoint() - self._drag_offset)
                    return True
                elif et == QEvent.Type.MouseButtonRelease and self._drag_active:
                    self._drag_active = False
                    return True
            return super().eventFilter(watched, event)

        def _hit_edges(self, pos: QPoint) -> Qt.Edge:
            edges = Qt.Edge(0)
            if pos.x() <= RESIZE_MARGIN:
                edges |= Qt.Edge.LeftEdge
            elif pos.x() >= self.width() - RESIZE_MARGIN:
                edges |= Qt.Edge.RightEdge
            if pos.y() <= RESIZE_MARGIN:
                edges |= Qt.Edge.TopEdge
            elif pos.y() >= self.height() - RESIZE_MARGIN:
                edges |= Qt.Edge.BottomEdge
            return edges

        def closeEvent(self, event) -> None:
            for worker in (self._sync_worker, self._install_worker):
                if worker is not None and worker.isRunning():
                    worker.wait(5000)
            super().closeEvent(event)

    app = QApplication(sys.argv)
    app.setApplicationName(APP_NAME)
    app.setDesktopFileName("vibe-store")
    if sys.platform == "darwin":
        app.setAttribute(Qt.ApplicationAttribute.AA_DontUseNativeMenuBar, True)
    load_bundled_fonts()

    win = VibeStoreWindow(args)
    win.show()
    if args.smoke_test:
        QTimer.singleShot(250, win.close)
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
