#!/usr/bin/env python3
"""
VibeWatch Native PyQt6 Dashboard (`dashboard.py`)
Native KDE Plasma 6 desktop viewer styled dynamically with the KDE Plasma Breeze theme,
reading directly from `~/.local/share/vibewatch/activity.db`.

Breeze Theme Integration:
- Live-reads KDE Plasma 6's active Breeze color scheme, accent color (including
  `accentColorFromWallpaper`), frame contrast, and typography from `~/.config/kdeglobals`
  with `QApplication.palette()` fallback.
- Hot-reloads automatically whenever `~/.config/kdeglobals` or the system palette changes.
- Uses system KDE Breeze icons (`QIcon.fromTheme`) with clean text fallbacks.
- Dynamic Zoom: Ctrl+= / Ctrl+- / Ctrl+0 (8pt–48pt).
"""

from __future__ import annotations

import argparse
import configparser
import os
import sys
from dataclasses import dataclass
from datetime import datetime, timedelta
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

from vibewatch_core import (
    DEFAULT_CATEGORIES_PATH,
    DEFAULT_DB_PATH,
    ActivityDatabase,
    AnalyticsSnapshot,
    AppBreakdown,
    CategoryBreakdown,
    CategoryEngine,
    TimelineSegment,
    compute_analytics,
    date_range_bounds,
    ensure_venv,
    format_duration,
    read_daemon_status,
)

# Self-healing .venv check before PyQt6 import
ensure_venv(Path(__file__))

from PyQt6.QtCore import QEvent, QPoint, QRect, QRectF, QSize, Qt, QTimer, pyqtSignal
from PyQt6.QtGui import (
    QColor,
    QCursor,
    QFont,
    QFontDatabase,
    QIcon,
    QKeyEvent,
    QKeySequence,
    QMouseEvent,
    QPainter,
    QPainterPath,
    QPalette,
    QPen,
    QShortcut,
    QWheelEvent,
)
from PyQt6.QtWidgets import (
    QApplication,
    QDialog,
    QFrame,
    QHBoxLayout,
    QLabel,
    QMainWindow,
    QPlainTextEdit,
    QPushButton,
    QScrollArea,
    QSizePolicy,
    QStyleFactory,
    QToolTip,
    QVBoxLayout,
    QWidget,
)


KDEGLOBALS_PATH = Path(os.environ.get("XDG_CONFIG_HOME", Path.home() / ".config")) / "kdeglobals"


def _parse_rgb_triplet(value: Optional[str]) -> Optional[QColor]:
    if not value:
        return None
    parts = [p.strip() for p in value.split(",")]
    if len(parts) < 3:
        return None
    try:
        r, g, b = int(parts[0]), int(parts[1]), int(parts[2])
        a = int(parts[3]) if len(parts) >= 4 else 255
        if all(0 <= c <= 255 for c in (r, g, b, a)):
            return QColor(r, g, b, a)
    except ValueError:
        return None
    return None


def _blend_colors(fg: QColor, bg: QColor, alpha: float) -> QColor:
    a = max(0.0, min(1.0, float(alpha)))
    inv = 1.0 - a
    return QColor(
        int(round(fg.red() * a + bg.red() * inv)),
        int(round(fg.green() * a + bg.green() * inv)),
        int(round(fg.blue() * a + bg.blue() * inv)),
    )


def _relative_luminance(c: QColor) -> float:
    def _lin(ch: float) -> float:
        return ch / 12.92 if ch <= 0.03928 else ((ch + 0.055) / 1.055) ** 2.4

    return 0.2126 * _lin(c.redF()) + 0.7152 * _lin(c.greenF()) + 0.0722 * _lin(c.blueF())


def _contrast_ratio(c1: QColor, c2: QColor) -> float:
    l1 = _relative_luminance(c1)
    l2 = _relative_luminance(c2)
    hi, lo = (l1, l2) if l1 >= l2 else (l2, l1)
    return (hi + 0.05) / (lo + 0.05)


def _parse_kde_font_spec(spec: Optional[str]) -> Tuple[Optional[str], Optional[int]]:
    if not spec:
        return (None, None)
    parts = [p.strip() for p in spec.split(",")]
    family = parts[0] if parts and parts[0] else None
    pt: Optional[int] = None
    if len(parts) >= 2:
        try:
            val = int(round(float(parts[1])))
            if 6 <= val <= 48:
                pt = val
        except ValueError:
            pt = None
    return (family, pt)


@dataclass(frozen=True)
class BreezeTheme:
    """Resolved KDE Plasma 6 Breeze theme tokens (works seamlessly for light & dark Plasma schemes)."""

    is_dark: bool
    header_bg: str
    window_bg: str
    window_alt: str
    view_bg: str
    view_alt: str
    button_bg: str
    button_alt: str
    button_hover_bg: str
    button_pressed_bg: str
    selection_bg: str
    selection_fg: str
    tooltip_bg: str
    tooltip_fg: str
    fg: str
    fg_inactive: str
    accent: str
    accent_text: str
    hover_ring: str
    focus_ring: str
    positive: str
    negative: str
    neutral: str
    border: str
    view_border: str
    button_border: str
    row_hover_bg: str
    row_selected_bg: str
    bar_track: str
    afk_gap: str
    ui_font_family: str
    ui_font_pt: int
    mono_font_family: str
    mono_font_pt: int


def load_breeze_theme(
    kdeglobals_path: Path = KDEGLOBALS_PATH,
    fallback_palette: Optional[QPalette] = None,
) -> BreezeTheme:
    """
    Build a live KDE Plasma 6 Breeze theme from `~/.config/kdeglobals` merged with
    `QApplication.palette()`. Adapts automatically to Breeze light, dark, and
    wallpaper-tinted Plasma color schemes.
    """
    cfg = configparser.RawConfigParser(strict=False)
    cfg.optionxform = str  # preserve exact KDE key casing
    if kdeglobals_path.exists():
        try:
            cfg.read(kdeglobals_path, encoding="utf-8")
        except (OSError, configparser.Error):
            pass

    def _get_color(section: str, key: str, default: QColor) -> QColor:
        if cfg.has_option(section, key):
            parsed = _parse_rgb_triplet(cfg.get(section, key))
            if parsed is not None:
                return parsed
        return QColor(default)

    pal = fallback_palette
    if pal is None:
        app = QApplication.instance()
        if isinstance(app, QApplication):
            pal = app.palette()

    def _pal(role: QPalette.ColorRole, fallback_hex: str) -> QColor:
        if pal is not None:
            c = pal.color(role)
            if c.isValid():
                return QColor(c)
        return QColor(fallback_hex)

    window_bg = _get_color("Colors:Window", "BackgroundNormal", _pal(QPalette.ColorRole.Window, "#eff0f1"))
    is_dark = window_bg.lightness() < 128

    default_fg = "#fcfcfc" if is_dark else "#232629"
    default_inactive = "#a1a9b1" if is_dark else "#7f8c8d"
    default_view = "#1b1e20" if is_dark else "#ffffff"
    default_view_alt = "#232629" if is_dark else "#f7f7f7"
    default_btn = "#31363b" if is_dark else "#fcfcfc"
    default_sel = "#3daee9"

    window_alt = _get_color("Colors:Window", "BackgroundAlternate", _blend_colors(QColor(default_fg), window_bg, 0.05))
    header_bg = _get_color("Colors:Header", "BackgroundNormal", window_bg)
    view_bg = _get_color("Colors:View", "BackgroundNormal", _pal(QPalette.ColorRole.Base, default_view))
    view_alt = _get_color("Colors:View", "BackgroundAlternate", _pal(QPalette.ColorRole.AlternateBase, default_view_alt))
    button_bg = _get_color("Colors:Button", "BackgroundNormal", _pal(QPalette.ColorRole.Button, default_btn))
    button_alt = _get_color("Colors:Button", "BackgroundAlternate", button_bg)
    selection_bg = _get_color("Colors:Selection", "BackgroundNormal", _pal(QPalette.ColorRole.Highlight, default_sel))
    selection_fg = _get_color("Colors:Selection", "ForegroundNormal", _pal(QPalette.ColorRole.HighlightedText, "#ffffff"))
    tooltip_bg = _get_color("Colors:Tooltip", "BackgroundNormal", _pal(QPalette.ColorRole.ToolTipBase, view_bg.name()))
    tooltip_fg = _get_color("Colors:Tooltip", "ForegroundNormal", _pal(QPalette.ColorRole.ToolTipText, default_fg))

    fg = _get_color("Colors:Window", "ForegroundNormal", _pal(QPalette.ColorRole.WindowText, default_fg))
    fg_inactive = _get_color("Colors:Window", "ForegroundInactive", _pal(QPalette.ColorRole.PlaceholderText, default_inactive))
    link_fg = _get_color("Colors:Window", "ForegroundLink", selection_bg)

    accent = _get_color("General", "AccentColor", _get_color("Colors:Button", "DecorationFocus", selection_bg))
    hover_ring = _get_color("Colors:Button", "DecorationHover", accent)
    focus_ring = _get_color("Colors:Button", "DecorationFocus", accent)

    positive = _get_color("Colors:Window", "ForegroundPositive", QColor("#27ae60"))
    negative = _get_color("Colors:Window", "ForegroundNegative", QColor("#da4453"))
    neutral = _get_color("Colors:Window", "ForegroundNeutral", QColor("#f67400"))

    frame_contrast = 0.2
    if cfg.has_option("KDE", "frameContrast"):
        try:
            frame_contrast = max(0.10, min(0.45, float(cfg.get("KDE", "frameContrast"))))
        except ValueError:
            frame_contrast = 0.2

    # Authentic KDE Breeze frame hairline calculation (KColorScheme::frameContrast)
    border = _blend_colors(fg, window_bg, frame_contrast)
    view_border = _blend_colors(fg, view_bg, frame_contrast)
    button_border = _blend_colors(fg, button_bg, min(0.32, frame_contrast + 0.06))
    button_hover_bg = _blend_colors(hover_ring, button_bg, 0.20 if is_dark else 0.14)
    button_pressed_bg = _blend_colors(selection_bg, button_bg, 0.36 if is_dark else 0.24)
    row_hover_bg = _blend_colors(hover_ring, view_bg, 0.16 if is_dark else 0.10)
    row_selected_bg = _blend_colors(selection_bg, view_bg, 0.34 if is_dark else 0.20)

    # Bar track recess: ensure clear visual separation from view_bg
    if _contrast_ratio(view_alt, view_bg) < 1.15:
        bar_track = _blend_colors(fg, view_bg, 0.10 if is_dark else 0.09)
    else:
        bar_track = _blend_colors(fg, view_alt, 0.06 if is_dark else 0.06)

    afk_gap = _blend_colors(window_bg, view_alt, 0.55)

    # Guarantee readable KPI accent text against view_bg
    accent_text = accent
    if _contrast_ratio(accent_text, view_bg) < 4.5:
        accent_text = link_fg if _contrast_ratio(link_fg, view_bg) > _contrast_ratio(accent_text, view_bg) else accent_text
    if _contrast_ratio(accent_text, view_bg) < 4.5:
        accent_text = _blend_colors(fg, accent_text, 0.45)

    # System KDE Plasma fonts from kdeglobals (falling back to Qt platform fonts)
    ui_fam, ui_pt = _parse_kde_font_spec(cfg.get("General", "font", fallback=None))
    mono_fam, mono_pt = _parse_kde_font_spec(cfg.get("General", "fixed", fallback=None))

    if not ui_fam:
        app = QApplication.instance()
        ui_fam = app.font().family() if isinstance(app, QApplication) else "Noto Sans"
    if not ui_pt:
        app = QApplication.instance()
        default_pt = app.font().pointSize() if isinstance(app, QApplication) else 10
        ui_pt = default_pt if default_pt > 0 else 10

    if not mono_fam:
        app = QApplication.instance()
        if isinstance(app, QApplication):
            mono_fam = QFontDatabase.systemFont(QFontDatabase.SystemFont.FixedFont).family() or "monospace"
        else:
            mono_fam = "monospace"
    if not mono_pt:
        mono_pt = ui_pt

    return BreezeTheme(
        is_dark=is_dark,
        header_bg=header_bg.name(),
        window_bg=window_bg.name(),
        window_alt=window_alt.name(),
        view_bg=view_bg.name(),
        view_alt=view_alt.name(),
        button_bg=button_bg.name(),
        button_alt=button_alt.name(),
        button_hover_bg=button_hover_bg.name(),
        button_pressed_bg=button_pressed_bg.name(),
        selection_bg=selection_bg.name(),
        selection_fg=selection_fg.name(),
        tooltip_bg=tooltip_bg.name(),
        tooltip_fg=tooltip_fg.name(),
        fg=fg.name(),
        fg_inactive=fg_inactive.name(),
        accent=accent.name(),
        accent_text=accent_text.name(),
        hover_ring=hover_ring.name(),
        focus_ring=focus_ring.name(),
        positive=positive.name(),
        negative=negative.name(),
        neutral=neutral.name(),
        border=border.name(),
        view_border=view_border.name(),
        button_border=button_border.name(),
        row_hover_bg=row_hover_bg.name(),
        row_selected_bg=row_selected_bg.name(),
        bar_track=bar_track.name(),
        afk_gap=afk_gap.name(),
        ui_font_family=ui_fam,
        ui_font_pt=ui_pt,
        mono_font_family=mono_fam,
        mono_font_pt=mono_pt,
    )


