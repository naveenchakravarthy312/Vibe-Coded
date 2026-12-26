"""Non-blocking QThread workers for shell commands, elevated actions, and Python tasks."""

from __future__ import annotations

import os
import subprocess
import tempfile
import threading
import uuid
from dataclasses import dataclass
from typing import Callable

from PyQt6.QtCore import QThread, pyqtSignal

from core.system_info import IS_WINDOWS, is_admin

CREATE_NO_WINDOW = 0x08000000 if IS_WINDOWS else 0


@dataclass
class ShellStep:
    """Represents a single shell or PowerShell command step."""

    command: str | list[str]
    title: str = ""
    requires_admin: bool = False
    is_powershell: bool = False


def _decode_output_file(path: str, is_powershell: bool) -> list[str]:
    """Read a captured output file, auto-handling UTF-16LE (e.g. sfc), UTF-8, and Windows OEM."""
    if not os.path.exists(path):
        return []
    try:
        with open(path, "rb") as fh:
            raw = fh.read()
    except OSError:
        return []
    if not raw:
        return []

    if raw.startswith((b"\xff\xfe", b"\xfe\xff")):
        text = raw.decode("utf-16", errors="replace")
    elif raw.count(b"\x00") > len(raw) // 4:
        text = raw.decode("utf-16-le", errors="replace")
    elif is_powershell or not IS_WINDOWS:
        text = raw.decode("utf-8-sig", errors="replace")
    else:
        text = raw.decode("oem", errors="replace")

    return [line.rstrip("\r\n") for line in text.splitlines() if line.strip()]


def _terminate_process_tree(proc: subprocess.Popen) -> None:
    """Terminate a running subprocess and its child tree cleanly."""
    if proc.poll() is not None:
        return
    try:
        if IS_WINDOWS:
            subprocess.run(
                ["taskkill", "/F", "/T", "/PID", str(proc.pid)],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=5,
                creationflags=CREATE_NO_WINDOW,
            )
        else:
            proc.terminate()
    except Exception:
        try:
            proc.kill()
        except Exception:
            pass


_ACTIVE_WORKER_CTX = threading.local()
WORKER_SHUTDOWN_WAIT_MS = 16000


def _get_active_cancel_event() -> threading.Event | None:
    return getattr(_ACTIVE_WORKER_CTX, "cancel_event", None)


def _get_active_proc_holder() -> list[subprocess.Popen] | None:
    return getattr(_ACTIVE_WORKER_CTX, "proc_holder", None)


def is_current_worker_cancelled() -> bool:
    """Return True if the currently executing background worker has been cancelled."""
    ev = _get_active_cancel_event()
    return bool(ev and ev.is_set())


def build_elevated_powershell_script(command: str, out_file: str, err_file: str) -> str:
    """Build an elevated PowerShell wrapper that always flushes output before exiting.

    Streams stdout/error objects as they arrive and flushes in a `finally` block so
    even explicit `exit <code>` or `throw` statements inside `command` cannot skip
    writing captured output to `out_file` / `err_file`.
    """
    ps_out_file = out_file.replace("'", "''")
    ps_err_file = err_file.replace("'", "''")
    return (
        "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8\n"
        "$global:LASTEXITCODE = 0\n"
        "$script:__wf_err = $false\n"
        "$script:__wf_out = New-Object System.Collections.Generic.List[string]\n"
        "$script:__wf_err_lines = New-Object System.Collections.Generic.List[string]\n"
        "try {\n"
        "  & {\n"
        f"    {command}\n"
        "    if (-not $?) { $script:__wf_err = $true }\n"
        "  } *>&1 | ForEach-Object {\n"
        '    $script:__wf_out.Add(($_ | Out-String).TrimEnd("`r", "`n"))\n'
        "  }\n"
        "} catch {\n"
        "  $script:__wf_err = $true\n"
        "  $script:__wf_err_lines.Add($_.ToString())\n"
        "} finally {\n"
        "  if ($script:__wf_out.Count -gt 0) {\n"
        f"    Set-Content -Path '{ps_out_file}' -Value ($script:__wf_out -join [Environment]::NewLine) -Encoding UTF8\n"
        "  }\n"
        "  if ($script:__wf_err_lines.Count -gt 0) {\n"
        f"    Set-Content -Path '{ps_err_file}' -Value ($script:__wf_err_lines -join [Environment]::NewLine) -Encoding UTF8\n"
        "  }\n"
        "}\n"
        "if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { exit [int]$LASTEXITCODE }\n"
        "elseif ($script:__wf_err) { exit 1 }\n"
        "else { exit 0 }\n"
    )


