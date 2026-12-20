"""Collapsible Live Log Drawer widget with Copy, Save, Stop, and Busy indicator."""

from __future__ import annotations

import os
from datetime import datetime
from pathlib import Path

from PyQt6.QtCore import pyqtSignal
from PyQt6.QtGui import QTextCursor
from PyQt6.QtWidgets import (
    QApplication,
    QFrame,
    QHBoxLayout,
    QLabel,
    QPlainTextEdit,
    QProgressBar,
    QPushButton,
    QVBoxLayout,
)

from core.system_info import get_desktop_dir
from ui.theme import PRIMARY_ACCENT, STATUS_AMBER, STATUS_GREEN, STATUS_RED, TEXT_MUTED, TEXT_PRIMARY

_LEVEL_COLORS = {
    "INFO": PRIMARY_ACCENT,
    "CMD": "#C678DD",
    "OUT": TEXT_PRIMARY,
    "OK": STATUS_GREEN,
    "WARN": STATUS_AMBER,
    "ERR": STATUS_RED,
}


class LogDrawer(QFrame):
    """Toggleable bottom console pane streaming real-time command output."""

    stop_requested = pyqtSignal()

    def __init__(self, parent=None):
        super().__init__(parent)
        self.setObjectName("LogDrawer")
        self._expanded = True
        self._build_ui()

    def _build_ui(self) -> None:
        root = QVBoxLayout(self)
        root.setContentsMargins(10, 6, 10, 8)
        root.setSpacing(6)

        header = QHBoxLayout()
        header.setSpacing(8)

        self.btn_toggle = QPushButton("▼ Live Console")
        self.btn_toggle.setObjectName("SmallButton")
        self.btn_toggle.setStyleSheet("font-weight: 600;")
        self.btn_toggle.clicked.connect(self.toggle_expanded)
        header.addWidget(self.btn_toggle)

        self.lbl_status = QLabel("Ready")
        self.lbl_status.setObjectName("MutedLabel")
        header.addWidget(self.lbl_status, 1)

        self.btn_stop = QPushButton("Stop Task")
        self.btn_stop.setObjectName("SmallDanger")
        self.btn_stop.setVisible(False)
        self.btn_stop.setToolTip("Cancel running background commands")
        self.btn_stop.clicked.connect(self.stop_requested.emit)
        header.addWidget(self.btn_stop)

        self.btn_copy = QPushButton("Copy")
        self.btn_copy.setObjectName("SmallButton")
        self.btn_copy.setToolTip("Copy console log to clipboard")
        self.btn_copy.clicked.connect(self._on_copy)
        header.addWidget(self.btn_copy)

        self.btn_save = QPushButton("Save Log")
        self.btn_save.setObjectName("SmallButton")
        self.btn_save.setToolTip("Save console log to Desktop")
        self.btn_save.clicked.connect(self._on_save)
        header.addWidget(self.btn_save)

        self.btn_clear = QPushButton("Clear")
        self.btn_clear.setObjectName("SmallButton")
        self.btn_clear.clicked.connect(self.clear)
        header.addWidget(self.btn_clear)

        root.addLayout(header)

        self.busy_bar = QProgressBar()
        self.busy_bar.setObjectName("BusyBar")
        self.busy_bar.setRange(0, 0)
        self.busy_bar.setTextVisible(False)
        self.busy_bar.setVisible(False)
        root.addWidget(self.busy_bar)

        self.console = QPlainTextEdit()
        self.console.setObjectName("LogConsole")
        self.console.setReadOnly(True)
        self.console.setMaximumBlockCount(3000)
        self.console.setMinimumHeight(110)
        self.console.setMaximumHeight(155)
        root.addWidget(self.console)

    def set_busy(self, busy: bool) -> None:
        """Toggle the thin busy bar and Stop Task button."""
        self.busy_bar.setVisible(busy)
        self.btn_stop.setVisible(busy)

    def toggle_expanded(self) -> None:
        """Expand or collapse the live console drawer."""
        self._expanded = not self._expanded
        self.console.setVisible(self._expanded)
        self.btn_toggle.setText("▼ Live Console" if self._expanded else "▲ Live Console")

    def set_expanded(self, expanded: bool) -> None:
        """Explicitly set expanded state."""
        if self._expanded != expanded:
            self.toggle_expanded()

    def set_status(self, text: str) -> None:
        """Update the compact status label in the drawer header."""
        self.lbl_status.setText(text)

    def append_log(self, level: str, message: str) -> None:
        """Append a timestamped, color-coded line to the console."""
        ts = datetime.now().strftime("%H:%M:%S")
        color = _LEVEL_COLORS.get(level.upper(), TEXT_PRIMARY)
        escaped = (
            message.replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
        )
        html = (
            f'<span style="color:{TEXT_MUTED};">[{ts}]</span> '
            f'<span style="color:{color}; font-weight:600;">[{level}]</span> '
            f'<span style="color:{color};">{escaped}</span>'
        )
        self.console.appendHtml(html)
        cursor = self.console.textCursor()
        cursor.movePosition(QTextCursor.MoveOperation.End)
        self.console.setTextCursor(cursor)

    def _on_copy(self) -> None:
        clipboard = QApplication.clipboard()
        if clipboard is not None:
            clipboard.setText(self.console.toPlainText())
            self.set_status("Copied console log to clipboard.")

    def _on_save(self) -> None:
        ts = datetime.now().strftime("%Y%m%d-%H%M%S")
        out_dir = get_desktop_dir()
        out_path = out_dir / f"WinFix-Console-{ts}.log"
        try:
            out_path.write_text(self.console.toPlainText(), encoding="utf-8")
            self.append_log("OK", f"Saved console log to {out_path}")
            self.set_status(f"Saved log to {out_path.name}")
        except OSError as exc:
            self.append_log("ERR", f"Could not save log: {exc}")

    def clear(self) -> None:
        """Clear all console output."""
        self.console.clear()
