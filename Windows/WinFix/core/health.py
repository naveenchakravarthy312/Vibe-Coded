"""System health telemetry, process monitoring, event log inspection, and diagnostic report export."""

from __future__ import annotations

import os
import subprocess
import time
from datetime import datetime
from pathlib import Path
from typing import Any, Callable

import psutil

from core.system_info import IS_WINDOWS, get_desktop_dir, get_telemetry_snapshot
from core.workers import (
    CREATE_NO_WINDOW,
    ShellStep,
    is_current_worker_cancelled,
    run_cancellable_subprocess,
    run_streaming_command,
)

if IS_WINDOWS:
    import winreg

LogFn = Callable[[str, str], None]

_PROTECTED_PROCESSES = {
    "system",
    "system idle process",
    "registry",
    "smss.exe",
    "csrss.exe",
    "wininit.exe",
    "services.exe",
    "lsass.exe",
    "winlogon.exe",
    "dwm.exe",
    "svchost.exe",
    "memory compression",
}


def format_uptime(seconds: float) -> str:
    """Format uptime seconds into a concise string like '2d 4h 12m'."""
    total_mins = max(0, int(seconds // 60))
    days, rem = divmod(total_mins, 1440)
    hours, mins = divmod(rem, 60)
    parts: list[str] = []
    if days:
        parts.append(f"{days}d")
    if hours or days:
        parts.append(f"{hours}h")
    parts.append(f"{mins}m")
    return " ".join(parts)


def get_live_metrics(cpu_interval: float | None = None) -> dict[str, Any]:
    """Collect CPU, RAM, uptime, battery, and disk health metrics via psutil."""
    cpu_pct = psutil.cpu_percent(interval=cpu_interval)
    cpu_logical = psutil.cpu_count(logical=True) or 0
    cpu_phys = psutil.cpu_count(logical=False) or cpu_logical

    vm = psutil.virtual_memory()
    ram_used_gb = vm.used / (1024 ** 3)
    ram_total_gb = vm.total / (1024 ** 3)

    uptime_sec = max(0.0, time.time() - psutil.boot_time())

    battery_info: dict[str, Any] | None = None
    try:
        batt = psutil.sensors_battery()
        if batt is not None:
            battery_info = {
                "percent": int(round(batt.percent)),
                "plugged": bool(batt.power_plugged),
            }
    except Exception:
        battery_info = None

    disks: list[dict[str, Any]] = []
    try:
        for part in psutil.disk_partitions(all=False):
            if IS_WINDOWS and ("cdrom" in part.opts.lower() or not part.fstype):
                continue
            try:
                usage = psutil.disk_usage(part.mountpoint)
                disks.append(
                    {
                        "mount": part.mountpoint,
                        "fstype": part.fstype,
                        "used_gb": usage.used / (1024 ** 3),
                        "free_gb": usage.free / (1024 ** 3),
                        "total_gb": usage.total / (1024 ** 3),
                        "percent": usage.percent,
                    }
                )
            except (PermissionError, OSError):
                continue
    except Exception:
        pass

    return {
        "cpu_percent": cpu_pct,
        "cpu_logical": cpu_logical,
        "cpu_physical": cpu_phys,
        "ram_used_gb": ram_used_gb,
        "ram_total_gb": ram_total_gb,
        "ram_percent": vm.percent,
        "uptime": format_uptime(uptime_sec),
        "battery": battery_info,
        "disks": disks,
    }


def get_top_processes(limit: int = 8) -> list[dict[str, Any]]:
    """Return top running processes sorted by resident memory usage."""
    procs: list[dict[str, Any]] = []
    for proc in psutil.process_iter(attrs=["pid", "name", "memory_info"]):
        try:
            info = proc.info
            pid = int(info["pid"])
            if pid <= 4:
                continue
            name = str(info.get("name") or "")
            mem = info.get("memory_info")
            ram_mb = (mem.rss / (1024 ** 2)) if mem else 0.0
            procs.append({"pid": pid, "name": name, "ram_mb": ram_mb})
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            continue

    procs.sort(key=lambda item: item["ram_mb"], reverse=True)
    return procs[:limit]


def collect_health_payload(cpu_interval: float | None = None, proc_limit: int = 8) -> dict[str, Any]:
    """Collect live resource metrics and top processes together off the Qt UI thread."""
    return {
        "metrics": get_live_metrics(cpu_interval=cpu_interval),
        "processes": get_top_processes(limit=proc_limit),
    }


def task_kill_process(pid: int, name: str, log: LogFn) -> tuple[bool, str]:
    """Safely terminate a non-critical user process by PID."""
    if pid == os.getpid():
        return False, "Refused to terminate WinFix itself."
    if name.strip().lower() in _PROTECTED_PROCESSES:
        return False, f"Refused to terminate protected Windows process: {name}"

    try:
        proc = psutil.Process(pid)
        log("INFO", f"Terminating {name} (PID {pid})...")
        proc.terminate()
        try:
            proc.wait(timeout=3)
        except psutil.TimeoutExpired:
            log("WARN", f"{name} did not exit cleanly; forcing kill...")
            proc.kill()
        log("OK", f"Terminated {name} (PID {pid}).")
        return True, f"Stopped {name} (PID {pid})."
    except psutil.NoSuchProcess:
        return True, f"Process {name} (PID {pid}) already exited."
    except psutil.AccessDenied:
        return False, f"Access denied stopping {name} (PID {pid}) — relaunch WinFix as Admin."
    except Exception as exc:
        return False, f"Failed to stop {name} (PID {pid}): {exc}"


def collect_startup_entries() -> list[tuple[str, str, str]]:
    """Return list of (source, name, command) for Windows startup items."""
    entries: list[tuple[str, str, str]] = []
    if not IS_WINDOWS:
        return entries

    reg_locations = [
        ("HKCU Run", winreg.HKEY_CURRENT_USER, r"Software\Microsoft\Windows\CurrentVersion\Run"),
        ("HKLM Run", winreg.HKEY_LOCAL_MACHINE, r"SOFTWARE\Microsoft\Windows\CurrentVersion\Run"),
        ("HKLM Run (32-bit)", winreg.HKEY_LOCAL_MACHINE, r"SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run"),
    ]
    for source, hive, subkey in reg_locations:
        try:
            with winreg.OpenKey(hive, subkey, 0, winreg.KEY_READ) as key:
                count = winreg.QueryInfoKey(key)[1]
                for idx in range(count):
                    try:
                        name, val, _ = winreg.EnumValue(key, idx)
                        entries.append((source, str(name), str(val)))
                    except OSError:
                        continue
        except OSError:
            continue

    startup_dirs = [
        ("User Startup Folder", Path(os.path.expandvars(r"%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"))),
        ("Common Startup Folder", Path(os.path.expandvars(r"%ProgramData%\Microsoft\Windows\Start Menu\Programs\Startup"))),
    ]
    for source, folder in startup_dirs:
        if folder.is_dir():
            try:
                for item in folder.iterdir():
                    if item.name.lower() == "desktop.ini":
                        continue
                    entries.append((source, item.name, str(item)))
            except OSError:
                continue

    return entries


def task_audit_startup_items(log: LogFn) -> tuple[bool, str]:
    """List Windows startup registry keys and startup folder entries in the Live Console."""
    entries = collect_startup_entries()
    if not entries:
        log("INFO", "No startup entries found.")
        return True, "Startup audit complete (0 entries)."

    log("INFO", f"Found {len(entries)} Windows startup entries:")
    for source, name, cmd in entries:
        log("OUT", f"[{source}] {name} -> {cmd}")
    return True, f"Startup audit complete ({len(entries)} entries)."


def task_recent_crash_events(log: LogFn) -> tuple[bool, str]:
    """Query the last 15 Critical/Error events from System and Application Event Logs."""
    if not IS_WINDOWS:
        return False, "Event Log inspection requires Windows."

    ps_cmd = (
        "$evts = Get-WinEvent -FilterHashtable @{LogName=@('System','Application'); Level=@(1,2)} "
        "-MaxEvents 15 -ErrorAction SilentlyContinue; "
        "if (-not $evts) { Write-Output 'No recent Critical/Error events found.'; exit 0 } "
        "foreach ($e in $evts) { "
        "  $msg = (($e.Message -split \"`r?`n\")[0]).Trim(); "
        "  if ($msg.Length -gt 120) { $msg = $msg.Substring(0, 117) + '...' } "
        "  Write-Output (\"{0} | {1,-11} | ID={2,-5} | {3} :: {4}\" -f "
        "    $e.TimeCreated.ToString('yyyy-MM-dd HH:mm'), $e.LogName, $e.Id, $e.ProviderName, $msg) "
        "}"
    )
    rc = run_streaming_command(
        ShellStep(ps_cmd, title="Recent Critical & Error Windows Event Logs", is_powershell=True),
        log,
    )
    if rc == 0:
        return True, "Loaded recent Critical/Error Event Log entries."
    return False, f"Event log query exited with code {rc}."


def task_export_diagnostic_report(log: LogFn) -> tuple[bool, str]:
    """Export a comprehensive system diagnostic report to Desktop and open it."""
    snap = get_telemetry_snapshot()
    metrics = get_live_metrics(cpu_interval=0.1)
    top_procs = get_top_processes(limit=10)
    startups = collect_startup_entries()

    if is_current_worker_cancelled():
        return False, "Diagnostic report export cancelled."

    ts = datetime.now().strftime("%Y%m%d-%H%M%S")
    out_dir = get_desktop_dir()
    report_path = out_dir / f"WinFix-Report-{ts}.txt"

    lines: list[str] = [
        "================================================================",
        f"  WinFix Diagnostic Report  —  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}",
        "================================================================",
        "",
        "[System Telemetry]",
        f"  Windows Version : {snap.os_version}",
        f"  CPU Architecture: {snap.arch} ({metrics['cpu_physical']} physical / {metrics['cpu_logical']} logical cores)",
        f"  Privilege Level : {'Administrator' if snap.is_admin else 'Standard User (Non-Admin)'}",
        f"  IPv4 / Adapter  : {snap.ipv4} ({snap.adapter})",
        f"  System Uptime   : {metrics['uptime']}",
        f"  CPU Load        : {metrics['cpu_percent']:.1f}%",
        f"  RAM Usage       : {metrics['ram_used_gb']:.2f} / {metrics['ram_total_gb']:.2f} GB ({metrics['ram_percent']:.1f}%)",
    ]
    if metrics["battery"]:
        b = metrics["battery"]
        lines.append(f"  Battery         : {b['percent']}% ({'Plugged In' if b['plugged'] else 'On Battery'})")

    lines.append("")
    lines.append("[Disk Health]")
    for d in metrics["disks"]:
        lines.append(
            f"  {d['mount']} ({d['fstype']}) : {d['free_gb']:.1f} GB free / {d['total_gb']:.1f} GB total ({d['percent']:.1f}% used)"
        )

    lines.append("")
    lines.append("[Top 10 Processes by Memory]")
    for p in top_procs:
        lines.append(f"  PID {p['pid']:<7} {p['ram_mb']:>8.1f} MB   {p['name']}")

    lines.append("")
    lines.append(f"[Startup Items ({len(startups)})]")
    for source, name, cmd in startups:
        lines.append(f"  [{source}] {name} -> {cmd}")

    if IS_WINDOWS and not is_current_worker_cancelled():
        lines.append("")
        lines.append("[Recent System/Application Critical & Error Events]")
        try:
            ps_cmd = (
                "[Console]::OutputEncoding = [System.Text.Encoding]::UTF8; "
                "$evts = Get-WinEvent -FilterHashtable @{LogName=@('System','Application'); Level=@(1,2)} "
                "-MaxEvents 10 -ErrorAction SilentlyContinue; "
                "foreach ($e in $evts) { "
                "  $msg = (($e.Message -split \"`r?`n\")[0]).Trim(); "
                "  Write-Output (\"  {0} | {1,-11} | ID={2,-5} | {3} :: {4}\" -f "
                "    $e.TimeCreated.ToString('yyyy-MM-dd HH:mm'), $e.LogName, $e.Id, $e.ProviderName, $msg) "
                "}"
            )
            rc, stdout, _stderr = run_cancellable_subprocess(
                ["powershell.exe", "-NoProfile", "-ExecutionPolicy", "Bypass", "-Command", ps_cmd],
                timeout=15.0,
                creationflags=CREATE_NO_WINDOW,
            )
            if rc == -1 and is_current_worker_cancelled():
                return False, "Diagnostic report export cancelled."
            if stdout.strip():
                lines.extend(stdout.splitlines())
            else:
                lines.append("  No recent Critical/Error events found.")
        except Exception as exc:
            lines.append(f"  Failed to query event log: {exc}")

    if is_current_worker_cancelled():
        return False, "Diagnostic report export cancelled."

    report_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    log("OK", f"Diagnostic report exported to: {report_path}")
    if IS_WINDOWS:
        try:
            os.startfile(str(report_path))  # type: ignore[attr-defined]
        except Exception as exc:
            log("WARN", f"Could not auto-open report: {exc}")
    return True, f"Exported report to {report_path.name}."


def task_check_outdated_apps(log: LogFn) -> tuple[bool, str]:
    """Check installed winget packages with available updates (read-only)."""
    if not IS_WINDOWS:
        return False, "winget requires Windows."
    rc = run_streaming_command(
        ShellStep(
            "winget upgrade --disable-interactivity --accept-source-agreements",
            title="Check Outdated Apps (winget upgrade)",
        ),
        log,
    )
    if rc == 0:
        return True, "Outdated app check complete."
    return False, f"winget upgrade check finished with exit code {rc}."


def task_list_listening_ports(log: LogFn) -> tuple[bool, str]:
    """List active listening TCP ports and their owning process names via psutil."""
    rows: list[tuple[int, str, int | None, str]] = []
    try:
        conns = psutil.net_connections(kind="tcp")
    except Exception as exc:
        log("ERR", f"Could not query network connections: {exc}")
        return False, f"Port scan failed: {exc}"

    seen: set[tuple[str, int, int | None]] = set()
    for c in conns:
        if c.status != psutil.CONN_LISTEN or not c.laddr:
            continue
        ip = str(c.laddr.ip)
        port = int(c.laddr.port)
        pid = c.pid
        key = (ip, port, pid)
        if key in seen:
            continue
        seen.add(key)
        proc_name = "System / Protected"
        if pid:
            try:
                proc_name = psutil.Process(pid).name()
            except (psutil.NoSuchProcess, psutil.AccessDenied):
                pass
        rows.append((port, ip, pid, proc_name))

    rows.sort(key=lambda item: (item[0], item[1]))
    if not rows:
        log("INFO", "No listening TCP ports found.")
        return True, "No listening TCP ports found."

    log("INFO", f"Found {len(rows)} listening TCP endpoints:")
    for port, ip, pid, proc_name in rows[:40]:
        pid_str = str(pid) if pid else "-"
        log("OUT", f"TCP {ip}:{port:<5}  PID={pid_str:<7}  {proc_name}")
    if len(rows) > 40:
        log("INFO", f"... and {len(rows) - 40} more endpoints.")
    return True, f"Listed {len(rows)} listening TCP ports."
