#!/usr/bin/env python3
"""
Comprehensive test suite for VibeRoutines (`core.py`, `daemon.py`, `ui.py`).
Covers starter seeding, time-window edge cases (midnight wrap-around),
stateful If -> Then -> Revert lifecycle, multi-step schedule transitions,
hot-reload, system installer dry-run, and headless PyQt6 UI smoke testing.
"""

from __future__ import annotations

import datetime as _dt
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

# Allow importing from Linux/VibeRoutines directly
APP_DIR = Path(__file__).resolve().parent
if str(APP_DIR) not in sys.path:
    sys.path.insert(0, str(APP_DIR))

os.environ["VIBEROUTINES_SKIP_VENV"] = "1"

import core  # noqa: E402
import daemon  # noqa: E402


class FakeProcess:
    def __init__(self, pid: int = 9999) -> None:
        self.pid = pid
        self.terminated = False

    def poll(self):
        return 0 if self.terminated else None


class FakeProbe(core.SystemProbe):
    def __init__(self) -> None:
        super().__init__()
        self.fake_procs = []
        self.fake_focused = ("", "")
        self.fake_volumes = []
        self.fake_usb = []
        self.fake_wifi = ""
        self.fake_tailscale = (False, "stopped")
        self.fake_bt = []
        self.fake_idle_ms = 0

    def list_running_processes(self):
        return list(self.fake_procs)

    def get_focused_window(self):
        return self.fake_focused

    def list_mounted_volumes(self):
        return list(self.fake_volumes)

    def list_usb_hardware(self):
        return list(self.fake_usb)

    def get_active_wifi_ssid(self):
        return self.fake_wifi

    def get_tailscale_status(self):
        return self.fake_tailscale

    def list_connected_bluetooth(self):
        return list(self.fake_bt)

    def get_session_idle_ms(self):
        return self.fake_idle_ms


class FakeExecutor(core.ActionExecutor):
    def __init__(self) -> None:
        self.brightness_current = 75
        self.brightness_calls = []
        self.audio_state = {"backend": "wpctl", "sink": "@DEFAULT_AUDIO_SINK@", "volume": 60, "muted": False}
        self.audio_calls = []
        self.power_profile = "balanced"
        self.power_calls = []
        self.inhibit_procs = []
        self.dnd_procs = []
        self.spawned_cmds = []
        self.terminated_procs = []

    def get_monitor_brightness(self, bus=None):
        return self.brightness_current

    def set_monitor_brightness(self, brightness, bus=None):
        self.brightness_current = int(brightness)
        self.brightness_calls.append((int(brightness), bus))
        return True, f"ddcutil setvcp 10 {int(brightness)}"

    def start_keep_awake(self, what="idle:sleep", why="VibeRoutines"):
        p = FakeProcess(pid=1000 + len(self.inhibit_procs))
        self.inhibit_procs.append((what, why, p))
        return p, f"systemd-inhibit --what={what} (pid {p.pid})"

    def get_audio_state(self, sink="@DEFAULT_AUDIO_SINK@"):
        return dict(self.audio_state)

    def set_audio_state(self, volume=None, mute="unchanged", sink="@DEFAULT_AUDIO_SINK@"):
        if volume is not None:
            self.audio_state["volume"] = int(volume)
        if mute == "mute":
            self.audio_state["muted"] = True
        elif mute == "unmute":
            self.audio_state["muted"] = False
        self.audio_calls.append((volume, mute, sink))
        return True, f"wpctl vol={volume} mute={mute}"

    def get_power_profile(self):
        return self.power_profile

    def set_power_profile(self, profile):
        self.power_profile = profile
        self.power_calls.append(profile)
        return True, f"powerprofilesctl set {profile}"

    def start_plasma_dnd(self, reason="DND"):
        p = FakeProcess(pid=2000 + len(self.dnd_procs))
        self.dnd_procs.append((reason, p))
        return p, f"Plasma DND inhibited (pid {p.pid})"

    def run_shell_command(self, command, working_dir="", reap=True):
        p = FakeProcess(pid=3000 + len(self.spawned_cmds))
        self.spawned_cmds.append((command, working_dir, p))
        return p, f"launched `{command}` (pid {p.pid})"

    def terminate_process(self, proc, kill_group=True):
        proc.terminated = True
        self.terminated_procs.append(proc)


