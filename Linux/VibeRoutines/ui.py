#!/usr/bin/env python3
"""
VibeRoutines Native PyQt6 Rule Builder & Dashboard (`ui.py`)
Engineered for KDE Plasma 6 (Wayland) with native Breeze theme support:
  - Live `~/.config/kdeglobals` palette & dynamic wallpaper accent sync
  - Native Breeze / Breeze Dark icon themes (`QIcon.fromTheme`)
  - Authentic KDE Plasma 6 Breeze Header / Sidebar / View surfaces, hairline
    `frameContrast` borders, Breeze controls, and Kirigami-inspired master-detail layout
  - `Ctrl+Shift+D` cycles Plasma System (Breeze) -> Breeze Dark -> Breeze Light
  - Full keyboard-first workflow (`Ctrl+N`, `Space`, `Ctrl+T`, `Ctrl+L`, `F11`, `F1`, `Esc`)
"""

from __future__ import annotations

import argparse
import configparser
import copy
import datetime as _dt
import html
import os
import sys
import threading
import uuid
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

from core import (
    ACTION_TYPES,
    APP_DIR,
    APP_NAME,
    DAYS_OF_WEEK,
    DEFAULT_CMD_QUEUE_PATH,
    DEFAULT_HISTORY_LOG_PATH,
    DEFAULT_ROUTINES_PATH,
    DEFAULT_STATE_PATH,
    ON_EXIT_MODES,
    TRIGGER_TYPES,
    HistoryLogger,
    RoutineEngine,
    RoutineStore,
    active_schedule_slot,
    default_action,
    default_trigger,
    enqueue_daemon_command,
    ensure_venv,
    install_system_integration,
    new_empty_routine,
    read_daemon_state,
    summarize_action,
    summarize_trigger,
    uninstall_system_integration,
)

# Handle --install / --uninstall before requiring PyQt6 so bootstrapping a fresh .venv works cleanly
if any(flag in sys.argv[1:] for flag in ("--install", "--uninstall")):
    _pre = argparse.ArgumentParser(add_help=False)
    _pre.add_argument("--install", action="store_true")
    _pre.add_argument("--uninstall", action="store_true")
    _pre.add_argument("--dry-run", action="store_true")
    _pre.add_argument("--skip-venv", action="store_true")
    _pre_args, _ = _pre.parse_known_args(sys.argv[1:])
    if _pre_args.install:
        install_system_integration(dry_run=_pre_args.dry_run, skip_venv=_pre_args.skip_venv)
        raise SystemExit(0)
    if _pre_args.uninstall:
        uninstall_system_integration()
        raise SystemExit(0)

# Self-healing .venv check before importing PyQt6
ensure_venv(Path(__file__))

try:
    from PyQt6.QtCore import QPoint, QRectF, QSize, Qt, QTimer, pyqtSignal
except ModuleNotFoundError as _exc:
    sys.stderr.write(
        "PyQt6 is not installed in the active Python environment.\n"
        "Run `python3 ui.py --install` (or create `.venv` with `pip install -r requirements.txt`).\n"
    )
    raise SystemExit(1) from _exc

from PyQt6.QtGui import (
    QColor,
    QFont,
    QFontDatabase,
    QIcon,
    QKeyEvent,
    QKeySequence,
    QMouseEvent,
    QPainter,
    QPalette,
    QPen,
    QShortcut,
    QWheelEvent,
)
from PyQt6.QtWidgets import (
    QApplication,
    QCheckBox,
    QComboBox,
    QDialog,
    QFrame,
    QHBoxLayout,
    QLabel,
    QLineEdit,
    QMainWindow,
    QMessageBox,
    QPlainTextEdit,
    QPushButton,
    QScrollArea,
    QSizePolicy,
    QSlider,
    QSpinBox,
    QSplitter,
    QStyleFactory,
    QTextBrowser,
    QVBoxLayout,
    QWidget,
)


# ---------------------------------------------------------------------------
# KDE Plasma 6 Breeze Color Engine (`~/.config/kdeglobals` + Presets)
# ---------------------------------------------------------------------------
KDEGLOBALS_PATH = Path(os.environ.get("XDG_CONFIG_HOME", Path.home() / ".config")) / "kdeglobals"

# Official KDE Plasma 6 Breeze Dark & Breeze Light palettes
BREEZE_DARK_PALETTE: Dict[str, Any] = {
    "label": "Breeze Dark",
    "is_dark": True,
    "window_bg": "#232629",
    "window_alt": "#1b1e20",
    "header_bg": "#2a2e32",
    "view_bg": "#1b1e20",
    "view_alt": "#232629",
    "button_bg": "#31363b",
    "fg": "#fcfcfc",
    "fg_inactive": "#a1a9b1",
    "accent": "#3daee9",
    "focus": "#3daee9",
    "hover": "#3daee9",
    "selection_bg": "#2980b9",
    "selection_fg": "#fcfcfc",
    "link": "#2980b9",
    "positive": "#27ae60",
    "neutral": "#f67400",
    "negative": "#da4453",
    "visited": "#9b59b6",
    "frame_contrast": 0.20,
}

BREEZE_LIGHT_PALETTE: Dict[str, Any] = {
    "label": "Breeze Light",
    "is_dark": False,
    "window_bg": "#eff0f1",
    "window_alt": "#e3e5e7",
    "header_bg": "#dee0e2",
    "view_bg": "#fcfcfc",
    "view_alt": "#f7f7f7",
    "button_bg": "#fcfcfc",
    "fg": "#232629",
    "fg_inactive": "#7f8c8d",
    "accent": "#3daee9",
    "focus": "#3daee9",
    "hover": "#93cee9",
    "selection_bg": "#3daee9",
    "selection_fg": "#fcfcfc",
    "link": "#2980b9",
    "positive": "#27ae60",
    "neutral": "#f67400",
    "negative": "#da4453",
    "visited": "#9b59b6",
    "frame_contrast": 0.20,
}


def _rgb_str_to_hex(raw: Optional[str], fallback: str) -> str:
    if not raw:
        return fallback
    parts = [p.strip() for p in raw.split(",")]
    if len(parts) >= 3:
        try:
            r, g, b = int(parts[0]), int(parts[1]), int(parts[2])
            if 0 <= r <= 255 and 0 <= g <= 255 and 0 <= b <= 255:
                return f"#{r:02x}{g:02x}{b:02x}"
        except ValueError:
            pass
    return fallback


def mix_hex(base_hex: str, overlay_hex: str, factor: float) -> str:
    """Breeze-style linear RGB color mix (mirrors KColorUtils::mix)."""
    c1 = QColor(base_hex)
    c2 = QColor(overlay_hex)
    f = max(0.0, min(1.0, float(factor)))
    r = round(c1.red() * (1.0 - f) + c2.red() * f)
    g = round(c1.green() * (1.0 - f) + c2.green() * f)
    b = round(c1.blue() * (1.0 - f) + c2.blue() * f)
    return f"#{r:02x}{g:02x}{b:02x}"


def rgba_str(hex_color: str, alpha: float) -> str:
    c = QColor(hex_color)
    a = max(0.0, min(1.0, float(alpha)))
    return f"rgba({c.red()}, {c.green()}, {c.blue()}, {a:.2f})"


def _derive_breeze_tokens(base: Dict[str, Any]) -> Dict[str, Any]:
    """Compute derived Breeze borders, subtle tints, and semantic badge surfaces."""
    t = dict(base)
    fc = float(t.get("frame_contrast", 0.20))
    t["border"] = mix_hex(t["window_bg"], t["fg"], max(0.14, min(0.28, fc)))
    t["view_border"] = mix_hex(t["view_bg"], t["fg"], max(0.14, min(0.28, fc)))
    t["button_border"] = mix_hex(t["button_bg"], t["fg"], max(0.18, min(0.32, fc + 0.04)))
    t["button_hover_bg"] = mix_hex(t["button_bg"], t["hover"], 0.16)
    t["button_pressed_bg"] = mix_hex(t["button_bg"], t["selection_bg"], 0.28)
    t["card_hover_bg"] = mix_hex(t["view_bg"], t["hover"], 0.10)
    t["card_selected_bg"] = mix_hex(t["view_bg"], t["selection_bg"], 0.28 if t["is_dark"] else 0.16)
    t["badge_if_bg"] = mix_hex(t["view_bg"], t["accent"], 0.22 if t["is_dark"] else 0.14)
    t["badge_then_bg"] = mix_hex(t["view_bg"], t["link"], 0.22 if t["is_dark"] else 0.14)
    t["badge_active_bg"] = mix_hex(t["view_bg"], t["positive"], 0.24 if t["is_dark"] else 0.16)
    t["badge_danger_bg"] = mix_hex(t["view_bg"], t["negative"], 0.22 if t["is_dark"] else 0.14)
    return t


def load_kde_system_breeze(kdeglobals_path: Path = KDEGLOBALS_PATH) -> Tuple[Dict[str, Any], Optional[str], Optional[str]]:
    """
    Parse `~/.config/kdeglobals` to mirror the user's live KDE Plasma 6 Breeze theme
    (including custom color schemes and wallpaper-derived AccentColor).
    Returns `(theme_dict, ui_font_family, mono_font_family)`.
    """
    cfg = configparser.ConfigParser(interpolation=None, strict=False)
    ui_font: Optional[str] = None
    mono_font: Optional[str] = None

    if kdeglobals_path.exists():
        try:
            cfg.read(kdeglobals_path, encoding="utf-8")
        except (OSError, configparser.Error):
            pass

    def _get(section: str, key: str) -> Optional[str]:
        if cfg.has_section(section) and cfg.has_option(section, key):
            return cfg.get(section, key).strip()
        return None

    win_bg_raw = _get("Colors:Window", "BackgroundNormal")
    is_dark = QColor(_rgb_str_to_hex(win_bg_raw, BREEZE_DARK_PALETTE["window_bg"])).lightness() < 128
    fallback = BREEZE_DARK_PALETTE if is_dark else BREEZE_LIGHT_PALETTE

    fc_raw = _get("KDE", "frameContrast")
    try:
        frame_contrast = float(fc_raw) if fc_raw else fallback["frame_contrast"]
    except ValueError:
        frame_contrast = fallback["frame_contrast"]

    accent = _rgb_str_to_hex(
        _get("General", "AccentColor") or _get("Colors:Window", "DecorationFocus"),
        fallback["accent"],
    )

    scheme_name = _get("General", "ColorScheme") or ("Breeze (Plasma Dark)" if is_dark else "Breeze (Plasma Light)")
    data: Dict[str, Any] = {
        "label": f"Breeze · {scheme_name}" if "Breeze" not in scheme_name else scheme_name,
        "is_dark": is_dark,
        "window_bg": _rgb_str_to_hex(_get("Colors:Window", "BackgroundNormal"), fallback["window_bg"]),
        "window_alt": _rgb_str_to_hex(_get("Colors:Window", "BackgroundAlternate"), fallback["window_alt"]),
        "header_bg": _rgb_str_to_hex(_get("Colors:Header", "BackgroundNormal"), fallback["header_bg"]),
        "view_bg": _rgb_str_to_hex(_get("Colors:View", "BackgroundNormal"), fallback["view_bg"]),
        "view_alt": _rgb_str_to_hex(_get("Colors:View", "BackgroundAlternate"), fallback["view_alt"]),
        "button_bg": _rgb_str_to_hex(_get("Colors:Button", "BackgroundNormal"), fallback["button_bg"]),
        "fg": _rgb_str_to_hex(_get("Colors:Window", "ForegroundNormal"), fallback["fg"]),
        "fg_inactive": _rgb_str_to_hex(_get("Colors:Window", "ForegroundInactive"), fallback["fg_inactive"]),
        "accent": accent,
        "focus": _rgb_str_to_hex(_get("Colors:View", "DecorationFocus"), accent),
        "hover": _rgb_str_to_hex(_get("Colors:View", "DecorationHover"), accent),
        "selection_bg": _rgb_str_to_hex(_get("Colors:Selection", "BackgroundNormal"), fallback["selection_bg"]),
        "selection_fg": _rgb_str_to_hex(_get("Colors:Selection", "ForegroundNormal"), fallback["selection_fg"]),
        "link": _rgb_str_to_hex(_get("Colors:View", "ForegroundLink"), fallback["link"]),
        "positive": _rgb_str_to_hex(_get("Colors:View", "ForegroundPositive"), fallback["positive"]),
        "neutral": _rgb_str_to_hex(_get("Colors:View", "ForegroundNeutral"), fallback["neutral"]),
        "negative": _rgb_str_to_hex(_get("Colors:View", "ForegroundNegative"), fallback["negative"]),
        "visited": _rgb_str_to_hex(_get("Colors:View", "ForegroundVisited"), fallback["visited"]),
        "frame_contrast": frame_contrast,
    }

    font_raw = _get("General", "font")
    if font_raw:
        ui_font = font_raw.split(",")[0].strip() or None
    fixed_raw = _get("General", "fixed")
    if fixed_raw:
        mono_font = fixed_raw.split(",")[0].strip() or None

    return _derive_breeze_tokens(data), ui_font, mono_font


