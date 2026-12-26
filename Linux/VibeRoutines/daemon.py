#!/usr/bin/env python3
"""
VibeRoutines Headless Background Engine (`daemon.py`)
Runs continuously as a lightweight `systemd --user` service on Kubuntu / KDE Plasma 6 (Wayland):
  - Evaluates stateful routines (`If -> Then -> When Routine Ends`) every 2.0 seconds
  - Instant event wakeups via pyudev (USB/block), D-Bus (login1 PrepareForSleep / ScreenSaver),
    and Linux inotify (`routines.json` auto-reload + UI command queue)
  - Logs executions to `~/.local/share/viberoutines/history.log`

Usage:
  python3 daemon.py               # Run continuous background engine
  python3 daemon.py --once        # Run a single evaluation tick and print JSON
  python3 daemon.py --run <id>    # Trigger a routine manually once
  python3 daemon.py --install     # Create .venv, enable systemd --user service & .desktop launcher
  python3 daemon.py --uninstall   # Disable systemd --user service & remove .desktop launcher
"""

from __future__ import annotations

import argparse
import ctypes
import datetime as _dt
import json
import os
import select
import shutil
import signal
import socket
import struct
import subprocess
import sys
import threading
import time
from pathlib import Path
from typing import Any, Dict, List, Optional

from core import (
    APP_NAME,
    DEFAULT_CMD_QUEUE_PATH,
    DEFAULT_HISTORY_LOG_PATH,
    DEFAULT_ROUTINES_PATH,
    DEFAULT_STATE_PATH,
    POLL_INTERVAL_SECONDS,
    HistoryLogger,
    RoutineEngine,
    RoutineStore,
    ensure_venv,
    install_system_integration,
    pop_daemon_commands,
    uninstall_system_integration,
)

# Self-heal into local .venv before importing optional third-party libraries
ensure_venv(Path(__file__))

try:
    import pyudev  # type: ignore
except ImportError:  # pragma: no cover
    pyudev = None


# ---------------------------------------------------------------------------
# Instant Event Listeners (udev, D-Bus wake/screensaver, Linux inotify)
# ---------------------------------------------------------------------------
class UdevMonitorThread(threading.Thread):
    """Watches USB & block device plug/unplug events for instant trigger evaluation."""

    def __init__(self, wake_event: threading.Event, stop_event: threading.Event) -> None:
        super().__init__(name="viberoutines-udev", daemon=True)
        self.wake_event = wake_event
        self.stop_event = stop_event

    def run(self) -> None:
        if pyudev is None:
            return
        try:
            ctx = pyudev.Context()
            mon = pyudev.Monitor.from_netlink(ctx)
            mon.filter_by(subsystem="usb")
            mon.filter_by(subsystem="block")
            mon.start()
            while not self.stop_event.is_set():
                rlist, _, _ = select.select([mon.fileno()], [], [], 1.0)
                if not rlist:
                    continue
                dev = mon.poll(timeout=0)
                if dev is not None and dev.action in ("add", "remove", "change"):
                    # Small grace window for udisks2 mount to appear under /run/media/$USER
                    if dev.subsystem == "block" and dev.action == "add":
                        time.sleep(0.6)
                    self.wake_event.set()
        except Exception:
            return


