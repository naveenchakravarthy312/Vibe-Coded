#!/usr/bin/env python3
"""Rally Sync — Zero-touch 1080p WRC 7 auto-logger & LAN sync companion for Rally Timer.

Follows DESKTOP-STYLE.md: zero-chrome flat charcoal canvas (#141414), 24px viewport margins,
JetBrains Mono typography, keyboard-first controls, and whisper-quiet bottom-right telemetry.
"""

from __future__ import annotations

import argparse
import os
import sys
import tempfile
import threading
import time
from pathlib import Path
from typing import Optional

APP_DIR = Path(__file__).resolve().parent
if str(APP_DIR) not in sys.path:
    sys.path.insert(0, str(APP_DIR))

from rally_data import format_millis  # noqa: E402
from sync_client import (  # noqa: E402
    DEFAULT_HTTP_PORT,
    DiscoveredPhone,
    RallySyncClient,
    SyncConfig,
    discover_rally_timer_devices,
)
from wrc7_ocr import (  # noqa: E402
    DetectedStageRun,
    SteamScreenshotWatcher,
    Wrc7WatcherSession,
    capture_screen_to_png,
    detect_ocr_backend,
    is_wrc7_running,
    ocr_image_file,
)

APP_VERSION = "1.0.3"

PALETTE_DARK = {
    "canvas": "#141414",
    "surface": "#1c1c1c",
    "fg": "#e0e0e0",
    "sel_bg": "#323842",
    "sel_fg": "#ffffff",
    "meta": "#585858",
    "active": "#e0e0e0",
    "accent": "#4caf50",
    "warn": "#e5c07b",
    "error": "#e06c75",
    "border": "#262626",
}