def build_qpalette(theme: Dict[str, Any]) -> QPalette:
    """Build a native Qt QPalette from Breeze theme tokens."""
    pal = QPalette()
    pal.setColor(QPalette.ColorRole.Window, QColor(theme["window_bg"]))
    pal.setColor(QPalette.ColorRole.WindowText, QColor(theme["fg"]))
    pal.setColor(QPalette.ColorRole.Base, QColor(theme["view_bg"]))
    pal.setColor(QPalette.ColorRole.AlternateBase, QColor(theme["view_alt"]))
    pal.setColor(QPalette.ColorRole.ToolTipBase, QColor(theme["header_bg"]))
    pal.setColor(QPalette.ColorRole.ToolTipText, QColor(theme["fg"]))
    pal.setColor(QPalette.ColorRole.Text, QColor(theme["fg"]))
    pal.setColor(QPalette.ColorRole.Button, QColor(theme["button_bg"]))
    pal.setColor(QPalette.ColorRole.ButtonText, QColor(theme["fg"]))
    pal.setColor(QPalette.ColorRole.BrightText, QColor(theme["selection_fg"]))
    pal.setColor(QPalette.ColorRole.Link, QColor(theme["link"]))
    pal.setColor(QPalette.ColorRole.Highlight, QColor(theme["selection_bg"]))
    pal.setColor(QPalette.ColorRole.HighlightedText, QColor(theme["selection_fg"]))
    pal.setColor(QPalette.ColorRole.PlaceholderText, QColor(theme["fg_inactive"]))
    pal.setColor(QPalette.ColorRole.Mid, QColor(theme["border"]))
    return pal


def configure_breeze_icons(is_dark: bool) -> None:
    """Point Qt's icon loader to the system KDE Breeze / Breeze Dark icon theme."""
    search_paths = list(QIcon.themeSearchPaths())
    for p in ("/usr/share/icons", "/usr/local/share/icons", str(Path.home() / ".local/share/icons")):
        if Path(p).exists() and p not in search_paths:
            search_paths.append(p)
    QIcon.setThemeSearchPaths(search_paths)
    QIcon.setThemeName("breeze-dark" if is_dark else "breeze")


def breeze_icon(name: str, fallback_name: Optional[str] = None) -> QIcon:
    ic = QIcon.fromTheme(name)
    if ic.isNull() and fallback_name:
        ic = QIcon.fromTheme(fallback_name)
    return ic


# ---------------------------------------------------------------------------
# Typography Helpers (Respects KDE `kdeglobals` Font + JetBrains Mono)
# ---------------------------------------------------------------------------
PREFERRED_MONO_FONTS = [
    "JetBrains Mono",
    "Hack",
    "Fira Code",
    "Cascadia Code",
    "DejaVu Sans Mono",
    "monospace",
]

PREFERRED_SANS_FONTS = [
    "Noto Sans",
    "Inter",
    "Roboto",
    "Ubuntu",
    "Cantarell",
    "DejaVu Sans",
    "sans-serif",
]

_RESOLVED_MONO: Optional[str] = None
_RESOLVED_SANS: Optional[str] = None


def _pick_font(preferred: List[str], fallback: str) -> str:
    try:
        available = set(QFontDatabase.families())
        for fam in preferred:
            if fam and fam in available:
                return fam
    except Exception:
        pass
    return fallback


def configure_fonts(kde_ui_font: Optional[str], kde_mono_font: Optional[str]) -> None:
    global _RESOLVED_MONO, _RESOLVED_SANS
    mono_stack = ([kde_mono_font] if kde_mono_font else []) + PREFERRED_MONO_FONTS
    sans_stack = ([kde_ui_font] if kde_ui_font else []) + PREFERRED_SANS_FONTS
    _RESOLVED_MONO = _pick_font(mono_stack, "monospace")
    _RESOLVED_SANS = _pick_font(sans_stack, "sans-serif")


def mono_family() -> str:
    global _RESOLVED_MONO
    if _RESOLVED_MONO is None:
        _RESOLVED_MONO = _pick_font(PREFERRED_MONO_FONTS, "monospace")
    return _RESOLVED_MONO


def sans_family() -> str:
    global _RESOLVED_SANS
    if _RESOLVED_SANS is None:
        _RESOLVED_SANS = _pick_font(PREFERRED_SANS_FONTS, "sans-serif")
    return _RESOLVED_SANS


def make_mono_font(pt: int, bold: bool = False) -> QFont:
    font = QFont(mono_family(), max(8, pt))
    font.setStyleHint(QFont.StyleHint.Monospace)
    font.setBold(bold)
    return font


def make_sans_font(pt: int, bold: bool = False) -> QFont:
    font = QFont(sans_family(), max(8, pt))
    font.setBold(bold)
    return font