class DBusEventMonitorThread(threading.Thread):
    """
    Watches KDE Plasma / systemd-logind D-Bus signals via `gdbus monitor`:
      - System bus `org.freedesktop.login1` (`PrepareForSleep` -> sets wake flag)
      - Session bus `org.freedesktop.ScreenSaver` (`ActiveChanged` -> instant wakeup)
    """

    def __init__(
        self,
        wake_event: threading.Event,
        stop_event: threading.Event,
        on_wake_callback: Any,
    ) -> None:
        super().__init__(name="viberoutines-dbus", daemon=True)
        self.wake_event = wake_event
        self.stop_event = stop_event
        self.on_wake_callback = on_wake_callback
        self._procs: List[subprocess.Popen] = []

    def _spawn_monitor(self, args: List[str], label: str) -> None:
        try:
            proc = subprocess.Popen(
                args,
                stdout=subprocess.PIPE,
                stderr=subprocess.DEVNULL,
                text=True,
                bufsize=1,
            )
            self._procs.append(proc)
        except OSError:
            return

        def _reader() -> None:
            assert proc.stdout is not None
            recent_header = ""
            for line in proc.stdout:
                if self.stop_event.is_set():
                    break
                text = line.strip()
                if not text:
                    recent_header = ""
                    continue
                if "PrepareForSleep" in text or "ActiveChanged" in text:
                    recent_header = text
                    combined = text
                elif recent_header:
                    combined = f"{recent_header} {text}"
                    if ")" in text or ";" in text:
                        recent_header = ""
                else:
                    combined = text

                if label == "logind" and "PrepareForSleep" in combined and "false" in combined.lower():
                    recent_header = ""
                    self.on_wake_callback()
                    self.wake_event.set()
                elif label == "screensaver" and "ActiveChanged" in combined:
                    recent_header = ""
                    self.wake_event.set()

        t = threading.Thread(target=_reader, name=f"viberoutines-dbus-{label}", daemon=True)
        t.start()

    def run(self) -> None:
        if not shutil.which("gdbus"):
            return
        self._spawn_monitor(
            [
                "gdbus",
                "monitor",
                "--system",
                "--dest",
                "org.freedesktop.login1",
                "--object-path",
                "/org/freedesktop/login1",
            ],
            "logind",
        )
        self._spawn_monitor(
            [
                "gdbus",
                "monitor",
                "--session",
                "--dest",
                "org.freedesktop.ScreenSaver",
                "--object-path",
                "/ScreenSaver",
            ],
            "screensaver",
        )
        while not self.stop_event.is_set():
            self.stop_event.wait(1.0)
        for p in self._procs:
            try:
                p.terminate()
                p.wait(timeout=1.0)
            except subprocess.TimeoutExpired:
                try:
                    p.kill()
                    p.wait(timeout=0.5)
                except OSError:
                    pass
            except OSError:
                pass


class InotifyWatcherThread(threading.Thread):
    """
    Zero-dependency Linux `inotify` watcher using ctypes (`libc.inotify_init1`) so saving
    `routines.json` or enqueuing a UI command wakes the daemon instantaneously while
    ignoring daemon-owned state/log/temp writes (`state.json`, `.state.json.*`).
    Falls back silently to the 2.0s mtime poll if inotify is unavailable.
    """

    IN_CLOSE_WRITE = 0x00000008
    IN_MOVED_TO = 0x00000080
    IN_CREATE = 0x00000100
    IN_NONBLOCK = 0x00000800
    _EVENT_STRUCT = struct.Struct("=iIII")

    @staticmethod
    def _is_ignored_filename(name: str) -> bool:
        if not name:
            return True
        if name == "state.json" or name.startswith(".state.json."):
            return True
        if name == "history.log" or name.endswith(".tmp") or name.endswith(".processing"):
            return True
        return False

    @classmethod
    def _parse_events(cls, data: bytes) -> List[tuple[int, int, str]]:
        events: List[tuple[int, int, str]] = []
        offset = 0
        hdr_size = cls._EVENT_STRUCT.size
        total = len(data)
        while offset + hdr_size <= total:
            wd, mask, _cookie, name_len = cls._EVENT_STRUCT.unpack_from(data, offset)
            offset += hdr_size
            end = offset + name_len
            if end > total:
                break
            raw_name = data[offset:end].split(b"\x00", 1)[0]
            name = os.fsdecode(raw_name) if raw_name else ""
            events.append((wd, mask, name))
            offset = end
        return events

    def __init__(
        self,
        directories: List[Path],
        wake_event: threading.Event,
        stop_event: threading.Event,
        watch_files: Optional[List[Path]] = None,
    ) -> None:
        super().__init__(name="viberoutines-inotify", daemon=True)
        self.directories = [Path(d) for d in directories]
        self.watch_files = [Path(f) for f in (watch_files or [])]
        self.wake_event = wake_event
        self.stop_event = stop_event
        self.ready_event = threading.Event()

    def _should_wake_for_event(
        self,
        wd: int,
        name: str,
        wd_targets: Dict[int, Optional[set[str]]],
    ) -> bool:
        if self._is_ignored_filename(name):
            return False
        targets = wd_targets.get(wd)
        if targets is not None:
            return name in targets
        return True

    def run(self) -> None:
        fd = -1
        try:
            libc = ctypes.CDLL("libc.so.6", use_errno=True)
            libc.inotify_init1.argtypes = [ctypes.c_int]
            libc.inotify_init1.restype = ctypes.c_int
            libc.inotify_add_watch.argtypes = [ctypes.c_int, ctypes.c_char_p, ctypes.c_uint32]
            libc.inotify_add_watch.restype = ctypes.c_int

            fd = libc.inotify_init1(self.IN_NONBLOCK)
            if fd < 0:
                return

            dir_targets: Dict[Path, Optional[set[str]]] = {}
            for wf in self.watch_files:
                parent = wf.parent.resolve()
                existing = dir_targets.get(parent)
                if existing is None:
                    dir_targets[parent] = {wf.name}
                else:
                    existing.add(wf.name)
            for d in self.directories:
                parent = d.resolve()
                if parent not in dir_targets:
                    dir_targets[parent] = None

            mask = self.IN_CLOSE_WRITE | self.IN_MOVED_TO | self.IN_CREATE
            wd_targets: Dict[int, Optional[set[str]]] = {}
            for d, targets in dir_targets.items():
                d.mkdir(parents=True, exist_ok=True)
                wd = libc.inotify_add_watch(fd, os.fsencode(str(d)), ctypes.c_uint32(mask))
                if wd >= 0:
                    wd_targets[wd] = targets

            self.ready_event.set()

            while not self.stop_event.is_set():
                rlist, _, _ = select.select([fd], [], [], 1.0)
                if not rlist:
                    continue
                try:
                    data = os.read(fd, 4096)
                    if not data:
                        continue
                    for wd, _ev_mask, name in self._parse_events(data):
                        if self._should_wake_for_event(wd, name, wd_targets):
                            self.wake_event.set()
                            break
                except BlockingIOError:
                    continue
        except Exception:
            return
        finally:
            self.ready_event.set()
            if fd >= 0:
                try:
                    os.close(fd)
                except OSError:
                    pass