PALETTE_LIGHT = {
    "canvas": "#f2f2f0",
    "surface": "#e8e8e4",
    "fg": "#1e1e1e",
    "sel_bg": "#323842",
    "sel_fg": "#ffffff",
    "meta": "#888888",
    "active": "#141414",
    "accent": "#2e7d32",
    "warn": "#b27c14",
    "error": "#c62828",
    "border": "#d4d4ce",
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


def resolve_log_level_color(level: str, dark_mode: bool = True) -> str:
    """Resolve the palette hex color for a log severity level."""
    palette = PALETTE_DARK if dark_mode else PALETTE_LIGHT
    key = (level or "fg").strip().lower()
    if key in ("accent", "warn", "error", "meta", "fg"):
        return palette[key]
    return palette["fg"]


def format_test_run_log(
    stage_name: str,
    formatted_time: str,
    outcome: str,
    resp: Optional[dict] = None,
) -> str:
    """Format a test-push status line without empty trailing parentheses."""
    data = resp or {}
    detail = str(data.get("message") or "").strip()
    if not detail:
        if outcome == "queued":
            qlen = data.get("queueLength")
            detail = f"queued offline ({qlen} pending)" if qlen is not None else "queued offline"
        elif data.get("error"):
            detail = str(data["error"]).strip()
    suffix = f" ({detail})" if detail else ""
    return f"[TEST] {stage_name} · {formatted_time} -> {outcome.upper()}{suffix}"


def _reexec_venv_if_needed() -> None:
    """Self-healing launcher: prefer local .venv if present and not yet active."""
    if getattr(sys, "frozen", False):
        return
    venv_dir = APP_DIR / ".venv"
    venv_py = venv_dir / ("Scripts/python.exe" if sys.platform == "win32" else "bin/python3")
    if venv_py.is_file() and Path(sys.prefix).resolve() != venv_dir.resolve():
        os.execv(str(venv_py), [str(venv_py), *sys.argv])


def _run_headless(cfg: SyncConfig) -> int:
    """Background CLI watcher loop (zero GUI, zero touch)."""
    client = RallySyncClient()
    session = Wrc7WatcherSession(player_name=cfg.player_name)
    steam_watcher = SteamScreenshotWatcher() if cfg.watch_steam_screenshots else None
    backend = detect_ocr_backend()

    print(
        f"[rally-sync] v{APP_VERSION} headless watcher started "
        f"(ocr={backend}, poll={cfg.poll_interval_sec}s, always_watch={cfg.always_watch})",
        flush=True,
    )
    if backend == "unavailable":
        print("[rally-sync] ERROR: No OCR backend found (install tesseract-ocr).", file=sys.stderr, flush=True)
        return 1

    last_phone_check = 0.0
    with tempfile.TemporaryDirectory(prefix="rally_sync_live_") as tmp:
        frame_path = Path(tmp) / "frame.png"
        try:
            while True:
                try:
                    now = time.monotonic()
                    if now - last_phone_check >= 15.0:
                        last_phone_check = now
                        phone = client.resolve_phone(cfg.phone_host, cfg.phone_port)
                        if phone:
                            sent, rem = client.flush_queue(phone=phone)
                            if sent:
                                print(f"[rally-sync] flushed {sent} queued run(s) to {phone.base_url}", flush=True)

                    # 1. Check new Steam WRC 7 screenshots (instant trigger on F12)
                    if steam_watcher is not None:
                        for shot in steam_watcher.poll_new_screenshots():
                            text = ocr_image_file(shot)
                            run, _ = session.process_ocr_text(text, immediate=True)
                            if run is not None:
                                payload = run.to_payload(
                                    camera=cfg.default_camera or None,
                                    transmission=cfg.default_transmission or None,
                                )
                                outcome, resp = client.send_or_queue(payload, cfg.phone_host, cfg.phone_port)
                                print(
                                    f"[rally-sync] [F12] {run.stage_name or 'Stage'} "
                                    f"{run.formatted_time} -> {outcome} ({resp.get('message', '')})",
                                    flush=True,
                                )

                    # 2. Automatic 1080p screen watch when WRC 7 is running
                    if cfg.always_watch or is_wrc7_running():
                        if capture_screen_to_png(frame_path):
                            text = ocr_image_file(frame_path)
                            run, ctx_changed = session.process_ocr_text(text, immediate=False)
                            if ctx_changed and session.context.stage_name:
                                print(
                                    f"[rally-sync] context: {session.context.rally_name or '?'} · "
                                    f"{session.context.stage_name} · {session.context.car_name or '?'}",
                                    flush=True,
                                )
                            if run is not None:
                                payload = run.to_payload(
                                    camera=cfg.default_camera or None,
                                    transmission=cfg.default_transmission or None,
                                )
                                outcome, resp = client.send_or_queue(payload, cfg.phone_host, cfg.phone_port)
                                print(
                                    f"[rally-sync] [AUTO] {run.stage_name or 'Stage'} "
                                    f"{run.formatted_time} -> {outcome}",
                                    flush=True,
                                )
                except Exception as exc:
                    print(f"[rally-sync] loop warning: {exc}", file=sys.stderr, flush=True)

                time.sleep(max(0.8, cfg.poll_interval_sec))
        except KeyboardInterrupt:
            print("\n[rally-sync] stopped.", flush=True)
            return 0


def _run_scan_cli(image_path: Path, cfg: SyncConfig, push: bool) -> int:
    if not image_path.is_file():
        print(f"File not found: {image_path}", file=sys.stderr)
        return 1
    text = ocr_image_file(image_path)
    session = Wrc7WatcherSession(player_name=cfg.player_name, stability_frames=1)
    run, _ = session.process_ocr_text(text, immediate=True)
    if run is None:
        print("No WRC 7 stage finish time detected in image.")
        return 2

    print(
        f"Detected: {run.rally_name or 'Active Rally'} · {run.stage_name or 'Active Stage'} · "
        f"{run.formatted_time} · car={run.car_name or 'sticky'} · weather={run.weather or 'sticky'} "
        f"(confidence={run.confidence:.2f})"
    )
    if push:
        client = RallySyncClient()
        payload = run.to_payload(
            camera=cfg.default_camera or None,
            transmission=cfg.default_transmission or None,
        )
        outcome, resp = client.send_or_queue(payload, cfg.phone_host, cfg.phone_port)
        print(f"Sync result: {outcome} ({resp})")
    return 0


def _run_discover_cli() -> int:
    phones = discover_rally_timer_devices(timeout_sec=1.5)
    if not phones:
        print("No Rally Timer Android devices discovered on LAN (ensure app is open on same Wi-Fi).")
        return 1
    for p in phones:
        print(f"Found {p.device} at {p.base_url} (v{p.version}, {p.record_count} runs)")
    return 0


def _launch_gui(cfg: SyncConfig) -> int:
    from PyQt6.QtCore import QObject, QPoint, Qt, QTimer, pyqtSignal
    from PyQt6.QtGui import (
        QAction,
        QColor,
        QFont,
        QFontDatabase,
        QIcon,
        QKeySequence,
        QShortcut,
        QTextCharFormat,
        QTextCursor,
    )
    from PyQt6.QtWidgets import (
        QApplication,
        QFileDialog,
        QHBoxLayout,
        QLabel,
        QLineEdit,
        QMenu,
        QPlainTextEdit,
        QSystemTrayIcon,
        QVBoxLayout,
        QWidget,
    )

    class WatcherSignals(QObject):
        log_line = pyqtSignal(str, str)       # (message, level)
        phone_changed = pyqtSignal(object)    # DiscoveredPhone or None
        wrc_state = pyqtSignal(bool)
        context_changed = pyqtSignal(str)
        queue_changed = pyqtSignal(int)
        run_synced = pyqtSignal(str, str, str)  # (stage, time_str, status)

    class WatcherWorker:
        def __init__(self, config: SyncConfig, client: RallySyncClient, signals: WatcherSignals) -> None:
            self.cfg = config
            self.client = client
            self.signals = signals
            self.session = Wrc7WatcherSession(player_name=config.player_name)
            self._session_lock = threading.Lock()
            self.steam_watcher = SteamScreenshotWatcher() if config.watch_steam_screenshots else None
            self.paused = False
            self._stop = threading.Event()
            self._force_scan = threading.Event()
            self._force_ping = threading.Event()
            self._thread: Optional[threading.Thread] = None

        def start(self) -> None:
            if self._thread and self._thread.is_alive():
                return
            self._stop.clear()
            self._thread = threading.Thread(target=self._loop, daemon=True)
            self._thread.start()

        def stop(self, wait: bool = False, timeout: float = 3.0) -> None:
            self._stop.set()
            thread = self._thread
            if wait and thread is not None and thread.is_alive() and thread is not threading.current_thread():
                thread.join(timeout=timeout)

        def trigger_scan_now(self) -> None:
            self._force_scan.set()

        def trigger_ping_now(self) -> None:
            self._force_ping.set()

        def update_settings(self, config: SyncConfig) -> None:
            self.cfg = config
            with self._session_lock:
                self.session.player_name = config.player_name
            if config.watch_steam_screenshots and self.steam_watcher is None:
                self.steam_watcher = SteamScreenshotWatcher()
            elif not config.watch_steam_screenshots:
                self.steam_watcher = None

        def scan_file(self, image_path: Path) -> None:
            def _job() -> None:
                try:
                    self.signals.log_line.emit(f"scanning {image_path.name}...", "meta")
                    text = ocr_image_file(image_path)
                    with self._session_lock:
                        run, ctx_changed = self.session.process_ocr_text(text, immediate=True)
                    if ctx_changed:
                        self._emit_context()
                    if run is None:
                        self.signals.log_line.emit(f"no stage finish detected in {image_path.name}", "warn")
                        return
                    self._dispatch_run(run, tag="FILE")
                except Exception as exc:
                    self.signals.log_line.emit(f"scan error: {exc}", "error")

            threading.Thread(target=_job, daemon=True).start()

        def send_test_run(self) -> None:
            def _job() -> None:
                run = DetectedStageRun(
                    rally_id="finland",
                    rally_name="Neste Rally Finland",
                    stage_name="Ouninpohja",
                    stage_distance_km=15.3,
                    time_millis=342_854,
                    car_name="Toyota Yaris WRC",
                    car_class="WRC (Premier)",
                    weather="Clear / Sunny",
                    confidence=1.0,
                    source="pc-auto-sync-test",
                )
                payload = run.to_payload(notes="Test ping from Rally Sync PC")
                # Unique dedupeKey so repeated manual test pings always succeed
                payload["dedupeKey"] = f"test__{int(time.time() * 1000)}"
                outcome, resp = self.client.send_or_queue(payload, self.cfg.phone_host, self.cfg.phone_port)
                self.signals.phone_changed.emit(self.client.connected_phone)
                self.signals.queue_changed.emit(len(self.client.load_queue()))
                level = "accent" if outcome == "saved" else ("warn" if outcome in ("queued", "duplicate") else "error")
                self.signals.log_line.emit(
                    format_test_run_log("Ouninpohja", run.formatted_time, outcome, resp),
                    level,
                )
                self.signals.run_synced.emit("Ouninpohja", run.formatted_time, outcome)

            threading.Thread(target=_job, daemon=True).start()

        def _emit_context(self) -> None:
            with self._session_lock:
                ctx = self.session.context
                parts = [p for p in (ctx.rally_name, ctx.stage_name, ctx.car_name, ctx.weather) if p]
            self.signals.context_changed.emit(" · ".join(parts) if parts else "waiting for WRC 7 stage screen...")

        def _dispatch_run(self, run: DetectedStageRun, tag: str) -> None:
            payload = run.to_payload(
                camera=self.cfg.default_camera or None,
                transmission=self.cfg.default_transmission or None,
            )
            outcome, resp = self.client.send_or_queue(payload, self.cfg.phone_host, self.cfg.phone_port)
            self.signals.phone_changed.emit(self.client.connected_phone)
            self.signals.queue_changed.emit(len(self.client.load_queue()))
            stage_label = run.stage_name or "Active Stage"
            pb_tag = " [PB!]" if resp.get("isPersonalBest") else ""
            level = "accent" if outcome == "saved" else ("warn" if outcome in ("queued", "duplicate") else "error")
            self.signals.log_line.emit(
                f"[{tag}] {stage_label} · {run.formatted_time}{pb_tag} -> {outcome.upper()}",
                level,
            )
            self.signals.run_synced.emit(stage_label, run.formatted_time, outcome)

        def _loop(self) -> None:
            last_phone_probe = 0.0
            last_wrc_state: Optional[bool] = None
            with tempfile.TemporaryDirectory(prefix="rally_sync_gui_") as tmp:
                frame_path = Path(tmp) / "frame.png"
                while not self._stop.is_set():
                    try:
                        now = time.monotonic()

                        # Periodic or forced LAN phone discovery + queue flush
                        if self._force_ping.is_set() or (now - last_phone_probe >= 10.0):
                            forced = self._force_ping.is_set()
                            self._force_ping.clear()
                            last_phone_probe = now
                            prev = self.client.connected_phone
                            phone = self.client.resolve_phone(self.cfg.phone_host, self.cfg.phone_port)
                            self.signals.phone_changed.emit(phone)
                            if phone is not None:
                                if prev is None or forced:
                                    self.signals.log_line.emit(
                                        f"phone connected · {phone.device} ({phone.base_url})",
                                        "accent",
                                    )
                                sent, rem = self.client.flush_queue(phone=phone)
                                self.signals.queue_changed.emit(rem)
                                if sent > 0:
                                    self.signals.log_line.emit(f"flushed {sent} queued run(s) to phone", "accent")
                            elif forced:
                                self.signals.log_line.emit(
                                    "no Rally Timer phone found on LAN (open app on same Wi-Fi or enter IP)",
                                    "warn",
                                )

                        wrc_up = is_wrc7_running()
                        if wrc_up != last_wrc_state:
                            last_wrc_state = wrc_up
                            self.signals.wrc_state.emit(wrc_up)
                            if wrc_up:
                                self.signals.log_line.emit("WRC 7 detected · 1080p zero-touch watch active", "accent")

                        # Check Steam F12 screenshots
                        if not self.paused and self.steam_watcher is not None:
                            for shot in self.steam_watcher.poll_new_screenshots():
                                text = ocr_image_file(shot)
                                with self._session_lock:
                                    run, ctx_changed = self.session.process_ocr_text(text, immediate=True)
                                if ctx_changed:
                                    self._emit_context()
                                if run is not None:
                                    self._dispatch_run(run, tag="F12")

                        # Automatic or forced 1080p capture
                        manual_now = self._force_scan.is_set()
                        if manual_now:
                            self._force_scan.clear()

                        should_capture = manual_now or (not self.paused and (self.cfg.always_watch or wrc_up))
                        if should_capture:
                            if capture_screen_to_png(frame_path):
                                text = ocr_image_file(frame_path)
                                with self._session_lock:
                                    run, ctx_changed = self.session.process_ocr_text(text, immediate=manual_now)
                                if ctx_changed:
                                    self._emit_context()
                                if run is not None:
                                    self._dispatch_run(run, tag="SCAN" if manual_now else "AUTO")
                                elif manual_now:
                                    self.signals.log_line.emit("screen scanned · no WRC 7 finish screen detected", "meta")
                            elif manual_now:
                                self.signals.log_line.emit("screen capture failed on current display session", "error")
                    except Exception as exc:
                        self.signals.log_line.emit(f"watcher warning: {exc}", "error")

                    self._stop.wait(max(0.8, self.cfg.poll_interval_sec))

    class RallySyncWindow(QWidget):
        def __init__(self, config: SyncConfig) -> None:
            super().__init__()
            self.cfg = config
            self.dark_mode = config.dark_mode
            self.font_pt = 12
            self.frameless = False
            self._drag_pos: Optional[QPoint] = None
            self._phone: Optional[DiscoveredPhone] = None
            self._wrc_running = False
            self._queue_count = 0
            self._ocr_backend = detect_ocr_backend()

            self.client = RallySyncClient()
            self._queue_count = len(self.client.load_queue())
            self.signals = WatcherSignals()
            self.worker = WatcherWorker(self.cfg, self.client, self.signals)

            self.setWindowTitle("Rally Sync")
            self.resize(760, 520)
            self.setMinimumSize(560, 380)

            icon_path = self._find_icon()
            if icon_path is not None:
                self.setWindowIcon(QIcon(str(icon_path)))

            self._mono_family = self._pick_mono_font()
            self._build_ui()
            self._bind_shortcuts()
            self._connect_signals()
            self._apply_theme()
            self._setup_tray(icon_path)

            # Populate recent history
            for entry in reversed(self.client.load_history()[:15]):
                pb = " [PB!]" if entry.get("isPersonalBest") else ""
                self._append_log(
                    f"[{entry.get('timestamp', '')}] {entry.get('stageName', '')} · "
                    f"{entry.get('formattedTime', '')}{pb} -> {str(entry.get('status', '')).upper()}",
                    "meta",
                )

            if self._ocr_backend == "unavailable":
                self._append_log("OCR backend missing — install tesseract-ocr to enable auto-detection", "error")
            else:
                self._append_log(
                    f"ready · 1080p zero-touch watcher ({self._ocr_backend}) · searching LAN for Rally Timer...",
                    "meta",
                )

            self.worker.start()

        def _find_icon(self) -> Optional[Path]:
            for name in ("icon.svg", "icon.png", "icon.ico"):
                cand = APP_DIR / name
                if cand.is_file():
                    return cand
                if hasattr(sys, "_MEIPASS"):
                    meipass = Path(getattr(sys, "_MEIPASS")) / name
                    if meipass.is_file():
                        return meipass
            return None

        def _pick_mono_font(self) -> str:
            available = set(QFontDatabase.families())
            for fam in PREFERRED_MONO_FONTS:
                if fam in available:
                    return fam
            return "monospace"

        def _build_ui(self) -> None:
            root = QVBoxLayout(self)
            root.setContentsMargins(24, 24, 24, 24)
            root.setSpacing(12)

            # Top minimalist title & status strip (zero chrome)
            top_row = QHBoxLayout()
            top_row.setSpacing(12)
            self.title_lbl = QLabel("RALLY SYNC · WRC 7 1080P")
            self.phone_lbl = QLabel("searching LAN...")
            self.phone_lbl.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
            top_row.addWidget(self.title_lbl)
            top_row.addStretch(1)
            top_row.addWidget(self.phone_lbl)
            root.addLayout(top_row)

            # Detected stage context strip
            self.context_lbl = QLabel("waiting for WRC 7 stage screen...")
            root.addWidget(self.context_lbl)

            # Inline zero-chrome settings strip (Phone IP override + Player Name)
            cfg_row = QHBoxLayout()
            cfg_row.setSpacing(10)

            self.ip_input = QLineEdit(self.cfg.phone_host)
            self.ip_input.setPlaceholderText("phone IP (blank = auto-discover)")
            self.ip_input.editingFinished.connect(self._save_inline_settings)

            self.player_input = QLineEdit(self.cfg.player_name)
            self.player_input.setPlaceholderText("driver / Steam name (optional)")
            self.player_input.editingFinished.connect(self._save_inline_settings)

            cfg_row.addWidget(self.ip_input, 1)
            cfg_row.addWidget(self.player_input, 1)
            root.addLayout(cfg_row)

            # Inline action hint bar (keyboard-first, click also works)
            hint_row = QHBoxLayout()
            hint_row.setSpacing(14)
            self.toggle_watch_lbl = self._make_clickable_chip("F8 pause", self._toggle_pause)
            self.scan_now_lbl = self._make_clickable_chip("F9 scan now", self.worker.trigger_scan_now)
            self.always_lbl = self._make_clickable_chip(
                self._always_label_text(),
                self._toggle_always_watch,
            )
            self.ping_lbl = self._make_clickable_chip("Ctrl+P discover", self.worker.trigger_ping_now)
            self.test_lbl = self._make_clickable_chip("Ctrl+Shift+T test push", self.worker.send_test_run)
            self.file_lbl = self._make_clickable_chip("Ctrl+O scan file", self._open_screenshot_file)

            for w in (
                self.toggle_watch_lbl,
                self.scan_now_lbl,
                self.always_lbl,
                self.ping_lbl,
                self.test_lbl,
                self.file_lbl,
            ):
                hint_row.addWidget(w)
            hint_row.addStretch(1)
            root.addLayout(hint_row)

            # Main distraction-free event feed canvas
            self.log_view = QPlainTextEdit()
            self.log_view.setReadOnly(True)
            self.log_view.setFrameShape(QPlainTextEdit.Shape.NoFrame)
            root.addWidget(self.log_view, 1)

            # Bottom-right whisper-quiet telemetry anchor (DESKTOP-STYLE.md Section 4)
            bottom_row = QHBoxLayout()
            self.shortcuts_lbl = QLabel("Esc close · F11 frameless · Ctrl+Shift+D theme · F12 Steam shot")
            self.status_lbl = QLabel("watching · waiting for WRC 7 · 1080p")
            self.status_lbl.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
            bottom_row.addWidget(self.shortcuts_lbl)
            bottom_row.addStretch(1)
            bottom_row.addWidget(self.status_lbl)
            root.addLayout(bottom_row)

        def _make_clickable_chip(self, text: str, callback) -> QLabel:
            lbl = QLabel(text)
            lbl.setCursor(Qt.CursorShape.PointingHandCursor)

            def _mouse_press(ev) -> None:
                if ev.button() == Qt.MouseButton.LeftButton:
                    callback()

            lbl.mousePressEvent = _mouse_press  # type: ignore[method-assign]
            return lbl

        def _always_label_text(self) -> str:
            return "Ctrl+W always-watch: ON" if self.cfg.always_watch else "Ctrl+W always-watch: WRC7"

        def _bind_shortcuts(self) -> None:
            QShortcut(QKeySequence("F8"), self, activated=self._toggle_pause)
            QShortcut(QKeySequence("F9"), self, activated=self.worker.trigger_scan_now)
            QShortcut(QKeySequence("F11"), self, activated=self._toggle_frameless)
            QShortcut(QKeySequence("Ctrl+Shift+F"), self, activated=self._toggle_frameless)
            QShortcut(QKeySequence("Ctrl+Shift+D"), self, activated=self._toggle_theme)
            QShortcut(QKeySequence("Ctrl+P"), self, activated=self.worker.trigger_ping_now)
            QShortcut(QKeySequence("Ctrl+Shift+T"), self, activated=self.worker.send_test_run)
            QShortcut(QKeySequence("Ctrl+O"), self, activated=self._open_screenshot_file)
            QShortcut(QKeySequence("Ctrl+W"), self, activated=self._toggle_always_watch)
            QShortcut(QKeySequence("Ctrl+="), self, activated=lambda: self._zoom(1))
            QShortcut(QKeySequence("Ctrl++"), self, activated=lambda: self._zoom(1))
            QShortcut(QKeySequence("Ctrl+-"), self, activated=lambda: self._zoom(-1))
            QShortcut(QKeySequence("Ctrl+0"), self, activated=lambda: self._zoom(0))
            QShortcut(QKeySequence("Ctrl+Q"), self, activated=self._quit_app)
            QShortcut(QKeySequence("Escape"), self, activated=self._handle_escape)

        def _connect_signals(self) -> None:
            self.signals.log_line.connect(self._append_log)
            self.signals.phone_changed.connect(self._on_phone_changed)
            self.signals.wrc_state.connect(self._on_wrc_state)
            self.signals.context_changed.connect(self.context_lbl.setText)
            self.signals.queue_changed.connect(self._on_queue_changed)
            self.signals.run_synced.connect(self._on_run_synced)

        def _setup_tray(self, icon_path: Optional[Path]) -> None:
            if not QSystemTrayIcon.isSystemTrayAvailable():
                self.tray = None
                return
            tray = QSystemTrayIcon(self)
            if icon_path is not None:
                tray.setIcon(QIcon(str(icon_path)))
            tray.setToolTip("Rally Sync — WRC 7 1080p Auto-Logger")
            menu = QMenu()
            act_show = QAction("Show / Hide", self)
            act_show.triggered.connect(self._toggle_visibility)
            act_scan = QAction("Scan Screen Now (F9)", self)
            act_scan.triggered.connect(self.worker.trigger_scan_now)
            act_quit = QAction("Quit", self)
            act_quit.triggered.connect(self._quit_app)
            menu.addAction(act_show)
            menu.addAction(act_scan)
            menu.addSeparator()
            menu.addAction(act_quit)
            tray.setContextMenu(menu)
            tray.activated.connect(
                lambda reason: self._toggle_visibility()
                if reason == QSystemTrayIcon.ActivationReason.Trigger
                else None
            )
            tray.show()
            self.tray = tray

        def _toggle_visibility(self) -> None:
            if self.isVisible():
                self.hide()
            else:
                self.showNormal()
                self.activateWindow()

        def _save_inline_settings(self) -> None:
            self.cfg.phone_host = self.ip_input.text().strip()
            self.cfg.player_name = self.player_input.text().strip()
            self.cfg.save()
            self.worker.update_settings(self.cfg)
            self.worker.trigger_ping_now()

        def _toggle_pause(self) -> None:
            self.worker.paused = not self.worker.paused
            self.toggle_watch_lbl.setText("F8 resume" if self.worker.paused else "F8 pause")
            self._append_log("watcher paused" if self.worker.paused else "watcher resumed", "meta")
            self._refresh_status_bar()

        def _toggle_always_watch(self) -> None:
            self.cfg.always_watch = not self.cfg.always_watch
            self.cfg.save()
            self.worker.update_settings(self.cfg)
            self.always_lbl.setText(self._always_label_text())
            self._append_log(
                "always-watch ON (captures even without WRC7.exe)"
                if self.cfg.always_watch
                else "always-watch OFF (active only when WRC7.exe runs)",
                "meta",
            )
            self._refresh_status_bar()

        def _open_screenshot_file(self) -> None:
            path_str, _ = QFileDialog.getOpenFileName(
                self,
                "Select 1080p WRC 7 Screenshot",
                str(Path.home()),
                "Images (*.png *.jpg *.jpeg *.bmp)",
            )
            if path_str:
                self.worker.scan_file(Path(path_str))

        def _toggle_theme(self) -> None:
            self.dark_mode = not self.dark_mode
            self.cfg.dark_mode = self.dark_mode
            self.cfg.save()
            self._apply_theme()

        def _toggle_frameless(self) -> None:
            self.frameless = not self.frameless
            self.setWindowFlag(Qt.WindowType.FramelessWindowHint, self.frameless)
            self.show()

        def _zoom(self, delta: int) -> None:
            self.font_pt = 12 if delta == 0 else max(8, min(28, self.font_pt + delta))
            self._apply_theme()

        def _handle_escape(self) -> None:
            if self.ip_input.hasFocus() or self.player_input.hasFocus():
                self.log_view.setFocus()
                return
            self._quit_app()

        def _quit_app(self) -> None:
            self.worker.stop(wait=True, timeout=3.0)
            if getattr(self, "tray", None) is not None:
                self.tray.hide()
            QApplication.quit()

        def _on_phone_changed(self, phone: Optional[DiscoveredPhone]) -> None:
            self._phone = phone
            p = PALETTE_DARK if self.dark_mode else PALETTE_LIGHT
            if phone is not None:
                self.phone_lbl.setText(f"● {phone.device} · {phone.host}:{phone.port}")
                self.phone_lbl.setStyleSheet(f"color: {p['accent']}; font-weight: bold;")
            else:
                self.phone_lbl.setText("○ phone offline (auto-queueing)")
                self.phone_lbl.setStyleSheet(f"color: {p['meta']};")
            self._refresh_status_bar()

        def _on_wrc_state(self, running: bool) -> None:
            self._wrc_running = running
            self._refresh_status_bar()

        def _on_queue_changed(self, count: int) -> None:
            self._queue_count = count
            self._refresh_status_bar()

        def _on_run_synced(self, stage: str, time_str: str, status: str) -> None:
            if getattr(self, "tray", None) is not None and not self.isVisible():
                self.tray.showMessage(
                    "Rally Sync",
                    f"{stage} · {time_str} ({status})",
                    QSystemTrayIcon.MessageIcon.Information,
                    2500,
                )

        def _refresh_status_bar(self) -> None:
            state = "paused" if self.worker.paused else "watching"
            game = "WRC 7 active" if self._wrc_running else ("always-watch" if self.cfg.always_watch else "idle for WRC 7")
            phone = self._phone.host if self._phone else "no phone"
            q_part = f" · {self._queue_count} queued" if self._queue_count > 0 else ""
            self.status_lbl.setText(f"{state} · {game} · {phone}{q_part} · 1080p")

        def _append_log(self, msg: str, level: str = "fg") -> None:
            ts = time.strftime("%H:%M:%S")
            color = resolve_log_level_color(level, self.dark_mode)
            cursor = self.log_view.textCursor()
            cursor.movePosition(QTextCursor.MoveOperation.End)
            if self.log_view.document().characterCount() > 1:
                cursor.insertBlock()
            fmt = QTextCharFormat()
            fmt.setForeground(QColor(color))
            cursor.setCharFormat(fmt)
            cursor.insertText(f"{ts}  {msg}")
            self.log_view.setTextCursor(cursor)
            self.log_view.ensureCursorVisible()

        def _apply_theme(self) -> None:
            p = PALETTE_DARK if self.dark_mode else PALETTE_LIGHT
            mono = QFont(self._mono_family, self.font_pt)
            self.setFont(mono)
            self.setStyleSheet(
                f"""
                QWidget {{
                    background-color: {p['canvas']};
                    color: {p['fg']};
                    font-family: "{self._mono_family}", monospace;
                    font-size: {self.font_pt}pt;
                }}
                QLineEdit {{
                    background-color: {p['surface']};
                    color: {p['fg']};
                    border: 1px solid {p['border']};
                    border-radius: 4px;
                    padding: 6px 10px;
                    selection-background-color: {p['sel_bg']};
                    selection-color: {p['sel_fg']};
                }}
                QLineEdit:focus {{
                    border-color: {p['active']};
                }}
                QPlainTextEdit {{
                    background-color: {p['canvas']};
                    color: {p['fg']};
                    selection-background-color: {p['sel_bg']};
                    selection-color: {p['sel_fg']};
                }}
                """
            )
            self.title_lbl.setStyleSheet(f"color: {p['fg']}; font-weight: bold;")
            self.context_lbl.setStyleSheet(f"color: {p['warn']}; font-size: {max(9, self.font_pt - 1)}pt;")
            chip_css = f"color: {p['meta']}; font-size: {max(9, self.font_pt - 2)}pt;"
            for w in (
                self.toggle_watch_lbl,
                self.scan_now_lbl,
                self.always_lbl,
                self.ping_lbl,
                self.test_lbl,
                self.file_lbl,
                self.shortcuts_lbl,
                self.status_lbl,
            ):
                w.setStyleSheet(chip_css)
            self._on_phone_changed(self._phone)

        # Alt+Drag anywhere or frameless viewport-margin drag (DESKTOP-STYLE.md Section 4)
        def mousePressEvent(self, event) -> None:
            if event.button() == Qt.MouseButton.LeftButton:
                pos = event.position().toPoint()
                in_margin = (
                    pos.x() < 24
                    or pos.y() < 24
                    or pos.x() > self.width() - 24
                    or pos.y() > self.height() - 24
                )
                if (event.modifiers() & Qt.KeyboardModifier.AltModifier) or (self.frameless and in_margin):
                    handle = self.windowHandle()
                    if handle is not None and handle.startSystemMove():
                        event.accept()
                        return
                    self._drag_pos = event.globalPosition().toPoint() - self.frameGeometry().topLeft()
                    event.accept()
                    return
            super().mousePressEvent(event)

        def mouseMoveEvent(self, event) -> None:
            if self._drag_pos is not None and (event.buttons() & Qt.MouseButton.LeftButton):
                self.move(event.globalPosition().toPoint() - self._drag_pos)
                event.accept()
                return
            super().mouseMoveEvent(event)

        def mouseReleaseEvent(self, event) -> None:
            self._drag_pos = None
            super().mouseReleaseEvent(event)

        def closeEvent(self, event) -> None:
            self.worker.stop(wait=True, timeout=3.0)
            if getattr(self, "tray", None) is not None:
                self.tray.hide()
            super().closeEvent(event)

    app = QApplication(sys.argv)
    app.setApplicationName("Rally Sync")
    app.setDesktopFileName("vibe-rally-sync")
    win = RallySyncWindow(cfg)
    win.show()
    # Cleanly exit on Ctrl+C in terminal
    pulse = QTimer()
    pulse.start(500)
    pulse.timeout.connect(lambda: None)
    return app.exec()


def main() -> int:
    _reexec_venv_if_needed()
    parser = argparse.ArgumentParser(
        description="Rally Sync — Zero-touch 1080p WRC 7 auto-logger for Rally Timer."
    )
    parser.add_argument("--headless", action="store_true", help="Run background auto-watcher without GUI.")
    parser.add_argument("--scan", metavar="IMAGE", help="Test OCR parser on a 1080p WRC 7 screenshot.")
    parser.add_argument("--push", action="store_true", help="With --scan, push detected stage time to phone.")
    parser.add_argument("--discover", action="store_true", help="Discover Rally Timer phones on LAN and exit.")
    parser.add_argument("--host", default="", help="Override phone LAN IP (e.g. 192.168.1.42).")
    parser.add_argument("--port", type=int, default=0, help=f"Override phone port (default {DEFAULT_HTTP_PORT}).")
    parser.add_argument("--player", default="", help="Driver / Steam name to match in classification tables.")
    parser.add_argument("--always-watch", action="store_true", help="Watch screen even if WRC7.exe is not running.")
    args = parser.parse_args()

    cfg = SyncConfig.load()
    if args.host:
        cfg.phone_host = args.host
    if args.port > 0:
        cfg.phone_port = args.port
    if args.player:
        cfg.player_name = args.player
    if args.always_watch:
        cfg.always_watch = True

    if args.discover:
        return _run_discover_cli()
    if args.scan:
        return _run_scan_cli(Path(args.scan), cfg, push=args.push)
    if args.headless:
        return _run_headless(cfg)
    return _launch_gui(cfg)


if __name__ == "__main__":
    sys.exit(main())
