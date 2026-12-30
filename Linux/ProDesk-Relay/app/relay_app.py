#!/usr/bin/env python3
"""
ProDesk Relay Desktop App — matte-dark Quick-Share popup & tray companion
for Linux (KDE Wayland / X11) and macOS.

Automatically detects what is on your clipboard (text, URLs, YouTube links,
screenshots/images, or copied files from Dolphin/Nautilus/Finder) and lets you
send it to any LAN device in one keyboard shortcut.

Usage:
    relay_app.py                    # smart launch: popup if no tray running, else wake tray
    relay_app.py --popup [files...] # open Quick-Share popup (instant via QLocalSocket if tray active)
    relay_app.py --tray             # run system tray / menu-bar icon + background SSE listener
    relay_app.py --send-cli <dev>   # headless: auto-detect clipboard/files and send immediately
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import platform
import secrets
import sys
import tempfile
import threading
import time
from pathlib import Path
from typing import Any

APP_DIR = Path(__file__).resolve().parent
AGENT_DIR = APP_DIR.parent / "agent"
for _p in (str(APP_DIR), str(AGENT_DIR)):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import clipboard_detect as cd  # noqa: E402
import relay_agent as agent  # noqa: E402

try:
    from PyQt6.QtCore import QEvent, QMimeData, QObject, QPoint, Qt, QTimer, QUrl, pyqtSignal
    from PyQt6.QtGui import QAction, QColor, QCursor, QFont, QFontDatabase, QIcon, QKeyEvent, QPixmap
    from PyQt6.QtNetwork import QLocalServer, QLocalSocket
    from PyQt6.QtWidgets import (
        QApplication,
        QFileDialog,
        QFrame,
        QHBoxLayout,
        QLabel,
        QLineEdit,
        QMenu,
        QPushButton,
        QScrollArea,
        QSystemTrayIcon,
        QVBoxLayout,
        QWidget,
    )
    HAS_PYQT6 = True
except ImportError:
    HAS_PYQT6 = False

DEFAULT_DEVICES: list[dict[str, Any]] = [
    {"id": "shared", "name": "Any / Shared", "is_shared": True, "can_wake": False, "online": None, "unread_count": 0},
    {"id": "hphouse", "name": "hphouse", "is_shared": False, "can_wake": True, "online": None, "unread_count": 0},
    {"id": "macbook-air", "name": "MacBook Air", "is_shared": False, "can_wake": False, "online": None, "unread_count": 0},
    {"id": "redmi-note-13", "name": "Redmi Note 13", "is_shared": False, "can_wake": False, "online": None, "unread_count": 0},
    {"id": "samsung-galaxy-a56", "name": "Samsung Galaxy A56", "is_shared": False, "can_wake": False, "online": None, "unread_count": 0},
    {"id": "lenovo-idea-tab", "name": "Lenovo Idea Tab", "is_shared": False, "can_wake": False, "online": None, "unread_count": 0},
]

PALETTE_DARK = {
    "canvas": "#141414",
    "surface": "#1b1b1d",
    "surface_alt": "#242428",
    "border": "#2c2c30",
    "border_strong": "#3c3c44",
    "fg": "#e0e0e0",
    "fg_dim": "#8e8e93",
    "meta": "#585858",
    "sel_bg": "#28303b",
    "accent": "#88c0d0",
    "ok": "#98c379",
    "err": "#e06c75",
    "warn": "#c99b4f",
}

PALETTE_LIGHT = {
    "canvas": "#f2f2f0",
    "surface": "#ffffff",
    "surface_alt": "#e9e9e5",
    "border": "#d6d6d0",
    "border_strong": "#bebeb6",
    "fg": "#1e1e1e",
    "fg_dim": "#5f5f5a",
    "meta": "#888888",
    "sel_bg": "#dde5ed",
    "accent": "#28798d",
    "ok": "#2f7d32",
    "err": "#c53b44",
    "warn": "#9a6b16",
}

PREFERRED_MONO_FONTS = [
    "JetBrains Mono",
    "Fira Code",
    "Cascadia Code",
    "Iosevka",
    "Source Code Pro",
    "Ubuntu Mono",
    "DejaVu Sans Mono",
    "Menlo",
    "monospace",
]

PREFERRED_SANS_FONTS = [
    "Roboto",
    "Inter",
    "SF Pro Text",
    "Cantarell",
    "Ubuntu",
    "Noto Sans",
    "DejaVu Sans",
    "sans-serif",
]


def socket_name() -> str:
    uid = os.getuid() if hasattr(os, "getuid") else "user"
    return f"prodesk-relay-app-{uid}"


def send_payload_to_device(
    client: agent.RelayClient,
    sender_device: str,
    target_device: str,
    payload: cd.ClipboardPayload,
    note: str = "",
) -> str:
    """Send a detected ClipboardPayload (text/URL/image/files) to the Relay server."""
    if payload.is_empty:
        raise ValueError("Nothing to send (clipboard is empty).")

    caption = note.strip()
    if payload.kind == "files":
        sent_names: list[str] = []
        for idx, fpath in enumerate(payload.file_paths):
            item_note = caption if idx == 0 else ""
            item = client.send_file(target_device, fpath, sender_device, note=item_note)
            sent_names.append(str(item.get("file_name") or fpath.name))
        if len(sent_names) == 1:
            return f"Sent file {sent_names[0]} → {target_device}"
        return f"Sent {len(sent_names)} files → {target_device}"

    if payload.kind == "image":
        stamp = time.strftime("%Y%m%d-%H%M%S")
        fd, tmp_name = tempfile.mkstemp(prefix=f"clip-{stamp}-", suffix=payload.image_ext)
        os.close(fd)
        tmp_path = Path(tmp_name)
        try:
            tmp_path.write_bytes(payload.image_bytes)
            client.send_file(target_device, tmp_path, sender_device, note=caption)
        finally:
            try:
                tmp_path.unlink(missing_ok=True)
            except OSError:
                pass
        return f"Sent image → {target_device}"

    text = payload.text.strip()
    if caption and caption != text:
        text = f"{text}\n\n{caption}"
    item = client.send_text(target_device, text, sender_device)
    kind_label = "link" if item.get("kind") == "url" else "text"
    return f"Sent {kind_label} → {target_device}"


def pick_font(candidates: list[str]) -> str:
    if not HAS_PYQT6:
        return candidates[-1]
    families = set(QFontDatabase.families())
    for name in candidates:
        if name in families:
            return name
    return candidates[-1]


def try_wake_running_instance(explicit_paths: list[Path] | None = None) -> bool:
    sock = QLocalSocket()
    sock.connectToServer(socket_name())
    if not sock.waitForConnected(220):
        return False
    if explicit_paths:
        msg = "POPUP_FILES\t" + "\t".join(str(p.resolve()) for p in explicit_paths) + "\n"
    else:
        msg = "POPUP\n"
    sock.write(msg.encode("utf-8"))
    sock.flush()
    sock.waitForBytesWritten(300)
    sock.disconnectFromServer()
    return True


if HAS_PYQT6:
    class WorkerSignals(QObject):
        devices_loaded = pyqtSignal(list)
        send_finished = pyqtSignal(bool, str)
        wake_finished = pyqtSignal(bool, str)
        show_popup_requested = pyqtSignal(list)

    class QuickShareWindow(QWidget):
        """Frameless matte-dark keyboard-first Quick-Share popup."""

        def __init__(self, cfg: agent.AgentConfig, client: agent.RelayClient, *, standalone: bool = False) -> None:
            super().__init__()
            self.cfg = cfg
            self.client = client
            self.standalone = standalone
            self.dark_mode = True
            self.devices: list[dict[str, Any]] = list(DEFAULT_DEVICES)
            self.selected_idx = 0
            self.payload = cd.ClipboardPayload()
            self.sending = False
            self._drag_origin: QPoint | None = None
            self.signals = WorkerSignals()

            self.mono_family = pick_font(PREFERRED_MONO_FONTS)
            self.sans_family = pick_font(PREFERRED_SANS_FONTS)

            icon_path = APP_DIR / "icon.svg"
            if icon_path.is_file():
                self.setWindowIcon(QIcon(str(icon_path)))

            self.setWindowTitle("ProDesk Relay")
            self.setWindowFlags(
                Qt.WindowType.FramelessWindowHint
                | Qt.WindowType.WindowStaysOnTopHint
                | Qt.WindowType.Tool
            )
            self.setAttribute(Qt.WidgetAttribute.WA_TranslucentBackground, False)
            self.setAcceptDrops(True)
            self.setFixedWidth(480)
            self.setMinimumHeight(340)

            self._build_ui()
            self._apply_palette()

            self.signals.devices_loaded.connect(self._on_devices_loaded)
            self.signals.send_finished.connect(self._on_send_finished)
            self.signals.wake_finished.connect(self._on_wake_finished)

        def _build_ui(self) -> None:
            root = QVBoxLayout(self)
            root.setContentsMargins(20, 18, 20, 16)
            root.setSpacing(12)

            # Top header
            hdr = QHBoxLayout()
            hdr.setSpacing(8)
            self.title_lbl = QLabel("PRODESK RELAY")
            self.title_lbl.setFont(QFont(self.mono_family, 10, QFont.Weight.DemiBold))
            hdr.addWidget(self.title_lbl)

            self.sender_lbl = QLabel(f"from {self.cfg.device_name}")
            self.sender_lbl.setFont(QFont(self.mono_family, 9))
            hdr.addWidget(self.sender_lbl)
            hdr.addStretch(1)

            self.attach_btn = QPushButton("Attach")
            self.attach_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.attach_btn.clicked.connect(self._pick_files)
            hdr.addWidget(self.attach_btn)

            self.refresh_btn = QPushButton("Refresh")
            self.refresh_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.refresh_btn.clicked.connect(lambda: self.prepare_and_refresh(None))
            hdr.addWidget(self.refresh_btn)

            self.close_btn = QPushButton("×")
            self.close_btn.setFixedWidth(26)
            self.close_btn.setCursor(Qt.CursorShape.PointingHandCursor)
            self.close_btn.clicked.connect(self._dismiss)
            hdr.addWidget(self.close_btn)
            root.addLayout(hdr)

            # Detected clipboard / file preview card
            self.preview_frame = QFrame()
            self.preview_frame.setObjectName("previewCard")
            prev_layout = QHBoxLayout(self.preview_frame)
            prev_layout.setContentsMargins(12, 10, 12, 10)
            prev_layout.setSpacing(10)

            self.thumb_lbl = QLabel()
            self.thumb_lbl.setFixedSize(56, 44)
            self.thumb_lbl.setAlignment(Qt.AlignmentFlag.AlignCenter)
            self.thumb_lbl.hide()
            prev_layout.addWidget(self.thumb_lbl)

            prev_text_col = QVBoxLayout()
            prev_text_col.setSpacing(3)
            self.kind_lbl = QLabel("EMPTY")
            self.kind_lbl.setFont(QFont(self.mono_family, 9, QFont.Weight.DemiBold))
            prev_text_col.addWidget(self.kind_lbl)

            self.summary_lbl = QLabel("Drop a file, copy text/image, or click Attach.")
            self.summary_lbl.setFont(QFont(self.mono_family, 10))
            self.summary_lbl.setWordWrap(True)
            self.summary_lbl.setMaximumHeight(68)
            prev_text_col.addWidget(self.summary_lbl)
            prev_layout.addLayout(prev_text_col, 1)
            root.addWidget(self.preview_frame)

            # Optional note input
            self.note_input = QLineEdit()
            self.note_input.setFont(QFont(self.sans_family, 10))
            self.note_input.setPlaceholderText("Optional note / caption (Enter to send, Tab to switch)")
            self.note_input.returnPressed.connect(self._send_selected)
            root.addWidget(self.note_input)

            # Device rows inside clean scroll area
            self.dev_scroll = QScrollArea()
            self.dev_scroll.setWidgetResizable(True)
            self.dev_scroll.setFrameShape(QFrame.Shape.NoFrame)
            self.dev_scroll.setMaximumHeight(290)
            self.dev_container = QWidget()
            self.dev_layout = QVBoxLayout(self.dev_container)
            self.dev_layout.setContentsMargins(0, 0, 0, 0)
            self.dev_layout.setSpacing(5)
            self.dev_scroll.setWidget(self.dev_container)
            root.addWidget(self.dev_scroll, 1)

            # Bottom quiet telemetry footer (DESKTOP-STYLE.md)
            foot = QHBoxLayout()
            self.status_lbl = QLabel("")
            self.status_lbl.setFont(QFont(self.mono_family, 9))
            foot.addWidget(self.status_lbl, 1)
            self.hint_lbl = QLabel("1-9 send · W wake · Ctrl+O file · Esc close")
            self.hint_lbl.setFont(QFont(self.mono_family, 9))
            foot.addWidget(self.hint_lbl)
            root.addLayout(foot)

            self._rebuild_device_rows()

        def _palette(self) -> dict[str, str]:
            return PALETTE_DARK if self.dark_mode else PALETTE_LIGHT

        def _apply_palette(self) -> None:
            p = self._palette()
            self.setStyleSheet(f"""
                QWidget {{
                    background-color: {p['canvas']};
                    color: {p['fg']};
                }}
                QFrame#previewCard {{
                    background-color: {p['surface']};
                    border: 1px solid {p['border']};
                    border-radius: 6px;
                }}
                QLineEdit {{
                    background-color: {p['surface']};
                    color: {p['fg']};
                    border: 1px solid {p['border']};
                    border-radius: 5px;
                    padding: 7px 10px;
                }}
                QLineEdit:focus {{
                    border-color: {p['accent']};
                }}
                QPushButton {{
                    background-color: {p['surface_alt']};
                    color: {p['fg']};
                    border: 1px solid {p['border']};
                    border-radius: 4px;
                    padding: 4px 9px;
                }}
                QPushButton:hover {{
                    border-color: {p['border_strong']};
                }}
                QPushButton#devRow {{
                    text-align: left;
                    padding: 9px 12px;
                    background-color: {p['surface']};
                    border: 1px solid {p['border']};
                    border-radius: 5px;
                }}
                QPushButton#devRow[selected="true"] {{
                    background-color: {p['sel_bg']};
                    border-color: {p['accent']};
                }}
                QScrollArea {{
                    background-color: transparent;
                }}
            """)
            self.sender_lbl.setStyleSheet(f"color: {p['meta']};")
            self.hint_lbl.setStyleSheet(f"color: {p['meta']};")
            self.status_lbl.setStyleSheet(f"color: {p['fg_dim']};")
            self.kind_lbl.setStyleSheet(f"color: {p['accent']};")
            self.summary_lbl.setStyleSheet(f"color: {p['fg']};")
            self._rebuild_device_rows()

        def _rebuild_device_rows(self) -> None:
            while self.dev_layout.count():
                item = self.dev_layout.takeAt(0)
                w = item.widget()
                if w is not None:
                    w.deleteLater()

            p = self._palette()
            for idx, dev in enumerate(self.devices):
                name = str(dev.get("name") or "Device")
                online = dev.get("online")
                can_wake = bool(dev.get("can_wake"))
                is_shared = bool(dev.get("is_shared"))
                unread = int(dev.get("unread_count") or 0)

                hotkey = f"{idx + 1}" if idx < 9 else " "
                dot = "·" if is_shared else ("●" if online is True else ("○" if online is False else "·"))
                dot_color = p["ok"] if online is True else (p["meta"] if is_shared else p["fg_dim"])

                row_w = QWidget()
                row_l = QHBoxLayout(row_w)
                row_l.setContentsMargins(0, 0, 0, 0)
                row_l.setSpacing(6)

                btn = QPushButton(f" {hotkey}   {dot}  {name}")
                btn.setObjectName("devRow")
                btn.setFont(QFont(self.mono_family, 10))
                btn.setProperty("selected", "true" if idx == self.selected_idx else "false")
                btn.setCursor(Qt.CursorShape.PointingHandCursor)
                if unread > 0:
                    btn.setText(f" {hotkey}   {dot}  {name}   ({unread})")
                btn.setStyleSheet(
                    f"QPushButton#devRow {{ color: {p['fg']}; }}"
                    if idx != self.selected_idx
                    else f"QPushButton#devRow {{ color: {p['fg']}; background-color: {p['sel_bg']}; border: 1px solid {p['accent']}; }}"
                )
                btn.clicked.connect(lambda _c=False, i=idx: self._select_and_send(i))
                row_l.addWidget(btn, 1)

                if can_wake:
                    wake_btn = QPushButton("Wake")
                    wake_btn.setFont(QFont(self.mono_family, 9))
                    wake_btn.setFixedWidth(56)
                    wake_btn.setCursor(Qt.CursorShape.PointingHandCursor)
                    wake_btn.setStyleSheet(f"color: {dot_color};")
                    wake_btn.clicked.connect(lambda _c=False, d=dev: self._wake_device(d))
                    row_l.addWidget(wake_btn)

                self.dev_layout.addWidget(row_w)
            self.dev_layout.addStretch(1)

        def _update_preview(self) -> None:
            p = self._palette()
            pl = self.payload
            if pl.kind == "files":
                count = len(pl.file_paths)
                self.kind_lbl.setText(f"FILE{'S' if count > 1 else ''} ({count}) · {pl.source}")
                self.kind_lbl.setStyleSheet(f"color: {p['ok']};")
                self.summary_lbl.setText(pl.summary())
                self.thumb_lbl.hide()
            elif pl.kind == "image":
                self.kind_lbl.setText(f"IMAGE · {pl.source}")
                self.kind_lbl.setStyleSheet(f"color: {p['ok']};")
                self.summary_lbl.setText(pl.summary())
                pix = QPixmap()
                if pix.loadFromData(pl.image_bytes):
                    scaled = pix.scaled(56, 44, Qt.AspectRatioMode.KeepAspectRatio, Qt.TransformationMode.SmoothTransformation)
                    self.thumb_lbl.setPixmap(scaled)
                    self.thumb_lbl.show()
                else:
                    self.thumb_lbl.hide()
            elif pl.kind == "url":
                tag = "YOUTUBE URL" if pl.is_youtube else "URL"
                self.kind_lbl.setText(f"{tag} · {pl.source}")
                self.kind_lbl.setStyleSheet(f"color: {p['accent']};")
                self.summary_lbl.setText(pl.summary())
                self.thumb_lbl.hide()
            elif pl.kind == "text":
                self.kind_lbl.setText(f"CLIPBOARD TEXT · {pl.source}")
                self.kind_lbl.setStyleSheet(f"color: {p['accent']};")
                self.summary_lbl.setText(pl.summary())
                self.thumb_lbl.hide()
            else:
                self.kind_lbl.setText("EMPTY")
                self.kind_lbl.setStyleSheet(f"color: {p['meta']};")
                self.summary_lbl.setText("Copy text/files/image, drop a file here, or click Attach.")
                self.thumb_lbl.hide()

        def _detect_with_qt_fallback(self, explicit_paths: list[Path] | None) -> cd.ClipboardPayload:
            pl = cd.detect_clipboard_payload(explicit_paths)
            if not pl.is_empty:
                return pl
            cb = QApplication.clipboard()
            if cb is not None:
                md = cb.mimeData()
                if md is not None:
                    if md.hasUrls():
                        paths = [Path(u.toLocalFile()) for u in md.urls() if u.isLocalFile() and Path(u.toLocalFile()).exists()]
                        if paths:
                            return cd.ClipboardPayload(kind="files", file_paths=paths, source="qt-clipboard")
                    if md.hasText():
                        return cd.payload_from_text(md.text(), source="qt-clipboard")
            return pl

        def prepare_and_refresh(self, explicit_paths: list[Path] | None = None) -> None:
            self.payload = self._detect_with_qt_fallback(explicit_paths)
            self._update_preview()
            self.status_lbl.setText(self.cfg.server_url)
            self.note_input.clear()
            self.sending = False

            # Center cleanly on the active monitor
            screen = QApplication.screenAt(QCursor.pos()) or QApplication.primaryScreen()
            if screen is not None:
                geo = screen.availableGeometry()
                self.adjustSize()
                self.move(
                    geo.center().x() - self.width() // 2,
                    geo.center().y() - self.height() // 2 - 40,
                )

            self.show()
            self.raise_()
            self.activateWindow()
            self.setFocus()

            threading.Thread(target=self._fetch_devices_bg, daemon=True).start()

        def _fetch_devices_bg(self) -> None:
            try:
                devices = self.client.list_devices()
                if devices:
                    self.signals.devices_loaded.emit(devices)
            except Exception:
                pass

        def _on_devices_loaded(self, devices: list[dict[str, Any]]) -> None:
            self.devices = devices
            if self.selected_idx >= len(self.devices):
                self.selected_idx = 0
            self._rebuild_device_rows()

        def _select_and_send(self, idx: int) -> None:
            if idx < 0 or idx >= len(self.devices):
                return
            self.selected_idx = idx
            self._rebuild_device_rows()
            self._send_selected()

        def _send_selected(self) -> None:
            if self.sending:
                return
            if self.payload.is_empty:
                self.status_lbl.setText("Nothing on clipboard — attach or drop a file.")
                self.status_lbl.setStyleSheet(f"color: {self._palette()['err']};")
                return
            target = str(self.devices[self.selected_idx].get("name") or agent.SHARED_DEVICE_NAME)
            note = self.note_input.text().strip()
            pl = self.payload
            self.sending = True
            self.status_lbl.setText(f"Sending to {target}…")
            self.status_lbl.setStyleSheet(f"color: {self._palette()['fg_dim']};")

            def _worker() -> None:
                try:
                    msg = send_payload_to_device(self.client, self.cfg.device_name, target, pl, note=note)
                    self.signals.send_finished.emit(True, msg)
                except Exception as e:
                    self.signals.send_finished.emit(False, str(e))

            threading.Thread(target=_worker, daemon=True).start()

        def _on_send_finished(self, ok: bool, msg: str) -> None:
            self.sending = False
            if ok:
                agent.send_os_notification("ProDesk Relay", msg)
                self._dismiss()
            else:
                self.status_lbl.setText(msg[:72])
                self.status_lbl.setStyleSheet(f"color: {self._palette()['err']};")

        def _wake_device(self, dev: dict[str, Any]) -> None:
            dev_id = str(dev.get("id") or dev.get("name") or "")
            self.status_lbl.setText(f"Waking {dev.get('name', dev_id)}…")

            def _worker() -> None:
                try:
                    res = self.client.wake_device(dev_id)
                    self.signals.wake_finished.emit(True, f"Wake sent to {res.get('device_name', dev_id)}")
                except Exception as e:
                    self.signals.wake_finished.emit(False, str(e))

            threading.Thread(target=_worker, daemon=True).start()

        def _on_wake_finished(self, ok: bool, msg: str) -> None:
            color = self._palette()["ok"] if ok else self._palette()["err"]
            self.status_lbl.setText(msg[:72])
            self.status_lbl.setStyleSheet(f"color: {color};")
            if ok:
                agent.send_os_notification("ProDesk Relay", msg)

        def _pick_files(self) -> None:
            files, _ = QFileDialog.getOpenFileNames(self, "Choose file(s) to send")
            if files:
                self.payload = cd.payload_from_paths([Path(f) for f in files], source="picker")
                self._update_preview()

        def _dismiss(self) -> None:
            if self.standalone:
                QApplication.quit()
            else:
                self.hide()

        # Drag-and-drop files onto the popup
        def dragEnterEvent(self, event: Any) -> None:  # noqa: N802
            if event.mimeData().hasUrls():
                event.acceptProposedAction()

        def dropEvent(self, event: Any) -> None:  # noqa: N802
            urls = event.mimeData().urls()
            paths = [Path(u.toLocalFile()) for u in urls if u.isLocalFile() and Path(u.toLocalFile()).exists()]
            if paths:
                self.payload = cd.payload_from_paths(paths, source="drop")
                self._update_preview()
                self.status_lbl.setText(f"Ready to send {len(paths)} file(s)")

        # Allow dragging the frameless window from anywhere
        def mousePressEvent(self, event: Any) -> None:  # noqa: N802
            if event.button() == Qt.MouseButton.LeftButton:
                self._drag_origin = event.globalPosition().toPoint() - self.frameGeometry().topLeft()

        def mouseMoveEvent(self, event: Any) -> None:  # noqa: N802
            if self._drag_origin is not None and event.buttons() & Qt.MouseButton.LeftButton:
                self.move(event.globalPosition().toPoint() - self._drag_origin)

        def mouseReleaseEvent(self, _event: Any) -> None:  # noqa: N802
            self._drag_origin = None

        def keyPressEvent(self, event: QKeyEvent) -> None:  # noqa: N802
            key = event.key()
            mods = event.modifiers()
            ctrl = bool(mods & (Qt.KeyboardModifier.ControlModifier | Qt.KeyboardModifier.MetaModifier))
            shift = bool(mods & Qt.KeyboardModifier.ShiftModifier)

            if key == Qt.Key.Key_Escape or (ctrl and key == Qt.Key.Key_Q):
                self._dismiss()
                return
            if ctrl and shift and key == Qt.Key.Key_D:
                self.dark_mode = not self.dark_mode
                self._apply_palette()
                return
            if ctrl and key == Qt.Key.Key_O:
                self._pick_files()
                return
            if ctrl and key == Qt.Key.Key_R:
                self.prepare_and_refresh(None)
                return

            if not self.note_input.hasFocus():
                if Qt.Key.Key_1 <= key <= Qt.Key.Key_9:
                    idx = key - Qt.Key.Key_1
                    if idx < len(self.devices):
                        self._select_and_send(idx)
                    return
                if key in (Qt.Key.Key_Down, Qt.Key.Key_J):
                    self.selected_idx = (self.selected_idx + 1) % max(1, len(self.devices))
                    self._rebuild_device_rows()
                    return
                if key in (Qt.Key.Key_Up, Qt.Key.Key_K):
                    self.selected_idx = (self.selected_idx - 1) % max(1, len(self.devices))
                    self._rebuild_device_rows()
                    return
                if key in (Qt.Key.Key_Return, Qt.Key.Key_Enter):
                    self._send_selected()
                    return
                if key == Qt.Key.Key_W:
                    dev = self.devices[self.selected_idx]
                    if dev.get("can_wake"):
                        self._wake_device(dev)
                    return
                if key == Qt.Key.Key_Tab:
                    self.note_input.setFocus()
                    return

            super().keyPressEvent(event)

    class RelayTrayApp:
        def __init__(self, cfg: agent.AgentConfig, client: agent.RelayClient) -> None:
            self.cfg = cfg
            self.client = client
            self.app = QApplication.instance() or QApplication(sys.argv)
            self.app.setQuitOnLastWindowClosed(False)

            icon_path = APP_DIR / "icon.svg"
            self.icon = QIcon(str(icon_path)) if icon_path.is_file() else QIcon()
            self.popup = QuickShareWindow(cfg, client, standalone=False)

            # Local IPC server so global shortcut launches pop up in ~15ms
            name = socket_name()
            QLocalServer.removeServer(name)
            self.ipc = QLocalServer()
            self.ipc.newConnection.connect(self._on_ipc_connection)
            self.ipc.listen(name)

            # Background SSE listener from relay_agent.py
            self.daemon = agent.RelayAgent(cfg, client=client)
            self.daemon_thread = threading.Thread(target=self.daemon.run_forever, name="relay-sse", daemon=True)
            self.daemon_thread.start()

            # System tray / macOS menu bar icon
            self.tray = QSystemTrayIcon(self.icon, self.app)
            self.tray.setToolTip(f"ProDesk Relay — {cfg.device_name}")
            menu = QMenu()
            act_share = QAction("Share Clipboard / Files…", menu)
            act_share.triggered.connect(lambda: self.popup.prepare_and_refresh(None))
            menu.addAction(act_share)

            act_inbox = QAction("Open Web Inbox", menu)
            act_inbox.triggered.connect(lambda: __import__("webbrowser").open(cfg.server_url))
            menu.addAction(act_inbox)

            menu.addSeparator()
            act_quit = QAction("Quit ProDesk Relay", menu)
            act_quit.triggered.connect(self._quit)
            menu.addAction(act_quit)

            self.tray.setContextMenu(menu)
            self.tray.activated.connect(self._on_tray_activated)
            self.tray.show()

        def _on_tray_activated(self, reason: QSystemTrayIcon.ActivationReason) -> None:
            if reason in (QSystemTrayIcon.ActivationReason.Trigger, QSystemTrayIcon.ActivationReason.DoubleClick):
                if self.popup.isVisible():
                    self.popup.hide()
                else:
                    self.popup.prepare_and_refresh(None)

        def _on_ipc_connection(self) -> None:
            sock = self.ipc.nextPendingConnection()
            if sock is None:
                return
            sock.waitForReadyRead(250)
            raw = bytes(sock.readAll()).decode("utf-8", errors="replace").strip()
            sock.disconnectFromServer()
            if raw.startswith("POPUP_FILES\t"):
                paths = [Path(p) for p in raw.split("\t")[1:] if p]
                self.popup.prepare_and_refresh(paths)
            else:
                self.popup.prepare_and_refresh(None)

        def _quit(self) -> None:
            self.daemon.stop()
            self.tray.hide()
            self.ipc.close()
            QApplication.quit()

        def run(self) -> int:
            return self.app.exec()


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="ProDesk Relay Desktop Quick-Share Popup & Tray App.")
    parser.add_argument("--config", type=Path, default=None, help="Path to relay_agent config.json.")
    parser.add_argument("--popup", action="store_true", help="Open Quick-Share popup immediately.")
    parser.add_argument("--tray", action="store_true", help="Run system tray / menu-bar icon + SSE listener.")
    parser.add_argument("--send-cli", metavar="TARGET", help="Headless: detect clipboard/files and send immediately.")
    parser.add_argument("files", nargs="*", type=Path, help="Optional file path(s) to share.")
    args = parser.parse_args(argv)

    cfg = agent.load_config(args.config, create_if_missing=True)
    client = agent.RelayClient(cfg.server_url, cfg.token)

    if args.send_cli:
        payload = cd.detect_clipboard_payload(args.files or None)
        msg = send_payload_to_device(client, cfg.device_name, args.send_cli, payload)
        print(msg)
        agent.send_os_notification("ProDesk Relay", msg)
        return 0

    if not HAS_PYQT6:
        print(
            "PyQt6 is required for the Quick-Share GUI.\n"
            "  Linux (Ubuntu/Debian): sudo apt install python3-pyqt6\n"
            "  macOS / venv:          pip3 install PyQt6\n"
            "Or use headless CLI:     relay_app.py --send-cli \"Any / Shared\"",
            file=sys.stderr,
        )
        return 1

    app = QApplication(sys.argv)
    app.setApplicationName("ProDesk Relay")

    if args.tray:
        return RelayTrayApp(cfg, client).run()

    # Smart popup mode: wake running tray instance in ~15ms if available
    if try_wake_running_instance(args.files or None):
        return 0

    # Standalone one-shot Quick-Share popup
    win = QuickShareWindow(cfg, client, standalone=True)
    win.prepare_and_refresh(args.files or None)
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