def _wl_str(text: str) -> bytes:
    raw = text.encode("utf-8") + b"\x00"
    pad = (-len(raw)) % 4
    return struct.pack("<I", len(raw)) + raw + (b"\x00" * pad)


def _wl_msg(obj_id: int, opcode: int, payload: bytes = b"") -> bytes:
    size = 8 + len(payload)
    return struct.pack("<IHH", obj_id, opcode, size) + payload


class WaylandIdleMonitorThread(threading.Thread):
    """
    Native Wayland `ext_idle_notifier_v1` client thread for KDE Plasma 6 Wayland.
    KWin Wayland returns NotSupported for `org.freedesktop.ScreenSaver.GetSessionIdleTime`,
    so we subscribe directly to `ext_idle_notifier_v1` on `$WAYLAND_DISPLAY`.
    """

    def __init__(
        self,
        wake_event: threading.Event,
        stop_event: threading.Event,
        timeout_ms: int = 5000,
    ) -> None:
        super().__init__(daemon=True, name="viberoutines-wayland-idle")
        self.wake_event = wake_event
        self.stop_event = stop_event
        self.timeout_ms = max(1000, int(timeout_ms))
        self.available: bool = False
        self.is_idle: bool = False
        self._idle_since: Optional[float] = None
        self._lock = threading.Lock()
        self._buf = bytearray()

    def current_idle_ms(self) -> Optional[int]:
        with self._lock:
            if not self.available:
                return None
            if not self.is_idle or self._idle_since is None:
                return 0
            elapsed_ms = int(max(0.0, time.monotonic() - self._idle_since) * 1000.0)
            return self.timeout_ms + elapsed_ms

    def _read_packets(self, sock: socket.socket) -> List[tuple[int, int, bytes]]:
        chunk = sock.recv(4096)
        if not chunk:
            raise EOFError("Wayland socket closed")
        self._buf.extend(chunk)
        packets: List[tuple[int, int, bytes]] = []
        while len(self._buf) >= 8:
            oid, op, sz = struct.unpack_from("<IHH", self._buf, 0)
            if sz < 8 or len(self._buf) < sz:
                break
            body = bytes(self._buf[8:sz])
            del self._buf[:sz]
            packets.append((oid, op, body))
        return packets

    def run(self) -> None:
        if os.environ.get("XDG_SESSION_TYPE", "").lower() != "wayland":
            return

        while not self.stop_event.is_set():
            disp = os.environ.get("WAYLAND_DISPLAY")
            xdg = os.environ.get("XDG_RUNTIME_DIR")
            if not disp or not xdg:
                self.stop_event.wait(3.0)
                continue
            sock_path = disp if os.path.isabs(disp) else os.path.join(xdg, disp)
            if not os.path.exists(sock_path):
                self.stop_event.wait(3.0)
                continue

            sock: Optional[socket.socket] = None
            try:
                self._buf.clear()
                sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
                sock.settimeout(1.5)
                sock.connect(sock_path)
                sock.sendall(
                    _wl_msg(1, 1, struct.pack("<I", 2)) + _wl_msg(1, 0, struct.pack("<I", 3))
                )

                seat_name: Optional[int] = None
                idle_name: Optional[int] = None
                sync_done = False
                deadline = time.monotonic() + 1.5
                while not sync_done and time.monotonic() < deadline and not self.stop_event.is_set():
                    r, _, _ = select.select([sock], [], [], 0.25)
                    if not r:
                        continue
                    for oid, op, body in self._read_packets(sock):
                        if oid == 2 and op == 0 and len(body) >= 12:
                            name, slen = struct.unpack_from("<II", body, 0)
                            if slen > 0 and 8 + slen <= len(body):
                                iface = body[8 : 8 + slen - 1].decode("utf-8", errors="ignore")
                                if iface == "wl_seat" and seat_name is None:
                                    seat_name = name
                                elif iface == "ext_idle_notifier_v1" and idle_name is None:
                                    idle_name = name
                        elif oid == 3 and op == 0:
                            sync_done = True

                if seat_name is None or idle_name is None:
                    self.stop_event.wait(5.0)
                    continue

                m_seat = _wl_msg(2, 0, struct.pack("<I", seat_name) + _wl_str("wl_seat") + struct.pack("<II", 1, 4))
                m_idle = _wl_msg(
                    2, 0, struct.pack("<I", idle_name) + _wl_str("ext_idle_notifier_v1") + struct.pack("<II", 1, 5)
                )
                m_notif = _wl_msg(5, 1, struct.pack("<III", 6, self.timeout_ms, 4))
                sock.sendall(m_seat + m_idle + m_notif)

                with self._lock:
                    self.available = True

                while not self.stop_event.is_set():
                    r, _, _ = select.select([sock], [], [], 0.5)
                    if not r:
                        continue
                    for oid, op, _body in self._read_packets(sock):
                        if oid == 6:
                            changed = False
                            with self._lock:
                                if op == 0 and not self.is_idle:
                                    self.is_idle = True
                                    self._idle_since = time.monotonic()
                                    changed = True
                                elif op == 1 and self.is_idle:
                                    self.is_idle = False
                                    self._idle_since = None
                                    changed = True
                            if changed:
                                self.wake_event.set()
            except Exception:
                pass
            finally:
                with self._lock:
                    self.available = False
                    self.is_idle = False
                    self._idle_since = None
                self._buf.clear()
                if sock is not None:
                    try:
                        sock.close()
                    except Exception:
                        pass
            if not self.stop_event.is_set():
                self.stop_event.wait(3.0)