def build_breeze_qpalette(theme: BreezeTheme) -> QPalette:
    """Construct a complete Qt `QPalette` matching the live KDE Plasma Breeze theme."""
    pal = QPalette()
    pal.setColor(QPalette.ColorRole.Window, QColor(theme.window_bg))
    pal.setColor(QPalette.ColorRole.WindowText, QColor(theme.fg))
    pal.setColor(QPalette.ColorRole.Base, QColor(theme.view_bg))
    pal.setColor(QPalette.ColorRole.AlternateBase, QColor(theme.view_alt))
    pal.setColor(QPalette.ColorRole.Text, QColor(theme.fg))
    pal.setColor(QPalette.ColorRole.Button, QColor(theme.button_bg))
    pal.setColor(QPalette.ColorRole.ButtonText, QColor(theme.fg))
    pal.setColor(QPalette.ColorRole.Highlight, QColor(theme.selection_bg))
    pal.setColor(QPalette.ColorRole.HighlightedText, QColor(theme.selection_fg))
    pal.setColor(QPalette.ColorRole.ToolTipBase, QColor(theme.tooltip_bg))
    pal.setColor(QPalette.ColorRole.ToolTipText, QColor(theme.tooltip_fg))
    pal.setColor(QPalette.ColorRole.PlaceholderText, QColor(theme.fg_inactive))
    pal.setColor(QPalette.ColorRole.Mid, QColor(theme.border))
    pal.setColor(QPalette.ColorRole.Link, QColor(theme.accent_text))
    if hasattr(QPalette.ColorRole, "Accent"):
        pal.setColor(QPalette.ColorRole.Accent, QColor(theme.accent))
    pal.setColor(QPalette.ColorGroup.Disabled, QPalette.ColorRole.ButtonText, QColor(theme.fg_inactive))
    pal.setColor(QPalette.ColorGroup.Disabled, QPalette.ColorRole.WindowText, QColor(theme.fg_inactive))
    pal.setColor(QPalette.ColorGroup.Disabled, QPalette.ColorRole.Text, QColor(theme.fg_inactive))
    return pal


def make_ui_font(theme: BreezeTheme, pt: int, bold: bool = False) -> QFont:
    font = QFont(theme.ui_font_family, pt)
    font.setBold(bold)
    return font


def make_mono_font(theme: BreezeTheme, pt: int, bold: bool = False) -> QFont:
    font = QFont(theme.mono_font_family, pt)
    font.setStyleHint(QFont.StyleHint.Monospace)
    font.setBold(bold)
    return font


def _theme_icon(name: str) -> QIcon:
    return QIcon.fromTheme(name)