def run_cancellable_subprocess(
    cmd: list[str] | str,
    *,
    timeout: float = 15.0,
    encoding: str = "utf-8",
    errors: str = "replace",
    creationflags: int = CREATE_NO_WINDOW,
    cancel_event: threading.Event | None = None,
    proc_holder: list[subprocess.Popen] | None = None,
) -> tuple[int, str, str]:
    """Run a subprocess that terminates promptly on worker cancellation or timeout."""
    import time

    effective_cancel = cancel_event if cancel_event is not None else _get_active_cancel_event()
    effective_holder = proc_holder if proc_holder is not None else _get_active_proc_holder()

    if effective_cancel and effective_cancel.is_set():
        return -1, "", "Cancelled"

    proc = subprocess.Popen(
        cmd,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        encoding=encoding,
        errors=errors,
        creationflags=creationflags,
    )
    if effective_holder is not None:
        effective_holder.append(proc)

    stdout_chunks: list[str] = []
    stderr_chunks: list[str] = []

    def _drain(stream, bucket: list[str]) -> None:
        if stream is None:
            return
        try:
            bucket.append(stream.read())
        except Exception:
            pass

    t_out = threading.Thread(target=_drain, args=(proc.stdout, stdout_chunks), daemon=True)
    t_err = threading.Thread(target=_drain, args=(proc.stderr, stderr_chunks), daemon=True)
    t_out.start()
    t_err.start()

    try:
        end_time = time.monotonic() + max(0.1, float(timeout))
        while proc.poll() is None:
            if effective_cancel and effective_cancel.is_set():
                _terminate_process_tree(proc)
                try:
                    proc.wait(timeout=2)
                except Exception:
                    pass
                t_out.join(timeout=1)
                t_err.join(timeout=1)
                return -1, "".join(stdout_chunks), "Cancelled"
            if time.monotonic() >= end_time:
                _terminate_process_tree(proc)
                try:
                    proc.wait(timeout=2)
                except Exception:
                    pass
                t_out.join(timeout=1)
                t_err.join(timeout=1)
                raise subprocess.TimeoutExpired(cmd, timeout)
            time.sleep(0.1)

        t_out.join(timeout=2)
        t_err.join(timeout=2)
        return int(proc.returncode or 0), "".join(stdout_chunks), "".join(stderr_chunks)
    finally:
        for stream in (proc.stdout, proc.stderr):
            if stream is not None:
                try:
                    stream.close()
                except Exception:
                    pass
        if effective_holder is not None and proc in effective_holder:
            effective_holder.remove(proc)