# ---------------------------------------------------------------------------
# Background Daemon Runner
# ---------------------------------------------------------------------------
class VibeRoutinesDaemon:
    def __init__(
        self,
        routines_path: Path = DEFAULT_ROUTINES_PATH,
        history_path: Path = DEFAULT_HISTORY_LOG_PATH,
        state_path: Path = DEFAULT_STATE_PATH,
        cmd_queue_path: Path = DEFAULT_CMD_QUEUE_PATH,
        poll_interval: float = POLL_INTERVAL_SECONDS,
    ) -> None:
        self.store = RoutineStore(path=routines_path)
        self.logger = HistoryLogger(path=history_path)
        self.state_path = Path(state_path)
        self.cmd_queue_path = Path(cmd_queue_path)
        self.poll_interval = max(0.5, float(poll_interval))

        self.engine = RoutineEngine(
            store=self.store,
            logger=self.logger,
            state_path=self.state_path,
        )

        self.wake_event = threading.Event()
        self.stop_event = threading.Event()
        self.wayland_idle = WaylandIdleMonitorThread(
            wake_event=self.wake_event,
            stop_event=self.stop_event,
            timeout_ms=5000,
        )
        self.engine.probe.set_idle_provider(self.wayland_idle.current_idle_ms)

        self._event_lock = threading.Lock()
        self._startup_pending = True
        self._wake_pending = False
        self._last_wall = time.time()
        self._last_mono = time.monotonic()

    def _flag_wake(self) -> None:
        with self._event_lock:
            self._wake_pending = True

    def _consume_event_flags(self) -> Dict[str, bool]:
        # Detect suspend/resume via wall-vs-monotonic clock jump fallback (> 15s drift)
        now_wall = time.time()
        now_mono = time.monotonic()
        drift = (now_wall - self._last_wall) - (now_mono - self._last_mono)
        self._last_wall = now_wall
        self._last_mono = now_mono
        if drift > 15.0:
            self._flag_wake()

        with self._event_lock:
            flags = {
                "startup": self._startup_pending,
                "wake": self._wake_pending,
            }
            self._startup_pending = False
            self._wake_pending = False
            return flags

    def _process_commands(self) -> None:
        commands = pop_daemon_commands(self.cmd_queue_path)
        for item in commands:
            cmd = str(item.get("command") or "").lower()
            rid = str(item.get("routine_id") or "")
            if cmd in ("run_now", "test_once") and rid:
                self.store.reload_if_changed()
                self.engine.trigger_routine_once(rid)
            elif cmd == "reload":
                self.store.load()
                self.logger.log("SYSTEM", APP_NAME, "Reloaded routines.json")

    def run_forever(self) -> None:
        def _handle_sig(_signum: int, _frame: Any) -> None:
            self.stop_event.set()
            self.wake_event.set()

        signal.signal(signal.SIGTERM, _handle_sig)
        signal.signal(signal.SIGINT, _handle_sig)

        self.logger.log(
            "SYSTEM",
            APP_NAME,
            f"Daemon started (pid {os.getpid()}, interval {self.poll_interval:.1f}s, "
            f"{len(self.store.routines)} routines loaded)",
        )

        # Start instant event listeners
        watch_files = [self.store.path, self.cmd_queue_path]
        watch_dirs = list({p.parent for p in watch_files})
        udev_thread = UdevMonitorThread(self.wake_event, self.stop_event)
        dbus_thread = DBusEventMonitorThread(self.wake_event, self.stop_event, self._flag_wake)
        inotify_thread = InotifyWatcherThread(
            watch_dirs,
            self.wake_event,
            self.stop_event,
            watch_files=watch_files,
        )
        udev_thread.start()
        dbus_thread.start()
        inotify_thread.start()
        self.wayland_idle.start()

        try:
            while not self.stop_event.is_set():
                self.wake_event.clear()
                try:
                    self._process_commands()
                    flags = self._consume_event_flags()
                    self.engine.evaluate_once(now=_dt.datetime.now(), event_flags=flags, write_state=True)
                except Exception as exc:
                    self.logger.log("ERROR", APP_NAME, f"Evaluation tick error: {exc}")
                self.wake_event.wait(timeout=self.poll_interval)
        finally:
            self.stop_event.set()
            self.engine.shutdown()