class TestTimeWindowsAndSeeding(unittest.TestCase):
    def test_starter_templates_seeded(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "routines.json"
            store = core.RoutineStore(path=path)
            routines = store.load()
            self.assertTrue(path.exists())
            self.assertEqual(len(routines), 3)

            r1, r2, r3 = routines
            self.assertEqual(r1["name"], "Winter Daylight Monitor Brightness")
            self.assertTrue(r1["enabled"])
            sched = r1["actions"][0]["schedule"]
            self.assertEqual(len(sched), 6)
            self.assertEqual(
                [(s["start_time"], s["end_time"], s["brightness"]) for s in sched],
                [
                    ("06:00", "08:00", 10),
                    ("08:00", "10:00", 25),
                    ("10:00", "15:30", 50),
                    ("15:30", "16:30", 30),
                    ("16:30", "20:30", 15),
                    ("20:30", "06:00", 5),
                ],
            )

            self.assertEqual(r2["name"], "scrcpy Tablet Session")
            self.assertFalse(r2["enabled"])
            self.assertEqual(r2["triggers"][0]["app_name"], "scrcpy")

            self.assertEqual(r3["name"], "PORTABLE USB Workspace")
            self.assertFalse(r3["enabled"])
            self.assertEqual(r3["triggers"][0]["value"], "PORTABLE")

    def test_overnight_time_window_and_weekdays(self):
        # 20:30-06:00 overnight wrap
        t_late_mon = _dt.datetime(2026, 12, 7, 22, 0)   # Mon 22:00
        t_early_tue = _dt.datetime(2026, 12, 8, 3, 15)  # Tue 03:15 (carries over from Mon)
        t_mid_tue = _dt.datetime(2026, 12, 8, 12, 0)    # Tue 12:00

        self.assertTrue(core.time_in_window(t_late_mon, "20:30", "06:00", ["Mon"]))
        self.assertTrue(core.time_in_window(t_early_tue, "20:30", "06:00", ["Mon"]))
        self.assertFalse(core.time_in_window(t_early_tue, "20:30", "06:00", ["Tue"]))
        self.assertFalse(core.time_in_window(t_mid_tue, "20:30", "06:00", core.DAYS_OF_WEEK))


class TestStatefulRoutineEngine(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.tmp_path = Path(self._tmp.name)
        self.routines_path = self.tmp_path / "routines.json"
        self.history_path = self.tmp_path / "history.log"
        self.state_path = self.tmp_path / "state.json"

        self.store = core.RoutineStore(path=self.routines_path)
        self.logger = core.HistoryLogger(path=self.history_path)
        self.probe = FakeProbe()
        self.executor = FakeExecutor()
        self.engine = core.RoutineEngine(
            store=self.store,
            logger=self.logger,
            probe=self.probe,
            executor=self.executor,
            state_path=self.state_path,
        )

    def tearDown(self):
        self._tmp.cleanup()

    def test_winter_daylight_multi_step_and_revert(self):
        # Boot mid-window at 11:15 -> activates immediately and sets 50%
        snap = self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 11, 15))
        self.assertEqual(snap["active_count"], 1)
        self.assertEqual(self.executor.brightness_calls[-1], (50, None))

        # Same window 12:00 -> no duplicate ddcutil call
        self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 12, 0))
        self.assertEqual(len(self.executor.brightness_calls), 1)

        # Cross into 15:30-16:30 -> step transition to 30%
        self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 15, 35))
        self.assertEqual(self.executor.brightness_calls[-1], (30, None))

        # Cross into overnight 21:00 (20:30-06:00) -> step transition to 5%
        self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 21, 0))
        self.assertEqual(self.executor.brightness_calls[-1], (5, None))

        # Disable routine in routines.json -> hot-reloads, deactivates, reverts to pre-routine 75%
        routines = self.store.load()
        routines[0]["enabled"] = False
        self.store.save(routines)
        # Ensure mtime advances in fast filesystems
        os.utime(self.routines_path, (self.routines_path.stat().st_atime + 2, self.routines_path.stat().st_mtime + 2))

        snap2 = self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 21, 5))
        self.assertEqual(snap2["active_count"], 0)
        self.assertEqual(self.executor.brightness_calls[-1], (75, None))

        logs = "\n".join(self.logger.read_recent())
        self.assertIn("[ACTIVATED]", logs)
        self.assertIn("[STEP]", logs)
        self.assertIn("[REVERTED]", logs)

    def test_scrcpy_session_inhibit_and_kill_on_exit(self):
        routines = self.store.load()
        routines[0]["enabled"] = False
        routines[1]["enabled"] = True  # scrcpy Tablet Session
        self.store.save(routines)
        os.utime(self.routines_path, (self.routines_path.stat().st_atime + 2, self.routines_path.stat().st_mtime + 2))

        # scrcpy not running -> inactive
        snap = self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 14, 0))
        self.assertEqual(snap["active_count"], 0)

        # scrcpy starts -> inhibit lock held & Auto-Clicker launched
        self.probe.fake_procs = [(4242, "scrcpy", "scrcpy --turn-screen-off")]
        snap = self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 14, 1))
        self.assertEqual(snap["active_count"], 1)
        self.assertEqual(len(self.executor.inhibit_procs), 1)
        self.assertEqual(len(self.executor.spawned_cmds), 1)

        # scrcpy exits -> both inhibit lock and Auto-Clicker terminated cleanly
        self.probe.fake_procs = []
        snap = self.engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 14, 10))
        self.assertEqual(snap["active_count"], 0)
        self.assertTrue(self.executor.inhibit_procs[0][2].terminated)
        self.assertTrue(self.executor.spawned_cmds[0][2].terminated)

    def test_all_vs_any_and_audio_power_dnd_revert(self):
        custom_routine = {
            "id": "focus-mode",
            "name": "Deep Focus",
            "enabled": True,
            "match_mode": "ANY",
            "triggers": [
                {"type": "network_bluetooth", "kind": "wifi_ssid", "value": "OfficeWiFi"},
                {"type": "system_event", "event": "idle", "idle_minutes": 5},
            ],
            "actions": [
                {"type": "audio_volume", "set_volume": True, "volume": 15, "mute": "mute"},
                {"type": "plasma_state", "dnd": "on", "power_profile": "power-saver"},
            ],
            "on_exit": "revert",
        }
        self.store.save([custom_routine])
        os.utime(self.routines_path, (self.routines_path.stat().st_atime + 2, self.routines_path.stat().st_mtime + 2))

        # Neither trigger active
        snap = self.engine.evaluate_once()
        self.assertEqual(snap["active_count"], 0)

        # Match ANY -> idle >= 5 min triggers it
        self.probe.fake_idle_ms = 6 * 60 * 1000
        snap = self.engine.evaluate_once()
        self.assertEqual(snap["active_count"], 1)
        self.assertEqual(self.executor.audio_state["volume"], 15)
        self.assertTrue(self.executor.audio_state["muted"])
        self.assertEqual(self.executor.power_profile, "power-saver")
        self.assertEqual(len(self.executor.dnd_procs), 1)

        # User returns -> reverts audio, power profile, releases DND
        self.probe.fake_idle_ms = 0
        snap = self.engine.evaluate_once()
        self.assertEqual(snap["active_count"], 0)
        self.assertEqual(self.executor.audio_state["volume"], 60)
        self.assertFalse(self.executor.audio_state["muted"])
        self.assertEqual(self.executor.power_profile, "balanced")
        self.assertTrue(self.executor.dnd_procs[0][1].terminated)

    def test_usb_portable_and_manual_run_now(self):
        routines = self.store.load()
        routines[0]["enabled"] = False
        routines[2]["enabled"] = True  # PORTABLE USB Workspace
        self.store.save(routines)
        os.utime(self.routines_path, (self.routines_path.stat().st_atime + 2, self.routines_path.stat().st_mtime + 2))

        self.probe.fake_volumes = ["PORTABLE"]
        snap = self.engine.evaluate_once()
        self.assertEqual(snap["active_count"], 1)
        self.assertEqual(len(self.executor.spawned_cmds), 2)
        self.assertIn("notify-send", self.executor.spawned_cmds[0][0])

        ok, msg = self.engine.trigger_routine_once("winter-daylight-brightness")
        self.assertTrue(ok)
        self.assertIn("ddcutil", msg)

    def test_install_dry_run_renders_unit_and_desktop(self):
        unit = core.render_systemd_unit()
        desktop = core.render_desktop_entry()
        self.assertIn("daemon.py", unit)
        self.assertIn("WantedBy=graphical-session.target", unit)
        self.assertIn("StartupWMClass=VibeRoutines", desktop)
        self.assertIn("ui.py", desktop)


