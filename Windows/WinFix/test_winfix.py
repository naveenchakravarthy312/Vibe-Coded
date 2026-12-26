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


class TestGuiInstallerAndCatalog(unittest.TestCase):
    def test_normalize_and_classify_english_and_german(self) -> None:
        from core import gui_installer

        self.assertEqual(gui_installer.normalize_label("&Next >"), "next")
        self.assertEqual(gui_installer.normalize_label("  &Weiter >>  "), "weiter")
        self.assertEqual(gui_installer.normalize_label("I &accept the license..."), "i accept the license")

        # Unchecked license checkbox must beat Next/Install
        cb = gui_installer.ControlInfo(name="I &accept the terms in the License Agreement", kind="checkbox", cx=100, cy=200, checked=False)
        btn_next = gui_installer.ControlInfo(name="&Next >", kind="button", cx=300, cy=400)
        btn_cancel = gui_installer.ControlInfo(name="Cancel", kind="button", cx=400, cy=400)
        btn_back = gui_installer.ControlInfo(name="< &Back", kind="button", cx=200, cy=400)

        best = gui_installer.pick_best_control([btn_cancel, btn_back, btn_next, cb])
        self.assertIsNotNone(best)
        self.assertEqual(best[0].name, cb.name)
        self.assertEqual(best[1], "checkbox")

        # Once checked, Next should be picked
        cb.checked = True
        best2 = gui_installer.pick_best_control([btn_cancel, btn_back, btn_next, cb])
        self.assertIsNotNone(best2)
        self.assertEqual(best2[0].name, btn_next.name)
        self.assertEqual(best2[1], "next")

        # German Finish button beats Next and avoids Abbrechen / Neu starten / Starten
        de_controls = [
            gui_installer.ControlInfo(name="Abbrechen", kind="button", cx=10, cy=10),
            gui_installer.ControlInfo(name="PC neu starten", kind="button", cx=20, cy=10),
            gui_installer.ControlInfo(name="App jetzt starten", kind="checkbox", cx=30, cy=10, checked=False),
            gui_installer.ControlInfo(name="&Fertigstellen", kind="button", cx=40, cy=10),
        ]
        best_de = gui_installer.pick_best_control(de_controls)
        self.assertIsNotNone(best_de)
        self.assertEqual(best_de[0].name, "&Fertigstellen")
        self.assertEqual(best_de[1], "finish")

        # Inno Setup Install Mode dialog must pick user-scope ("for me" / "nur für Sie") over all-users
        inno_de = [
            gui_installer.ControlInfo(name="Installation für &alle Benutzer", kind="button", cx=100, cy=200),
            gui_installer.ControlInfo(name="Installation nur für &Sie (empfohlen)", kind="button", cx=100, cy=140),
            gui_installer.ControlInfo(name="Abbrechen", kind="button", cx=200, cy=300),
        ]
        best_inno_de = gui_installer.pick_best_control(inno_de)
        self.assertIsNotNone(best_inno_de)
        self.assertIn("Sie", best_inno_de[0].name)

        inno_en = [
            gui_installer.ControlInfo(name="Install for &all users", kind="button", cx=100, cy=200),
            gui_installer.ControlInfo(name="Install for &me only (recommended)", kind="button", cx=100, cy=140),
            gui_installer.ControlInfo(name="Cancel", kind="button", cx=200, cy=300),
        ]
        best_inno_en = gui_installer.pick_best_control(inno_en)
        self.assertIsNotNone(best_inno_en)
        self.assertIn("me only", best_inno_en[0].name)

    def test_avoid_list_blocks_destructive_and_launch_controls(self) -> None:
        from core import gui_installer

        blocked = [
            gui_installer.ControlInfo(name="Cancel", kind="button", cx=1, cy=1),
            gui_installer.ControlInfo(name="Uninstall", kind="button", cx=1, cy=1),
            gui_installer.ControlInfo(name="Restart Now", kind="button", cx=1, cy=1),
            gui_installer.ControlInfo(name="No", kind="button", cx=1, cy=1),
            gui_installer.ControlInfo(name="Launch Application", kind="checkbox", cx=1, cy=1, checked=False),
            gui_installer.ControlInfo(name="Browse...", kind="button", cx=1, cy=1),
        ]
        for ctrl in blocked:
            self.assertIsNone(gui_installer.classify_control(ctrl), msg=f"Should avoid {ctrl.name}")

    def test_apps_catalog_schema_and_gui_entries(self) -> None:
        import json

        data = json.loads((WINFIX_DIR / "apps.json").read_text(encoding="utf-8"))
        apps = data.get("apps", [])
        self.assertEqual(len(apps), 63)

        ids = [a["id"] for a in apps]
        self.assertEqual(len(ids), len(set(ids)), "Duplicate app IDs in apps.json")

        valid_methods = {"winget", "direct_url", "gui_installer"}
        gui_apps = []
        for a in apps:
            self.assertIn("name", a)
            self.assertIn("category", a)
            self.assertIn(a["method"], valid_methods)
            if a["method"] == "gui_installer":
                gui_apps.append(a["id"])
                self.assertTrue(
                    a.get("direct_url") or a.get("web_url") or a.get("winget_id"),
                    f"gui_installer app {a['id']} needs direct_url, winget_id, or web_url",
                )
        self.assertGreaterEqual(len(gui_apps), 4)
        self.assertIn("oplus-connect", gui_apps)
        self.assertIn("rustdesk", gui_apps)
        self.assertIn("unigetui", gui_apps)
        self.assertIn("faststone-viewer", gui_apps)

    def test_new_actions_and_shortcuts(self) -> None:
        self.assertEqual(len(actions.ADMIN_SHORTCUTS), 18)
        self.assertEqual(len(actions.steps_show_wifi_passwords()), 1)
        self.assertEqual(len(actions.steps_rebuild_search_index()), 1)
        self.assertEqual(len(actions.steps_reset_store_cache()), 1)
        self.assertEqual(len(actions.steps_chkdsk_readonly()), 1)
        self.assertTrue(actions.steps_rebuild_search_index()[0].requires_admin)
        self.assertTrue(actions.steps_chkdsk_readonly()[0].requires_admin)
        self.assertFalse(actions.steps_reset_store_cache()[0].requires_admin)

    def test_listening_ports_helper_runs(self) -> None:
        logs: list[tuple[str, str]] = []
        ok, msg = health.task_list_listening_ports(lambda lvl, m: logs.append((lvl, m)))
        self.assertTrue(ok)
        self.assertIn("port", msg.lower())