# ---------------------------------------------------------------------------
# CLI Entrypoint
# ---------------------------------------------------------------------------
def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(
        description="VibeRoutines headless background automation daemon for KDE Plasma 6."
    )
    parser.add_argument("--install", action="store_true", help="Provision .venv, systemd --user service, and .desktop launcher.")
    parser.add_argument("--uninstall", action="store_true", help="Disable systemd --user service and remove .desktop launcher.")
    parser.add_argument("--dry-run", action="store_true", help="Print unit and desktop files without writing (use with --install).")
    parser.add_argument("--skip-venv", action="store_true", help="Skip creating/updating .venv during --install.")
    parser.add_argument("--once", action="store_true", help="Evaluate all routines once and output JSON status.")
    parser.add_argument("--run", metavar="ROUTINE_ID", help="Manually trigger a specific routine once by ID.")
    parser.add_argument("--config", type=Path, default=DEFAULT_ROUTINES_PATH, help="Path to routines.json.")
    parser.add_argument("--interval", type=float, default=POLL_INTERVAL_SECONDS, help="Polling interval in seconds (default 2.0).")
    args = parser.parse_args(argv)

    if args.install:
        install_system_integration(dry_run=args.dry_run, skip_venv=args.skip_venv)
        return 0
    if args.uninstall:
        uninstall_system_integration()
        return 0

    daemon = VibeRoutinesDaemon(routines_path=args.config, poll_interval=args.interval)

    if args.run:
        ok, msg = daemon.engine.trigger_routine_once(args.run)
        print(json.dumps({"ok": ok, "routine_id": args.run, "result": msg}, indent=2))
        return 0 if ok else 1

    if args.once:
        snap = daemon.engine.evaluate_once(
            now=_dt.datetime.now(),
            event_flags={"startup": True, "wake": False},
            write_state=False,
        )
        print(json.dumps(snap, indent=2))
        daemon.engine.shutdown()
        return 0

    daemon.run_forever()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
