"""Tab 5: System Health, Live Resource Monitor & Diagnostics."""

from __future__ import annotations

from typing import Any

from PyQt6.QtCore import Qt, QThread, QTimer, pyqtSignal
from PyQt6.QtWidgets import (
    QAbstractItemView,
    QFrame,
    QGridLayout,
    QHBoxLayout,
    QHeaderView,
    QLabel,
    QMessageBox,
    QProgressBar,
    QPushButton,
    QScrollArea,
    QTableWidget,
    QTableWidgetItem,
    QVBoxLayout,
    QWidget,
)

from core import health
from ui.theme import PRIMARY_ACCENT, STATUS_AMBER, STATUS_GREEN, STATUS_RED, TEXT_MUTED


def _bar_color(pct: float) -> str:
    if pct >= 85.0:
        return STATUS_RED
    if pct >= 70.0:
        return STATUS_AMBER
    return STATUS_GREEN


class _HealthSampleWorker(QThread):
    """Collects psutil metrics and top processes off the Qt UI thread."""

    sampled = pyqtSignal(dict)

    def __init__(self, cpu_interval: float | None = None, parent=None):
        super().__init__(parent)
        self._cpu_interval = cpu_interval

    def run(self) -> None:
        try:
            payload = health.collect_health_payload(cpu_interval=self._cpu_interval, proc_limit=8)
            self.sampled.emit(payload)
        except Exception:
            pass