class TestHeadlessPyQtUI(unittest.TestCase):
    def test_ui_smoke_offscreen(self):
        try:
            from PyQt6.QtWidgets import QApplication
        except ImportError:
            self.skipTest("PyQt6 not installed in current interpreter")

        os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
        import ui

        app = QApplication.instance() or QApplication([])
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp)
            win = ui.VibeRoutinesWindow(
                routines_path=p / "routines.json",
                history_path=p / "history.log",
                state_path=p / "state.json",
                cmd_queue_path=p / "commands.jsonl",
            )
            self.assertEqual(len(win.routines), 3)
            # Theme cycle: system (Plasma Breeze) -> breeze_dark -> breeze_light -> system
            self.assertEqual(win.theme_name, "system")
            win.toggle_theme()
            self.assertEqual(win.theme_name, "breeze_dark")
            win.toggle_theme()
            self.assertEqual(win.theme_name, "breeze_light")
            win.toggle_theme()
            self.assertEqual(win.theme_name, "system")

            # Log drawer toggle
            win.toggle_log_drawer()
            self.assertTrue(win.log_drawer_open)
            win.set_log_drawer_open(False)
            self.assertFalse(win.log_drawer_open)

            # Create new routine & persist
            win.create_new_routine()
            self.assertEqual(len(win.routines), 4)
            saved = json.loads((p / "routines.json").read_text(encoding="utf-8"))
            self.assertEqual(len(saved["routines"]), 4)

            # Toggle selected routine via Space action
            prev_en = win._selected_routine()["enabled"]
            win.toggle_selected_routine_enabled()
            self.assertEqual(win._selected_routine()["enabled"], not prev_en)

            # Delete routine (confirm prompt: No keeps routine, Yes removes it)
            with mock.patch.object(
                ui.QMessageBox, "question", return_value=ui.QMessageBox.StandardButton.No
            ):
                win.delete_selected_routine()
                self.assertEqual(len(win.routines), 4)
            with mock.patch.object(
                ui.QMessageBox, "question", return_value=ui.QMessageBox.StandardButton.Yes
            ):
                win.delete_selected_routine()
                self.assertEqual(len(win.routines), 3)
            win.close()


