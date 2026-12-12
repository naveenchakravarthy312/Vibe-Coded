"""VibeMail theme, typography, and zero-chrome QSS engine.

Strictly implements the Vibe-Coding Desktop Design System (Linux):
- Zero Chrome: no native menu bars, toolbars, borders, bevels, splitter handles, or drop-shadows.
- Pure Flat Charcoal Canvas (#141414 dark / #f2f2f0 light).
- Muted Slate Selection (#323842 / #ffffff).
- Whisper-Quiet Telemetry (#585858 dark / #888888 light).
- 24px viewport margin and 24px pane gutter.
- 2px crisp solid caret with 1000ms blink cycle (500ms on / 500ms off).
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Dict, List

from PyQt6.QtGui import QColor, QFont, QFontDatabase, QPalette
from PyQt6.QtWidgets import QApplication

PALETTE_DARK: Dict[str, str] = {
    "canvas": "#141414",       # Matte Dark Canvas (100% flat charcoal, zero borders)
    "fg": "#e0e0e0",           # Soft Off-White Foreground (high legibility, no glare)
    "sel_bg": "#323842",       # Muted Slate Selection background
    "sel_fg": "#ffffff",       # Muted Slate Selection text
    "meta": "#585858",         # Whisper-Quiet Metadata (bottom-right counters/status)
    "active": "#e0e0e0",       # Crisp active element / input state
    "match_bg": "#242932",     # Inactive find/replace match highlight
}

PALETTE_LIGHT: Dict[str, str] = {
    "canvas": "#f2f2f0",       # Warm, soft off-white surface
    "fg": "#1e1e1e",           # Deep charcoal text
    "sel_bg": "#323842",       # Slate selection background
    "sel_fg": "#ffffff",       # White selection text
    "meta": "#888888",         # Soft gray metadata
    "active": "#141414",       # Crisp dark active state
    "match_bg": "#dcdcdc",     # Inactive find match highlight
}

PREFERRED_MONO_FONTS: List[str] = [
    "JetBrains Mono",
    "Fira Code",
    "Cascadia Code",
    "Iosevka",
    "Source Code Pro",
    "Ubuntu Mono",
    "DejaVu Sans Mono",
    "monospace",
]

PREFERRED_SANS_FONTS: List[str] = [
    "Roboto",
    "Inter",
    "Cantarell",
    "Ubuntu",
    "Noto Sans",
    "DejaVu Sans",
    "sans-serif",
]

DEFAULT_FONT_PT = 13
MIN_FONT_PT = 8
MAX_FONT_PT = 48
VIEWPORT_MARGIN_PX = 24
PANE_GUTTER_PX = 24
EDGE_RESIZE_MARGIN_PX = 8
CARET_WIDTH_PX = 2
CARET_BLINK_MS = 1000


def detect_font_family(candidates: List[str], fallback: str) -> str:
    """Probe installed system fonts and return the highest-priority match."""
    installed = {name.lower(): name for name in QFontDatabase.families()}
    for candidate in candidates:
        matched = installed.get(candidate.lower())
        if matched:
            return matched
    return fallback


@dataclass
class ThemeState:
    dark_mode: bool = True
    use_mono: bool = True
    font_size_pt: int = DEFAULT_FONT_PT
    mono_family: str = "JetBrains Mono"
    sans_family: str = "Roboto"

    @property
    def palette(self) -> Dict[str, str]:
        return PALETTE_DARK if self.dark_mode else PALETTE_LIGHT

    @property
    def active_family(self) -> str:
        return self.mono_family if self.use_mono else self.sans_family

    def active_font(self, delta_pt: int = 0, bold: bool = False) -> QFont:
        size = max(MIN_FONT_PT, min(MAX_FONT_PT, self.font_size_pt + delta_pt))
        font = QFont(self.active_family, size)
        if bold:
            font.setWeight(QFont.Weight.DemiBold)
        else:
            font.setWeight(QFont.Weight.Normal)
        font.setStyleStrategy(QFont.StyleStrategy.PreferAntialias)
        return font


class ThemeManager:
    """Manages dark/light palette, font probing, dynamic scaling, and zero-chrome QSS."""

    def __init__(self) -> None:
        self.state = ThemeState(
            dark_mode=True,
            use_mono=True,
            font_size_pt=DEFAULT_FONT_PT,
            mono_family=detect_font_family(PREFERRED_MONO_FONTS, "monospace"),
            sans_family=detect_font_family(PREFERRED_SANS_FONTS, "sans-serif"),
        )

    @property
    def palette(self) -> Dict[str, str]:
        return self.state.palette

    def toggle_theme(self) -> bool:
        self.state.dark_mode = not self.state.dark_mode
        return self.state.dark_mode

    def toggle_font_family(self) -> str:
        self.state.use_mono = not self.state.use_mono
        return self.state.active_family

    def adjust_font_size(self, delta: int) -> int:
        next_size = max(MIN_FONT_PT, min(MAX_FONT_PT, self.state.font_size_pt + delta))
        self.state.font_size_pt = next_size
        return next_size

    def reset_font_size(self) -> int:
        self.state.font_size_pt = DEFAULT_FONT_PT
        return self.state.font_size_pt

    def build_qpalette(self) -> QPalette:
        p = self.palette
        qpal = QPalette()
        canvas = QColor(p["canvas"])
        fg = QColor(p["fg"])
        sel_bg = QColor(p["sel_bg"])
        sel_fg = QColor(p["sel_fg"])
        meta = QColor(p["meta"])

        qpal.setColor(QPalette.ColorRole.Window, canvas)
        qpal.setColor(QPalette.ColorRole.WindowText, fg)
        qpal.setColor(QPalette.ColorRole.Base, canvas)
        qpal.setColor(QPalette.ColorRole.AlternateBase, canvas)
        qpal.setColor(QPalette.ColorRole.Text, fg)
        qpal.setColor(QPalette.ColorRole.Button, canvas)
        qpal.setColor(QPalette.ColorRole.ButtonText, fg)
        qpal.setColor(QPalette.ColorRole.Highlight, sel_bg)
        qpal.setColor(QPalette.ColorRole.HighlightedText, sel_fg)
        qpal.setColor(QPalette.ColorRole.PlaceholderText, meta)
        qpal.setColor(QPalette.ColorRole.Link, fg)
        return qpal

    def build_stylesheet(self) -> str:
        p = self.palette
        family = self.state.active_family.replace('"', "")
        pt = self.state.font_size_pt
        hint_pt = max(6, pt - 4)
        meta_pt = max(7, pt - 3)
        small_pt = max(MIN_FONT_PT, pt - 1)

        return f"""
        * {{
            background-color: {p['canvas']};
            color: {p['fg']};
            font-family: "{family}";
            font-size: {pt}pt;
            border: none;
            outline: none;
            selection-background-color: {p['sel_bg']};
            selection-color: {p['sel_fg']};
        }}

        QMainWindow, QWidget {{
            background-color: {p['canvas']};
            color: {p['fg']};
            border: none;
        }}

        QListWidget {{
            background-color: {p['canvas']};
            border: none;
            padding: 0px;
            margin: 0px;
        }}

        QListWidget::item {{
            background-color: {p['canvas']};
            color: {p['fg']};
            border: none;
            padding: 10px 12px;
            margin: 0px;
        }}

        QListWidget::item:selected {{
            background-color: {p['sel_bg']};
            color: {p['sel_fg']};
        }}

        QListWidget::item:hover:!selected {{
            background-color: {p['match_bg']};
        }}

        QPlainTextEdit, QTextEdit, QLineEdit {{
            background-color: {p['canvas']};
            color: {p['fg']};
            border: none;
            padding: 0px;
            selection-background-color: {p['sel_bg']};
            selection-color: {p['sel_fg']};
        }}

        QLineEdit#InlineField {{
            background-color: {p['canvas']};
            color: {p['active']};
            padding: 4px 0px;
        }}

        QLineEdit#SearchInput {{
            background-color: {p['match_bg']};
            color: {p['active']};
            padding: 6px 10px;
            font-size: {small_pt}pt;
        }}

        QLabel#HintLabel {{
            color: {p['meta']};
            font-size: {hint_pt}pt;
            background: transparent;
        }}

        QLabel#MetaLabel {{
            color: {p['meta']};
            font-size: {meta_pt}pt;
            background: transparent;
        }}

        QLabel#HeaderMeta {{
            color: {p['meta']};
            font-size: {small_pt}pt;
            background: transparent;
        }}

        QLabel#SubjectLabel {{
            color: {p['active']};
            font-size: {min(MAX_FONT_PT, pt + 3)}pt;
            font-weight: 600;
            background: transparent;
        }}

        QCheckBox {{
            spacing: 8px;
            background: transparent;
            color: {p['fg']};
        }}

        QCheckBox::indicator {{
            width: 14px;
            height: 14px;
            border: 1px solid {p['meta']};
            background-color: {p['canvas']};
        }}

        QCheckBox::indicator:hover {{
            border: 1px solid {p['active']};
        }}

        QCheckBox::indicator:checked {{
            background-color: {p['active']};
            border: 1px solid {p['active']};
        }}

        QScrollBar:vertical {{
            background: {p['canvas']};
            width: 4px;
            margin: 0px;
            border: none;
        }}

        QScrollBar::handle:vertical {{
            background: {p['match_bg']};
            min-height: 24px;
            border: none;
        }}

        QScrollBar::handle:vertical:hover {{
            background: {p['meta']};
        }}

        QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical,
        QScrollBar::add-page:vertical, QScrollBar::sub-page:vertical {{
            height: 0px;
            background: none;
            border: none;
        }}

        QScrollBar:horizontal {{
            height: 0px;
            background: none;
        }}
        """

    def apply(self, app: QApplication) -> None:
        app.setCursorFlashTime(CARET_BLINK_MS)
        app.setPalette(self.build_qpalette())
        app.setFont(self.state.active_font())
        app.setStyleSheet(self.build_stylesheet())