class TestWinFixSecurityAndValidation(unittest.TestCase):
    def test_uac_launcher_script_returns_nonzero_on_cancel(self) -> None:
        logs: list[tuple[str, str]] = []
        captured_launchers: list[str] = []

        class _CancelledProc:
            returncode = 1

            def communicate(self):
                return ("", "The operation was canceled by the user.")

            def poll(self):
                return self.returncode

        def _fake_popen(cmd, **_kwargs):
            captured_launchers.append(cmd[-1])
            return _CancelledProc()

        step = workers.ShellStep("ipconfig /flushdns", title="Flush", requires_admin=True)
        with mock.patch.object(workers.subprocess, "Popen", side_effect=_fake_popen):
            rc = workers._run_elevated_step(step, lambda lvl, msg: logs.append((lvl, msg)))

        self.assertEqual(rc, 1)
        self.assertEqual(len(captured_launchers), 1)
        launcher = captured_launchers[0]
        self.assertIn("try {", launcher)
        self.assertIn("-ErrorAction Stop", launcher)
        self.assertIn("if ($null -eq $p) { exit 1 }", launcher)
        self.assertIn("} catch { Write-Error $_; exit 1 }", launcher)

    def test_list_form_shell_step_runs_without_shell(self) -> None:
        logs: list[tuple[str, str]] = []
        seen_calls: list[tuple[object, bool]] = []

        class _FakeProc:
            stdout = ["hello from list\n"]

            def wait(self) -> int:
                return 0

            def poll(self) -> int:
                return 0

        def _fake_popen(cmd, **kwargs):
            seen_calls.append((cmd, kwargs.get("shell")))
            return _FakeProc()

        step = workers.ShellStep(["winget", "upgrade", "--all"], title="Upgrade")
        with mock.patch.object(workers.subprocess, "Popen", side_effect=_fake_popen):
            rc = workers.run_streaming_command(step, lambda lvl, msg: logs.append((lvl, msg)))

        self.assertEqual(rc, 0)
        self.assertEqual(seen_calls, [(["winget", "upgrade", "--all"], False)])
        self.assertIn(("OUT", "hello from list"), logs)

    def test_winget_id_validation_and_list_form_invocation(self) -> None:
        from core import apps_manager

        self.assertTrue(apps_manager.is_valid_winget_id("Mozilla.Firefox"))
        self.assertTrue(apps_manager.is_valid_winget_id("Notepad++.Notepad++"))
        self.assertTrue(apps_manager.is_valid_winget_id("7zip.7zip-beta_1"))
        for bad_id in ["", "foo bar", 'id" & calc.exe', "pkg;rm -rf /", "a|b", "id$(whoami)"]:
            self.assertFalse(apps_manager.is_valid_winget_id(bad_id), msg=f"Should reject {bad_id!r}")

        logs: list[tuple[str, str]] = []
        bad_app = {"name": "Evil", "winget_id": 'Bad" & calc.exe', "method": "winget"}
        with (
            mock.patch.object(apps_manager, "IS_WINDOWS", True),
            mock.patch.object(apps_manager, "is_admin", return_value=True),
            mock.patch.object(apps_manager, "run_streaming_command") as mock_run,
        ):
            ok, msg = apps_manager.task_install_app(bad_app, lambda l, m: logs.append((l, m)))
            self.assertFalse(ok)
            self.assertIn("Invalid winget_id", msg)
            mock_run.assert_not_called()

            good_app = {"name": "Firefox", "winget_id": "Mozilla.Firefox", "method": "winget"}
            mock_run.return_value = 0
            ok2, _ = apps_manager.task_install_app(good_app, lambda l, m: logs.append((l, m)))
            self.assertTrue(ok2)
            step_arg = mock_run.call_args[0][0]
            self.assertIsInstance(step_arg.command, list)
            self.assertEqual(step_arg.command[:4], ["winget", "install", "--id", "Mozilla.Firefox"])

    def test_safe_dir_name_rejects_traversal_and_protects_uninstall(self) -> None:
        from core import apps_manager

        with tempfile.TemporaryDirectory() as tmp:
            base = Path(tmp)
            self.assertEqual(apps_manager._safe_dir_name("Notepad++", base), "Notepad++")
            self.assertEqual(apps_manager._safe_dir_name("O+ Connect", base), "O+ Connect")
            for bad_name in ["", "   ", ".", "..", "../escape", "..\\escape", "a/b", "a\\b", "C:\\Windows", "bad\x00name"]:
                with self.assertRaises(ValueError, msg=f"Should reject {bad_name!r}"):
                    apps_manager._safe_dir_name(bad_name, base)

            logs: list[tuple[str, str]] = []
            with (
                mock.patch.object(apps_manager, "get_portable_apps_root", return_value=base),
                mock.patch.object(apps_manager.shutil, "rmtree") as mock_rm,
            ):
                ok, msg = apps_manager.task_uninstall_app(
                    {"name": "../victim", "winget_id": ""},
                    lambda l, m: logs.append((l, m)),
                )
                self.assertFalse(ok)
                self.assertIn("Unsafe", msg)
                mock_rm.assert_not_called()

    def test_url_scheme_validation_blocks_non_http(self) -> None:
        from core import apps_manager

        self.assertTrue(apps_manager.is_safe_http_url("https://example.com/app"))
        self.assertTrue(apps_manager.is_safe_http_url("http://example.com"))
        for bad_url in ["", "file:///etc/passwd", "javascript:alert(1)", "cmd.exe", "ms-msdt:/id", "https://"]:
            self.assertFalse(apps_manager.is_safe_http_url(bad_url), msg=f"Should reject {bad_url!r}")

        logs: list[tuple[str, str]] = []
        ok, msg = apps_manager._open_fallback_webpage(
            {"name": "BadApp", "web_url": "file:///C:/Windows/System32/calc.exe"},
            lambda l, m: logs.append((l, m)),
        )
        self.assertFalse(ok)
        self.assertIn("Blocked unsafe fallback URL", msg)


if __name__ == "__main__":
    unittest.main(verbosity=2)