class TestInotifyAndStateDeduplication(unittest.TestCase):
    def test_writing_state_json_does_not_wake_inotify_loop(self):
        import threading

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            cfg_dir = root / "config"
            data_dir = root / "data"
            cfg_dir.mkdir()
            data_dir.mkdir()

            routines_path = cfg_dir / "routines.json"
            cmd_queue_path = data_dir / "commands.jsonl"
            state_path = data_dir / "state.json"
            history_path = data_dir / "history.log"

            wake_event = threading.Event()
            stop_event = threading.Event()
            watcher = daemon.InotifyWatcherThread(
                [cfg_dir, data_dir],
                wake_event,
                stop_event,
                watch_files=[routines_path, cmd_queue_path],
            )
            watcher.start()
            try:
                self.assertTrue(watcher.ready_event.wait(timeout=2.0))
                wake_event.clear()

                # Writing state.json (creates .state.json.*.tmp + atomic rename) and history.log must NOT wake loop
                core.write_daemon_state(
                    {"active_routines": {}, "active_count": 0, "routine_count": 3},
                    path=state_path,
                )
                history_path.write_text("tick\n", encoding="utf-8")
                self.assertFalse(
                    wake_event.wait(timeout=0.35),
                    "Writing state.json or history.log must not wake InotifyWatcherThread",
                )

                # Enqueuing an external daemon command MUST wake immediately
                core.enqueue_daemon_command("reload", path=cmd_queue_path)
                self.assertTrue(
                    wake_event.wait(timeout=1.5),
                    "Writing commands.jsonl must wake InotifyWatcherThread",
                )

                # Saving routines.json via atomic rename MUST wake immediately
                wake_event.clear()
                store = core.RoutineStore(routines_path)
                store.save([])
                self.assertTrue(
                    wake_event.wait(timeout=1.5),
                    "Updating routines.json must wake InotifyWatcherThread",
                )
            finally:
                stop_event.set()
                watcher.join(timeout=2.0)

    def test_evaluate_once_skips_unchanged_state_json_rewrite(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            routines_path = root / "routines.json"
            history_path = root / "history.log"
            state_path = root / "state.json"

            store = core.RoutineStore(routines_path)
            store.ensure_seeded()
            logger = core.HistoryLogger(history_path)
            probe = FakeProbe()
            executor = FakeExecutor()
            engine = core.RoutineEngine(
                store=store,
                logger=logger,
                probe=probe,
                executor=executor,
                state_path=state_path,
            )

            # First tick writes state.json
            t1 = _dt.datetime(2026, 12, 5, 11, 15)
            engine.evaluate_once(now=t1, write_state=True)
            self.assertTrue(state_path.exists())
            st_first = state_path.stat()

            # Immediate second tick with unchanged snapshot must NOT rewrite state.json
            engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 11, 16), write_state=True)
            st_second = state_path.stat()
            self.assertEqual(st_first.st_ino, st_second.st_ino)
            self.assertEqual(st_first.st_mtime_ns, st_second.st_mtime_ns)

            # State change (step transition) must rewrite state.json immediately
            engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 15, 35), write_state=True)
            data = json.loads(state_path.read_text(encoding="utf-8"))
            self.assertEqual(data["active_count"], 1)
            self.assertEqual(
                data["active_routines"]["winter-daylight-brightness"]["slot"],
                "0:15:30-16:30=30",
            )

    def test_oneshot_startup_does_not_revert_next_tick(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            store = core.RoutineStore(root / "routines.json")
            store.save([
                {
                    "id": "on-boot",
                    "name": "Boot Setup",
                    "enabled": True,
                    "match_mode": "all",
                    "triggers": [{"type": "system_event", "event": "startup"}],
                    "actions": [{"type": "audio_volume", "volume": 40}],
                    "on_exit": {"mode": "revert", "actions": []},
                }
            ])
            logger = core.HistoryLogger(root / "history.log")
            probe = FakeProbe()
            executor = FakeExecutor()
            engine = core.RoutineEngine(
                store=store,
                logger=logger,
                probe=probe,
                executor=executor,
                state_path=root / "state.json",
            )
            t1 = _dt.datetime(2026, 12, 5, 9, 0)
            engine.evaluate_once(now=t1, event_flags={"startup": True, "wake": False}, write_state=False)
            self.assertEqual(executor.audio_state["volume"], 40)
            self.assertTrue(engine.runtimes["on-boot"].active)

            # Next tick with startup=False must NOT deactivate/revert the one-shot routine
            engine.evaluate_once(now=_dt.datetime(2026, 12, 5, 9, 0, 2), event_flags={"startup": False, "wake": False}, write_state=False)
            self.assertEqual(executor.audio_state["volume"], 40)
            self.assertTrue(engine.runtimes["on-boot"].active)

    def test_empty_days_of_week_matches_no_days(self):
        probe = FakeProbe()
        matched, _ = probe.eval_time_period(
            {"type": "time_period", "start_time": "00:00", "end_time": "23:59", "days_of_week": []},
            _dt.datetime(2026, 12, 5, 12, 0),
        )
        self.assertFalse(matched)


if __name__ == "__main__":
    unittest.main(verbosity=2)