# ---------------------------------------------------------------------------
# Breeze-Styled Switch Control (Matches KDE Kirigami / Plasma 6 Switch)
# ---------------------------------------------------------------------------
class BreezeSwitch(QWidget):
    toggled = pyqtSignal(bool)

    def __init__(self, checked: bool = False, theme: Optional[Dict[str, Any]] = None, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self._checked = bool(checked)
        self._hovered = False
        self._theme = theme or _derive_breeze_tokens(BREEZE_DARK_PALETTE)
        self.setFixedSize(40, 22)
        self.setCursor(Qt.CursorShape.PointingHandCursor)

    def isChecked(self) -> bool:
        return self._checked

    def setChecked(self, val: bool) -> None:
        val = bool(val)
        if self._checked != val:
            self._checked = val
            self.update()

    def set_theme(self, theme: Dict[str, Any]) -> None:
        self._theme = theme
        self.update()

    def enterEvent(self, event: Any) -> None:
        self._hovered = True
        self.update()
        super().enterEvent(event)

    def leaveEvent(self, event: Any) -> None:
        self._hovered = False
        self.update()
        super().leaveEvent(event)

    def mousePressEvent(self, event: QMouseEvent) -> None:
        if event.button() == Qt.MouseButton.LeftButton:
            self._checked = not self._checked
            self.update()
            self.toggled.emit(self._checked)
            event.accept()
            return
        super().mousePressEvent(event)

    def paintEvent(self, _event: Any) -> None:
        p = QPainter(self)
        p.setRenderHint(QPainter.RenderHint.Antialiasing)

        t = self._theme
        # Kirigami / Breeze Switch: tinted track + 1px border + circular handle with hairline stroke
        track_rect = QRectF(1.0, 3.0, self.width() - 2.0, self.height() - 6.0)
        if self._checked:
            track_fill = QColor(mix_hex(t["view_bg"], t["accent"], 0.45))
            track_border = QColor(t["focus"])
        else:
            track_fill = QColor(t["view_alt"])
            track_border = QColor(t["hover"] if self._hovered else t["button_border"])

        p.setPen(QPen(track_border, 1.0))
        p.setBrush(track_fill)
        p.drawRoundedRect(track_rect, track_rect.height() / 2.0, track_rect.height() / 2.0)

        handle_d = 18.0
        handle_x = self.width() - handle_d - 1.5 if self._checked else 1.5
        handle_y = (self.height() - handle_d) / 2.0
        handle_fill = QColor(t["button_bg"])
        handle_border = QColor(t["focus"] if (self._checked or self._hovered) else t["button_border"])

        p.setPen(QPen(handle_border, 1.2))
        p.setBrush(handle_fill)
        p.drawEllipse(QRectF(handle_x, handle_y, handle_d, handle_d))

        if self._checked:
            dot_d = 6.0
            dot_x = handle_x + (handle_d - dot_d) / 2.0
            dot_y = handle_y + (handle_d - dot_d) / 2.0
            p.setPen(Qt.PenStyle.NoPen)
            p.setBrush(QColor(t["accent"]))
            p.drawEllipse(QRectF(dot_x, dot_y, dot_d, dot_d))

        p.end()


# ---------------------------------------------------------------------------
# Left-Pane Routine Item Card (Breeze List / Kirigami Card)
# ---------------------------------------------------------------------------
class RoutineCard(QFrame):
    clicked = pyqtSignal(str)
    toggled = pyqtSignal(str, bool)

    def __init__(
        self,
        routine: Dict[str, Any],
        is_selected: bool,
        is_active: bool,
        theme: Dict[str, Any],
        font_pt: int,
        parent: Optional[QWidget] = None,
    ) -> None:
        super().__init__(parent)
        self.routine_id = routine["id"]
        self._theme = theme
        self._selected = is_selected
        self._active = is_active
        self.setCursor(Qt.CursorShape.PointingHandCursor)
        self.setSizePolicy(QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Minimum)

        outer = QVBoxLayout(self)
        outer.setContentsMargins(12, 10, 12, 10)
        outer.setSpacing(6)

        # Top row: Name + ACTIVE pill + BreezeSwitch
        top = QHBoxLayout()
        top.setSpacing(8)

        self.title_lbl = QLabel()
        self.title_lbl.setWordWrap(True)
        top.addWidget(self.title_lbl, 1)

        self.active_pill = QLabel("● ACTIVE")
        top.addWidget(self.active_pill, 0, Qt.AlignmentFlag.AlignVCenter)

        self.toggle = BreezeSwitch(checked=bool(routine.get("enabled", False)), theme=theme)
        self.toggle.toggled.connect(lambda val, rid=self.routine_id: self.toggled.emit(rid, val))
        top.addWidget(self.toggle, 0, Qt.AlignmentFlag.AlignVCenter)
        outer.addLayout(top)

        if_row = QHBoxLayout()
        if_row.setSpacing(6)
        self.if_badge = QLabel("IF")
        self.if_val = QLabel()
        self.if_val.setWordWrap(True)
        if_row.addWidget(self.if_badge, 0, Qt.AlignmentFlag.AlignTop)
        if_row.addWidget(self.if_val, 1)
        outer.addLayout(if_row)

        then_row = QHBoxLayout()
        then_row.setSpacing(6)
        self.then_badge = QLabel("THEN")
        self.then_val = QLabel()
        self.then_val.setWordWrap(True)
        then_row.addWidget(self.then_badge, 0, Qt.AlignmentFlag.AlignTop)
        then_row.addWidget(self.then_val, 1)
        outer.addLayout(then_row)

        self.update_card(routine, is_selected=is_selected, is_active=is_active, theme=theme, font_pt=font_pt)

    def update_card(
        self,
        routine: Dict[str, Any],
        is_selected: bool,
        is_active: bool,
        theme: Dict[str, Any],
        font_pt: int,
    ) -> None:
        self._theme = theme
        self._selected = is_selected
        self._active = is_active

        if is_selected:
            bg_col = theme["card_selected_bg"]
            border_col = theme["focus"]
        elif is_active:
            bg_col = theme["view_bg"]
            border_col = theme["positive"]
        else:
            bg_col = theme["view_bg"]
            border_col = theme["view_border"]

        self.setStyleSheet(
            f"RoutineCard {{ background: {bg_col}; border: 1px solid {border_col}; border-radius: 6px; }}"
            f"RoutineCard:hover {{ border-color: {theme['hover']}; }}"
        )

        self.title_lbl.setText(routine.get("name") or "Untitled Routine")
        self.title_lbl.setFont(make_sans_font(font_pt, bold=True))
        self.title_lbl.setStyleSheet(f"color: {theme['fg']}; background: transparent; border: none;")

        self.active_pill.setFont(make_mono_font(max(8, font_pt - 3), bold=True))
        self.active_pill.setStyleSheet(
            f"color: {theme['positive']}; background: {theme['badge_active_bg']}; "
            f"border: 1px solid {theme['positive']}; border-radius: 4px; padding: 1px 6px;"
        )
        self.active_pill.setVisible(is_active)

        self.toggle.set_theme(theme)
        self.toggle.setChecked(bool(routine.get("enabled", False)))

        triggers = routine.get("triggers") or []
        actions = routine.get("actions") or []
        now = _dt.datetime.now()
        if_text = " · ".join(summarize_trigger(t) for t in triggers[:2]) or "No conditions"
        if len(triggers) > 2:
            if_text += f" +{len(triggers) - 2}"
        then_text = " · ".join(summarize_action(a, now=now) for a in actions[:2]) or "No actions"
        if len(actions) > 2:
            then_text += f" +{len(actions) - 2}"

        self.if_badge.setFont(make_mono_font(max(8, font_pt - 3), bold=True))
        self.if_badge.setStyleSheet(
            f"color: {theme['accent']}; background: {theme['badge_if_bg']}; "
            f"border-radius: 3px; padding: 1px 5px; border: none;"
        )
        self.if_val.setText(if_text)
        self.if_val.setFont(make_mono_font(max(8, font_pt - 2)))
        self.if_val.setStyleSheet(f"color: {theme['fg_inactive']}; background: transparent; border: none;")

        self.then_badge.setFont(make_mono_font(max(8, font_pt - 3), bold=True))
        self.then_badge.setStyleSheet(
            f"color: {theme['link']}; background: {theme['badge_then_bg']}; "
            f"border-radius: 3px; padding: 1px 5px; border: none;"
        )
        self.then_val.setText(then_text)
        self.then_val.setFont(make_mono_font(max(8, font_pt - 2)))
        self.then_val.setStyleSheet(f"color: {theme['fg_inactive']}; background: transparent; border: none;")

    def mousePressEvent(self, event: QMouseEvent) -> None:
        if event.button() == Qt.MouseButton.LeftButton:
            self.clicked.emit(self.routine_id)
            event.accept()
            return
        super().mousePressEvent(event)


# ---------------------------------------------------------------------------
# Inline Condition Editor Row (`If` Builder)
# ---------------------------------------------------------------------------
class ConditionEditorRow(QFrame):
    changed = pyqtSignal()
    removed = pyqtSignal()

    def __init__(
        self,
        trigger: Dict[str, Any],
        theme: Dict[str, Any],
        font_pt: int,
        parent: Optional[QWidget] = None,
    ) -> None:
        super().__init__(parent)
        self.trigger = trigger
        self.theme = theme
        self.font_pt = font_pt
        self.setSizePolicy(QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Minimum)
        self.setStyleSheet(
            f"ConditionEditorRow {{ background: {theme['view_bg']}; "
            f"border: 1px solid {theme['view_border']}; border-radius: 6px; }}"
        )

        self._root = QVBoxLayout(self)
        self._root.setContentsMargins(12, 10, 12, 10)
        self._root.setSpacing(8)

        header = QHBoxLayout()
        header.setSpacing(8)

        badge = QLabel("IF")
        badge.setFont(make_mono_font(max(8, font_pt - 3), bold=True))
        badge.setStyleSheet(
            f"color: {theme['accent']}; background: {theme['badge_if_bg']}; "
            f"border-radius: 4px; padding: 2px 6px;"
        )
        header.addWidget(badge)

        self.type_combo = QComboBox()
        self.type_combo.setFont(make_sans_font(max(9, font_pt - 1), bold=True))
        for key, label in TRIGGER_TYPES:
            self.type_combo.addItem(label, key)
        idx = self.type_combo.findData(trigger.get("type", "time_period"))
        self.type_combo.setCurrentIndex(max(0, idx))
        self.type_combo.currentIndexChanged.connect(self._on_type_changed)
        header.addWidget(self.type_combo, 1)

        del_btn = QPushButton()
        del_ic = breeze_icon("edit-delete-remove", "list-remove")
        if not del_ic.isNull():
            del_btn.setIcon(del_ic)
            del_btn.setIconSize(QSize(14, 14))
        else:
            del_btn.setText("×")
        del_btn.setFixedSize(26, 26)
        del_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        del_btn.setToolTip("Remove condition")
        del_btn.setProperty("breezeFlat", True)
        del_btn.clicked.connect(self.removed.emit)
        header.addWidget(del_btn)
        self._root.addLayout(header)

        self._body_container = QWidget()
        self._body_container.setStyleSheet("background: transparent;")
        self._body_layout = QVBoxLayout(self._body_container)
        self._body_layout.setContentsMargins(0, 0, 0, 0)
        self._body_layout.setSpacing(8)
        self._root.addWidget(self._body_container)

        self._build_fields()

    def _clear_body(self) -> None:
        while self._body_layout.count():
            item = self._body_layout.takeAt(0)
            w = item.widget()
            if w is not None:
                w.hide()
                w.setParent(None)
                w.deleteLater()
            elif item.layout():
                self._clear_sublayout(item.layout())

    def _clear_sublayout(self, layout: Any) -> None:
        while layout.count():
            it = layout.takeAt(0)
            w = it.widget()
            if w is not None:
                w.hide()
                w.setParent(None)
                w.deleteLater()
            elif it.layout():
                self._clear_sublayout(it.layout())

    def _on_type_changed(self) -> None:
        new_type = self.type_combo.currentData()
        fresh = default_trigger(new_type)
        self.trigger.clear()
        self.trigger.update(fresh)
        self._build_fields()
        self.changed.emit()

    def _make_label(self, text: str) -> QLabel:
        lbl = QLabel(text)
        lbl.setFont(make_sans_font(max(8, self.font_pt - 2)))
        lbl.setStyleSheet(f"color: {self.theme['fg_inactive']}; background: transparent;")
        return lbl

    def _build_fields(self) -> None:
        self._clear_body()
        ttype = self.trigger.get("type", "time_period")
        t = self.theme

        if ttype == "time_period":
            row = QHBoxLayout()
            row.setSpacing(8)
            row.addWidget(self._make_label("From"))
            start_ed = QLineEdit(str(self.trigger.get("start_time", "09:00")))
            start_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            start_ed.setFixedWidth(74)
            start_ed.setPlaceholderText("HH:MM")
            start_ed.textEdited.connect(lambda v: self._set("start_time", v.strip()))
            row.addWidget(start_ed)

            row.addWidget(self._make_label("To"))
            end_ed = QLineEdit(str(self.trigger.get("end_time", "17:00")))
            end_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            end_ed.setFixedWidth(74)
            end_ed.setPlaceholderText("HH:MM")
            end_ed.textEdited.connect(lambda v: self._set("end_time", v.strip()))
            row.addWidget(end_ed)
            row.addStretch(1)
            self._body_layout.addLayout(row)

            days_row = QHBoxLayout()
            days_row.setSpacing(4)
            raw_days = self.trigger.get("days_of_week") if "days_of_week" in self.trigger else None
            selected_days = set(raw_days if raw_days is not None else DAYS_OF_WEEK)
            for day in DAYS_OF_WEEK:
                btn = QPushButton(day)
                btn.setCheckable(True)
                btn.setChecked(day in selected_days)
                btn.setCursor(Qt.CursorShape.PointingHandCursor)
                btn.setFont(make_mono_font(max(8, self.font_pt - 3), bold=True))
                btn.setStyleSheet(
                    f"QPushButton {{ background: {t['button_bg']}; color: {t['fg_inactive']}; "
                    f"border: 1px solid {t['button_border']}; border-radius: 4px; padding: 3px 7px; }}"
                    f"QPushButton:hover {{ border-color: {t['hover']}; color: {t['fg']}; }}"
                    f"QPushButton:checked {{ background: {t['selection_bg']}; color: {t['selection_fg']}; "
                    f"border-color: {t['focus']}; }}"
                )
                btn.toggled.connect(lambda checked, d=day: self._toggle_day(d, checked))
                days_row.addWidget(btn)
            days_row.addStretch(1)
            self._body_layout.addLayout(days_row)

        elif ttype == "app_state":
            row = QHBoxLayout()
            row.setSpacing(8)
            mode_cb = QComboBox()
            mode_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            mode_cb.addItem("App is running (/proc)", "running")
            mode_cb.addItem("Window is focused (Plasma Wayland)", "focused")
            idx = mode_cb.findData(self.trigger.get("match_type", "running"))
            mode_cb.setCurrentIndex(max(0, idx))
            mode_cb.currentIndexChanged.connect(lambda _i: self._set("match_type", mode_cb.currentData()))
            row.addWidget(mode_cb)

            app_ed = QLineEdit(str(self.trigger.get("app_name", "")))
            app_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            app_ed.setPlaceholderText("Process / resourceClass (e.g. scrcpy)")
            app_ed.textEdited.connect(lambda v: self._set("app_name", v))
            row.addWidget(app_ed, 1)
            self._body_layout.addLayout(row)

            row2 = QHBoxLayout()
            row2.setSpacing(8)
            row2.addWidget(self._make_label("Caption (optional)"))
            cap_ed = QLineEdit(str(self.trigger.get("window_title", "")))
            cap_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            cap_ed.setPlaceholderText("Window title substring (for focused mode)")
            cap_ed.textEdited.connect(lambda v: self._set("window_title", v))
            row2.addWidget(cap_ed, 1)
            self._body_layout.addLayout(row2)

        elif ttype == "usb_device":
            row = QHBoxLayout()
            row.setSpacing(8)
            match_cb = QComboBox()
            match_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            match_cb.addItem("Mounted Volume (/run/media)", "volume")
            match_cb.addItem("USB Hardware (pyudev / lsusb)", "usb_hardware")
            match_cb.addItem("Volume or USB Hardware", "any")
            idx = match_cb.findData(self.trigger.get("match_type", "volume"))
            match_cb.setCurrentIndex(max(0, idx))
            match_cb.currentIndexChanged.connect(lambda _i: self._set("match_type", match_cb.currentData()))
            row.addWidget(match_cb)

            val_ed = QLineEdit(str(self.trigger.get("value", "")))
            val_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            val_ed.setPlaceholderText("Volume label or vendor (e.g. PORTABLE)")
            val_ed.textEdited.connect(lambda v: self._set("value", v))
            row.addWidget(val_ed, 1)
            self._body_layout.addLayout(row)

        elif ttype == "network_bluetooth":
            row = QHBoxLayout()
            row.setSpacing(8)
            kind_cb = QComboBox()
            kind_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            kind_cb.addItem("Wi-Fi SSID (nmcli)", "wifi_ssid")
            kind_cb.addItem("Tailscale Connected", "tailscale")
            kind_cb.addItem("Bluetooth Device (bluetoothctl)", "bluetooth")
            idx = kind_cb.findData(self.trigger.get("kind", "wifi_ssid"))
            kind_cb.setCurrentIndex(max(0, idx))
            kind_cb.currentIndexChanged.connect(lambda _i: self._set("kind", kind_cb.currentData()))
            row.addWidget(kind_cb)

            val_ed = QLineEdit(str(self.trigger.get("value", "")))
            val_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            val_ed.setPlaceholderText("SSID or BT device name (blank = any)")
            val_ed.textEdited.connect(lambda v: self._set("value", v))
            row.addWidget(val_ed, 1)
            self._body_layout.addLayout(row)

        elif ttype == "system_event":
            row = QHBoxLayout()
            row.setSpacing(8)
            ev_cb = QComboBox()
            ev_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            ev_cb.addItem("User Idle Threshold (ScreenSaver)", "idle")
            ev_cb.addItem("System Wake from Sleep (logind)", "wake")
            ev_cb.addItem("Daemon / System Startup", "startup")
            idx = ev_cb.findData(self.trigger.get("event", "idle"))
            ev_cb.setCurrentIndex(max(0, idx))
            ev_cb.currentIndexChanged.connect(lambda _i: self._on_sys_event_changed(ev_cb.currentData()))
            row.addWidget(ev_cb, 1)

            if self.trigger.get("event", "idle") == "idle":
                row.addWidget(self._make_label("Minutes:"))
                spin = QSpinBox()
                spin.setFont(make_mono_font(max(9, self.font_pt - 1)))
                spin.setRange(1, 240)
                spin.setValue(int(self.trigger.get("idle_minutes", 10)))
                spin.valueChanged.connect(lambda v: self._set("idle_minutes", int(v)))
                row.addWidget(spin)
            self._body_layout.addLayout(row)

    def _on_sys_event_changed(self, event_name: str) -> None:
        self.trigger["event"] = event_name
        self._build_fields()
        self.changed.emit()

    def _toggle_day(self, day: str, checked: bool) -> None:
        days = list(self.trigger.get("days_of_week") or [])
        if checked and day not in days:
            days.append(day)
        elif not checked and day in days:
            days.remove(day)
        self.trigger["days_of_week"] = [d for d in DAYS_OF_WEEK if d in days]
        self.changed.emit()

    def _set(self, key: str, value: Any) -> None:
        self.trigger[key] = value
        self.changed.emit()


# ---------------------------------------------------------------------------
# Inline Action Editor Row (`Then` & Custom `on_exit` Builder)
# ---------------------------------------------------------------------------
class ActionEditorRow(QFrame):
    changed = pyqtSignal()
    removed = pyqtSignal()

    def __init__(
        self,
        action: Dict[str, Any],
        theme: Dict[str, Any],
        font_pt: int,
        badge_label: str = "THEN",
        parent: Optional[QWidget] = None,
    ) -> None:
        super().__init__(parent)
        self.action = action
        self.theme = theme
        self.font_pt = font_pt
        self.badge_label = badge_label
        self.setSizePolicy(QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Minimum)

        self.setStyleSheet(
            f"ActionEditorRow {{ background: {theme['view_bg']}; "
            f"border: 1px solid {theme['view_border']}; border-radius: 6px; }}"
        )

        self._root = QVBoxLayout(self)
        self._root.setContentsMargins(12, 10, 12, 10)
        self._root.setSpacing(8)

        header = QHBoxLayout()
        header.setSpacing(8)

        badge_fg = theme["positive"] if badge_label == "EXIT" else theme["link"]
        badge_bg = theme["badge_active_bg"] if badge_label == "EXIT" else theme["badge_then_bg"]
        badge = QLabel(badge_label)
        badge.setFont(make_mono_font(max(8, font_pt - 3), bold=True))
        badge.setStyleSheet(
            f"color: {badge_fg}; background: {badge_bg}; border-radius: 4px; padding: 2px 6px;"
        )
        header.addWidget(badge)

        self.type_combo = QComboBox()
        self.type_combo.setFont(make_sans_font(max(9, font_pt - 1), bold=True))
        for key, label in ACTION_TYPES:
            self.type_combo.addItem(label, key)
        idx = self.type_combo.findData(action.get("type", "ddcutil_brightness"))
        self.type_combo.setCurrentIndex(max(0, idx))
        self.type_combo.currentIndexChanged.connect(self._on_type_changed)
        header.addWidget(self.type_combo, 1)

        del_btn = QPushButton()
        del_ic = breeze_icon("edit-delete-remove", "list-remove")
        if not del_ic.isNull():
            del_btn.setIcon(del_ic)
            del_btn.setIconSize(QSize(14, 14))
        else:
            del_btn.setText("×")
        del_btn.setFixedSize(26, 26)
        del_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        del_btn.setToolTip("Remove action")
        del_btn.setProperty("breezeFlat", True)
        del_btn.clicked.connect(self.removed.emit)
        header.addWidget(del_btn)
        self._root.addLayout(header)

        self._body_container = QWidget()
        self._body_container.setStyleSheet("background: transparent;")
        self._body_layout = QVBoxLayout(self._body_container)
        self._body_layout.setContentsMargins(0, 0, 0, 0)
        self._body_layout.setSpacing(8)
        self._root.addWidget(self._body_container)

        self._build_fields()

    def _clear_body(self) -> None:
        while self._body_layout.count():
            item = self._body_layout.takeAt(0)
            w = item.widget()
            if w is not None:
                w.hide()
                w.setParent(None)
                w.deleteLater()
            elif item.layout():
                self._clear_sublayout(item.layout())

    def _clear_sublayout(self, layout: Any) -> None:
        while layout.count():
            it = layout.takeAt(0)
            w = it.widget()
            if w is not None:
                w.hide()
                w.setParent(None)
                w.deleteLater()
            elif it.layout():
                self._clear_sublayout(it.layout())

    def _on_type_changed(self) -> None:
        new_type = self.type_combo.currentData()
        fresh = default_action(new_type)
        self.action.clear()
        self.action.update(fresh)
        self._build_fields()
        self.changed.emit()

    def _make_label(self, text: str) -> QLabel:
        lbl = QLabel(text)
        lbl.setFont(make_sans_font(max(8, self.font_pt - 2)))
        lbl.setStyleSheet(f"color: {self.theme['fg_inactive']}; background: transparent;")
        return lbl

    def _set(self, key: str, value: Any) -> None:
        self.action[key] = value
        self.changed.emit()

    def _build_fields(self) -> None:
        self._clear_body()
        atype = self.action.get("type", "ddcutil_brightness")
        t = self.theme

        if atype == "ddcutil_brightness":
            mode_row = QHBoxLayout()
            mode_row.setSpacing(8)
            mode_cb = QComboBox()
            mode_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            mode_cb.addItem("Fixed Brightness %", "fixed")
            mode_cb.addItem("Multi-Step Time Schedule", "schedule")
            idx = mode_cb.findData(self.action.get("mode", "fixed"))
            mode_cb.setCurrentIndex(max(0, idx))
            mode_cb.currentIndexChanged.connect(lambda _i: self._on_brightness_mode_changed(mode_cb.currentData()))
            mode_row.addWidget(mode_cb)

            mode_row.addWidget(self._make_label("--bus (optional)"))
            bus_ed = QLineEdit("" if self.action.get("bus") is None else str(self.action.get("bus")))
            bus_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            bus_ed.setFixedWidth(64)
            bus_ed.setPlaceholderText("auto")
            bus_ed.textEdited.connect(self._on_bus_edited)
            mode_row.addWidget(bus_ed)
            mode_row.addStretch(1)
            self._body_layout.addLayout(mode_row)

            if self.action.get("mode", "fixed") == "fixed":
                val_row = QHBoxLayout()
                val_row.setSpacing(8)
                val_row.addWidget(self._make_label("Brightness"))
                slider = QSlider(Qt.Orientation.Horizontal)
                slider.setRange(0, 100)
                slider.setValue(int(self.action.get("brightness", 50)))
                spin = QSpinBox()
                spin.setFont(make_mono_font(max(9, self.font_pt - 1)))
                spin.setRange(0, 100)
                spin.setSuffix("%")
                spin.setValue(int(self.action.get("brightness", 50)))
                slider.valueChanged.connect(spin.setValue)
                spin.valueChanged.connect(slider.setValue)
                spin.valueChanged.connect(lambda v: self._set("brightness", int(v)))
                val_row.addWidget(slider, 1)
                val_row.addWidget(spin)
                self._body_layout.addLayout(val_row)
            else:
                schedule = self.action.setdefault("schedule", [])
                active_slot = active_schedule_slot(schedule)
                for idx_slot, slot in enumerate(schedule):
                    srow = QHBoxLayout()
                    srow.setSpacing(6)

                    is_cur = slot is active_slot
                    dot = QLabel("●" if is_cur else "·")
                    dot.setFont(make_mono_font(max(8, self.font_pt - 1), bold=True))
                    dot.setStyleSheet(
                        f"color: {t['positive'] if is_cur else t['fg_inactive']}; background: transparent;"
                    )
                    dot.setToolTip("Current active time window" if is_cur else "")
                    srow.addWidget(dot)

                    st = QLineEdit(str(slot.get("start_time", "08:00")))
                    st.setFont(make_mono_font(max(9, self.font_pt - 1)))
                    st.setFixedWidth(68)
                    st.textEdited.connect(lambda v, s=slot: self._set_slot(s, "start_time", v.strip()))
                    srow.addWidget(st)

                    dash = QLabel("–")
                    dash.setFont(make_mono_font(max(9, self.font_pt - 1)))
                    dash.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent;")
                    srow.addWidget(dash)

                    et = QLineEdit(str(slot.get("end_time", "10:00")))
                    et.setFont(make_mono_font(max(9, self.font_pt - 1)))
                    et.setFixedWidth(68)
                    et.textEdited.connect(lambda v, s=slot: self._set_slot(s, "end_time", v.strip()))
                    srow.addWidget(et)

                    arrow = QLabel("→")
                    arrow.setFont(make_mono_font(max(9, self.font_pt - 1)))
                    arrow.setStyleSheet(f"color: {t['accent']}; background: transparent;")
                    srow.addWidget(arrow)

                    bsp = QSpinBox()
                    bsp.setFont(make_mono_font(max(9, self.font_pt - 1)))
                    bsp.setRange(0, 100)
                    bsp.setSuffix("%")
                    bsp.setValue(int(slot.get("brightness", 50)))
                    bsp.valueChanged.connect(lambda v, s=slot: self._set_slot(s, "brightness", int(v)))
                    srow.addWidget(bsp)

                    rm = QPushButton("×")
                    rm.setFixedSize(24, 24)
                    rm.setCursor(Qt.CursorShape.PointingHandCursor)
                    rm.setProperty("breezeFlat", True)
                    rm.clicked.connect(lambda _c=False, i=idx_slot: self._remove_schedule_slot(i))
                    srow.addWidget(rm)
                    srow.addStretch(1)
                    self._body_layout.addLayout(srow)

                add_slot_btn = QPushButton("Add Time Window")
                add_ic = breeze_icon("list-add")
                if not add_ic.isNull():
                    add_slot_btn.setIcon(add_ic)
                    add_slot_btn.setIconSize(QSize(13, 13))
                add_slot_btn.setCursor(Qt.CursorShape.PointingHandCursor)
                add_slot_btn.setFont(make_sans_font(max(8, self.font_pt - 2)))
                add_slot_btn.clicked.connect(self._add_schedule_slot)
                self._body_layout.addWidget(add_slot_btn, 0, Qt.AlignmentFlag.AlignLeft)

        elif atype == "keep_awake":
            row = QHBoxLayout()
            row.setSpacing(8)
            row.addWidget(self._make_label("Inhibit"))
            what_cb = QComboBox()
            what_cb.setFont(make_mono_font(max(9, self.font_pt - 1)))
            what_cb.addItem("idle:sleep (Screen & Suspend)", "idle:sleep")
            what_cb.addItem("idle (Screen Only)", "idle")
            what_cb.addItem("sleep (Suspend Only)", "sleep")
            idx = what_cb.findData(self.action.get("what", "idle:sleep"))
            what_cb.setCurrentIndex(max(0, idx))
            what_cb.currentIndexChanged.connect(lambda _i: self._set("what", what_cb.currentData()))
            row.addWidget(what_cb)

            why_ed = QLineEdit(str(self.action.get("why", "VibeRoutines keep-awake")))
            why_ed.setFont(make_sans_font(max(9, self.font_pt - 1)))
            why_ed.setPlaceholderText("Reason shown in systemd-inhibit --list")
            why_ed.textEdited.connect(lambda v: self._set("why", v))
            row.addWidget(why_ed, 1)
            self._body_layout.addLayout(row)

        elif atype == "audio_volume":
            row = QHBoxLayout()
            row.setSpacing(8)
            set_vol_chk = QCheckBox("Set Volume")
            set_vol_chk.setFont(make_sans_font(max(9, self.font_pt - 1)))
            set_vol_chk.setChecked(bool(self.action.get("set_volume", True)))
            set_vol_chk.toggled.connect(lambda v: self._set("set_volume", bool(v)))
            row.addWidget(set_vol_chk)

            slider = QSlider(Qt.Orientation.Horizontal)
            slider.setRange(0, 150)
            slider.setValue(int(self.action.get("volume", 50)))
            spin = QSpinBox()
            spin.setFont(make_mono_font(max(9, self.font_pt - 1)))
            spin.setRange(0, 150)
            spin.setSuffix("%")
            spin.setValue(int(self.action.get("volume", 50)))
            slider.valueChanged.connect(spin.setValue)
            spin.valueChanged.connect(slider.setValue)
            spin.valueChanged.connect(lambda v: self._set("volume", int(v)))
            row.addWidget(slider, 1)
            row.addWidget(spin)

            mute_cb = QComboBox()
            mute_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            mute_cb.addItem("Mute: Unchanged", "unchanged")
            mute_cb.addItem("Mute Sink", "mute")
            mute_cb.addItem("Unmute Sink", "unmute")
            idx = mute_cb.findData(self.action.get("mute", "unchanged"))
            mute_cb.setCurrentIndex(max(0, idx))
            mute_cb.currentIndexChanged.connect(lambda _i: self._set("mute", mute_cb.currentData()))
            row.addWidget(mute_cb)
            self._body_layout.addLayout(row)

        elif atype == "plasma_state":
            row = QHBoxLayout()
            row.setSpacing(10)
            row.addWidget(self._make_label("Do Not Disturb"))
            dnd_cb = QComboBox()
            dnd_cb.setFont(make_sans_font(max(9, self.font_pt - 1)))
            dnd_cb.addItem("Unchanged", "unchanged")
            dnd_cb.addItem("Enable DND", "on")
            dnd_cb.addItem("Disable DND", "off")
            idx = dnd_cb.findData(self.action.get("dnd", "unchanged"))
            dnd_cb.setCurrentIndex(max(0, idx))
            dnd_cb.currentIndexChanged.connect(lambda _i: self._set("dnd", dnd_cb.currentData()))
            row.addWidget(dnd_cb)

            row.addWidget(self._make_label("Power Profile"))
            prof_cb = QComboBox()
            prof_cb.setFont(make_mono_font(max(9, self.font_pt - 1)))
            prof_cb.addItem("unchanged", "unchanged")
            prof_cb.addItem("power-saver", "power-saver")
            prof_cb.addItem("balanced", "balanced")
            prof_cb.addItem("performance", "performance")
            idx2 = prof_cb.findData(self.action.get("power_profile", "unchanged"))
            prof_cb.setCurrentIndex(max(0, idx2))
            prof_cb.currentIndexChanged.connect(lambda _i: self._set("power_profile", prof_cb.currentData()))
            row.addWidget(prof_cb)
            row.addStretch(1)
            self._body_layout.addLayout(row)

        elif atype == "run_command":
            cmd_ed = QLineEdit(str(self.action.get("command", "")))
            cmd_ed.setFont(make_mono_font(max(9, self.font_pt - 1)))
            cmd_ed.setPlaceholderText("Shell command or app (e.g. notify-send 'Title' 'Body')")
            cmd_ed.textEdited.connect(lambda v: self._set("command", v))
            self._body_layout.addWidget(cmd_ed)

            row2 = QHBoxLayout()
            row2.setSpacing(8)
            row2.addWidget(self._make_label("Working dir"))
            cwd_ed = QLineEdit(str(self.action.get("working_dir", "")))
            cwd_ed.setFont(make_mono_font(max(8, self.font_pt - 2)))
            cwd_ed.setPlaceholderText("Optional working directory")
            cwd_ed.textEdited.connect(lambda v: self._set("working_dir", v))
            row2.addWidget(cwd_ed, 1)

            kill_chk = QCheckBox("Kill process on exit")
            kill_chk.setFont(make_sans_font(max(8, self.font_pt - 2)))
            kill_chk.setChecked(bool(self.action.get("kill_on_exit", False)))
            kill_chk.toggled.connect(lambda v: self._set("kill_on_exit", bool(v)))
            row2.addWidget(kill_chk)
            self._body_layout.addLayout(row2)

    def _on_brightness_mode_changed(self, mode: str) -> None:
        self.action["mode"] = mode
        if mode == "schedule" and not self.action.get("schedule"):
            self.action["schedule"] = [
                {"start_time": "08:00", "end_time": "18:00", "brightness": 50},
                {"start_time": "18:00", "end_time": "08:00", "brightness": 15},
            ]
        self._build_fields()
        self.changed.emit()

    def _on_bus_edited(self, text: str) -> None:
        cleaned = text.strip()
        self._set("bus", int(cleaned) if cleaned.isdigit() else None)

    def _set_slot(self, slot: Dict[str, Any], key: str, value: Any) -> None:
        slot[key] = value
        self.changed.emit()

    def _add_schedule_slot(self) -> None:
        self.action.setdefault("schedule", []).append(
            {"start_time": "12:00", "end_time": "14:00", "brightness": 40}
        )
        self._build_fields()
        self.changed.emit()

    def _remove_schedule_slot(self, idx: int) -> None:
        sched = self.action.get("schedule") or []
        if 0 <= idx < len(sched):
            sched.pop(idx)
            self._build_fields()
            self.changed.emit()


# ---------------------------------------------------------------------------
# Breeze Keyboard Shortcuts Dialog (`F1`)
# ---------------------------------------------------------------------------
class ShortcutsOverlayDialog(QDialog):
    def __init__(self, theme: Dict[str, Any], font_pt: int, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self.setWindowTitle("VibeRoutines — Keyboard Shortcuts")
        self.setModal(True)
        self.setMinimumWidth(460)
        self.setStyleSheet(
            f"QDialog {{ background: {theme['window_bg']}; border: 1px solid {theme['border']}; }}"
        )

        layout = QVBoxLayout(self)
        layout.setContentsMargins(20, 18, 20, 18)
        layout.setSpacing(10)

        title = QLabel("Keyboard Shortcuts")
        title.setFont(make_sans_font(font_pt + 2, bold=True))
        title.setStyleSheet(f"color: {theme['fg']}; background: transparent;")
        layout.addWidget(title)

        shortcuts = [
            ("Ctrl + N", "Create new routine"),
            ("Space", "Toggle selected routine enabled / disabled"),
            ("Up / Down", "Navigate routine cards"),
            ("Ctrl + T", "Test / Trigger selected routine once"),
            ("Ctrl + L", "Toggle live execution log drawer"),
            ("Ctrl + Shift + D", "Cycle Plasma Breeze / Breeze Dark / Breeze Light"),
            ("F11", "Toggle frameless window mode"),
            ("Ctrl + = / - / 0", "Zoom UI font size (8pt–48pt)"),
            ("F1", "Show / hide keyboard shortcuts"),
            ("Esc", "Close dialog / log drawer / clear filter / quit"),
            ("Ctrl + Q", "Quit VibeRoutines"),
        ]

        for key_txt, desc_txt in shortcuts:
            row = QHBoxLayout()
            row.setSpacing(14)
            k = QLabel(key_txt)
            k.setFont(make_mono_font(max(8, font_pt - 1), bold=True))
            k.setStyleSheet(
                f"color: {theme['accent']}; background: {theme['view_bg']}; "
                f"border: 1px solid {theme['view_border']}; border-radius: 4px; padding: 2px 8px;"
            )
            k.setFixedWidth(155)
            d = QLabel(desc_txt)
            d.setFont(make_sans_font(max(9, font_pt - 1)))
            d.setStyleSheet(f"color: {theme['fg']}; background: transparent;")
            row.addWidget(k)
            row.addWidget(d, 1)
            layout.addLayout(row)

        close_row = QHBoxLayout()
        close_row.addStretch(1)
        close_btn = QPushButton("Close")
        close_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        close_btn.clicked.connect(self.accept)
        close_row.addWidget(close_btn)
        layout.addLayout(close_row)

    def keyPressEvent(self, event: QKeyEvent) -> None:
        if event.key() in (Qt.Key.Key_Escape, Qt.Key.Key_F1):
            self.accept()
            return
        super().keyPressEvent(event)


# ---------------------------------------------------------------------------
# Main KDE Plasma 6 Breeze VibeRoutines Window
# ---------------------------------------------------------------------------
class VibeRoutinesWindow(QMainWindow):
    THEME_MODES = ("system", "breeze_dark", "breeze_light")
    EDGE_PX = 8
    test_finished = pyqtSignal(bool, str)

    def __init__(
        self,
        routines_path: Path = DEFAULT_ROUTINES_PATH,
        history_path: Path = DEFAULT_HISTORY_LOG_PATH,
        state_path: Path = DEFAULT_STATE_PATH,
        cmd_queue_path: Path = DEFAULT_CMD_QUEUE_PATH,
    ) -> None:
        super().__init__()
        self.setWindowTitle(APP_NAME)
        self.setObjectName(APP_NAME)

        self.store = RoutineStore(path=routines_path)
        self.logger = HistoryLogger(path=history_path)
        self.state_path = Path(state_path)
        self.cmd_queue_path = Path(cmd_queue_path)

        self.routines: List[Dict[str, Any]] = self.store.load()
        self.selected_id: Optional[str] = self.routines[0]["id"] if self.routines else None
        self.daemon_state: Dict[str, Any] = read_daemon_state(self.state_path)
        self._card_widgets: List[RoutineCard] = []

        # Live KDE Plasma Breeze theme state
        self.theme_name: str = "system"
        self._kdeglobals_mtime: float = self._read_kdeglobals_mtime()
        self._system_theme, kde_ui_font, kde_mono_font = load_kde_system_breeze()
        configure_fonts(kde_ui_font, kde_mono_font)
        self._breeze_dark = _derive_breeze_tokens(BREEZE_DARK_PALETTE)
        self._breeze_light = _derive_breeze_tokens(BREEZE_LIGHT_PALETTE)

        self.font_pt: int = 10
        self.frameless: bool = False
        self.log_drawer_open: bool = False
        self.search_query: str = ""
        self._suppress_editor_signals = False
        self._toast_text: str = ""

        # Optional frameless drag/resize tracking (when F11 is active)
        self._dragging = False
        self._drag_offset = QPoint()

        self.resize(1180, 760)
        self.setMinimumSize(840, 560)
        self.setMouseTracking(True)

        self._save_timer = QTimer(self)
        self._save_timer.setSingleShot(True)
        self._save_timer.setInterval(250)
        self._save_timer.timeout.connect(self._persist_routines)

        self._toast_timer = QTimer(self)
        self._toast_timer.setSingleShot(True)
        self._toast_timer.setInterval(4000)
        self._toast_timer.timeout.connect(self._clear_toast)

        self.test_finished.connect(self._on_test_finished)

        self._build_ui()
        self._register_shortcuts()
        self._apply_theme()
        self._refresh_cards()
        self._load_editor_for_selected()
        self._refresh_live_state()

        self._poll_timer = QTimer(self)
        self._poll_timer.setInterval(1500)
        self._poll_timer.timeout.connect(self._refresh_live_state)
        self._poll_timer.start()

    def _read_kdeglobals_mtime(self) -> float:
        try:
            return KDEGLOBALS_PATH.stat().st_mtime
        except OSError:
            return 0.0

    def _theme(self) -> Dict[str, Any]:
        if self.theme_name == "breeze_dark":
            return self._breeze_dark
        if self.theme_name == "breeze_light":
            return self._breeze_light
        return self._system_theme

    # --- UI Construction (Native KDE Plasma 6 Breeze Header + Master-Detail + Status Bar) ---
    def _build_ui(self) -> None:
        self.central = QWidget()
        self.central.setMouseTracking(True)
        self.setCentralWidget(self.central)

        self.root_layout = QVBoxLayout(self.central)
        self.root_layout.setContentsMargins(0, 0, 0, 0)
        self.root_layout.setSpacing(0)

        # 1. KDE Breeze Header Bar (`[Colors:Header]`)
        self.header_bar = QFrame()
        self.header_bar.setObjectName("BreezeHeader")
        header_layout = QHBoxLayout(self.header_bar)
        header_layout.setContentsMargins(16, 10, 16, 10)
        header_layout.setSpacing(10)

        self.app_icon_lbl = QLabel()
        self.app_icon_lbl.setFixedSize(22, 22)
        header_layout.addWidget(self.app_icon_lbl)

        self.app_title = QLabel("VibeRoutines")
        header_layout.addWidget(self.app_title)

        self.active_badge = QLabel("0 ACTIVE")
        header_layout.addWidget(self.active_badge)

        header_layout.addStretch(1)

        self.search_input = QLineEdit()
        self.search_input.setPlaceholderText("Filter routines…")
        self.search_input.setFixedWidth(250)
        self.search_input.setClearButtonEnabled(True)
        self.search_input.textChanged.connect(self._on_search_changed)
        header_layout.addWidget(self.search_input)

        self.log_hdr_btn = QPushButton("Logs")
        self.log_hdr_btn.setCheckable(True)
        self.log_hdr_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.log_hdr_btn.setToolTip("Toggle live execution log (Ctrl+L)")
        self.log_hdr_btn.clicked.connect(self.toggle_log_drawer)
        header_layout.addWidget(self.log_hdr_btn)

        self.theme_btn = QPushButton("Theme")
        self.theme_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.theme_btn.setToolTip("Cycle Plasma Breeze / Breeze Dark / Breeze Light (Ctrl+Shift+D)")
        self.theme_btn.clicked.connect(self.toggle_theme)
        header_layout.addWidget(self.theme_btn)

        self.new_btn = QPushButton("New Routine")
        self.new_btn.setProperty("breezePrimary", True)
        self.new_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.new_btn.setToolTip("Create new routine (Ctrl+N)")
        self.new_btn.clicked.connect(self.create_new_routine)
        header_layout.addWidget(self.new_btn)

        self.root_layout.addWidget(self.header_bar)

        # 2. Main Two-Pane Breeze Master-Detail Split
        self.splitter = QSplitter(Qt.Orientation.Horizontal)
        self.splitter.setChildrenCollapsible(False)
        self.splitter.setHandleWidth(1)

        # --- Left Sidebar Pane (`[Colors:View]` list background) ---
        self.sidebar_frame = QFrame()
        self.sidebar_frame.setObjectName("BreezeSidebar")
        left_layout = QVBoxLayout(self.sidebar_frame)
        left_layout.setContentsMargins(12, 12, 12, 12)
        left_layout.setSpacing(8)

        self.sidebar_heading = QLabel("ROUTINES")
        left_layout.addWidget(self.sidebar_heading)

        self.cards_scroll = QScrollArea()
        self.cards_scroll.setWidgetResizable(True)
        self.cards_scroll.setFrameShape(QFrame.Shape.NoFrame)
        self.cards_container = QWidget()
        self.cards_layout = QVBoxLayout(self.cards_container)
        self.cards_layout.setContentsMargins(0, 0, 2, 0)
        self.cards_layout.setSpacing(8)
        self.cards_scroll.setWidget(self.cards_container)
        left_layout.addWidget(self.cards_scroll, 1)

        self.splitter.addWidget(self.sidebar_frame)

        # --- Right Detail Pane (`[Colors:Window]` canvas + Breeze Group cards) ---
        self.detail_wrap = QWidget()
        self.detail_wrap.setObjectName("BreezeDetailPane")
        right_layout = QVBoxLayout(self.detail_wrap)
        right_layout.setContentsMargins(16, 14, 16, 14)
        right_layout.setSpacing(12)

        self.editor_card = QFrame()
        self.editor_card.setObjectName("BreezeEditorCard")
        editor_outer = QVBoxLayout(self.editor_card)
        editor_outer.setContentsMargins(16, 14, 16, 14)
        editor_outer.setSpacing(12)

        # Routine Editor Toolbar Row
        ed_header = QHBoxLayout()
        ed_header.setSpacing(8)

        self.name_input = QLineEdit()
        self.name_input.setPlaceholderText("Routine name…")
        self.name_input.textEdited.connect(self._on_name_edited)
        ed_header.addWidget(self.name_input, 1)

        self.match_combo = QComboBox()
        self.match_combo.addItem("Match ALL (AND)", "ALL")
        self.match_combo.addItem("Match ANY (OR)", "ANY")
        self.match_combo.setToolTip("Require all conditions (AND) or any single condition (OR)")
        self.match_combo.currentIndexChanged.connect(self._on_match_mode_changed)
        ed_header.addWidget(self.match_combo)

        self.test_btn = QPushButton("Run Now")
        self.test_btn.setProperty("breezeAccent", True)
        self.test_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.test_btn.setToolTip("Test / Trigger selected routine once (Ctrl+T)")
        self.test_btn.clicked.connect(self.trigger_selected_routine)
        ed_header.addWidget(self.test_btn)

        self.dup_btn = QPushButton("Clone")
        self.dup_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.dup_btn.setToolTip("Duplicate routine")
        self.dup_btn.clicked.connect(self.duplicate_selected_routine)
        ed_header.addWidget(self.dup_btn)

        self.del_btn = QPushButton("Delete")
        self.del_btn.setProperty("breezeDanger", True)
        self.del_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.del_btn.setToolTip("Delete routine")
        self.del_btn.clicked.connect(self.delete_selected_routine)
        ed_header.addWidget(self.del_btn)

        editor_outer.addLayout(ed_header)

        self.ed_divider = QFrame()
        self.ed_divider.setFrameShape(QFrame.Shape.HLine)
        self.ed_divider.setObjectName("BreezeDivider")
        self.ed_divider.setFixedHeight(1)
        editor_outer.addWidget(self.ed_divider)

        # Scrollable Rule Editor Body (IF / THEN / WHEN ROUTINE ENDS)
        self.editor_scroll = QScrollArea()
        self.editor_scroll.setWidgetResizable(True)
        self.editor_scroll.setFrameShape(QFrame.Shape.NoFrame)
        self.editor_body = QWidget()
        self.editor_body_layout = QVBoxLayout(self.editor_body)
        self.editor_body_layout.setContentsMargins(0, 4, 6, 4)
        self.editor_body_layout.setSpacing(14)

        # Section 1: IF Conditions
        if_hdr = QHBoxLayout()
        self.if_section_pill = QLabel("IF")
        self.if_section_title = QLabel("Conditions")
        self.add_trigger_btn = QPushButton("Add Condition")
        self.add_trigger_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.add_trigger_btn.clicked.connect(self._add_trigger)
        if_hdr.addWidget(self.if_section_pill)
        if_hdr.addWidget(self.if_section_title)
        if_hdr.addStretch(1)
        if_hdr.addWidget(self.add_trigger_btn)
        self.editor_body_layout.addLayout(if_hdr)

        self.triggers_layout = QVBoxLayout()
        self.triggers_layout.setSpacing(8)
        self.editor_body_layout.addLayout(self.triggers_layout)

        # Section 2: THEN Actions
        then_hdr = QHBoxLayout()
        self.then_section_pill = QLabel("THEN")
        self.then_section_title = QLabel("Actions")
        self.add_action_btn = QPushButton("Add Action")
        self.add_action_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.add_action_btn.clicked.connect(self._add_action)
        then_hdr.addWidget(self.then_section_pill)
        then_hdr.addWidget(self.then_section_title)
        then_hdr.addStretch(1)
        then_hdr.addWidget(self.add_action_btn)
        self.editor_body_layout.addLayout(then_hdr)

        self.actions_layout = QVBoxLayout()
        self.actions_layout.setSpacing(8)
        self.editor_body_layout.addLayout(self.actions_layout)

        # Section 3: WHEN ROUTINE ENDS (`on_exit`)
        exit_hdr = QHBoxLayout()
        self.exit_section_pill = QLabel("END")
        self.exit_section_title = QLabel("When Routine Ends")
        self.on_exit_combo = QComboBox()
        for key, label in ON_EXIT_MODES:
            self.on_exit_combo.addItem(label, key)
        self.on_exit_combo.currentIndexChanged.connect(self._on_exit_mode_changed)
        exit_hdr.addWidget(self.exit_section_pill)
        exit_hdr.addWidget(self.exit_section_title)
        exit_hdr.addStretch(1)
        exit_hdr.addWidget(self.on_exit_combo)
        self.editor_body_layout.addLayout(exit_hdr)

        self.exit_hint_lbl = QLabel("")
        self.exit_hint_lbl.setWordWrap(True)
        self.editor_body_layout.addWidget(self.exit_hint_lbl)

        self.exit_actions_wrap = QWidget()
        exit_actions_outer = QVBoxLayout(self.exit_actions_wrap)
        exit_actions_outer.setContentsMargins(0, 0, 0, 0)
        exit_actions_outer.setSpacing(8)
        self.exit_actions_layout = QVBoxLayout()
        self.exit_actions_layout.setSpacing(8)
        exit_actions_outer.addLayout(self.exit_actions_layout)

        self.add_exit_action_btn = QPushButton("Add Exit Action")
        self.add_exit_action_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.add_exit_action_btn.clicked.connect(self._add_exit_action)
        exit_actions_outer.addWidget(self.add_exit_action_btn, 0, Qt.AlignmentFlag.AlignLeft)
        self.editor_body_layout.addWidget(self.exit_actions_wrap)

        self.editor_body_layout.addStretch(1)
        self.editor_scroll.setWidget(self.editor_body)
        editor_outer.addWidget(self.editor_scroll, 1)

        right_layout.addWidget(self.editor_card, 1)

        # Collapsible Live Execution Log Drawer (`Ctrl+L`)
        self.log_drawer = QFrame()
        self.log_drawer.setObjectName("BreezeLogDrawer")
        self.log_drawer.setVisible(False)
        self.log_drawer.setMinimumHeight(170)
        self.log_drawer.setMaximumHeight(260)
        log_layout = QVBoxLayout(self.log_drawer)
        log_layout.setContentsMargins(12, 10, 12, 10)
        log_layout.setSpacing(6)

        log_hdr = QHBoxLayout()
        self.log_title = QLabel(f"Execution Log · {self.logger.path}")
        self.log_refresh_btn = QPushButton("Refresh")
        self.log_refresh_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.log_refresh_btn.clicked.connect(self._refresh_log_drawer)
        self.log_clear_btn = QPushButton("Clear")
        self.log_clear_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.log_clear_btn.clicked.connect(self._clear_log)
        self.log_close_btn = QPushButton("×")
        self.log_close_btn.setFixedSize(24, 24)
        self.log_close_btn.setCursor(Qt.CursorShape.PointingHandCursor)
        self.log_close_btn.setProperty("breezeFlat", True)
        self.log_close_btn.clicked.connect(lambda: self.set_log_drawer_open(False))

        log_hdr.addWidget(self.log_title, 1)
        log_hdr.addWidget(self.log_refresh_btn)
        log_hdr.addWidget(self.log_clear_btn)
        log_hdr.addWidget(self.log_close_btn)
        log_layout.addLayout(log_hdr)

        self.log_view = QTextBrowser()
        self.log_view.setOpenExternalLinks(False)
        self.log_view.setFrameShape(QFrame.Shape.NoFrame)
        log_layout.addWidget(self.log_view, 1)

        right_layout.addWidget(self.log_drawer, 0)

        self.splitter.addWidget(self.detail_wrap)
        self.splitter.setSizes([360, 820])
        self.root_layout.addWidget(self.splitter, 1)

        # 3. Breeze Bottom Status Bar
        self.status_bar_frame = QFrame()
        self.status_bar_frame.setObjectName("BreezeStatusBar")
        footer = QHBoxLayout(self.status_bar_frame)
        footer.setContentsMargins(16, 6, 16, 6)
        footer.setSpacing(12)

        self.toast_lbl = QLabel("")
        footer.addWidget(self.toast_lbl, 1)

        self.theme_status_lbl = QLabel("")
        footer.addWidget(self.theme_status_lbl, 0)

        self.status_anchor = QLabel("")
        footer.addWidget(self.status_anchor, 0)

        self.root_layout.addWidget(self.status_bar_frame)

    # --- Keyboard Shortcuts ---
    def _register_shortcuts(self) -> None:
        QShortcut(QKeySequence("Ctrl+N"), self, activated=self.create_new_routine)
        QShortcut(QKeySequence("Ctrl+T"), self, activated=self.trigger_selected_routine)
        QShortcut(QKeySequence("Ctrl+L"), self, activated=self.toggle_log_drawer)
        QShortcut(QKeySequence("Ctrl+Shift+D"), self, activated=self.toggle_theme)
        QShortcut(QKeySequence("F11"), self, activated=self.toggle_frameless)
        QShortcut(QKeySequence("Ctrl+Shift+F"), self, activated=self.toggle_frameless)
        QShortcut(QKeySequence("F1"), self, activated=self.show_shortcuts_overlay)
        QShortcut(QKeySequence("Ctrl+Q"), self, activated=self.close)
        QShortcut(QKeySequence("Ctrl+="), self, activated=lambda: self.zoom_font(1))
        QShortcut(QKeySequence("Ctrl++"), self, activated=lambda: self.zoom_font(1))
        QShortcut(QKeySequence("Ctrl+-"), self, activated=lambda: self.zoom_font(-1))
        QShortcut(QKeySequence("Ctrl+0"), self, activated=self.reset_font_zoom)
        QShortcut(QKeySequence("Ctrl+F"), self, activated=self._focus_search)

    def _focus_search(self) -> None:
        self.search_input.setFocus()
        self.search_input.selectAll()

    def keyPressEvent(self, event: QKeyEvent) -> None:
        focus_w = QApplication.focusWidget()
        in_text_input = isinstance(focus_w, (QLineEdit, QPlainTextEdit, QSpinBox, QComboBox))

        if event.key() == Qt.Key.Key_Escape:
            if self.log_drawer_open:
                self.set_log_drawer_open(False)
                return
            if self.search_input.text():
                self.search_input.clear()
                return
            self.close()
            return

        if not in_text_input:
            if event.key() == Qt.Key.Key_Space:
                self.toggle_selected_routine_enabled()
                return
            if event.key() == Qt.Key.Key_Up:
                self._step_selection(-1)
                return
            if event.key() == Qt.Key.Key_Down:
                self._step_selection(1)
                return

        super().keyPressEvent(event)

    def wheelEvent(self, event: QWheelEvent) -> None:
        if event.modifiers() & Qt.KeyboardModifier.ControlModifier:
            delta = 1 if event.angleDelta().y() > 0 else -1
            self.zoom_font(delta)
            event.accept()
            return
        super().wheelEvent(event)

    # --- Optional Frameless Mode (`F11`) Drag & Edge Resize ---
    def _detect_resize_edges(self, pos: QPoint) -> Qt.Edge:
        edges = Qt.Edge(0)
        if not self.frameless:
            return edges
        if pos.x() <= self.EDGE_PX:
            edges |= Qt.Edge.LeftEdge
        elif pos.x() >= self.width() - self.EDGE_PX:
            edges |= Qt.Edge.RightEdge
        if pos.y() <= self.EDGE_PX:
            edges |= Qt.Edge.TopEdge
        elif pos.y() >= self.height() - self.EDGE_PX:
            edges |= Qt.Edge.BottomEdge
        return edges

    def mousePressEvent(self, event: QMouseEvent) -> None:
        if event.button() == Qt.MouseButton.LeftButton:
            pos = event.position().toPoint()
            edges = self._detect_resize_edges(pos)
            if edges and self.windowHandle():
                self.windowHandle().startSystemResize(edges)
                event.accept()
                return
            if event.modifiers() & Qt.KeyboardModifier.AltModifier:
                if self.windowHandle():
                    self.windowHandle().startSystemMove()
                else:
                    self._dragging = True
                    self._drag_offset = event.globalPosition().toPoint() - self.frameGeometry().topLeft()
                event.accept()
                return
        super().mousePressEvent(event)

    def mouseMoveEvent(self, event: QMouseEvent) -> None:
        if self._dragging:
            self.move(event.globalPosition().toPoint() - self._drag_offset)
            event.accept()
            return
        if self.frameless:
            edges = self._detect_resize_edges(event.position().toPoint())
            if edges in (Qt.Edge.LeftEdge | Qt.Edge.TopEdge, Qt.Edge.RightEdge | Qt.Edge.BottomEdge):
                self.setCursor(Qt.CursorShape.SizeFDiagCursor)
            elif edges in (Qt.Edge.RightEdge | Qt.Edge.TopEdge, Qt.Edge.LeftEdge | Qt.Edge.BottomEdge):
                self.setCursor(Qt.CursorShape.SizeBDiagCursor)
            elif edges in (Qt.Edge.LeftEdge, Qt.Edge.RightEdge):
                self.setCursor(Qt.CursorShape.SizeHorCursor)
            elif edges in (Qt.Edge.TopEdge, Qt.Edge.BottomEdge):
                self.setCursor(Qt.CursorShape.SizeVerCursor)
            else:
                self.setCursor(Qt.CursorShape.ArrowCursor)
        super().mouseMoveEvent(event)

    def mouseReleaseEvent(self, event: QMouseEvent) -> None:
        self._dragging = False
        super().mouseReleaseEvent(event)

    # --- Theme Cycling & Live Plasma `kdeglobals` Sync ---
    def toggle_theme(self) -> None:
        idx = self.THEME_MODES.index(self.theme_name) if self.theme_name in self.THEME_MODES else 0
        self.theme_name = self.THEME_MODES[(idx + 1) % len(self.THEME_MODES)]
        if self.theme_name == "system":
            self._system_theme, _, _ = load_kde_system_breeze()
        self._apply_theme()
        self._refresh_cards()
        self._load_editor_for_selected()
        if self.log_drawer_open:
            self._refresh_log_drawer()
        self._show_toast(f"Theme: {self._theme()['label']}")

    def toggle_frameless(self) -> None:
        self.frameless = not self.frameless
        geom = self.geometry()
        self.setWindowFlag(Qt.WindowType.FramelessWindowHint, self.frameless)
        self.setGeometry(geom)
        self.show()

    def zoom_font(self, delta: int) -> None:
        new_pt = max(8, min(48, self.font_pt + delta))
        if new_pt != self.font_pt:
            self.font_pt = new_pt
            self._apply_theme()
            self._refresh_cards()
            self._load_editor_for_selected()

    def reset_font_zoom(self) -> None:
        self.font_pt = 10
        self._apply_theme()
        self._refresh_cards()
        self._load_editor_for_selected()

    def show_shortcuts_overlay(self) -> None:
        dlg = ShortcutsOverlayDialog(self._theme(), self.font_pt, self)
        dlg.exec()

    def _apply_icons(self) -> None:
        t = self._theme()
        configure_breeze_icons(t["is_dark"])

        win_ic = breeze_icon("preferences-system-time")
        if win_ic.isNull():
            icon_file = APP_DIR / "icon.svg"
            if icon_file.exists():
                win_ic = QIcon(str(icon_file))
        self.setWindowIcon(win_ic)
        self.app_icon_lbl.setPixmap(win_ic.pixmap(20, 20))

        self.new_btn.setIcon(breeze_icon("list-add"))
        self.new_btn.setIconSize(QSize(15, 15))

        self.log_hdr_btn.setIcon(breeze_icon("utilities-log-viewer", "view-list-text"))
        self.log_hdr_btn.setIconSize(QSize(15, 15))

        self.theme_btn.setIcon(breeze_icon("color-management", "preferences-desktop-theme"))
        self.theme_btn.setIconSize(QSize(15, 15))

        self.test_btn.setIcon(breeze_icon("media-playback-start"))
        self.test_btn.setIconSize(QSize(14, 14))

        self.dup_btn.setIcon(breeze_icon("edit-copy"))
        self.dup_btn.setIconSize(QSize(14, 14))

        self.del_btn.setIcon(breeze_icon("edit-delete"))
        self.del_btn.setIconSize(QSize(14, 14))

        self.add_trigger_btn.setIcon(breeze_icon("list-add"))
        self.add_trigger_btn.setIconSize(QSize(14, 14))

        self.add_action_btn.setIcon(breeze_icon("list-add"))
        self.add_action_btn.setIconSize(QSize(14, 14))

        self.add_exit_action_btn.setIcon(breeze_icon("list-add"))
        self.add_exit_action_btn.setIconSize(QSize(14, 14))

        self.log_refresh_btn.setIcon(breeze_icon("view-refresh"))
        self.log_refresh_btn.setIconSize(QSize(13, 13))

        self.log_clear_btn.setIcon(breeze_icon("edit-clear-history", "edit-clear"))
        self.log_clear_btn.setIconSize(QSize(13, 13))

    def _apply_theme(self) -> None:
        t = self._theme()
        pt = self.font_pt

        app = QApplication.instance()
        if app is not None:
            app.setPalette(build_qpalette(t))

        self._apply_icons()

        arrow_svg = (
            "/usr/share/icons/breeze-dark/actions/16/arrow-down.svg"
            if t["is_dark"]
            else "/usr/share/icons/breeze/actions/16/arrow-down.svg"
        )
        down_arrow_qss = (
            f"QComboBox::down-arrow {{ image: url({arrow_svg}); width: 12px; height: 12px; }}"
            if Path(arrow_svg).exists()
            else ""
        )

        self.setStyleSheet(
            f"""
            QMainWindow, QWidget {{
                background: {t['window_bg']};
                color: {t['fg']};
                selection-background-color: {t['selection_bg']};
                selection-color: {t['selection_fg']};
            }}
            QFrame#BreezeHeader {{
                background: {t['header_bg']};
                border: none;
                border-bottom: 1px solid {t['border']};
            }}
            QFrame#BreezeSidebar {{
                background: {t['view_alt']};
                border: none;
                border-right: 1px solid {t['border']};
            }}
            QWidget#BreezeDetailPane {{
                background: {t['window_bg']};
            }}
            QFrame#BreezeEditorCard, QFrame#BreezeLogDrawer {{
                background: {t['window_alt']};
                border: 1px solid {t['border']};
                border-radius: 6px;
            }}
            QFrame#BreezeStatusBar {{
                background: {t['header_bg']};
                border: none;
                border-top: 1px solid {t['border']};
            }}
            QFrame#BreezeDivider {{
                background: {t['border']};
                border: none;
            }}
            QScrollArea, QScrollArea > QWidget > QWidget {{
                background: transparent;
            }}
            QSplitter::handle {{
                background: {t['border']};
            }}
            QPushButton {{
                background: {t['button_bg']};
                color: {t['fg']};
                border: 1px solid {t['button_border']};
                border-radius: 4px;
                padding: 5px 11px;
            }}
            QPushButton:hover {{
                background: {t['button_hover_bg']};
                border-color: {t['hover']};
            }}
            QPushButton:pressed, QPushButton:checked {{
                background: {t['button_pressed_bg']};
                border-color: {t['focus']};
            }}
            QPushButton[breezePrimary="true"] {{
                background: {t['selection_bg']};
                color: {t['selection_fg']};
                border: 1px solid {t['focus']};
            }}
            QPushButton[breezePrimary="true"]:hover {{
                background: {t['accent']};
                border-color: {t['hover']};
            }}
            QPushButton[breezeAccent="true"] {{
                background: {t['badge_then_bg']};
                color: {t['link']};
                border: 1px solid {t['focus']};
            }}
            QPushButton[breezeAccent="true"]:hover {{
                background: {t['selection_bg']};
                color: {t['selection_fg']};
            }}
            QPushButton[breezeDanger="true"] {{
                background: {t['button_bg']};
                color: {t['negative']};
                border: 1px solid {t['button_border']};
            }}
            QPushButton[breezeDanger="true"]:hover {{
                background: {t['badge_danger_bg']};
                border-color: {t['negative']};
            }}
            QPushButton[breezeFlat="true"] {{
                background: transparent;
                color: {t['fg_inactive']};
                border: 1px solid transparent;
                border-radius: 4px;
                padding: 2px;
            }}
            QPushButton[breezeFlat="true"]:hover {{
                background: {t['button_hover_bg']};
                border-color: {t['hover']};
                color: {t['fg']};
            }}
            QLineEdit, QSpinBox, QComboBox {{
                background: {t['view_bg']};
                color: {t['fg']};
                border: 1px solid {t['button_border']};
                border-radius: 4px;
                padding: 5px 9px;
            }}
            QLineEdit:hover, QSpinBox:hover, QComboBox:hover {{
                border-color: {t['hover']};
            }}
            QLineEdit:focus, QSpinBox:focus, QComboBox:focus {{
                border: 1px solid {t['focus']};
            }}
            QComboBox {{
                padding-right: 22px;
            }}
            QComboBox::drop-down {{
                subcontrol-origin: padding;
                subcontrol-position: top right;
                width: 22px;
                border: none;
            }}
            {down_arrow_qss}
            QComboBox QAbstractItemView {{
                background: {t['view_bg']};
                color: {t['fg']};
                border: 1px solid {t['border']};
                selection-background-color: {t['selection_bg']};
                selection-color: {t['selection_fg']};
            }}
            QCheckBox {{
                background: transparent;
                color: {t['fg']};
                spacing: 6px;
            }}
            QCheckBox::indicator {{
                width: 16px;
                height: 16px;
                border-radius: 3px;
                border: 1px solid {t['button_border']};
                background: {t['view_bg']};
            }}
            QCheckBox::indicator:hover {{
                border-color: {t['hover']};
            }}
            QCheckBox::indicator:checked {{
                background: {t['accent']};
                border-color: {t['focus']};
            }}
            QSlider::groove:horizontal {{
                height: 4px;
                background: {t['border']};
                border-radius: 2px;
            }}
            QSlider::sub-page:horizontal {{
                background: {t['accent']};
                border-radius: 2px;
            }}
            QSlider::handle:horizontal {{
                background: {t['button_bg']};
                border: 1px solid {t['focus']};
                width: 14px;
                height: 14px;
                margin: -6px 0;
                border-radius: 7px;
            }}
            QSlider::handle:horizontal:hover {{
                background: {t['accent']};
            }}
            QScrollBar:vertical {{
                background: transparent;
                width: 8px;
                margin: 2px 0;
            }}
            QScrollBar::handle:vertical {{
                background: {rgba_str(t['fg_inactive'], 0.35)};
                border-radius: 4px;
                min-height: 28px;
            }}
            QScrollBar::handle:vertical:hover {{
                background: {t['accent']};
            }}
            QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical {{
                height: 0;
            }}
            QTextBrowser {{
                background: {t['view_bg']};
                color: {t['fg']};
                border: 1px solid {t['view_border']};
                border-radius: 4px;
                padding: 6px;
            }}
            """
        )

        self.app_title.setFont(make_sans_font(pt + 3, bold=True))
        self.app_title.setStyleSheet(f"color: {t['fg']}; background: transparent;")

        self.sidebar_heading.setFont(make_sans_font(max(8, pt - 2), bold=True))
        self.sidebar_heading.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent; letter-spacing: 0.6px;")

        self.search_input.setFont(make_sans_font(max(9, pt - 1)))
        self.name_input.setFont(make_sans_font(pt + 2, bold=True))
        self.match_combo.setFont(make_mono_font(max(8, pt - 2)))
        self.on_exit_combo.setFont(make_sans_font(max(9, pt - 1)))

        self.new_btn.setFont(make_sans_font(max(9, pt - 1), bold=True))
        self.log_hdr_btn.setFont(make_sans_font(max(9, pt - 1)))
        self.theme_btn.setFont(make_sans_font(max(9, pt - 1)))
        self.test_btn.setFont(make_sans_font(max(9, pt - 1), bold=True))
        self.dup_btn.setFont(make_sans_font(max(9, pt - 1)))
        self.del_btn.setFont(make_sans_font(max(9, pt - 1)))
        self.add_trigger_btn.setFont(make_sans_font(max(8, pt - 1)))
        self.add_action_btn.setFont(make_sans_font(max(8, pt - 1)))
        self.add_exit_action_btn.setFont(make_sans_font(max(8, pt - 1)))
        self.log_refresh_btn.setFont(make_sans_font(max(8, pt - 2)))
        self.log_clear_btn.setFont(make_sans_font(max(8, pt - 2)))

        # Section headers
        self.if_section_pill.setFont(make_mono_font(max(8, pt - 2), bold=True))
        self.if_section_pill.setStyleSheet(
            f"color: {t['accent']}; background: {t['badge_if_bg']}; "
            f"border: 1px solid {t['focus']}; border-radius: 4px; padding: 1px 7px;"
        )
        self.if_section_title.setFont(make_sans_font(pt, bold=True))
        self.if_section_title.setStyleSheet(f"color: {t['fg']}; background: transparent;")

        self.then_section_pill.setFont(make_mono_font(max(8, pt - 2), bold=True))
        self.then_section_pill.setStyleSheet(
            f"color: {t['link']}; background: {t['badge_then_bg']}; "
            f"border: 1px solid {t['link']}; border-radius: 4px; padding: 1px 7px;"
        )
        self.then_section_title.setFont(make_sans_font(pt, bold=True))
        self.then_section_title.setStyleSheet(f"color: {t['fg']}; background: transparent;")

        self.exit_section_pill.setFont(make_mono_font(max(8, pt - 2), bold=True))
        self.exit_section_pill.setStyleSheet(
            f"color: {t['positive']}; background: {t['badge_active_bg']}; "
            f"border: 1px solid {t['positive']}; border-radius: 4px; padding: 1px 7px;"
        )
        self.exit_section_title.setFont(make_sans_font(pt, bold=True))
        self.exit_section_title.setStyleSheet(f"color: {t['fg']}; background: transparent;")

        self.exit_hint_lbl.setFont(make_sans_font(max(8, pt - 2)))
        self.exit_hint_lbl.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent;")

        self.log_title.setFont(make_mono_font(max(8, pt - 2), bold=True))
        self.log_title.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent;")
        self.log_view.setFont(make_mono_font(max(8, pt - 2)))

        self.toast_lbl.setFont(make_mono_font(max(8, pt - 2)))
        self.toast_lbl.setStyleSheet(f"color: {t['accent']}; background: transparent;")

        self.theme_status_lbl.setFont(make_mono_font(max(8, pt - 2)))
        self.theme_status_lbl.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent;")
        self.theme_status_lbl.setText(t["label"])

        self.status_anchor.setFont(make_mono_font(max(8, pt - 2)))
        self.status_anchor.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent;")

        self._update_active_badge()

    # --- Data & Selection Helpers ---
    def _filtered_routines(self) -> List[Dict[str, Any]]:
        q = self.search_query.strip().lower()
        if not q:
            return self.routines
        out: List[Dict[str, Any]] = []
        for r in self.routines:
            haystack = " ".join(
                [
                    str(r.get("name", "")),
                    *(summarize_trigger(t) for t in r.get("triggers", [])),
                    *(summarize_action(a) for a in r.get("actions", [])),
                ]
            ).lower()
            if q in haystack:
                out.append(r)
        return out

    def _selected_routine(self) -> Optional[Dict[str, Any]]:
        if not self.selected_id:
            return None
        return next((r for r in self.routines if r["id"] == self.selected_id), None)

    def _on_search_changed(self, text: str) -> None:
        self.search_query = text
        self._refresh_cards()

    def _step_selection(self, delta: int) -> None:
        visible = self._filtered_routines()
        if not visible:
            return
        ids = [r["id"] for r in visible]
        if self.selected_id not in ids:
            self.select_routine(ids[0])
            return
        idx = (ids.index(self.selected_id) + delta) % len(ids)
        self.select_routine(ids[idx])

    def select_routine(self, routine_id: str) -> None:
        if self.selected_id == routine_id:
            return
        self.selected_id = routine_id
        self._refresh_cards()
        self._load_editor_for_selected()

    def _schedule_save(self) -> None:
        self._save_timer.start()

    def _persist_routines(self) -> None:
        if self._save_timer.isActive():
            self._save_timer.stop()
        try:
            self.store.save(self.routines)
            self._refresh_cards()
            self._show_toast("Saved routines.json (auto-reloaded by daemon)")
        except OSError as exc:
            self._show_toast(f"Save error: {exc}")

    def _show_toast(self, message: str) -> None:
        self._toast_text = message
        self.toast_lbl.setText(message)
        self._toast_timer.start()

    def _clear_toast(self) -> None:
        self._toast_text = ""
        self.toast_lbl.setText("")

    # --- Left Pane Card Rendering ---
    def _clear_layout(self, layout: Any) -> None:
        while layout.count():
            item = layout.takeAt(0)
            w = item.widget()
            if w is not None:
                w.hide()
                w.setParent(None)
                w.deleteLater()
            elif item.layout() is not None:
                self._clear_layout(item.layout())

    def _refresh_cards(self) -> None:
        t = self._theme()
        active_map = self.daemon_state.get("active_routines") or {}
        visible = self._filtered_routines()

        visible_ids = [r["id"] for r in visible]
        existing_ids = [c.routine_id for c in self._card_widgets]
        if visible and visible_ids == existing_ids:
            for card, r in zip(self._card_widgets, visible):
                card.update_card(
                    routine=r,
                    is_selected=(r["id"] == self.selected_id),
                    is_active=(r["id"] in active_map),
                    theme=t,
                    font_pt=self.font_pt,
                )
            return

        scroll_val = self.cards_scroll.verticalScrollBar().value()
        self._card_widgets.clear()
        self._clear_layout(self.cards_layout)

        if not visible:
            empty = QLabel("No routines match your filter.\nPress Ctrl+N to create one.")
            empty.setFont(make_sans_font(max(9, self.font_pt - 1)))
            empty.setStyleSheet(f"color: {t['fg_inactive']}; background: transparent; padding: 24px;")
            empty.setAlignment(Qt.AlignmentFlag.AlignCenter)
            self.cards_layout.addWidget(empty)
        else:
            for r in visible:
                card = RoutineCard(
                    routine=r,
                    is_selected=(r["id"] == self.selected_id),
                    is_active=(r["id"] in active_map),
                    theme=t,
                    font_pt=self.font_pt,
                )
                card.clicked.connect(self.select_routine)
                card.toggled.connect(self._on_card_toggled)
                self.cards_layout.addWidget(card)
                self._card_widgets.append(card)
        self.cards_layout.addStretch(1)
        QTimer.singleShot(0, lambda: self.cards_scroll.verticalScrollBar().setValue(scroll_val))

    def _on_card_toggled(self, routine_id: str, enabled: bool) -> None:
        r = next((item for item in self.routines if item["id"] == routine_id), None)
        if r is None:
            return
        r["enabled"] = bool(enabled)
        self._persist_routines()
        state_word = "Enabled" if enabled else "Disabled"
        self._show_toast(f"{state_word} “{r['name']}”")

    def toggle_selected_routine_enabled(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        self._on_card_toggled(r["id"], not bool(r.get("enabled", False)))

    # --- Right Pane Rule Editor ---
    def _load_editor_for_selected(self) -> None:
        self._suppress_editor_signals = True
        try:
            r = self._selected_routine()
            has_r = r is not None
            self.editor_card.setEnabled(has_r)
            self._clear_layout(self.triggers_layout)
            self._clear_layout(self.actions_layout)
            self._clear_layout(self.exit_actions_layout)

            if not r:
                self.name_input.setText("")
                self.exit_hint_lbl.setText("Select or create a routine (Ctrl+N).")
                self.exit_actions_wrap.setVisible(False)
                return

            self.name_input.setText(str(r.get("name", "")))
            self.name_input.setCursorPosition(0)
            mm_idx = self.match_combo.findData(r.get("match_mode", "ALL"))
            self.match_combo.setCurrentIndex(max(0, mm_idx))

            t = self._theme()
            for idx, trig in enumerate(r.get("triggers") or []):
                row = ConditionEditorRow(trig, theme=t, font_pt=self.font_pt)
                row.changed.connect(self._schedule_save)
                row.removed.connect(lambda i=idx: self._remove_trigger(i))
                self.triggers_layout.addWidget(row)

            for idx, act in enumerate(r.get("actions") or []):
                row = ActionEditorRow(act, theme=t, font_pt=self.font_pt, badge_label="THEN")
                row.changed.connect(self._schedule_save)
                row.removed.connect(lambda i=idx: self._remove_action(i))
                self.actions_layout.addWidget(row)

            on_exit = r.setdefault("on_exit", {"mode": "revert", "actions": []})
            ex_idx = self.on_exit_combo.findData(on_exit.get("mode", "revert"))
            self.on_exit_combo.setCurrentIndex(max(0, ex_idx))
            self._update_exit_section(on_exit)
        finally:
            self._suppress_editor_signals = False
            self.editor_body_layout.activate()
            self.editor_body.updateGeometry()
            self.editor_body.adjustSize()

    def _update_exit_section(self, on_exit: Dict[str, Any]) -> None:
        mode = str(on_exit.get("mode") or "revert")
        hints = {
            "revert": "Automatically restores pre-routine monitor brightness, audio volume/mute, power profile, Plasma DND, releases systemd-inhibit locks, and closes kill-on-exit apps.",
            "custom": "Releases awake locks & kill-on-exit apps, then executes the custom exit actions below.",
            "revert_and_custom": "Restores all captured pre-routine states AND executes the custom exit actions below.",
            "none": "Keeps brightness/volume/profile changes when routine ends (still releases systemd-inhibit locks & kill-on-exit apps).",
        }
        self.exit_hint_lbl.setText(hints.get(mode, ""))

        show_custom = mode in ("custom", "revert_and_custom")
        self.exit_actions_wrap.setVisible(show_custom)
        self._clear_layout(self.exit_actions_layout)
        if show_custom:
            t = self._theme()
            for idx, act in enumerate(on_exit.get("actions") or []):
                row = ActionEditorRow(act, theme=t, font_pt=self.font_pt, badge_label="EXIT")
                row.changed.connect(self._schedule_save)
                row.removed.connect(lambda i=idx: self._remove_exit_action(i))
                self.exit_actions_layout.addWidget(row)

    def _on_name_edited(self, text: str) -> None:
        if self._suppress_editor_signals:
            return
        r = self._selected_routine()
        if r is not None:
            r["name"] = text
            self._schedule_save()

    def _on_match_mode_changed(self) -> None:
        if self._suppress_editor_signals:
            return
        r = self._selected_routine()
        if r is not None:
            r["match_mode"] = self.match_combo.currentData()
            self._schedule_save()

    def _on_exit_mode_changed(self) -> None:
        if self._suppress_editor_signals:
            return
        r = self._selected_routine()
        if r is not None:
            on_exit = r.setdefault("on_exit", {"mode": "revert", "actions": []})
            on_exit["mode"] = self.on_exit_combo.currentData()
            self._update_exit_section(on_exit)
            self._schedule_save()

    def _add_trigger(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        r.setdefault("triggers", []).append(default_trigger("time_period"))
        self._load_editor_for_selected()
        self._schedule_save()

    def _remove_trigger(self, idx: int) -> None:
        r = self._selected_routine()
        if r is None:
            return
        trigs = r.get("triggers") or []
        if 0 <= idx < len(trigs):
            trigs.pop(idx)
            self._load_editor_for_selected()
            self._schedule_save()

    def _add_action(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        r.setdefault("actions", []).append(default_action("ddcutil_brightness"))
        self._load_editor_for_selected()
        self._schedule_save()

    def _remove_action(self, idx: int) -> None:
        r = self._selected_routine()
        if r is None:
            return
        acts = r.get("actions") or []
        if 0 <= idx < len(acts):
            acts.pop(idx)
            self._load_editor_for_selected()
            self._schedule_save()

    def _add_exit_action(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        on_exit = r.setdefault("on_exit", {"mode": "custom", "actions": []})
        on_exit.setdefault("actions", []).append(default_action("run_command"))
        self._load_editor_for_selected()
        self._schedule_save()

    def _remove_exit_action(self, idx: int) -> None:
        r = self._selected_routine()
        if r is None:
            return
        acts = (r.get("on_exit") or {}).get("actions") or []
        if 0 <= idx < len(acts):
            acts.pop(idx)
            self._load_editor_for_selected()
            self._schedule_save()

    # --- Routine CRUD & Run Now ---
    def create_new_routine(self) -> None:
        routine = new_empty_routine(f"Routine {len(self.routines) + 1}")
        self.routines.append(routine)
        self.selected_id = routine["id"]
        self._persist_routines()
        self._load_editor_for_selected()
        self.name_input.setFocus()
        self.name_input.selectAll()
        self._show_toast(f"Created “{routine['name']}”")

    def duplicate_selected_routine(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        cloned = copy.deepcopy(r)
        cloned["id"] = f"routine-{uuid.uuid4().hex[:8]}"
        cloned["name"] = f"{r['name']} (Copy)"
        cloned["enabled"] = False
        self.routines.append(cloned)
        self.selected_id = cloned["id"]
        self._persist_routines()
        self._load_editor_for_selected()
        self._show_toast(f"Cloned “{r['name']}”")

    def delete_selected_routine(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        name = r["name"]
        reply = QMessageBox.question(
            self,
            "Delete Routine",
            f"Delete routine “{name}”?",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No,
            QMessageBox.StandardButton.No,
        )
        if reply != QMessageBox.StandardButton.Yes:
            return
        idx = next((i for i, item in enumerate(self.routines) if item["id"] == r["id"]), -1)
        if idx >= 0:
            self.routines.pop(idx)
        self.selected_id = self.routines[min(idx, len(self.routines) - 1)]["id"] if self.routines else None
        self._persist_routines()
        self._load_editor_for_selected()
        self._show_toast(f"Deleted “{name}”")

    def trigger_selected_routine(self) -> None:
        r = self._selected_routine()
        if r is None:
            return
        if self._save_timer.isActive():
            self._save_timer.stop()
        self.store.save(self.routines)
        rid = r["id"]
        rname = r["name"]

        if self.daemon_state.get("running"):
            enqueue_daemon_command("run_now", routine_id=rid, path=self.cmd_queue_path)
            self._show_toast(f"Dispatched “{rname}” to daemon…")
            QTimer.singleShot(800, self._refresh_log_drawer)
            return

        self._show_toast(f"Running “{rname}” locally…")

        store_path = self.store.path

        def _worker() -> None:
            local_store = RoutineStore(path=store_path)
            engine = RoutineEngine(store=local_store, logger=self.logger, state_path=self.state_path)
            ok, msg = engine.trigger_routine_once(rid)
            try:
                self.test_finished.emit(ok, f"{rname}: {msg}")
            except RuntimeError:
                pass

        threading.Thread(target=_worker, daemon=True).start()

    def _on_test_finished(self, ok: bool, summary: str) -> None:
        prefix = "Triggered" if ok else "Failed"
        self._show_toast(f"{prefix} — {summary}")
        if self.log_drawer_open:
            self._refresh_log_drawer()

    # --- Collapsible Live Execution Log Drawer (`Ctrl+L`) ---
    def toggle_log_drawer(self) -> None:
        self.set_log_drawer_open(not self.log_drawer_open)

    def set_log_drawer_open(self, visible: bool) -> None:
        self.log_drawer_open = bool(visible)
        self.log_drawer.setVisible(self.log_drawer_open)
        self.log_hdr_btn.setChecked(self.log_drawer_open)
        if self.log_drawer_open:
            self._refresh_log_drawer()

    def _refresh_log_drawer(self) -> None:
        t = self._theme()
        lines = self.logger.read_recent(limit=160)
        if not lines:
            self.log_view.setHtml(
                f"<span style='color:{t['fg_inactive']};'>No execution history yet. "
                f"Enable a routine or press Ctrl+T to test.</span>"
            )
            return

        html_lines: List[str] = []
        for raw in lines:
            esc = html.escape(raw)
            color = t["fg"]
            if "[ACTIVATED]" in raw:
                color = t["positive"]
            elif "[STEP]" in raw or "[MANUAL]" in raw:
                color = t["link"]
            elif "[REVERTED]" in raw or "[DEACTIVATED]" in raw:
                color = t["accent"]
            elif "[ERROR]" in raw:
                color = t["negative"]
            elif "[SYSTEM]" in raw:
                color = t["fg_inactive"]
            html_lines.append(f"<div style='color:{color}; white-space:pre-wrap;'>{esc}</div>")

        self.log_view.setHtml("".join(html_lines))
        sb = self.log_view.verticalScrollBar()
        sb.setValue(sb.maximum())

    def _clear_log(self) -> None:
        self.logger.clear()
        self._refresh_log_drawer()
        self._show_toast("Cleared history.log")

    # --- Live Daemon & Plasma Theme Polling ---
    def _update_active_badge(self) -> None:
        t = self._theme()
        count = int(self.daemon_state.get("active_count", 0))
        self.active_badge.setFont(make_mono_font(max(8, self.font_pt - 2), bold=True))
        self.active_badge.setText(f"● {count} ACTIVE" if count else "0 ACTIVE")
        if count > 0:
            self.active_badge.setStyleSheet(
                f"color: {t['positive']}; background: {t['badge_active_bg']}; "
                f"border: 1px solid {t['positive']}; border-radius: 4px; padding: 2px 8px;"
            )
        else:
            self.active_badge.setStyleSheet(
                f"color: {t['fg_inactive']}; background: {t['view_bg']}; "
                f"border: 1px solid {t['border']}; border-radius: 4px; padding: 2px 8px;"
            )

    def _refresh_live_state(self) -> None:
        # Live-sync KDE Plasma color scheme & wallpaper accent changes from ~/.config/kdeglobals
        if self.theme_name == "system":
            mtime = self._read_kdeglobals_mtime()
            if mtime and mtime != self._kdeglobals_mtime:
                self._kdeglobals_mtime = mtime
                self._system_theme, kde_ui_font, kde_mono_font = load_kde_system_breeze()
                configure_fonts(kde_ui_font, kde_mono_font)
                self._apply_theme()
                self._refresh_cards()
                self._load_editor_for_selected()

        prev_active = set((self.daemon_state.get("active_routines") or {}).keys())
        self.daemon_state = read_daemon_state(self.state_path)
        new_active = set((self.daemon_state.get("active_routines") or {}).keys())

        self._update_active_badge()
        if prev_active != new_active:
            self._refresh_cards()

        if self.daemon_state.get("running"):
            pid = self.daemon_state.get("pid", 0)
            cnt = self.daemon_state.get("active_count", 0)
            self.status_anchor.setText(f"daemon: running (pid {pid}) · {cnt} active · F1 shortcuts")
        else:
            self.status_anchor.setText("daemon: stopped · run `daemon.py --install` · F1 shortcuts")

        if self.log_drawer_open:
            self._refresh_log_drawer()


# ---------------------------------------------------------------------------
# Entrypoint
# ---------------------------------------------------------------------------
def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="VibeRoutines native KDE Plasma 6 Breeze rule builder & dashboard.")
    parser.add_argument("--install", action="store_true", help="Provision .venv, systemd --user service, and .desktop launcher.")
    parser.add_argument("--uninstall", action="store_true", help="Disable systemd --user service and remove .desktop launcher.")
    parser.add_argument("--dry-run", action="store_true", help="Print unit and desktop files without writing (use with --install).")
    parser.add_argument("--skip-venv", action="store_true", help="Skip creating/updating .venv during --install.")
    parser.add_argument("--config", type=Path, default=DEFAULT_ROUTINES_PATH, help="Path to routines.json.")
    args, qt_args = parser.parse_known_args(argv)

    if args.install:
        install_system_integration(dry_run=args.dry_run, skip_venv=args.skip_venv)
        return 0
    if args.uninstall:
        uninstall_system_integration()
        return 0

    app = QApplication([sys.argv[0], *qt_args])
    app.setApplicationName(APP_NAME)
    app.setDesktopFileName("viberoutines")

    # Prefer native Breeze Qt style when available, otherwise Fusion with Breeze palette
    available_styles = {s.lower(): s for s in QStyleFactory.keys()}
    if "breeze" in available_styles:
        app.setStyle(available_styles["breeze"])
    elif "fusion" in available_styles:
        app.setStyle(available_styles["fusion"])

    win = VibeRoutinesWindow(routines_path=args.config)
    win.show()
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
