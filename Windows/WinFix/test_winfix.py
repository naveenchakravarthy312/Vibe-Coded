#!/usr/bin/env python3
"""Lightweight unit tests for WinFix core fixes (elevated PS flush, DNS/WU actions, Desktop path, cancellation, HealthTab)."""

from __future__ import annotations

import os
import sys
import tempfile
import threading
import time
import unittest
from pathlib import Path
from unittest import mock

WINFIX_DIR = Path(__file__).resolve().parent
if str(WINFIX_DIR) not in sys.path:
    sys.path.insert(0, str(WINFIX_DIR))

from core import actions, health, system_info, workers  # noqa: E402


class TestWinFixPowerShellScripts(unittest.TestCase):
    def test_elevated_powershell_script_flushes_output_in_finally(self) -> None:
        script = workers.build_elevated_powershell_script(
            "Write-Output 'No adapters'; exit 1",
            r"C:\Temp\user's_dir\out.log",
            r"C:\Temp\user's_dir\err.log",
        )
        # Must stream output as objects arrive and flush inside finally so exit 1 cannot skip Set-Content
        self.assertIn("} catch {", script)
        self.assertIn("} finally {", script)
        finally_section = script.split("} finally {", 1)[1]
        self.assertIn("Set-Content -Path 'C:\\Temp\\user''s_dir\\out.log'", finally_section)
        self.assertIn("Set-Content -Path 'C:\\Temp\\user''s_dir\\err.log'", finally_section)

    def test_run_elevated_step_reads_flushed_error_output_on_nonzero_exit(self) -> None:
        logs: list[tuple[str, str]] = []
        captured_script: list[str] = []

        class _FakeProc:
            returncode = 1

            def __init__(self, script_path: str, out_path: str, err_path: str) -> None:
                self._script_path = script_path
                self._out_path = out_path
                self._err_path = err_path

            def communicate(self):
                captured_script.append(Path(self._script_path).read_text(encoding="utf-8"))
                Path(self._out_path).write_text("Adapter check failed\n", encoding="utf-8")
                Path(self._err_path).write_text("No active physical network adapters found.\n", encoding="utf-8")
                return ("", "")

            def poll(self):
                return self.returncode

        def _fake_popen(cmd, **_kwargs):
            # Extract generated .ps1 path from launcher command
            launcher = cmd[-1]
            ps1_start = launcher.index('-File "') + len('-File "')
            ps1_end = launcher.index('"', ps1_start)
            ps1_path = launcher[ps1_start:ps1_end]
            base = ps1_path[:-4]  # strip .ps1
            return _FakeProc(ps1_path, base + ".out.log", base + ".err.log")

        step = actions.steps_set_cloudflare_dns()[0]
        with mock.patch.object(workers.subprocess, "Popen", side_effect=_fake_popen):
            rc = workers._run_elevated_step(step, lambda lvl, msg: logs.append((lvl, msg)))

        self.assertEqual(rc, 1)
        self.assertTrue(captured_script)
        self.assertIn("} finally {", captured_script[0])
        self.assertIn(("OUT", "Adapter check failed"), logs)
        self.assertIn(("ERR", "No active physical network adapters found."), logs)

    def test_dns_steps_throw_instead_of_bare_exit(self) -> None:
        for fn in (actions.steps_set_cloudflare_dns, actions.steps_reset_dhcp_dns):
            steps = fn()
            self.assertEqual(len(steps), 1)
            cmd = steps[0].command
            self.assertNotIn("exit 1", cmd)
            self.assertIn("throw 'No active physical network adapters found.'", cmd)
            self.assertIn("-ErrorAction Stop", cmd)

    def test_reset_windows_update_propagates_failures(self) -> None:
        steps = actions.steps_reset_windows_update()
        self.assertEqual(len(steps), 1)
        cmd = steps[0].command
        self.assertIn("Stop-Service -Name $s -Force -ErrorAction Stop", cmd)
        self.assertIn("Remove-Item -LiteralPath $item.FullName -Recurse -Force -ErrorAction Stop", cmd)
        self.assertIn("Start-Service -Name $s -ErrorAction Stop", cmd)
        self.assertIn("} finally {", cmd)
        self.assertIn("if ($row.Status -ne 'Running')", cmd)
        self.assertIn("if ($errors.Count -gt 0) { throw", cmd)

    def test_decode_output_file_strips_utf8_bom(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            bom_path = Path(tmp) / "ps_bom.log"
            bom_path.write_bytes("\ufeffAdapter reset complete\r\nDNS aktualisiert: üöäß\r\n".encode("utf-8"))
            self.assertEqual(
                workers._decode_output_file(str(bom_path), is_powershell=True),
                ["Adapter reset complete", "DNS aktualisiert: üöäß"],
            )

            plain_path = Path(tmp) / "ps_plain.log"
            plain_path.write_bytes("Plain UTF-8 line: café\nSecond line\n".encode("utf-8"))
            self.assertEqual(
                workers._decode_output_file(str(plain_path), is_powershell=True),
                ["Plain UTF-8 line: café", "Second line"],
            )


class TestWinFixDesktopAndCancellation(unittest.TestCase):
    def test_desktop_dir_prefers_windows_known_folder_and_falls_back(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            onedrive_desktop = root / "OneDrive" / "Desktop"
            onedrive_desktop.mkdir(parents=True)
            profile_desktop = root / "Desktop"
            profile_desktop.mkdir(parents=True)

            with (
                mock.patch.object(system_info, "IS_WINDOWS", True),
                mock.patch.object(system_info, "_windows_known_folder_desktop", return_value=onedrive_desktop),
            ):
                self.assertEqual(system_info.get_desktop_dir(), onedrive_desktop)

            with (
                mock.patch.object(system_info, "IS_WINDOWS", True),
                mock.patch.object(system_info, "_windows_known_folder_desktop", return_value=None),
                mock.patch.dict(os.environ, {"USERPROFILE": str(root)}),
            ):
                self.assertEqual(system_info.get_desktop_dir(), profile_desktop)

            missing_profile = root / "missing_user"
            with (
                mock.patch.object(system_info, "IS_WINDOWS", True),
                mock.patch.object(system_info, "_windows_known_folder_desktop", return_value=None),
                mock.patch.dict(os.environ, {"USERPROFILE": str(missing_profile)}),
            ):
                self.assertEqual(system_info.get_desktop_dir(), Path.home())

    def test_run_cancellable_subprocess_aborts_promptly(self) -> None:
        cancel_ev = threading.Event()
        holder: list = []

        def _trigger_cancel() -> None:
            time.sleep(0.15)
            cancel_ev.set()

        t = threading.Thread(target=_trigger_cancel, daemon=True)
        t.start()
        t0 = time.monotonic()
        rc, _out, err = workers.run_cancellable_subprocess(
            [sys.executable, "-c", "import time; time.sleep(10)"],
            timeout=15.0,
            cancel_event=cancel_ev,
            proc_holder=holder,
        )
        elapsed = time.monotonic() - t0
        t.join(timeout=1.0)
        self.assertEqual(rc, -1)
        self.assertEqual(err, "Cancelled")
        self.assertLess(elapsed, 3.0)
        self.assertEqual(holder, [])

    def test_health_tab_samples_off_ui_thread_with_nonzero_first_interval(self) -> None:
        try:
            from PyQt6.QtWidgets import QApplication
        except ImportError:
            self.skipTest("PyQt6 unavailable")

        os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
        from ui.tab_health import HealthTab

        app = QApplication.instance() or QApplication([])
        seen_intervals: list[float | None] = []
        seen_threads: list[int] = []
        ui_thread_id = threading.get_ident()

        def _fake_payload(cpu_interval=None, proc_limit=8):
            seen_intervals.append(cpu_interval)
            seen_threads.append(threading.get_ident())
            return {
                "metrics": {
                    "cpu_percent": 14.5,
                    "cpu_logical": 8,
                    "cpu_physical": 4,
                    "ram_used_gb": 4.0,
                    "ram_total_gb": 16.0,
                    "ram_percent": 25.0,
                    "uptime": "1h 5m",
                    "battery": None,
                    "disks": [],
                },
                "processes": [{"pid": 123, "name": "python3", "ram_mb": 42.0}],
            }

        with mock.patch.object(health, "collect_health_payload", side_effect=_fake_payload):
            tab = HealthTab(lambda *_a, **_kw: None)
            deadline = time.monotonic() + 3.0
            while not tab._has_sampled and time.monotonic() < deadline:
                app.processEvents()
                time.sleep(0.02)
            self.assertTrue(tab._has_sampled)
            self.assertEqual(seen_intervals[0], 0.2)
            self.assertNotEqual(seen_threads[0], ui_thread_id)
            self.assertEqual(tab.lbl_cpu_val.text(), "14.5%")
            tab.shutdown()
            tab.close()


if __name__ == "__main__":
    unittest.main(verbosity=2)
