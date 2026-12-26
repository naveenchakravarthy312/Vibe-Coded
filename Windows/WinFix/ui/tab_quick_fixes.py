"""Tab 1: Quick Fixes & Diagnostics."""

from __future__ import annotations

from PyQt6.QtWidgets import (
    QFrame,
    QGridLayout,
    QInputDialog,
    QLabel,
    QMessageBox,
    QPushButton,
    QScrollArea,
    QVBoxLayout,
    QWidget,
)

from core import actions


class QuickFixesTab(QWidget):
    """Button-driven control panel for Network, System Recovery, and Phone Sync diagnostics."""

    def __init__(self, run_steps_cb, run_callable_cb, refresh_telemetry_cb=None, parent=None):
        super().__init__(parent)
        self._run_steps = run_steps_cb
        self._run_callable = run_callable_cb
        self._refresh_telemetry = refresh_telemetry_cb
        self._build_ui()

    def _build_ui(self) -> None:
        outer = QVBoxLayout(self)
        outer.setContentsMargins(8, 8, 8, 8)

        scroll = QScrollArea()
        scroll.setWidgetResizable(True)
        container = QWidget()
        layout = QVBoxLayout(container)
        layout.setSpacing(12)

        # 1. Network & Connectivity
        net_card = self._make_card(
            "Network & Connectivity",
            "Immediate DNS, DHCP, latency, Wi-Fi passwords, custom host checks, Cloudflare DNS, and Winsock recovery.",
            [
                ("Flush DNS && Renew IP", "ipconfig /flushdns + /renew", True, self._on_flush_dns),
                ("Test Internet && Ping", "DNS + ping 1.1.1.1 & google.com", False, self._on_test_ping),
                ("Show IP && Wi-Fi Info", "ipconfig /all + netsh wlan interfaces", False, self._on_ip_wifi_info),
                ("Show Saved Wi-Fi Passwords", "Lists saved SSIDs & cleartext passwords", False, self._on_wifi_passwords),
                ("Test Custom Host / Port...", "DNS, optional TCP port & ping check", False, self._on_custom_host),
                ("Reset Network Stack", "netsh winsock & int ip reset (Admin)", False, self._on_reset_network),
                ("Set Cloudflare DNS (1.1.1.1)", "Switch active adapters to 1.1.1.1 / 1.0.0.1 (Admin)", False, self._on_cloudflare_dns),
                ("Reset DNS to Auto (DHCP)", "Restore router/ISP automatic DNS (Admin)", False, self._on_dhcp_dns),
            ],
        )
        layout.addWidget(net_card)

        # 2. System & Shell Recovery
        sys_card = self._make_card(
            "System & Shell Recovery",
            "Recover frozen taskbar, audio, search, Store, icons, print queues, Windows Update, disk health, and system files.",
            [
                ("Restart Explorer / Taskbar", "Kills and restarts explorer.exe", True, self._on_restart_explorer),
                ("Flush Icon && Thumb Cache", "Clears IconCache & thumbcache + Explorer", False, self._on_flush_icons),
                ("Restart Audio Service", "Restarts Audiosrv & AudioEndpointBuilder (Admin)", False, self._on_restart_audio),
                ("Fix Stuck Printer", "Clears Spooler queue (Admin)", False, self._on_fix_printer),
                ("Clean Temp && Update Cache", "Wipes %TEMP% safely", False, self._on_clean_temp),
                ("Reset Windows Update", "Restarts wuauserv/bits/cryptsvc & clears cache (Admin)", False, self._on_reset_wu),
                ("Rebuild Search Index", "Restarts WSearch & schedules re-index (Admin)", False, self._on_rebuild_search),
                ("Reset Microsoft Store Cache", "Runs wsreset.exe -i for Store & Winget", False, self._on_reset_store),
                ("Repair System Files (SFC)", "Runs sfc /scannow (Admin)", False, self._on_sfc),
                ("Repair Image (DISM)", "DISM /RestoreHealth (Admin)", False, self._on_dism),
                ("Check Drive (CHKDSK Read-Only)", "Read-only NTFS check on C: without reboot (Admin)", False, self._on_chkdsk),
                ("Battery && Power Report", "Generates powercfg battery/sleep report", False, self._on_battery_report),
                ("Create Restore Point", "Creates 'WinFix Pre-Troubleshooting' checkpoint (Admin)", False, self._on_restore_point),
            ],
        )
        layout.addWidget(sys_card)

        # 3. Phone Sync & O+ Connect Doctor
        phone_card = self._make_card(
            "Phone Sync & O+ Connect Doctor",
            "Verify/restart Windows Push Notifications, Bluetooth, Wi-Fi Direct, WebView2, and Private firewall rules.",
            [
                ("Check Phone Sync Services", "WPNService, Bluetooth, Wi-Fi Direct & WebView2", True, self._on_check_phone),
                ("Restart Phone Sync Services", "Restarts WPNService & Bluetooth (Admin)", False, self._on_restart_phone),
                ("Fix O+ Connect Firewall", "Allow O+ Connect on Private networks (Admin)", False, self._on_fix_firewall),
            ],
        )
        layout.addWidget(phone_card)

        layout.addStretch(1)
        scroll.setWidget(container)
        outer.addWidget(scroll)

    def _make_card(
        self,
        title: str,
        subtitle: str,
        buttons: list[tuple[str, str, bool, object]],
    ) -> QFrame:
        card = QFrame()
        card.setObjectName("CardPanel")
        vbox = QVBoxLayout(card)
        vbox.setContentsMargins(12, 10, 12, 12)
        vbox.setSpacing(6)

        lbl_title = QLabel(title)
        lbl_title.setObjectName("SectionTitle")
        vbox.addWidget(lbl_title)

        lbl_sub = QLabel(subtitle)
        lbl_sub.setObjectName("MutedLabel")
        lbl_sub.setWordWrap(True)
        vbox.addWidget(lbl_sub)

        grid = QGridLayout()
        grid.setSpacing(8)
        cols = 2
        for col in range(cols):
            grid.setColumnStretch(col, 1)
        for idx, (btn_text, hint, is_primary, slot) in enumerate(buttons):
            cell = QWidget()
            cell.setObjectName("TransparentCell")
            cell_layout = QVBoxLayout(cell)
            cell_layout.setContentsMargins(0, 0, 0, 0)
            cell_layout.setSpacing(3)

            btn = QPushButton(btn_text)
            if is_primary:
                btn.setObjectName("PrimaryButton")
            btn.clicked.connect(slot)
            cell_layout.addWidget(btn)

            lbl_hint = QLabel(hint)
            lbl_hint.setObjectName("MutedLabel")
            cell_layout.addWidget(lbl_hint)

            grid.addWidget(cell, idx // cols, idx % cols)

        vbox.addLayout(grid)
        return card

    def _notify_telemetry(self, _ok: bool, _msg: str) -> None:
        if self._refresh_telemetry:
            self._refresh_telemetry()

    # --- Action handlers ---

    def _on_flush_dns(self) -> None:
        self._run_steps("Flush DNS & Renew IP", actions.steps_flush_dns_renew(), on_done=self._notify_telemetry)

    def _on_test_ping(self) -> None:
        self._run_callable("Test Internet & Ping", actions.task_test_internet_ping)

    def _on_ip_wifi_info(self) -> None:
        self._run_steps("Show IP & Wi-Fi Info", actions.steps_show_ip_wifi_info())

    def _on_wifi_passwords(self) -> None:
        self._run_steps("Show Saved Wi-Fi Passwords", actions.steps_show_wifi_passwords())

    def _on_custom_host(self) -> None:
        text, ok = QInputDialog.getText(
            self,
            "Test Custom Host / Port",
            "Enter hostname or IP (optionally host:port, e.g. github.com:443):",
            text="1.1.1.1:443",
        )
        if not ok or not text.strip():
            return
        raw = text.strip()
        host = raw
        port: int | None = None
        if ":" in raw and raw.count(":") == 1:
            h_part, p_part = raw.split(":", 1)
            if p_part.isdigit():
                host = h_part.strip()
                port = int(p_part)
        self._run_callable(
            f"Test Host ({raw})",
            lambda log: actions.task_test_custom_host(host, port, log),
        )

    def _on_cloudflare_dns(self) -> None:
        self._run_steps("Set Cloudflare DNS", actions.steps_set_cloudflare_dns(), on_done=self._notify_telemetry)

    def _on_dhcp_dns(self) -> None:
        self._run_steps("Reset DNS to DHCP", actions.steps_reset_dhcp_dns(), on_done=self._notify_telemetry)

    def _on_reset_network(self) -> None:
        def _after(ok: bool, _msg: str) -> None:
            self._notify_telemetry(ok, _msg)
            if ok:
                QMessageBox.information(
                    self,
                    "Reboot Recommended",
                    "Network stack reset completed.\nPlease reboot Windows for Winsock and TCP/IP changes to take full effect.",
                )

        self._run_steps("Reset Network Stack", actions.steps_reset_network_stack(), on_done=_after)

    def _on_restart_explorer(self) -> None:
        self._run_steps("Restart Explorer / Taskbar", actions.steps_restart_explorer())

    def _on_flush_icons(self) -> None:
        self._run_steps("Flush Icon & Thumbnail Cache", actions.steps_flush_icon_cache())

    def _on_restart_audio(self) -> None:
        self._run_steps("Restart Audio Service", actions.steps_restart_audio_service())

    def _on_fix_printer(self) -> None:
        self._run_steps("Fix Stuck Printer", actions.steps_fix_stuck_printer())

    def _on_clean_temp(self) -> None:
        self._run_callable("Clean Temp & Update Cache", actions.task_clean_temp_cache)

    def _on_reset_wu(self) -> None:
        self._run_steps("Reset Windows Update Components", actions.steps_reset_windows_update())

    def _on_rebuild_search(self) -> None:
        self._run_steps("Rebuild Windows Search Index", actions.steps_rebuild_search_index())

    def _on_reset_store(self) -> None:
        self._run_steps("Reset Microsoft Store Cache", actions.steps_reset_store_cache())

    def _on_sfc(self) -> None:
        self._run_steps("Repair System Files (SFC)", actions.steps_repair_sfc())

    def _on_dism(self) -> None:
        self._run_steps("DISM RestoreHealth", actions.steps_dism_restore_health())

    def _on_chkdsk(self) -> None:
        self._run_steps("CHKDSK Read-Only", actions.steps_chkdsk_readonly())

    def _on_battery_report(self) -> None:
        self._run_callable("Battery & Power Report", actions.task_battery_power_report)

    def _on_restore_point(self) -> None:
        self._run_steps("Create System Restore Point", actions.steps_create_restore_point())

    def _on_check_phone(self) -> None:
        self._run_callable("Check Phone Sync Services", actions.task_check_phone_sync_services)

    def _on_restart_phone(self) -> None:
        self._run_steps("Restart Phone Sync Services", actions.steps_restart_phone_sync_services())

    def _on_fix_firewall(self) -> None:
        self._run_steps("Fix O+ Connect Firewall", actions.steps_fix_oplus_firewall())