def run_streaming_command(
    step: ShellStep,
    log: Callable[[str, str], None],
    cancel_event: threading.Event | None = None,
    proc_holder: list[subprocess.Popen] | None = None,
) -> int:
    """Execute a ShellStep, streaming output to `log(level, text)` and returning exit code."""
    if cancel_event is None:
        cancel_event = _get_active_cancel_event()
    if proc_holder is None:
        proc_holder = _get_active_proc_holder()

    if cancel_event and cancel_event.is_set():
        log("WARN", "Task cancelled before step started.")
        return -1

    if step.title:
        log("INFO", f"--- {step.title} ---")

    if step.requires_admin and IS_WINDOWS and not is_admin():
        return _run_elevated_step(step, log, cancel_event=cancel_event, proc_holder=proc_holder)

    if step.is_powershell:
        ps_cmd_str = (
            subprocess.list2cmdline(step.command)
            if isinstance(step.command, list)
            else step.command
        )
        ps_wrapped = (
            "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; "
            + ps_cmd_str
        )
        cmd: str | list[str] = [
            "powershell.exe",
            "-NoProfile",
            "-ExecutionPolicy",
            "Bypass",
            "-Command",
            ps_wrapped,
        ]
        use_shell = False
        enc = "utf-8"
        log("CMD", f"powershell> {ps_cmd_str}")
    elif isinstance(step.command, list):
        cmd = step.command
        use_shell = False
        enc = "oem" if IS_WINDOWS else "utf-8"
        log("CMD", f"> {subprocess.list2cmdline(step.command)}")
    else:
        cmd = step.command
        use_shell = True
        enc = "oem" if IS_WINDOWS else "utf-8"
        log("CMD", f"> {step.command}")

    proc: subprocess.Popen | None = None
    try:
        proc = subprocess.Popen(
            cmd,
            shell=use_shell,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            encoding=enc,
            errors="replace",
            creationflags=CREATE_NO_WINDOW,
        )
        if proc_holder is not None:
            proc_holder.clear()
            proc_holder.append(proc)

        assert proc.stdout is not None
        for raw_line in proc.stdout:
            if cancel_event and cancel_event.is_set():
                _terminate_process_tree(proc)
                log("WARN", "Command cancelled by user.")
                return -1
            # Handle tools like sfc /scannow that emit UTF-16LE null-padded lines
            cleaned = raw_line.replace("\x00", "").rstrip("\r\n")
            if cleaned.strip():
                log("OUT", cleaned)

        rc = proc.wait()
        level = "OK" if rc == 0 else "ERR"
        log(level, f"Exit code: {rc}")
        return rc
    except FileNotFoundError as exc:
        log("ERR", f"Command not found: {exc}")
        return 1
    except Exception as exc:
        log("ERR", f"Execution error: {exc}")
        return 1
    finally:
        if proc_holder is not None and proc in proc_holder:
            proc_holder.remove(proc)


def _run_elevated_step(
    step: ShellStep,
    log: Callable[[str, str], None],
    cancel_event: threading.Event | None = None,
    proc_holder: list[subprocess.Popen] | None = None,
) -> int:
    """Run a single command with UAC elevation and capture its output via temp log files."""
    if cancel_event and cancel_event.is_set():
        return -1

    log("WARN", "Standard user detected — requesting UAC elevation for this action...")
    tmp_dir = tempfile.gettempdir()
    token = f"{os.getpid()}_{uuid.uuid4().hex[:8]}"
    out_file = os.path.join(tmp_dir, f"winfix_elev_{token}.out.log")
    err_file = os.path.join(tmp_dir, f"winfix_elev_{token}.err.log")
    script_file = os.path.join(tmp_dir, f"winfix_elev_{token}.ps1")

    proc: subprocess.Popen | None = None
    try:
        ps_out_file = out_file.replace("'", "''")
        ps_err_file = err_file.replace("'", "''")
        cmd_str = (
            subprocess.list2cmdline(step.command)
            if isinstance(step.command, list)
            else step.command
        )
        if step.is_powershell:
            body = build_elevated_powershell_script(cmd_str, out_file, err_file)
        else:
            escaped_cmd = cmd_str.replace("'", "''")
            body = (
                f"$proc = Start-Process -FilePath 'cmd.exe' -ArgumentList '/c {escaped_cmd}' "
                f"-NoNewWindow -Wait -PassThru -RedirectStandardOutput '{ps_out_file}' "
                f"-RedirectStandardError '{ps_err_file}'\n"
                f"exit $proc.ExitCode\n"
            )

        with open(script_file, "w", encoding="utf-8") as fh:
            fh.write(body)

        ps_script_arg = script_file.replace("'", "''").replace('"', '\\"')
        ps_launcher = (
            f"try {{ "
            f"$p = Start-Process -FilePath 'powershell.exe' "
            f"-ArgumentList '-NoProfile -ExecutionPolicy Bypass -File \"{ps_script_arg}\"' "
            f"-Verb RunAs -WindowStyle Hidden -Wait -PassThru -ErrorAction Stop; "
            f"if ($null -eq $p) {{ exit 1 }}; "
            f"exit $p.ExitCode "
            f"}} catch {{ Write-Error $_; exit 1 }}"
        )
        log("CMD", f"[UAC Elevated] {cmd_str}")
        proc = subprocess.Popen(
            ["powershell.exe", "-NoProfile", "-ExecutionPolicy", "Bypass", "-Command", ps_launcher],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            encoding="utf-8",
            errors="replace",
            creationflags=CREATE_NO_WINDOW,
        )
        if proc_holder is not None:
            proc_holder.clear()
            proc_holder.append(proc)

        _stdout, stderr = proc.communicate()

        for line in _decode_output_file(out_file, is_powershell=step.is_powershell):
            log("OUT", line)
        for line in _decode_output_file(err_file, is_powershell=step.is_powershell):
            log("ERR", line)

        if stderr and stderr.strip():
            log("ERR", stderr.strip())

        rc = proc.returncode
        log("OK" if rc == 0 else "ERR", f"Elevated exit code: {rc}")
        return rc
    except Exception as exc:
        log("ERR", f"UAC elevation cancelled or failed: {exc}")
        return 1
    finally:
        if proc_holder is not None and proc in proc_holder:
            proc_holder.remove(proc)
        for path in (out_file, err_file, script_file):
            try:
                if os.path.exists(path):
                    os.remove(path)
            except OSError:
                pass