class _ElidedLabel(QLabel):
    """Single-line label that smoothly elides long text with '…' instead of stretching layouts."""

    def __init__(self, text: str = "", parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self._full_text = text
        self._text_color: Optional[QColor] = None
        self.setSizePolicy(QSizePolicy.Policy.Ignored, QSizePolicy.Policy.Preferred)
        self.setMinimumWidth(0)
        self.setToolTip(text if len(text) > 48 else "")

    def set_text_color(self, color: str) -> None:
        self._text_color = QColor(color)
        self.update()

    def setText(self, text: str) -> None:  # noqa: N802
        self._full_text = text
        self.setToolTip(text if len(text) > 48 else "")
        self.update()

    def text(self) -> str:  # noqa: N802
        return self._full_text

    def minimumSizeHint(self) -> QSize:  # noqa: N802
        fm = self.fontMetrics()
        return QSize(20, fm.height() + 2)

    def sizeHint(self) -> QSize:  # noqa: N802
        fm = self.fontMetrics()
        return QSize(max(40, fm.horizontalAdvance(self._full_text)), fm.height() + 2)

    def paintEvent(self, event) -> None:  # noqa: N802
        painter = QPainter(self)
        painter.setFont(self.font())
        pen_color = self._text_color or self.palette().color(self.foregroundRole())
        painter.setPen(pen_color)
        elided = painter.fontMetrics().elidedText(
            self._full_text, Qt.TextElideMode.ElideRight, max(1, self.width())
        )
        painter.drawText(self.rect(), Qt.AlignmentFlag.AlignVCenter | Qt.AlignmentFlag.AlignLeft, elided)
        painter.end()


class _ProgressBarWidget(QWidget):
    """Zero-lag Breeze-styled horizontal progress bar matching its container width."""

    def __init__(self, percent: float, bar_color: str, track_color: str, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self._percent = max(0.0, min(100.0, percent))
        self._bar_color = bar_color
        self._track_color = track_color
        self.setFixedHeight(6)

    def paintEvent(self, event) -> None:  # noqa: N802
        painter = QPainter(self)
        painter.setRenderHint(QPainter.RenderHint.Antialiasing)
        painter.setPen(Qt.PenStyle.NoPen)

        w = float(self.width())
        h = float(self.height())
        painter.setBrush(QColor(self._track_color))
        painter.drawRoundedRect(QRectF(0.0, 0.0, w, h), 3.0, 3.0)

        if self._percent > 0.0 and w > 0.0:
            fill_w = min(w, max(4.0, w * (self._percent / 100.0)))
            painter.setBrush(QColor(self._bar_color))
            painter.drawRoundedRect(QRectF(0.0, 0.0, fill_w, h), 3.0, 3.0)
        painter.end()


class ActivityTimelineWidget(QWidget):
    """
    Custom `QPainter` horizontal activity timeline supporting 24h, 12h, 4h, 2h, and 1h
    windows with mouse-wheel zoom, drag/button panning, category filtering, and tooltips.
    """

    SPAN_HOURS = (24, 12, 4, 2, 1)
    categoryClicked = pyqtSignal(str)
    viewChanged = pyqtSignal()

    def __init__(self, theme: BreezeTheme, parent: Optional[QWidget] = None) -> None:
        super().__init__(parent)
        self.setMouseTracking(True)
        self.setMinimumHeight(88)
        self.setSizePolicy(QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Fixed)
        self._segments: List[TimelineSegment] = []
        self._day_start_ts: float = 0.0
        self._theme: BreezeTheme = theme
        self._font_pt: int = theme.ui_font_pt
        self._selected_category: Optional[str] = None
        self._hovered_idx: int = -1
        self._bar_rects: List[QRectF] = []
        self._span_hours: int = 24
        self._view_start_sec: float = 0.0
        self._pan_press_x: Optional[float] = None
        self._pan_origin_sec: float = 0.0
        self._did_pan: bool = False

    def span_hours(self) -> int:
        return self._span_hours

    def view_window_bounds(self) -> Tuple[float, float]:
        win_sec = float(self._span_hours * 3600)
        start = max(0.0, min(86400.0 - win_sec, self._view_start_sec))
        return (start, start + win_sec)

    def _default_anchor_end_sec(self) -> float:
        if self._day_start_ts <= 0.0:
            return 86400.0
        now_rel = datetime.now().timestamp() - self._day_start_ts
        if 0.0 <= now_rel <= 86400.0:
            return now_rel
        active_ends = [
            seg.end_ts - self._day_start_ts
            for seg in self._segments
            if not seg.is_afk and seg.end_ts > self._day_start_ts
        ]
        if active_ends:
            return max(0.0, min(86400.0, max(active_ends)))
        return 43200.0 + (self._span_hours * 1800.0)

    def set_span_hours(self, hours: int, anchor_ratio: Optional[float] = None) -> None:
        if hours not in self.SPAN_HOURS:
            return
        old_win = float(self._span_hours * 3600)
        new_win = float(hours * 3600)

        if self._span_hours == 24 and hours < 24:
            if anchor_ratio is not None:
                anchor_sec = anchor_ratio * 86400.0
                new_start = anchor_sec - anchor_ratio * new_win
            else:
                end_sec = self._default_anchor_end_sec()
                new_start = end_sec - new_win
        elif hours == 24:
            new_start = 0.0
        else:
            ratio = 0.5 if anchor_ratio is None else max(0.0, min(1.0, anchor_ratio))
            anchor_sec = self._view_start_sec + ratio * old_win
            new_start = anchor_sec - ratio * new_win

        self._span_hours = hours
        self._view_start_sec = max(0.0, min(86400.0 - new_win, new_start))
        self._hovered_idx = -1
        self.viewChanged.emit()
        self.update()

    def pan_by_fraction(self, fraction: float) -> None:
        if self._span_hours >= 24:
            return
        win_sec = float(self._span_hours * 3600)
        self._view_start_sec = max(0.0, min(86400.0 - win_sec, self._view_start_sec + fraction * win_sec))
        self._hovered_idx = -1
        self.viewChanged.emit()
        self.update()

    def can_pan(self) -> Tuple[bool, bool]:
        if self._span_hours >= 24:
            return (False, False)
        start, end = self.view_window_bounds()
        return (start > 1.0, end < 86399.0)

    def set_data(
        self,
        segments: List[TimelineSegment],
        day_start_ts: float,
        theme: BreezeTheme,
        font_pt: int,
        selected_category: Optional[str] = None,
    ) -> None:
        day_changed = abs(day_start_ts - self._day_start_ts) > 1.0
        self._segments = segments
        self._day_start_ts = day_start_ts
        self._theme = theme
        self._font_pt = font_pt
        self._selected_category = selected_category
        self._hovered_idx = -1
        if day_changed and self._span_hours < 24:
            win_sec = float(self._span_hours * 3600)
            end_sec = self._default_anchor_end_sec()
            self._view_start_sec = max(0.0, min(86400.0 - win_sec, end_sec - win_sec))
        self.viewChanged.emit()
        self.update()

    def _tick_step_seconds(self) -> int:
        if self._span_hours >= 24:
            return 10800  # 3h
        if self._span_hours >= 12:
            return 7200   # 2h
        if self._span_hours >= 4:
            return 1800   # 30m
        if self._span_hours >= 2:
            return 900    # 15m
        return 600        # 10m

    def paintEvent(self, event) -> None:  # noqa: N802
        painter = QPainter(self)
        painter.setRenderHint(QPainter.RenderHint.Antialiasing)

        rect = self.rect()
        pad_x = 12
        track_top = 12
        track_h = 34
        track_w = max(1, rect.width() - pad_x * 2)
        track_rect = QRectF(pad_x, track_top, track_w, track_h)

        track_path = QPainterPath()
        track_path.addRoundedRect(track_rect, 4.0, 4.0)

        # Base timeline track using Breeze recessed View alternate surface
        painter.setPen(Qt.PenStyle.NoPen)
        painter.setBrush(QColor(self._theme.bar_track))
        painter.drawPath(track_path)

        view_start, view_end = self.view_window_bounds()
        view_span = max(1.0, view_end - view_start)

        # Segments clipped cleanly to the rounded track
        painter.save()
        painter.setClipPath(track_path)
        self._bar_rects = []
        min_seg_w = 1.5 if self._span_hours <= 4 else 2.0
        for idx, seg in enumerate(self._segments):
            rel_start = max(view_start, min(view_end, seg.start_ts - self._day_start_ts))
            rel_end = max(rel_start, min(view_end, seg.end_ts - self._day_start_ts))
            if rel_end <= rel_start:
                self._bar_rects.append(QRectF())
                continue
            x0 = pad_x + ((rel_start - view_start) / view_span) * track_w
            x1 = pad_x + ((rel_end - view_start) / view_span) * track_w
            seg_w = max(min_seg_w, x1 - x0)
            if x0 + seg_w > pad_x + track_w:
                x0 = max(float(pad_x), (pad_x + track_w) - seg_w)
            seg_rect = QRectF(x0, track_top, seg_w, track_h)
            self._bar_rects.append(seg_rect)

            color = QColor(self._theme.afk_gap if seg.is_afk else seg.color)
            if (
                self._selected_category is not None
                and not seg.is_afk
                and seg.category != self._selected_category
            ):
                color.setAlpha(64)
            elif idx == self._hovered_idx:
                color = color.lighter(118) if self._theme.is_dark else color.darker(110)
            painter.setBrush(color)
            painter.drawRect(seg_rect)
        painter.restore()

        # Adaptive tick marks and HH:MM labels for the visible window
        tick_pen = QPen(QColor(self._theme.view_border))
        tick_pen.setWidth(1)
        label_pen = QPen(QColor(self._theme.fg_inactive))
        painter.setFont(make_mono_font(self._theme, max(8, self._font_pt - 2)))
        fm = painter.fontMetrics()

        step = self._tick_step_seconds()
        first_tick = int((view_start + step - 1) // step) * step
        last_drawn_right = -1000
        tick_sec = first_tick
        while tick_sec <= int(view_end) + 1:
            if view_start <= tick_sec <= view_end:
                x = pad_x + ((tick_sec - view_start) / view_span) * track_w
                painter.setPen(tick_pen)
                painter.drawLine(int(x), track_top + track_h + 2, int(x), track_top + track_h + 7)
                hh, mm = divmod(tick_sec // 60, 60)
                label = f"{hh:02d}:{mm:02d}"
                tw = fm.horizontalAdvance(label)
                tx = int(x - tw / 2)
                tx = max(pad_x, min(rect.width() - pad_x - tw, tx))
                if tx >= last_drawn_right + 12:
                    painter.setPen(label_pen)
                    painter.drawText(tx, track_top + track_h + 22, label)
                    last_drawn_right = tx + tw
            tick_sec += step

        # Outer Breeze hairline around track
        border_pen = QPen(QColor(self._theme.view_border))
        border_pen.setWidth(1)
        painter.setPen(border_pen)
        painter.setBrush(Qt.BrushStyle.NoBrush)
        painter.drawRoundedRect(track_rect, 4.0, 4.0)
        painter.end()

    def wheelEvent(self, event: QWheelEvent) -> None:  # noqa: N802
        delta = event.angleDelta().y()
        if delta == 0:
            super().wheelEvent(event)
            return
        idx = self.SPAN_HOURS.index(self._span_hours)
        next_idx = min(len(self.SPAN_HOURS) - 1, idx + 1) if delta > 0 else max(0, idx - 1)
        if next_idx != idx:
            pad_x = 12.0
            track_w = max(1.0, self.width() - pad_x * 2)
            ratio = max(0.0, min(1.0, (event.position().x() - pad_x) / track_w))
            self.set_span_hours(self.SPAN_HOURS[next_idx], anchor_ratio=ratio)
        event.accept()

    def mouseMoveEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        pos = event.position()
        if self._pan_press_x is not None and self._span_hours < 24:
            dx = pos.x() - self._pan_press_x
            if abs(dx) >= 5.0 or self._did_pan:
                self._did_pan = True
                track_w = max(1.0, self.width() - 24.0)
                win_sec = float(self._span_hours * 3600)
                delta_sec = -(dx / track_w) * win_sec
                self._view_start_sec = max(0.0, min(86400.0 - win_sec, self._pan_origin_sec + delta_sec))
                self.setCursor(QCursor(Qt.CursorShape.ClosedHandCursor))
                QToolTip.hideText()
                self.viewChanged.emit()
                self.update()
                return

        hit = -1
        for idx, r in enumerate(self._bar_rects):
            if not r.isNull() and r.contains(pos):
                hit = idx
                break

        if hit != self._hovered_idx:
            self._hovered_idx = hit
            self.update()

        if hit >= 0:
            seg = self._segments[hit]
            self.setCursor(
                QCursor(Qt.CursorShape.ArrowCursor if seg.is_afk else Qt.CursorShape.PointingHandCursor)
            )
            fmt = "%H:%M:%S" if self._span_hours <= 4 else "%H:%M"
            t0 = datetime.fromtimestamp(seg.start_ts).strftime(fmt)
            t1 = datetime.fromtimestamp(seg.end_ts).strftime(fmt)
            dur = format_duration(seg.end_ts - seg.start_ts)
            title = seg.window_title or seg.app_binary
            tip = f"{t0}–{t1} ({dur})\n{seg.app_binary} · {seg.category}\n{title}"
            QToolTip.showText(event.globalPosition().toPoint(), tip, self)
        else:
            self.setCursor(
                QCursor(Qt.CursorShape.OpenHandCursor if self._span_hours < 24 else Qt.CursorShape.ArrowCursor)
            )
            QToolTip.hideText()

    def mousePressEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        if event.button() == Qt.MouseButton.LeftButton:
            self._pan_press_x = event.position().x()
            self._pan_origin_sec = self._view_start_sec
            self._did_pan = False
            return
        super().mousePressEvent(event)

    def mouseReleaseEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        if event.button() == Qt.MouseButton.LeftButton:
            was_pan = self._did_pan
            self._pan_press_x = None
            self._did_pan = False
            if not was_pan and 0 <= self._hovered_idx < len(self._segments):
                seg = self._segments[self._hovered_idx]
                if not seg.is_afk:
                    self.categoryClicked.emit(seg.category)
                    return
            elif was_pan:
                self.setCursor(
                    QCursor(Qt.CursorShape.OpenHandCursor if self._span_hours < 24 else Qt.CursorShape.ArrowCursor)
                )
                return
        super().mouseReleaseEvent(event)

    def leaveEvent(self, event) -> None:  # noqa: N802
        self._hovered_idx = -1
        self._pan_press_x = None
        self._did_pan = False
        self.setCursor(QCursor(Qt.CursorShape.ArrowCursor))
        QToolTip.hideText()
        self.update()


class ProgressRowButton(QFrame):
    """Clickable Breeze list item with ranked horizontal progress bar."""

    clicked = pyqtSignal()

    def __init__(
        self,
        label: str,
        duration_text: str,
        percent: float,
        bar_color: str,
        theme: BreezeTheme,
        font_pt: int,
        selected: bool = False,
        expandable: bool = False,
        expanded: bool = False,
        parent: Optional[QWidget] = None,
    ) -> None:
        super().__init__(parent)
        self.setObjectName("vwRowBtn")
        self.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.setFocusPolicy(Qt.FocusPolicy.StrongFocus)
        self.setAttribute(Qt.WidgetAttribute.WA_Hover, True)
        self._theme = theme

        layout = QVBoxLayout(self)
        layout.setContentsMargins(10, 7, 10, 7)
        layout.setSpacing(6)

        top = QHBoxLayout()
        top.setContentsMargins(0, 0, 0, 0)
        top.setSpacing(8)

        prefix = ("▾ " if expanded else "▸ ") if expandable else ""
        name_lbl = _ElidedLabel(f"{prefix}{label}")
        name_lbl.setFont(make_ui_font(theme, font_pt, bold=selected))
        name_lbl.set_text_color(theme.fg)
        name_lbl.setStyleSheet("background: transparent; border: none;")
        top.addWidget(name_lbl, 1)

        meta_lbl = QLabel(f"{duration_text}  {percent:4.1f}%")
        meta_lbl.setFont(make_mono_font(theme, max(8, font_pt - 1)))
        meta_lbl.setStyleSheet(f"color: {theme.fg_inactive}; background: transparent; border: none;")
        top.addWidget(meta_lbl, 0)

        layout.addLayout(top)
        layout.addWidget(_ProgressBarWidget(percent, bar_color, theme.bar_track))

        border_color = theme.focus_ring if selected else "transparent"
        bg_color = theme.row_selected_bg if selected else "transparent"
        self.setStyleSheet(
            f"QFrame#vwRowBtn {{ background: {bg_color}; border: 1px solid {border_color}; border-radius: 4px; }}"
            f"QFrame#vwRowBtn:hover {{ background: {theme.row_hover_bg}; border: 1px solid {theme.hover_ring}; }}"
        )

    def mouseReleaseEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        if event.button() == Qt.MouseButton.LeftButton and self.rect().contains(event.position().toPoint()):
            self.clicked.emit()
            return
        super().mouseReleaseEvent(event)

    def keyPressEvent(self, event: QKeyEvent) -> None:  # noqa: N802
        if event.key() in (Qt.Key.Key_Return, Qt.Key.Key_Enter, Qt.Key.Key_Space):
            self.clicked.emit()
            return
        super().keyPressEvent(event)


class CategoryEditorDialog(QDialog):
    """Inline `categories.json` rule editor (`Ctrl+E`) styled with the active KDE Plasma Breeze theme."""

    def __init__(self, categorizer: CategoryEngine, theme: BreezeTheme, font_pt: int, parent=None) -> None:
        super().__init__(parent)
        self.categorizer = categorizer
        self.setWindowTitle("Edit categories.json")
        self.resize(660, 490)
        self.setStyleSheet(
            f"QDialog {{ background: {theme.window_bg}; color: {theme.fg}; }}"
            f"QLabel {{ background: transparent; color: {theme.fg}; border: none; }}"
        )

        layout = QVBoxLayout(self)
        layout.setContentsMargins(18, 16, 18, 16)
        layout.setSpacing(12)

        header = QLabel(f"Category Rules — {categorizer.path}")
        header.setFont(make_ui_font(theme, font_pt + 1, bold=True))
        layout.addWidget(header)

        self.editor = QPlainTextEdit()
        self.editor.setFont(make_mono_font(theme, font_pt))
        self.editor.setPlainText(categorizer.read_raw_json())
        self.editor.setStyleSheet(
            f"QPlainTextEdit {{ background: {theme.view_bg}; color: {theme.fg}; "
            f"border: 1px solid {theme.view_border}; border-radius: 4px; padding: 10px; "
            f"selection-background-color: {theme.selection_bg}; selection-color: {theme.selection_fg}; }}"
            f"QPlainTextEdit:focus {{ border: 1px solid {theme.focus_ring}; }}"
        )
        layout.addWidget(self.editor, 1)

        self.error_lbl = QLabel("")
        self.error_lbl.setStyleSheet(f"color: {theme.negative}; background: transparent;")
        self.error_lbl.setWordWrap(True)
        layout.addWidget(self.error_lbl)

        btn_row = QHBoxLayout()
        btn_row.setSpacing(8)
        btn_row.addStretch(1)

        cancel_btn = QPushButton("Cancel")
        cancel_ic = _theme_icon("dialog-cancel")
        if not cancel_ic.isNull():
            cancel_btn.setIcon(cancel_ic)

        save_btn = QPushButton("Save & Reload")
        save_ic = _theme_icon("dialog-ok-apply")
        if not save_ic.isNull():
            save_btn.setIcon(save_ic)

        cancel_btn.clicked.connect(self.reject)
        save_btn.clicked.connect(self._on_save)
        for btn, primary in ((cancel_btn, False), (save_btn, True)):
            btn.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
            btn.setFont(make_ui_font(theme, font_pt, bold=primary))
            if primary:
                btn.setStyleSheet(
                    f"QPushButton {{ background: {theme.selection_bg}; color: {theme.selection_fg}; "
                    f"border: 1px solid {theme.focus_ring}; border-radius: 4px; padding: 6px 14px; }}"
                    f"QPushButton:hover {{ background: {theme.accent}; }}"
                )
            else:
                btn.setStyleSheet(
                    f"QPushButton {{ background: {theme.button_bg}; color: {theme.fg}; "
                    f"border: 1px solid {theme.button_border}; border-radius: 4px; padding: 6px 14px; }}"
                    f"QPushButton:hover {{ background: {theme.button_hover_bg}; border-color: {theme.hover_ring}; }}"
                )
        btn_row.addWidget(cancel_btn)
        btn_row.addWidget(save_btn)
        layout.addLayout(btn_row)

    def _on_save(self) -> None:
        try:
            self.categorizer.save_raw_json(self.editor.toPlainText())
            self.accept()
        except Exception as exc:
            self.error_lbl.setText(f"Invalid categories.json: {exc}")


class ShortcutsOverlay(QDialog):
    """Compact `F1` keyboard shortcuts overlay using KDE Plasma Breeze tokens."""

    SHORTCUTS = [
        ("Left / Right", "Step backward / forward by 1 day"),
        ("T", "Jump back to Today"),
        ("1 / 2 / 3", "Switch between Day, 7 Days, and 30 Days"),
        ("A", "Toggle Include AFK"),
        ("Scroll / Drag", "Zoom (1h–24h) and pan timeline"),
        ("Ctrl + E", "Open inline categories.json rule editor"),
        ("Ctrl + R / F5", "Refresh SQLite data and KDE Breeze theme"),
        ("Ctrl + = / - / 0", "Zoom UI font size (8pt–48pt)"),
        ("F11 / Ctrl+Shift+F", "Toggle frameless window mode (Alt+Drag to move)"),
        ("F1", "Toggle this shortcuts overlay"),
        ("Escape", "Dismiss filter/overlay, or exit at root view"),
        ("Ctrl + Q", "Immediate exit"),
    ]

    def __init__(self, theme: BreezeTheme, font_pt: int, parent=None) -> None:
        super().__init__(parent)
        self.setWindowTitle("VibeWatch Shortcuts")
        self.setWindowFlags(Qt.WindowType.FramelessWindowHint | Qt.WindowType.Dialog)
        self.setStyleSheet(
            f"QDialog {{ background: {theme.window_bg}; color: {theme.fg}; "
            f"border: 1px solid {theme.border}; border-radius: 6px; }}"
            f"QLabel {{ background: transparent; border: none; }}"
        )

        layout = QVBoxLayout(self)
        layout.setContentsMargins(20, 18, 20, 18)
        layout.setSpacing(8)

        title = QLabel("Keyboard Shortcuts")
        title.setFont(make_ui_font(theme, font_pt + 2, bold=True))
        title.setStyleSheet(f"color: {theme.fg};")
        layout.addWidget(title)

        for key, desc in self.SHORTCUTS:
            row = QHBoxLayout()
            k_lbl = QLabel(key)
            k_lbl.setFont(make_mono_font(theme, max(8, font_pt - 1), bold=True))
            k_lbl.setStyleSheet(f"color: {theme.accent_text};")
            k_lbl.setFixedWidth(165)
            d_lbl = QLabel(desc)
            d_lbl.setFont(make_ui_font(theme, max(8, font_pt - 1)))
            d_lbl.setStyleSheet(f"color: {theme.fg};")
            row.addWidget(k_lbl)
            row.addWidget(d_lbl, 1)
            layout.addLayout(row)

        hint = QLabel("Press F1 or Escape to close")
        hint.setFont(make_mono_font(theme, max(8, font_pt - 2)))
        hint.setStyleSheet(f"color: {theme.fg_inactive}; padding-top: 6px;")
        layout.addWidget(hint)

        QShortcut(QKeySequence("F1"), self, self.close)
        QShortcut(QKeySequence("Escape"), self, self.close)


class VibeWatchWindow(QMainWindow):
    """Main native KDE Plasma 6 Breeze VibeWatch PyQt6 Dashboard Window."""

    EDGE_MARGIN = 8
    _applying_theme: bool = True

    def __init__(self, db_path: Path = DEFAULT_DB_PATH) -> None:
        super().__init__()
        self.setWindowTitle("VibeWatch")
        self.resize(1240, 820)
        self.setMinimumSize(860, 620)

        self.db = ActivityDatabase(db_path=db_path)
        self.categorizer = CategoryEngine(DEFAULT_CATEGORIES_PATH)

        # Live KDE Plasma Breeze theme state
        self._kdeglobals_mtime: float = self._read_kdeglobals_mtime()
        self.theme: BreezeTheme = load_breeze_theme()
        self.font_pt: int = max(9, self.theme.ui_font_pt)

        # Interactive UI state
        now_dt = datetime.now()
        self.anchor_date: datetime = now_dt
        self._last_tick_date = now_dt.date()
        self.range_mode: str = "day"  # "day" | "7d" | "30d"
        self.include_afk: bool = False
        self.selected_category: Optional[str] = None
        self.expanded_apps: Set[str] = set()
        self.frameless: bool = False
        self._shortcuts_dialog: Optional[ShortcutsOverlay] = None
        self._drag_pos: Optional[QPoint] = None
        self._resize_edges: Qt.Edge = Qt.Edge(0)
        self._last_event_marker: Optional[Tuple[int, float]] = None
        self._applying_theme = False
        self._applied_palette_theme: Optional[BreezeTheme] = None

        self._build_ui()
        self._register_shortcuts()
        self.apply_theme()
        self.refresh_data()

        # Lightweight 5s timer to hot-reload kdeglobals (Breeze), categories.json, SQLite & daemon status
        self._poll_timer = QTimer(self)
        self._poll_timer.timeout.connect(self._on_background_tick)
        self._poll_timer.start(5000)

    def _read_kdeglobals_mtime(self) -> float:
        try:
            return KDEGLOBALS_PATH.stat().st_mtime
        except OSError:
            return -1.0

    def reload_breeze_theme(self, force: bool = False) -> bool:
        """Reload live KDE Plasma Breeze colors/fonts if `~/.config/kdeglobals` changed."""
        mtime = self._read_kdeglobals_mtime()
        if not force and mtime == self._kdeglobals_mtime:
            return False
        self._kdeglobals_mtime = mtime
        new_theme = load_breeze_theme()
        if not force and new_theme == self.theme:
            return False
        self.theme = new_theme
        self.apply_theme()
        self.refresh_data()
        return True

    def changeEvent(self, event: QEvent) -> None:  # noqa: N802
        super().changeEvent(event)
        if (
            not self._applying_theme
            and hasattr(self, "theme")
            and event.type() == QEvent.Type.ApplicationPaletteChange
        ):
            new_theme = load_breeze_theme()
            if new_theme != self.theme:
                self.theme = new_theme
                self.apply_theme()
                self.refresh_data()

    def _build_ui(self) -> None:
        root = QWidget()
        root.setObjectName("vwRoot")
        self.setCentralWidget(root)
        outer_layout = QVBoxLayout(root)
        outer_layout.setContentsMargins(0, 0, 0, 0)
        outer_layout.setSpacing(0)

        # 1. Native Plasma 6 Breeze Header Bar (date selector, range selector, Include AFK, Edit Categories)
        self.header_bar = QFrame()
        self.header_bar.setObjectName("vwHeaderBar")
        top_bar = QHBoxLayout(self.header_bar)
        top_bar.setContentsMargins(20, 12, 20, 12)
        top_bar.setSpacing(10)

        self.prev_btn = QPushButton()
        prev_ic = _theme_icon("go-previous")
        if not prev_ic.isNull():
            self.prev_btn.setIcon(prev_ic)
            self.prev_btn.setIconSize(QSize(14, 14))
        else:
            self.prev_btn.setText("◄")
        self.prev_btn.setToolTip("Previous day (Left Arrow)")

        self.date_lbl = QLabel("Today")

        self.next_btn = QPushButton()
        next_ic = _theme_icon("go-next")
        if not next_ic.isNull():
            self.next_btn.setIcon(next_ic)
            self.next_btn.setIconSize(QSize(14, 14))
        else:
            self.next_btn.setText("►")
        self.next_btn.setToolTip("Next day (Right Arrow)")

        self.prev_btn.clicked.connect(lambda: self.step_day(-1))
        self.next_btn.clicked.connect(lambda: self.step_day(1))
        top_bar.addWidget(self.prev_btn)
        top_bar.addWidget(self.date_lbl)
        top_bar.addWidget(self.next_btn)
        top_bar.addStretch(1)

        # Breeze segmented range group (Day | 7 Days | 30 Days)
        range_group = QWidget()
        range_group_layout = QHBoxLayout(range_group)
        range_group_layout.setContentsMargins(0, 0, 0, 0)
        range_group_layout.setSpacing(0)
        self.range_btns: Dict[str, QPushButton] = {}
        for mode, text in (("day", "Day"), ("7d", "7 Days"), ("30d", "30 Days")):
            btn = QPushButton(text)
            btn.clicked.connect(lambda _checked=False, m=mode: self.set_range_mode(m))
            self.range_btns[mode] = btn
            range_group_layout.addWidget(btn)
        top_bar.addWidget(range_group)

        self.afk_btn = QPushButton("Include AFK")
        self.afk_btn.setToolTip("Toggle Include AFK (A)")
        self.afk_btn.clicked.connect(self.toggle_afk)
        top_bar.addWidget(self.afk_btn)

        self.edit_cat_btn = QPushButton("Edit Categories")
        cfg_ic = _theme_icon("configure")
        if not cfg_ic.isNull():
            self.edit_cat_btn.setIcon(cfg_ic)
            self.edit_cat_btn.setIconSize(QSize(14, 14))
        self.edit_cat_btn.setToolTip("Edit categories.json (Ctrl+E)")
        self.edit_cat_btn.clicked.connect(self.open_category_editor)
        top_bar.addWidget(self.edit_cat_btn)
        outer_layout.addWidget(self.header_bar)

        # Main content area below Breeze header bar
        content = QWidget()
        content.setObjectName("vwContent")
        self.root_layout = QVBoxLayout(content)
        self.root_layout.setContentsMargins(20, 16, 20, 14)
        self.root_layout.setSpacing(14)
        outer_layout.addWidget(content, 1)

        # Summary KPI strip (Active Time, Top Category, Top App, AFK Time)
        self.kpi_frame = QFrame()
        kpi_layout = QHBoxLayout(self.kpi_frame)
        kpi_layout.setContentsMargins(16, 12, 16, 12)
        kpi_layout.setSpacing(16)
        self.kpi_values: Dict[str, QLabel] = {}
        self.kpi_labels: Dict[str, QLabel] = {}
        self._kpi_dividers: List[QFrame] = []
        kpi_items = (
            ("active", "Active Time"),
            ("top_cat", "Top Category"),
            ("top_app", "Top App"),
            ("afk", "AFK Time"),
        )
        for idx, (key, label) in enumerate(kpi_items):
            if idx > 0:
                sep = QFrame()
                sep.setObjectName("vwKpiSep")
                sep.setFixedWidth(1)
                self._kpi_dividers.append(sep)
                kpi_layout.addWidget(sep)
            col = QVBoxLayout()
            col.setSpacing(2)
            l_lbl = QLabel(label)
            v_lbl: QLabel = _ElidedLabel("—") if key in ("top_cat", "top_app") else QLabel("—")
            self.kpi_labels[key] = l_lbl
            self.kpi_values[key] = v_lbl
            col.addWidget(l_lbl)
            col.addWidget(v_lbl)
            kpi_layout.addLayout(col, 1)
        self.root_layout.addWidget(self.kpi_frame)

        # 2. Activity Timeline Card (24h / 12h / 4h / 2h / 1h)
        self.timeline_card = QFrame()
        tl_layout = QVBoxLayout(self.timeline_card)
        tl_layout.setContentsMargins(16, 12, 16, 10)
        tl_layout.setSpacing(6)

        tl_hdr_row = QHBoxLayout()
        tl_hdr_row.setContentsMargins(0, 0, 0, 0)
        tl_hdr_row.setSpacing(6)
        self.timeline_header = QLabel("24-Hour Activity Timeline")
        tl_hdr_row.addWidget(self.timeline_header, 1)

        self.tl_pan_left_btn = QPushButton("‹")
        self.tl_pan_right_btn = QPushButton("›")
        self.tl_pan_left_btn.setToolTip("Pan timeline earlier")
        self.tl_pan_right_btn.setToolTip("Pan timeline later")
        self.tl_pan_left_btn.clicked.connect(lambda: self.timeline_widget.pan_by_fraction(-0.5))
        self.tl_pan_right_btn.clicked.connect(lambda: self.timeline_widget.pan_by_fraction(0.5))
        tl_hdr_row.addWidget(self.tl_pan_left_btn)
        tl_hdr_row.addWidget(self.tl_pan_right_btn)

        span_group = QWidget()
        span_group_layout = QHBoxLayout(span_group)
        span_group_layout.setContentsMargins(0, 0, 0, 0)
        span_group_layout.setSpacing(0)
        self.tl_span_btns: Dict[int, QPushButton] = {}
        for hrs in (1, 2, 4, 12, 24):
            btn = QPushButton(f"{hrs}h")
            btn.setToolTip(f"Show {hrs}-hour timeline window (or scroll wheel on timeline)")
            btn.clicked.connect(lambda _c=False, h=hrs: self.set_timeline_span(h))
            self.tl_span_btns[hrs] = btn
            span_group_layout.addWidget(btn)
        tl_hdr_row.addWidget(span_group)

        self.timeline_widget = ActivityTimelineWidget(self.theme)
        self.timeline_widget.categoryClicked.connect(self.toggle_category_filter)
        self.timeline_widget.viewChanged.connect(self._sync_timeline_controls)
        tl_layout.addLayout(tl_hdr_row)
        tl_layout.addWidget(self.timeline_widget)
        self.root_layout.addWidget(self.timeline_card)

        # 3. Two-Column Breakdown Grid (Left: Top Categories, Right: Top Applications)
        cols = QHBoxLayout()
        cols.setSpacing(14)

        self.cat_card = QFrame()
        cat_card_layout = QVBoxLayout(self.cat_card)
        cat_card_layout.setContentsMargins(16, 14, 16, 14)
        cat_card_layout.setSpacing(10)
        self.cat_header = QLabel("Top Categories")
        cat_card_layout.addWidget(self.cat_header)
        self.cat_scroll = QScrollArea()
        self.cat_scroll.setWidgetResizable(True)
        self.cat_scroll.setFrameShape(QFrame.Shape.NoFrame)
        self.cat_list_host = QWidget()
        self.cat_list_host.setObjectName("vwListHost")
        self.cat_list_layout = QVBoxLayout(self.cat_list_host)
        self.cat_list_layout.setContentsMargins(0, 0, 4, 0)
        self.cat_list_layout.setSpacing(4)
        self.cat_scroll.setWidget(self.cat_list_host)
        cat_card_layout.addWidget(self.cat_scroll, 1)

        self.app_card = QFrame()
        app_card_layout = QVBoxLayout(self.app_card)
        app_card_layout.setContentsMargins(16, 14, 16, 14)
        app_card_layout.setSpacing(10)
        app_hdr_row = QHBoxLayout()
        self.app_header = QLabel("Top Applications")
        self.clear_filter_btn = QPushButton("Clear Filter")
        self.clear_filter_btn.clicked.connect(self.clear_category_filter)
        self.clear_filter_btn.setVisible(False)
        app_hdr_row.addWidget(self.app_header, 1)
        app_hdr_row.addWidget(self.clear_filter_btn)
        app_card_layout.addLayout(app_hdr_row)

        self.app_scroll = QScrollArea()
        self.app_scroll.setWidgetResizable(True)
        self.app_scroll.setFrameShape(QFrame.Shape.NoFrame)
        self.app_list_host = QWidget()
        self.app_list_host.setObjectName("vwListHost")
        self.app_list_layout = QVBoxLayout(self.app_list_host)
        self.app_list_layout.setContentsMargins(0, 0, 4, 0)
        self.app_list_layout.setSpacing(4)
        self.app_scroll.setWidget(self.app_list_host)
        app_card_layout.addWidget(self.app_scroll, 1)

        cols.addWidget(self.cat_card, 42)
        cols.addWidget(self.app_card, 58)
        self.root_layout.addLayout(cols, 1)

        # 4. Quiet Breeze Status Anchor (Bottom-Right)
        footer = QHBoxLayout()
        footer.setContentsMargins(2, 0, 2, 0)
        footer.addStretch(1)
        self.status_anchor = QLabel("daemon: checking · active: — · F1 shortcuts")
        footer.addWidget(self.status_anchor)
        self.root_layout.addLayout(footer)

    def _register_shortcuts(self) -> None:
        bindings = [
            ("Left", lambda: self.step_day(-1)),
            ("Right", lambda: self.step_day(1)),
            ("T", self.jump_today),
            ("1", lambda: self.set_range_mode("day")),
            ("2", lambda: self.set_range_mode("7d")),
            ("3", lambda: self.set_range_mode("30d")),
            ("A", self.toggle_afk),
            ("Ctrl+E", self.open_category_editor),
            ("Ctrl+R", self.manual_refresh),
            ("F5", self.manual_refresh),
            ("Ctrl+=", lambda: self.adjust_zoom(1)),
            ("Ctrl++", lambda: self.adjust_zoom(1)),
            ("Ctrl+-", lambda: self.adjust_zoom(-1)),
            ("Ctrl+0", self.reset_zoom),
            ("F11", self.toggle_frameless),
            ("Ctrl+Shift+F", self.toggle_frameless),
            ("F1", self.toggle_shortcuts_overlay),
            ("Escape", self.handle_escape),
            ("Ctrl+Q", self.close),
        ]
        for seq, handler in bindings:
            sc = QShortcut(QKeySequence(seq), self)
            sc.activated.connect(handler)

    def _theme(self) -> BreezeTheme:
        return self.theme

    def apply_theme(self) -> None:
        self._applying_theme = True
        try:
            t = self.theme
            pt = self.font_pt

            app = QApplication.instance()
            if isinstance(app, QApplication) and self._applied_palette_theme != t:
                self._applied_palette_theme = t
                app.setPalette(build_breeze_qpalette(t))

            # Global Breeze window, tooltip, and thin scrollbar styling
            self.setStyleSheet(
                f"QMainWindow, #vwRoot, #vwContent {{ background: {t.window_bg}; color: {t.fg}; }}"
                f"QFrame#vwHeaderBar {{ background: {t.header_bg}; border: none; border-bottom: 1px solid {t.border}; }}"
                f"QFrame#vwKpiSep {{ background: {t.view_border}; border: none; }}"
                f"QLabel {{ background: transparent; border: none; color: {t.fg}; }}"
                f"QScrollArea, #vwListHost {{ background: {t.view_bg}; border: none; }}"
                f"QToolTip {{ background: {t.tooltip_bg}; color: {t.tooltip_fg}; "
                f"border: 1px solid {t.border}; border-radius: 4px; padding: 5px 8px; }}"
                f"QScrollBar:vertical {{ background: transparent; width: 8px; margin: 2px 0; }}"
                f"QScrollBar::handle:vertical {{ background: {t.fg_inactive}; border-radius: 4px; min-height: 28px; }}"
                f"QScrollBar::handle:vertical:hover {{ background: {t.hover_ring}; }}"
                f"QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical {{ height: 0px; }}"
                f"QScrollBar::add-page:vertical, QScrollBar::sub-page:vertical {{ background: transparent; }}"
            )

            card_css = (
                f"QFrame#vwCard {{ background: {t.view_bg}; border: 1px solid {t.view_border}; border-radius: 5px; }}"
            )
            for frame in (self.kpi_frame, self.timeline_card, self.cat_card, self.app_card):
                frame.setObjectName("vwCard")
                frame.setStyleSheet(card_css)

            btn_base = (
                f"QPushButton {{ background: {t.button_bg}; color: {t.fg}; border: 1px solid {t.button_border}; "
                f"border-radius: 4px; padding: 5px 11px; }}"
                f"QPushButton:hover {{ background: {t.button_hover_bg}; border-color: {t.hover_ring}; }}"
                f"QPushButton:pressed {{ background: {t.button_pressed_bg}; }}"
                f"QPushButton:disabled {{ color: {t.fg_inactive}; background: {t.window_alt}; border-color: {t.border}; }}"
            )
            btn_active = (
                f"QPushButton {{ background: {t.selection_bg}; color: {t.selection_fg}; "
                f"border: 1px solid {t.focus_ring}; border-radius: 4px; padding: 5px 11px; font-weight: 600; }}"
                f"QPushButton:hover {{ background: {t.accent}; }}"
            )

            for btn in (self.prev_btn, self.next_btn, self.edit_cat_btn, self.clear_filter_btn):
                btn.setFont(make_ui_font(t, max(8, pt - 1)))
                btn.setStyleSheet(btn_base)
                btn.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))

            # Segmented range buttons (Day | 7 Days | 30 Days)
            range_order = ("day", "7d", "30d")
            for idx, mode in enumerate(range_order):
                btn = self.range_btns[mode]
                active = mode == self.range_mode
                btn.setFont(make_ui_font(t, max(8, pt - 1), bold=active))
                btn.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
                radius = (
                    "border-top-left-radius: 4px; border-bottom-left-radius: 4px; border-top-right-radius: 0; border-bottom-right-radius: 0;"
                    if idx == 0
                    else (
                        "border-top-right-radius: 4px; border-bottom-right-radius: 4px; border-top-left-radius: 0; border-bottom-left-radius: 0;"
                        if idx == len(range_order) - 1
                        else "border-radius: 0;"
                    )
                )
                left_border = "" if idx == 0 else "border-left: none;"
                if active:
                    btn.setStyleSheet(
                        f"QPushButton {{ background: {t.selection_bg}; color: {t.selection_fg}; "
                        f"border: 1px solid {t.focus_ring}; {radius} padding: 5px 12px; font-weight: 600; }}"
                        f"QPushButton:hover {{ background: {t.accent}; }}"
                    )
                else:
                    btn.setStyleSheet(
                        f"QPushButton {{ background: {t.button_bg}; color: {t.fg}; "
                        f"border: 1px solid {t.button_border}; {left_border} {radius} padding: 5px 12px; }}"
                        f"QPushButton:hover {{ background: {t.button_hover_bg}; border-color: {t.hover_ring}; }}"
                    )

            self.afk_btn.setFont(make_ui_font(t, max(8, pt - 1), bold=self.include_afk))
            self.afk_btn.setStyleSheet(btn_active if self.include_afk else btn_base)
            self.afk_btn.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))

            for btn in (self.tl_pan_left_btn, self.tl_pan_right_btn):
                btn.setFont(make_mono_font(t, max(8, pt - 2)))
                btn.setStyleSheet(
                    f"QPushButton {{ background: {t.button_bg}; color: {t.fg}; border: 1px solid {t.button_border}; "
                    f"border-radius: 4px; padding: 2px 7px; }}"
                    f"QPushButton:hover {{ background: {t.button_hover_bg}; border-color: {t.hover_ring}; }}"
                    f"QPushButton:disabled {{ color: {t.fg_inactive}; background: {t.view_alt}; border-color: {t.view_border}; }}"
                )
                btn.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))

            self._style_timeline_span_buttons()

            self.date_lbl.setFont(make_ui_font(t, pt + 2, bold=True))
            self.date_lbl.setStyleSheet(f"color: {t.fg}; background: transparent; padding: 0 8px;")

            for lbl in (self.timeline_header, self.cat_header, self.app_header):
                lbl.setFont(make_ui_font(t, pt, bold=True))
                lbl.setStyleSheet(f"color: {t.fg}; background: transparent; border: none;")

            for key, lbl in self.kpi_labels.items():
                lbl.setFont(make_ui_font(t, max(8, pt - 2)))
                lbl.setStyleSheet(f"color: {t.fg_inactive}; background: transparent; border: none;")
            for key, val in self.kpi_values.items():
                val.setFont(make_mono_font(t, pt + 4, bold=True))
                accent_col = t.accent_text if key == "active" else t.fg
                val.setStyleSheet(f"color: {accent_col}; background: transparent; border: none;")
                if isinstance(val, _ElidedLabel):
                    val.set_text_color(accent_col)

            self.status_anchor.setFont(make_mono_font(t, max(8, pt - 2)))
            self.status_anchor.setStyleSheet(f"color: {t.fg_inactive}; background: transparent;")
        finally:
            self._applying_theme = False

    def _style_timeline_span_buttons(self) -> None:
        t = self.theme
        pt = self.font_pt
        cur_span = self.timeline_widget.span_hours()
        span_order = (1, 2, 4, 12, 24)
        for idx, hrs in enumerate(span_order):
            btn = self.tl_span_btns[hrs]
            active = hrs == cur_span
            btn.setFont(make_mono_font(t, max(8, pt - 2), bold=active))
            btn.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
            radius = (
                "border-top-left-radius: 4px; border-bottom-left-radius: 4px; border-top-right-radius: 0; border-bottom-right-radius: 0;"
                if idx == 0
                else (
                    "border-top-right-radius: 4px; border-bottom-right-radius: 4px; border-top-left-radius: 0; border-bottom-left-radius: 0;"
                    if idx == len(span_order) - 1
                    else "border-radius: 0;"
                )
            )
            left_border = "" if idx == 0 else "border-left: none;"
            if active:
                btn.setStyleSheet(
                    f"QPushButton {{ background: {t.selection_bg}; color: {t.selection_fg}; "
                    f"border: 1px solid {t.focus_ring}; {radius} padding: 2px 8px; font-weight: 600; }}"
                    f"QPushButton:hover {{ background: {t.accent}; }}"
                )
            else:
                btn.setStyleSheet(
                    f"QPushButton {{ background: {t.button_bg}; color: {t.fg_inactive}; "
                    f"border: 1px solid {t.button_border}; {left_border} {radius} padding: 2px 8px; }}"
                    f"QPushButton:hover {{ background: {t.button_hover_bg}; color: {t.fg}; border-color: {t.hover_ring}; }}"
                )

    def _sync_timeline_controls(self) -> None:
        span_h = self.timeline_widget.span_hours()
        if span_h >= 24:
            self.timeline_header.setText("24-Hour Activity Timeline")
        else:
            s_sec, e_sec = self.timeline_widget.view_window_bounds()
            sh, sm = divmod(int(round(s_sec)) // 60, 60)
            eh, em = divmod(int(round(e_sec)) // 60, 60)
            self.timeline_header.setText(
                f"Activity Timeline · {span_h}h ({sh:02d}:{sm:02d}–{eh:02d}:{em:02d})"
            )
        can_left, can_right = self.timeline_widget.can_pan()
        self.tl_pan_left_btn.setVisible(span_h < 24)
        self.tl_pan_right_btn.setVisible(span_h < 24)
        self.tl_pan_left_btn.setEnabled(can_left)
        self.tl_pan_right_btn.setEnabled(can_right)
        self._style_timeline_span_buttons()

    def set_timeline_span(self, hours: int) -> None:
        self.timeline_widget.set_span_hours(hours)

    def _clear_layout(self, layout: QVBoxLayout) -> None:
        while layout.count():
            item = layout.takeAt(0)
            w = item.widget()
            if w is not None:
                w.deleteLater()

    def _format_anchor_label(self) -> str:
        today = datetime.now().date()
        d = self.anchor_date.date()
        if self.range_mode == "7d":
            start_d = d - timedelta(days=6)
            prefix = "Last 7 Days" if d == today else "7 Days"
            return f"{prefix} · {start_d.strftime('%b %d')} – {d.strftime('%b %d')}"
        if self.range_mode == "30d":
            start_d = d - timedelta(days=29)
            prefix = "Last 30 Days" if d == today else "30 Days"
            return f"{prefix} · {start_d.strftime('%b %d')} – {d.strftime('%b %d')}"
        formatted = d.strftime("%a, %b %d")
        if d == today:
            return f"Today · {formatted}"
        if d == today - timedelta(days=1):
            return f"Yesterday · {formatted}"
        return formatted

    def refresh_data(self) -> None:
        cat_scroll_val = self.cat_scroll.verticalScrollBar().value()
        app_scroll_val = self.app_scroll.verticalScrollBar().value()

        self.categorizer.reload_if_changed()
        latest = self.db.latest_event()
        self._last_event_marker = (latest.id, latest.end_ts) if latest is not None else None

        start_ts, end_ts = date_range_bounds(self.anchor_date, self.range_mode)
        events = self.db.query_events(start_ts, end_ts)
        snap = compute_analytics(
            events=events,
            categorizer=self.categorizer,
            include_afk=self.include_afk,
            category_filter=self.selected_category,
        )

        # Always compute timeline for the anchored day
        day_start_ts, day_end_ts = date_range_bounds(self.anchor_date, "day")
        day_events = events if self.range_mode == "day" else self.db.query_events(day_start_ts, day_end_ts)
        day_snap = (
            snap
            if self.range_mode == "day"
            else compute_analytics(day_events, self.categorizer, include_afk=True)
        )

        self.date_lbl.setText(self._format_anchor_label())
        self.next_btn.setEnabled(self.anchor_date.date() < datetime.now().date())
        self.kpi_values["active"].setText(format_duration(snap.active_seconds))
        self.kpi_values["top_cat"].setText(snap.top_category)
        self.kpi_values["top_app"].setText(snap.top_app)
        self.kpi_values["afk"].setText(format_duration(snap.afk_seconds))

        t = self.theme
        self.timeline_widget.set_data(
            day_snap.timeline,
            day_start_ts,
            t,
            self.font_pt,
            selected_category=self.selected_category,
        )

        # Left column: Top Categories
        self._clear_layout(self.cat_list_layout)
        if not snap.categories:
            empty = QLabel("No activity recorded for this range.")
            empty.setFont(make_ui_font(t, self.font_pt - 1))
            empty.setStyleSheet(f"color: {t.fg_inactive}; background: transparent; padding: 12px;")
            self.cat_list_layout.addWidget(empty)
        else:
            for cat in snap.categories:
                row = ProgressRowButton(
                    label=cat.category,
                    duration_text=format_duration(cat.duration),
                    percent=cat.percentage,
                    bar_color=cat.color,
                    theme=t,
                    font_pt=self.font_pt,
                    selected=(self.selected_category == cat.category),
                )
                row.clicked.connect(lambda _c=False, name=cat.category: self.toggle_category_filter(name))
                self.cat_list_layout.addWidget(row)
        self.cat_list_layout.addStretch(1)

        # Right column: Top Applications (Expandable inline window_title breakdown)
        self.clear_filter_btn.setVisible(self.selected_category is not None)
        self.app_header.setText(
            f"Top Applications · {self.selected_category}"
            if self.selected_category
            else "Top Applications"
        )
        self._clear_layout(self.app_list_layout)
        if not snap.apps:
            empty = QLabel("No applications match the current view.")
            empty.setFont(make_ui_font(t, self.font_pt - 1))
            empty.setStyleSheet(f"color: {t.fg_inactive}; background: transparent; padding: 12px;")
            self.app_list_layout.addWidget(empty)
        else:
            for app in snap.apps:
                is_expanded = app.app_binary in self.expanded_apps
                row = ProgressRowButton(
                    label=app.app_binary,
                    duration_text=format_duration(app.duration),
                    percent=app.percentage,
                    bar_color=app.color,
                    theme=t,
                    font_pt=self.font_pt,
                    expandable=len(app.titles) > 0,
                    expanded=is_expanded,
                )
                row.clicked.connect(lambda _c=False, name=app.app_binary: self.toggle_app_expand(name))
                self.app_list_layout.addWidget(row)

                if is_expanded and app.titles:
                    sub_box = QFrame()
                    sub_box.setObjectName("vwSubBox")
                    sub_box.setStyleSheet(
                        f"QFrame#vwSubBox {{ background: {t.view_alt}; border: 1px solid {t.view_border}; border-radius: 4px; }}"
                    )
                    sub_layout = QVBoxLayout(sub_box)
                    sub_layout.setContentsMargins(14, 6, 12, 8)
                    sub_layout.setSpacing(4)
                    for item in app.titles[:15]:
                        line = QHBoxLayout()
                        t_lbl = _ElidedLabel(item.window_title)
                        t_lbl.setFont(make_ui_font(t, max(8, self.font_pt - 2)))
                        t_lbl.set_text_color(t.fg)
                        t_lbl.setStyleSheet("background: transparent;")
                        d_lbl = QLabel(f"{format_duration(item.duration)} · {item.percentage:4.1f}%")
                        d_lbl.setFont(make_mono_font(t, max(8, self.font_pt - 2)))
                        d_lbl.setStyleSheet(f"color: {t.fg_inactive}; background: transparent;")
                        line.addWidget(t_lbl, 1)
                        line.addWidget(d_lbl, 0)
                        sub_layout.addLayout(line)
                    if len(app.titles) > 15:
                        more_lbl = QLabel(f"+{len(app.titles) - 15} more window titles")
                        more_lbl.setFont(make_mono_font(t, max(8, self.font_pt - 2)))
                        more_lbl.setStyleSheet(f"color: {t.fg_inactive}; background: transparent;")
                        sub_layout.addWidget(more_lbl)
                    self.app_list_layout.addWidget(sub_box)
        self.app_list_layout.addStretch(1)

        QTimer.singleShot(0, lambda: self._restore_scroll(cat_scroll_val, app_scroll_val))
        self._update_status_anchor()

    def _restore_scroll(self, cat_val: int, app_val: int) -> None:
        self.cat_scroll.verticalScrollBar().setValue(cat_val)
        self.app_scroll.verticalScrollBar().setValue(app_val)

    def _update_status_anchor(self) -> None:
        status = read_daemon_status()
        state = "running" if status["running"] else "stopped"
        active = status["active_app"] if status["running"] else "idle"
        self.status_anchor.setText(f"daemon: {state} · active: {active} · Breeze · F1 shortcuts")

    def _on_background_tick(self) -> None:
        if self.reload_breeze_theme(force=False):
            return
        now_dt = datetime.now()
        now_date = now_dt.date()
        rolled_over = now_date > self._last_tick_date
        if rolled_over and self.anchor_date.date() == self._last_tick_date:
            self.anchor_date = now_dt
        self._last_tick_date = now_date

        cat_changed = self.categorizer.reload_if_changed()
        is_current_range = self.anchor_date.date() >= now_date
        if cat_changed or (rolled_over and is_current_range):
            self.refresh_data()
            return

        if is_current_range and QApplication.activeModalWidget() is None:
            latest = self.db.latest_event()
            marker = (latest.id, latest.end_ts) if latest is not None else None
            if marker != self._last_event_marker:
                self.refresh_data()
                return

        self._update_status_anchor()

    # --- Actions & Keyboard Handlers ---
    def manual_refresh(self) -> None:
        if not self.reload_breeze_theme(force=True):
            self.refresh_data()

    def step_day(self, delta: int) -> None:
        today = datetime.now().date()
        target = (self.anchor_date + timedelta(days=delta)).date()
        if target > today:
            self.anchor_date = datetime.now()
        else:
            self.anchor_date = self.anchor_date + timedelta(days=delta)
        self.refresh_data()

    def jump_today(self) -> None:
        self.anchor_date = datetime.now()
        self.refresh_data()

    def set_range_mode(self, mode: str) -> None:
        self.range_mode = mode
        self.apply_theme()
        self.refresh_data()

    def toggle_afk(self) -> None:
        self.include_afk = not self.include_afk
        self.apply_theme()
        self.refresh_data()

    def toggle_category_filter(self, category: str) -> None:
        self.selected_category = None if self.selected_category == category else category
        self.refresh_data()

    def clear_category_filter(self) -> None:
        self.selected_category = None
        self.refresh_data()

    def toggle_app_expand(self, app_binary: str) -> None:
        if app_binary in self.expanded_apps:
            self.expanded_apps.remove(app_binary)
        else:
            self.expanded_apps.add(app_binary)
        self.refresh_data()

    def adjust_zoom(self, delta: int) -> None:
        self.font_pt = max(8, min(48, self.font_pt + delta))
        self.apply_theme()
        self.refresh_data()

    def reset_zoom(self) -> None:
        self.font_pt = max(9, self.theme.ui_font_pt)
        self.apply_theme()
        self.refresh_data()

    def open_category_editor(self) -> None:
        dlg = CategoryEditorDialog(self.categorizer, self.theme, self.font_pt, self)
        if dlg.exec() == QDialog.DialogCode.Accepted:
            self.refresh_data()

    def toggle_shortcuts_overlay(self) -> None:
        if self._shortcuts_dialog is not None and self._shortcuts_dialog.isVisible():
            self._shortcuts_dialog.close()
            self._shortcuts_dialog = None
            return
        self._shortcuts_dialog = ShortcutsOverlay(self.theme, self.font_pt, self)
        self._shortcuts_dialog.show()

    def toggle_frameless(self) -> None:
        self.frameless = not self.frameless
        geom = self.geometry()
        self.setWindowFlag(Qt.WindowType.FramelessWindowHint, self.frameless)
        self.resize(geom.size())
        self.show()

    def handle_escape(self) -> None:
        if self._shortcuts_dialog is not None and self._shortcuts_dialog.isVisible():
            self._shortcuts_dialog.close()
            self._shortcuts_dialog = None
            return
        if self.selected_category is not None:
            self.selected_category = None
            self.refresh_data()
            return
        if self.expanded_apps:
            self.expanded_apps.clear()
            self.refresh_data()
            return
        self.close()

    # --- Frameless Window Alt+Drag Move & 8px Edge Resize ---
    def _edges_at(self, pos: QPoint) -> Qt.Edge:
        edges = Qt.Edge(0)
        m = self.EDGE_MARGIN
        if pos.x() <= m:
            edges |= Qt.Edge.LeftEdge
        elif pos.x() >= self.width() - m:
            edges |= Qt.Edge.RightEdge
        if pos.y() <= m:
            edges |= Qt.Edge.TopEdge
        elif pos.y() >= self.height() - m:
            edges |= Qt.Edge.BottomEdge
        return edges

    def mousePressEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        if self.frameless and event.button() == Qt.MouseButton.LeftButton:
            pos = event.position().toPoint()
            edges = self._edges_at(pos)
            handle = self.windowHandle()
            if edges and handle is not None:
                handle.startSystemResize(edges)
                return
            if event.modifiers() & Qt.KeyboardModifier.AltModifier:
                if handle is not None:
                    handle.startSystemMove()
                else:
                    self._drag_pos = event.globalPosition().toPoint() - self.frameGeometry().topLeft()
                return
        super().mousePressEvent(event)

    def mouseMoveEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        if self.frameless and self._drag_pos is not None:
            self.move(event.globalPosition().toPoint() - self._drag_pos)
            return
        super().mouseMoveEvent(event)

    def mouseReleaseEvent(self, event: QMouseEvent) -> None:  # noqa: N802
        self._drag_pos = None
        super().mouseReleaseEvent(event)


def _select_breeze_style(app: QApplication) -> None:
    """Prefer native KDE Breeze QStyle when available, otherwise Fusion with Breeze QPalette."""
    available = {k.lower(): k for k in QStyleFactory.keys()}
    if "breeze" in available:
        app.setStyle(available["breeze"])
    elif "fusion" in available:
        app.setStyle(available["fusion"])


def main() -> None:
    parser = argparse.ArgumentParser(description="VibeWatch native PyQt6 Activity & Screen-Time Dashboard.")
    parser.add_argument("--install", action="store_true", help="Install systemd --user service & .desktop launcher.")
    parser.add_argument("--db", type=Path, default=DEFAULT_DB_PATH, help="Custom SQLite database path.")
    args = parser.parse_args()

    if args.install:
        import setup as vw_setup
        vw_setup.install_all()
        return

    app = QApplication(sys.argv)
    app.setApplicationName("VibeWatch")
    app.setDesktopFileName("vibewatch")
    _select_breeze_style(app)
    window = VibeWatchWindow(db_path=args.db)
    window.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