class HealthTab(QWidget):
    """Live CPU/RAM/Disk monitor, top process terminator, and one-click diagnostic exports."""

    def __init__(self, run_callable_cb, parent=None):
        super().__init__(parent)
        self._run_callable = run_callable_cb
        self._sample_worker: _HealthSampleWorker | None = None
        self._has_sampled = False
        self._shutting_down = False
        self._timer = QTimer(self)
        self._timer.setInterval(2500)
        self._timer.timeout.connect(self.refresh_metrics)
        self._build_ui()
        self.refresh_metrics()

    def set_active(self, active: bool) -> None:
        """Start or pause live polling based on tab visibility."""
        if active:
            self.refresh_metrics()
            if not self._timer.isActive():
                self._timer.start()
        else:
            if self._timer.isActive():
                self._timer.stop()

    def shutdown(self) -> None:
        """Stop live polling timer and wait for any active sampling worker cleanly on exit."""
        self._shutting_down = True
        if self._timer.isActive():
            self._timer.stop()
        worker = self._sample_worker
        if worker is not None:
            try:
                worker.sampled.disconnect(self._apply_sample)
            except Exception:
                pass
            if worker.isRunning():
                worker.wait(2500)
            self._sample_worker = None

    def _build_ui(self) -> None:
        outer = QVBoxLayout(self)
        outer.setContentsMargins(8, 8, 8, 8)

        scroll = QScrollArea()
        scroll.setWidgetResizable(True)
        container = QWidget()
        layout = QVBoxLayout(container)
        layout.setSpacing(10)

        # Top Diagnostics Action Bar
        diag_card = QFrame()
        diag_card.setObjectName("CardPanel")
        diag_hbox = QHBoxLayout(diag_card)
        diag_hbox.setContentsMargins(12, 10, 12, 10)
        diag_hbox.setSpacing(6)

        btn_export = QPushButton("Export Report")
        btn_export.setObjectName("SmallPrimary")
        btn_export.setToolTip("Save full OS, hardware, disk, startup, and crash log report to Desktop")
        btn_export.clicked.connect(self._on_export_report)
        diag_hbox.addWidget(btn_export)

        btn_events = QPushButton("Crash && Error Log")
        btn_events.setObjectName("SmallButton")
        btn_events.setToolTip("Show the last 15 Critical/Error events from System & Application logs")
        btn_events.clicked.connect(self._on_crash_events)
        diag_hbox.addWidget(btn_events)

        btn_startup = QPushButton("Startup Audit")
        btn_startup.setObjectName("SmallButton")
        btn_startup.setToolTip("List all HKCU/HKLM Run keys and Startup folder items")
        btn_startup.clicked.connect(self._on_audit_startup)
        diag_hbox.addWidget(btn_startup)

        btn_outdated = QPushButton("Outdated Apps")
        btn_outdated.setObjectName("SmallButton")
        btn_outdated.setToolTip("Check which installed winget apps have updates available")
        btn_outdated.clicked.connect(self._on_outdated_apps)
        diag_hbox.addWidget(btn_outdated)

        btn_ports = QPushButton("Open Ports")
        btn_ports.setObjectName("SmallButton")
        btn_ports.setToolTip("List listening TCP ports and owning processes")
        btn_ports.clicked.connect(self._on_open_ports)
        diag_hbox.addWidget(btn_ports)

        diag_hbox.addStretch(1)

        btn_refresh = QPushButton("Refresh")
        btn_refresh.setObjectName("SmallButton")
        btn_refresh.clicked.connect(self.refresh_metrics)
        diag_hbox.addWidget(btn_refresh)

        layout.addWidget(diag_card)

        # Live Resource Summary Row (CPU / RAM / Uptime & Battery)
        stats_grid = QGridLayout()
        stats_grid.setSpacing(10)
        for col in range(3):
            stats_grid.setColumnStretch(col, 1)

        # CPU Card
        cpu_card, self.lbl_cpu_val, self.lbl_cpu_sub, self.bar_cpu = self._make_metric_card("CPU Load")
        stats_grid.addWidget(cpu_card, 0, 0)

        # RAM Card
        ram_card, self.lbl_ram_val, self.lbl_ram_sub, self.bar_ram = self._make_metric_card("Memory (RAM)")
        stats_grid.addWidget(ram_card, 0, 1)

        # Uptime / Battery Card
        up_card = QFrame()
        up_card.setObjectName("CardPanel")
        up_vbox = QVBoxLayout(up_card)
        up_vbox.setContentsMargins(12, 10, 12, 10)
        up_vbox.setSpacing(4)
        lbl_up_title = QLabel("Uptime & Power")
        lbl_up_title.setObjectName("SectionTitle")
        up_vbox.addWidget(lbl_up_title)
        self.lbl_uptime = QLabel("Uptime: ...")
        self.lbl_uptime.setObjectName("TelemetryMono")
        up_vbox.addWidget(self.lbl_uptime)
        self.lbl_battery = QLabel("Power: AC / Desktop")
        self.lbl_battery.setObjectName("MutedLabel")
        up_vbox.addWidget(self.lbl_battery)
        up_vbox.addStretch(1)
        stats_grid.addWidget(up_card, 0, 2)

        layout.addLayout(stats_grid)

        # Disk Health Card
        disk_card = QFrame()
        disk_card.setObjectName("CardPanel")
        disk_vbox = QVBoxLayout(disk_card)
        disk_vbox.setContentsMargins(12, 10, 12, 12)
        disk_vbox.setSpacing(6)
        lbl_disk_title = QLabel("Disk Space Health")
        lbl_disk_title.setObjectName("SectionTitle")
        disk_vbox.addWidget(lbl_disk_title)
        self.disks_layout = QVBoxLayout()
        self.disks_layout.setSpacing(6)
        disk_vbox.addLayout(self.disks_layout)
        layout.addWidget(disk_card)

        # Top Memory Consumers Table
        proc_card = QFrame()
        proc_card.setObjectName("CardPanel")
        proc_vbox = QVBoxLayout(proc_card)
        proc_vbox.setContentsMargins(12, 10, 12, 12)
        proc_vbox.setSpacing(8)

        proc_hdr = QHBoxLayout()
        lbl_proc = QLabel("Top Processes (by Memory)")
        lbl_proc.setObjectName("SectionTitle")
        proc_hdr.addWidget(lbl_proc)
        proc_hdr.addStretch(1)

        self.btn_kill_proc = QPushButton("End Selected Process")
        self.btn_kill_proc.setObjectName("SmallDanger")
        self.btn_kill_proc.clicked.connect(self._on_kill_selected)
        proc_hdr.addWidget(self.btn_kill_proc)
        proc_vbox.addLayout(proc_hdr)

        self.proc_table = QTableWidget(0, 3)
        self.proc_table.setHorizontalHeaderLabels(["PID", "Process Name", "Memory (MB)"])
        self.proc_table.horizontalHeader().setDefaultAlignment(
            Qt.AlignmentFlag.AlignLeft | Qt.AlignmentFlag.AlignVCenter
        )
        mem_hdr = self.proc_table.horizontalHeaderItem(2)
        if mem_hdr is not None:
            mem_hdr.setTextAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
        self.proc_table.setSelectionBehavior(QAbstractItemView.SelectionBehavior.SelectRows)
        self.proc_table.setSelectionMode(QAbstractItemView.SelectionMode.SingleSelection)
        self.proc_table.setEditTriggers(QAbstractItemView.EditTrigger.NoEditTriggers)
        self.proc_table.verticalHeader().setVisible(False)
        self.proc_table.setMinimumHeight(210)
        hdr = self.proc_table.horizontalHeader()
        hdr.setSectionResizeMode(0, QHeaderView.ResizeMode.ResizeToContents)
        hdr.setSectionResizeMode(1, QHeaderView.ResizeMode.Stretch)
        hdr.setSectionResizeMode(2, QHeaderView.ResizeMode.ResizeToContents)
        proc_vbox.addWidget(self.proc_table)

        layout.addWidget(proc_card)
        layout.addStretch(1)
        scroll.setWidget(container)
        outer.addWidget(scroll)

    def _make_metric_card(self, title: str) -> tuple[QFrame, QLabel, QLabel, QProgressBar]:
        card = QFrame()
        card.setObjectName("CardPanel")
        vbox = QVBoxLayout(card)
        vbox.setContentsMargins(12, 10, 12, 10)
        vbox.setSpacing(5)

        lbl_t = QLabel(title)
        lbl_t.setObjectName("SectionTitle")
        vbox.addWidget(lbl_t)

        lbl_val = QLabel("0%")
        lbl_val.setObjectName("TelemetryMono")
        vbox.addWidget(lbl_val)

        bar = QProgressBar()
        bar.setRange(0, 100)
        bar.setValue(0)
        bar.setTextVisible(False)
        vbox.addWidget(bar)

        lbl_sub = QLabel("")
        lbl_sub.setObjectName("MutedLabel")
        vbox.addWidget(lbl_sub)
        return card, lbl_val, lbl_sub, bar

    def _style_bar(self, bar: QProgressBar, pct: float) -> None:
        color = _bar_color(pct)
        bar.setValue(max(0, min(100, int(round(pct)))))
        bar.setStyleSheet(
            f"QProgressBar::chunk {{ background-color: {color}; border-radius: 3px; }}"
        )

    def _clear_layout(self, layout) -> None:
        while layout.count():
            item = layout.takeAt(0)
            w = item.widget()
            if w is not None:
                w.hide()
                w.setParent(None)
                w.deleteLater()
            elif item.layout() is not None:
                self._clear_layout(item.layout())

    def refresh_metrics(self) -> None:
        """Schedule off-UI-thread collection of CPU, RAM, Uptime, Battery, Disks, and Top Processes."""
        if self._shutting_down:
            return
        if self._sample_worker is not None and self._sample_worker.isRunning():
            return

        # First sample uses a brief interval (0.2s) off the UI thread so CPU never reports 0.0%
        cpu_interval = None if self._has_sampled else 0.2
        worker = _HealthSampleWorker(cpu_interval=cpu_interval, parent=self)
        self._sample_worker = worker
        worker.sampled.connect(self._apply_sample)

        def _cleanup() -> None:
            if self._sample_worker is worker:
                self._sample_worker = None
            worker.deleteLater()

        worker.finished.connect(_cleanup)
        worker.start()

    def _apply_sample(self, payload: dict[str, Any]) -> None:
        """Apply a completed background telemetry sample onto the UI widgets."""
        if self._shutting_down:
            return
        self._has_sampled = True
        m: dict[str, Any] = payload["metrics"]
        procs: list[dict[str, Any]] = payload["processes"]

        cpu_pct = float(m["cpu_percent"])
        self.lbl_cpu_val.setText(f"{cpu_pct:.1f}%")
        self.lbl_cpu_sub.setText(f"{m['cpu_physical']} physical / {m['cpu_logical']} logical cores")
        self._style_bar(self.bar_cpu, cpu_pct)

        ram_pct = float(m["ram_percent"])
        self.lbl_ram_val.setText(f"{m['ram_used_gb']:.1f} / {m['ram_total_gb']:.1f} GB ({ram_pct:.0f}%)")
        self.lbl_ram_sub.setText(f"{m['ram_total_gb'] - m['ram_used_gb']:.1f} GB available")
        self._style_bar(self.bar_ram, ram_pct)

        self.lbl_uptime.setText(f"Uptime: {m['uptime']}")
        batt = m["battery"]
        if batt:
            state = "Plugged In" if batt["plugged"] else "On Battery"
            self.lbl_battery.setText(f"Battery: {batt['percent']}% ({state})")
        else:
            self.lbl_battery.setText("Power: AC / Desktop (No Battery)")

        # Disks
        self._clear_layout(self.disks_layout)
        disks: list[dict[str, Any]] = m["disks"]
        if not disks:
            lbl = QLabel("No mounted drives detected.")
            lbl.setObjectName("MutedLabel")
            self.disks_layout.addWidget(lbl)
        else:
            for d in disks:
                row = QFrame()
                row.setObjectName("SubCard")
                hbox = QHBoxLayout(row)
                hbox.setContentsMargins(10, 6, 10, 6)
                hbox.setSpacing(10)

                lbl_drive = QLabel(f"{d['mount']} ({d['fstype']})")
                lbl_drive.setObjectName("TelemetryMono")
                lbl_drive.setMinimumWidth(110)
                hbox.addWidget(lbl_drive)

                bar = QProgressBar()
                bar.setRange(0, 100)
                bar.setFormat(f"{d['percent']:.0f}% used")
                self._style_bar(bar, float(d["percent"]))
                hbox.addWidget(bar, 1)

                lbl_free = QLabel(f"{d['free_gb']:.1f} GB free / {d['total_gb']:.1f} GB")
                lbl_free.setObjectName("MutedLabel")
                lbl_free.setMinimumWidth(165)
                lbl_free.setAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
                hbox.addWidget(lbl_free)
                self.disks_layout.addWidget(row)

        # Preserve selected PID across refreshes
        selected_pid: int | None = None
        sel_rows = self.proc_table.selectionModel().selectedRows()
        if sel_rows:
            pid_item = self.proc_table.item(sel_rows[0].row(), 0)
            if pid_item:
                try:
                    selected_pid = int(pid_item.text())
                except ValueError:
                    selected_pid = None

        self.proc_table.setRowCount(len(procs))
        for row_idx, proc in enumerate(procs):
            it_pid = QTableWidgetItem(str(proc["pid"]))
            it_name = QTableWidgetItem(proc["name"])
            it_ram = QTableWidgetItem(f"{proc['ram_mb']:.1f} MB")
            it_ram.setTextAlignment(Qt.AlignmentFlag.AlignRight | Qt.AlignmentFlag.AlignVCenter)
            self.proc_table.setItem(row_idx, 0, it_pid)
            self.proc_table.setItem(row_idx, 1, it_name)
            self.proc_table.setItem(row_idx, 2, it_ram)
            if selected_pid is not None and proc["pid"] == selected_pid:
                self.proc_table.selectRow(row_idx)

    # --- Action handlers ---

    def _on_export_report(self) -> None:
        self._run_callable("Export Diagnostic Report", health.task_export_diagnostic_report)

    def _on_crash_events(self) -> None:
        self._run_callable("Recent Crash & Error Log", health.task_recent_crash_events)

    def _on_audit_startup(self) -> None:
        self._run_callable("Audit Startup Items", health.task_audit_startup_items)

    def _on_outdated_apps(self) -> None:
        self._run_callable("Check Outdated Apps", health.task_check_outdated_apps)

    def _on_open_ports(self) -> None:
        self._run_callable("List Open TCP Ports", health.task_list_listening_ports)

    def _on_kill_selected(self) -> None:
        sel = self.proc_table.selectionModel().selectedRows()
        if not sel:
            QMessageBox.information(self, "No Process Selected", "Select a process in the table first.")
            return
        row = sel[0].row()
        pid = int(self.proc_table.item(row, 0).text())
        name = self.proc_table.item(row, 1).text()
        reply = QMessageBox.question(
            self,
            "End Process",
            f"Terminate '{name}' (PID {pid})?\nUnsaved work in that application may be lost.",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No,
        )
        if reply != QMessageBox.StandardButton.Yes:
            return
        self._run_callable(
            f"End Process {name}",
            lambda log: health.task_kill_process(pid, name, log),
            on_done=lambda _ok, _msg: self.refresh_metrics(),
        )