class StepsWorker(QThread):
    """Runs a sequence of ShellSteps in a background QThread with cancellation support."""

    log_signal = pyqtSignal(str, str)
    finished_signal = pyqtSignal(bool, str)

    def __init__(self, task_name: str, steps: list[ShellStep], parent=None):
        super().__init__(parent)
        self.task_name = task_name
        self.steps = steps
        self._cancel_event = threading.Event()
        self._proc_holder: list[subprocess.Popen] = []

    def cancel(self) -> None:
        """Request cancellation and terminate any active child process."""
        self._cancel_event.set()
        for proc in list(self._proc_holder):
            _terminate_process_tree(proc)

    def run(self) -> None:
        def _log(level: str, msg: str) -> None:
            self.log_signal.emit(level, msg)

        _log("INFO", f"=== Starting: {self.task_name} ===")
        all_ok = True
        for step in self.steps:
            if self._cancel_event.is_set():
                all_ok = False
                break
            rc = run_streaming_command(
                step,
                _log,
                cancel_event=self._cancel_event,
                proc_holder=self._proc_holder,
            )
            if rc != 0:
                all_ok = False

        if self._cancel_event.is_set():
            _log("WARN", f"=== Cancelled: {self.task_name} ===")
            self.finished_signal.emit(False, f"{self.task_name} was cancelled.")
        elif all_ok:
            _log("OK", f"=== Completed: {self.task_name} ===")
            self.finished_signal.emit(True, f"{self.task_name} completed successfully.")
        else:
            _log("WARN", f"=== Finished with warnings/errors: {self.task_name} ===")
            self.finished_signal.emit(False, f"{self.task_name} finished with non-zero exit code.")


class CallableWorker(QThread):
    """Runs an arbitrary Python callable `fn(log_cb)` in a background QThread."""

    log_signal = pyqtSignal(str, str)
    finished_signal = pyqtSignal(bool, str)

    def __init__(
        self,
        task_name: str,
        fn: Callable[[Callable[[str, str], None]], tuple[bool, str]],
        parent=None,
    ):
        super().__init__(parent)
        self.task_name = task_name
        self.fn = fn
        self._cancel_event = threading.Event()
        self._proc_holder: list[subprocess.Popen] = []

    def cancel(self) -> None:
        """Mark worker as cancelled and terminate any tracked child processes."""
        self._cancel_event.set()
        for proc in list(self._proc_holder):
            _terminate_process_tree(proc)

    def run(self) -> None:
        def _log(level: str, msg: str) -> None:
            self.log_signal.emit(level, msg)

        _ACTIVE_WORKER_CTX.cancel_event = self._cancel_event
        _ACTIVE_WORKER_CTX.proc_holder = self._proc_holder
        _log("INFO", f"=== Starting: {self.task_name} ===")
        try:
            ok, summary = self.fn(_log)
            if self._cancel_event.is_set():
                _log("WARN", f"=== Cancelled: {self.task_name} ===")
                self.finished_signal.emit(False, f"{self.task_name} was cancelled.")
            else:
                _log("OK" if ok else "ERR", f"=== {summary} ===")
                self.finished_signal.emit(ok, summary)
        except Exception as exc:
            _log("ERR", f"{self.task_name} failed: {exc}")
            self.finished_signal.emit(False, f"{self.task_name} failed: {exc}")
        finally:
            _ACTIVE_WORKER_CTX.cancel_event = None
            _ACTIVE_WORKER_CTX.proc_holder = None
