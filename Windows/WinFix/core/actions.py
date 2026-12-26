"""Backend action implementations for Quick Fixes, UI Tweaks, Debloat, and Admin Shortcuts."""

from __future__ import annotations

import ctypes
import os
import shutil
import socket
import subprocess
import sys
from typing import Callable

from core.system_info import IS_WINDOWS, is_admin, shell_execute_elevated
from core.workers import CREATE_NO_WINDOW, ShellStep, run_streaming_command

if IS_WINDOWS:
    import winreg


LogFn = Callable[[str, str], None]

# ---------------------------------------------------------------------------
# Tab 1: Quick Fixes & Diagnostics
# ---------------------------------------------------------------------------


def steps_flush_dns_renew() -> list[ShellStep]:
    """Return steps to flush DNS cache and renew IP lease."""
    return [
        ShellStep("ipconfig /flushdns", title="Flush DNS Resolver Cache"),
        ShellStep("ipconfig /renew", title="Renew DHCP IP Lease"),
    ]


def task_test_internet_ping(log: LogFn) -> tuple[bool, str]:
    """Test DNS resolution and ping 1.1.1.1 and google.com."""
    log("INFO", "Testing DNS resolution for google.com...")
    dns_ok = False
    try:
        infos = socket.getaddrinfo("google.com", 443, socket.AF_INET)
        ips = sorted({info[4][0] for info in infos})
        log("OK", f"DNS resolved google.com -> {', '.join(ips)}")
        dns_ok = True
    except Exception as exc:
        log("ERR", f"DNS resolution failed: {exc}")

    rc1 = run_streaming_command(
        ShellStep("ping -n 4 1.1.1.1", title="Ping Cloudflare DNS (1.1.1.1)"),
        log,
    )
    rc2 = run_streaming_command(
        ShellStep("ping -n 4 google.com", title="Ping google.com"),
        log,
    )

    if dns_ok and rc1 == 0 and rc2 == 0:
        return True, "Internet connectivity and DNS look healthy."
    return False, "Connectivity or DNS issues detected. Check log details."


def steps_reset_network_stack() -> list[ShellStep]:
    """Return elevated steps to reset Winsock and TCP/IP stack."""
    return [
        ShellStep("netsh winsock reset", title="Reset Winsock Catalog", requires_admin=True),
        ShellStep("netsh int ip reset", title="Reset TCP/IP Stack", requires_admin=True),
    ]


def steps_restart_explorer() -> list[ShellStep]:
    """Kill and cleanly restart Windows Explorer / Taskbar."""
    return [
        ShellStep(
            "Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue; "
            "Start-Sleep -Milliseconds 600; "
            "Start-Process explorer.exe",
            title="Restart Explorer & Taskbar",
            is_powershell=True,
        )
    ]


def steps_fix_stuck_printer() -> list[ShellStep]:
    """Stop Print Spooler, clear queued spool files, and restart Spooler."""
    ps_cmd = (
        "Stop-Service -Name Spooler -Force -ErrorAction Stop; "
        "$spool = Join-Path $env:SystemRoot 'System32\\spool\\PRINTERS\\*'; "
        "Remove-Item -Path $spool -Force -ErrorAction SilentlyContinue; "
        "Start-Service -Name Spooler; "
        "Get-Service -Name Spooler | Format-Table Name, Status -AutoSize"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Clear Stuck Print Spooler Queue",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def _path_overlaps(entry_path: str, protected_norm: str) -> bool:
    """Return True if entry_path equals or is an ancestor/descendant of protected_norm."""
    entry_norm = os.path.normcase(os.path.realpath(os.path.abspath(entry_path)))
    try:
        common = os.path.commonpath([entry_norm, protected_norm])
    except ValueError:
        return False
    return common in (entry_norm, protected_norm)


def task_clean_temp_cache(log: LogFn) -> tuple[bool, str]:
    """Safely wipe %TEMP% without touching user documents, _MEIPASS, or browser data."""
    temp_dir = os.environ.get("TEMP") or os.environ.get("TMP")
    if not temp_dir or not os.path.isdir(temp_dir):
        return False, "Could not locate %TEMP% directory."

    log("INFO", f"Cleaning temporary files in: {temp_dir}")
    removed = 0
    skipped = 0

    meipass_raw = getattr(sys, "_MEIPASS", None)
    meipass_norm = (
        os.path.normcase(os.path.realpath(os.path.abspath(str(meipass_raw))))
        if meipass_raw
        else None
    )

    try:
        entries = list(os.scandir(temp_dir))
    except OSError as exc:
        return False, f"Could not scan %TEMP%: {exc}"

    for entry in entries:
        if entry.name.startswith("winfix_elev_"):
            skipped += 1
            continue
        if meipass_norm and _path_overlaps(entry.path, meipass_norm):
            skipped += 1
            continue
        try:
            if entry.is_dir(follow_symlinks=False):
                shutil.rmtree(entry.path, ignore_errors=False)
            else:
                os.unlink(entry.path)
            removed += 1
        except Exception:
            skipped += 1

    log("OK", f"%TEMP% cleanup complete: {removed} items removed, {skipped} in-use items skipped.")

    if IS_WINDOWS and is_admin():
        wu_dl = os.path.join(os.environ.get("SystemRoot", r"C:\Windows"), "SoftwareDistribution", "Download")
        if os.path.isdir(wu_dl):
            log("INFO", f"Cleaning Windows Update download cache: {wu_dl}")
            wu_was_running = False
            try:
                q_res = subprocess.run(
                    ["sc", "query", "wuauserv"],
                    capture_output=True,
                    text=True,
                    encoding="utf-8",
                    errors="replace",
                    timeout=10,
                    creationflags=CREATE_NO_WINDOW,
                )
                wu_was_running = "RUNNING" in q_res.stdout.upper()
            except Exception:
                wu_was_running = False

            wu_stopped = False
            try:
                if wu_was_running:
                    stop_res = subprocess.run(
                        ["net", "stop", "wuauserv"],
                        capture_output=True,
                        text=True,
                        encoding="utf-8",
                        errors="replace",
                        timeout=30,
                        creationflags=CREATE_NO_WINDOW,
                    )
                    wu_stopped = stop_res.returncode == 0
                wu_removed = 0
                try:
                    wu_entries = list(os.scandir(wu_dl))
                except OSError:
                    wu_entries = []
                for entry in wu_entries:
                    try:
                        if entry.is_dir(follow_symlinks=False):
                            shutil.rmtree(entry.path, ignore_errors=True)
                        else:
                            os.unlink(entry.path)
                        wu_removed += 1
                    except Exception:
                        pass
                log("OK", f"Windows Update cache items cleaned: {wu_removed}")
            finally:
                if wu_stopped:
                    subprocess.run(
                        ["net", "start", "wuauserv"],
                        capture_output=True,
                        text=True,
                        encoding="utf-8",
                        errors="replace",
                        timeout=30,
                        creationflags=CREATE_NO_WINDOW,
                    )
    else:
        log("INFO", "Skipping Windows Update system cache (requires Administrator).")

    return True, f"Temp cleanup finished ({removed} removed, {skipped} in use)."


def steps_repair_sfc() -> list[ShellStep]:
    """Run sfc /scannow with elevation."""
    return [
        ShellStep("sfc /scannow", title="System File Checker (sfc /scannow)", requires_admin=True)
    ]


def steps_show_ip_wifi_info() -> list[ShellStep]:
    """Display full IP configuration, DNS servers, gateway, and Wi-Fi signal details."""
    return [
        ShellStep("ipconfig /all", title="IP & DNS Configuration"),
        ShellStep("netsh wlan show interfaces", title="Wi-Fi Adapter & Signal Status"),
    ]


def steps_set_cloudflare_dns() -> list[ShellStep]:
    """Set DNS servers to Cloudflare (1.1.1.1 / 1.0.0.1) on active network adapters."""
    ps_cmd = (
        "$adapters = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' -and $_.InterfaceDescription -notmatch 'Loopback|Virtual|WSL|Hyper-V' }; "
        "if (-not $adapters) { throw 'No active physical network adapters found.' } "
        "foreach ($a in $adapters) { "
        "  Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ServerAddresses ('1.1.1.1','1.0.0.1') -ErrorAction Stop; "
        "  Write-Output (\"Set Cloudflare DNS (1.1.1.1, 1.0.0.1) on {0}\" -f $a.Name) "
        "} "
        "Clear-DnsClientCache"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Set Cloudflare DNS (1.1.1.1 / 1.0.0.1)",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def steps_reset_dhcp_dns() -> list[ShellStep]:
    """Reset DNS servers back to Automatic (DHCP) on active network adapters."""
    ps_cmd = (
        "$adapters = Get-NetAdapter | Where-Object { $_.Status -eq 'Up' -and $_.InterfaceDescription -notmatch 'Loopback|Virtual|WSL|Hyper-V' }; "
        "if (-not $adapters) { throw 'No active physical network adapters found.' } "
        "foreach ($a in $adapters) { "
        "  Set-DnsClientServerAddress -InterfaceIndex $a.ifIndex -ResetServerAddresses -ErrorAction Stop; "
        "  Write-Output (\"Reset DNS to Automatic (DHCP) on {0}\" -f $a.Name) "
        "} "
        "Clear-DnsClientCache"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Reset DNS to Automatic (DHCP)",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def steps_restart_audio_service() -> list[ShellStep]:
    """Restart Windows Audio and Audio Endpoint Builder services to fix sound issues."""
    ps_cmd = (
        "Restart-Service -Name AudioEndpointBuilder -Force -ErrorAction SilentlyContinue; "
        "Restart-Service -Name Audiosrv -Force -ErrorAction Stop; "
        "Get-Service -Name Audiosrv, AudioEndpointBuilder | Format-Table Name, Status -AutoSize"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Restart Windows Audio Services",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def steps_reset_windows_update() -> list[ShellStep]:
    """Stop Windows Update services, clear SoftwareDistribution download cache, and restart services."""
    ps_cmd = (
        "$svcs = @('wuauserv', 'bits', 'cryptsvc'); "
        "$errors = New-Object System.Collections.Generic.List[string]; "
        "try { "
        "  foreach ($s in $svcs) { "
        "    try { "
        "      $svc = Get-Service -Name $s -ErrorAction Stop; "
        "      if ($svc.Status -ne 'Stopped') { Stop-Service -Name $s -Force -ErrorAction Stop } "
        "    } catch { $errors.Add(\"Stop $s failed: $($_.Exception.Message)\") } "
        "  }; "
        "  $dl = Join-Path $env:SystemRoot 'SoftwareDistribution\\Download'; "
        "  if (Test-Path -LiteralPath $dl) { "
        "    foreach ($item in @(Get-ChildItem -LiteralPath $dl -Force -ErrorAction Stop)) { "
        "      try { Remove-Item -LiteralPath $item.FullName -Recurse -Force -ErrorAction Stop } "
        "      catch { $errors.Add(\"Remove $($item.Name) failed: $($_.Exception.Message)\") } "
        "    } "
        "  } "
        "} finally { "
        "  foreach ($s in $svcs) { "
        "    try { Start-Service -Name $s -ErrorAction Stop } "
        "    catch { $errors.Add(\"Start $s failed: $($_.Exception.Message)\") } "
        "  } "
        "}; "
        "$statusRows = Get-Service -Name $svcs -ErrorAction SilentlyContinue; "
        "$statusRows | Format-Table Name, Status -AutoSize; "
        "foreach ($row in $statusRows) { "
        "  if ($row.Status -ne 'Running') { $errors.Add(\"Service $($row.Name) is $($row.Status)\") } "
        "}; "
        "if ($errors.Count -gt 0) { throw ('Windows Update reset failed: ' + ($errors -join '; ')) }"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Reset Windows Update Components",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def steps_create_restore_point() -> list[ShellStep]:
    """Create a Windows System Restore Point before running invasive repairs."""
    ps_cmd = (
        "Enable-ComputerRestore -Drive \"$env:SystemDrive\\\" -ErrorAction SilentlyContinue; "
        "Checkpoint-Computer -Description 'WinFix Pre-Troubleshooting' -RestorePointType 'MODIFY_SETTINGS'; "
        "Write-Output 'System Restore Point created: WinFix Pre-Troubleshooting'"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Create System Restore Point",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def steps_show_wifi_passwords() -> list[ShellStep]:
    """Display saved Wi-Fi profile names and cleartext passwords via netsh wlan."""
    ps_cmd = (
        "$profiles = netsh wlan show profiles 2>&1 | Select-String ':\\s+(.+)$' | "
        "ForEach-Object { $_.Matches[0].Groups[1].Value.Trim() } | Where-Object { $_ }; "
        "if (-not $profiles) { Write-Output 'No saved Wi-Fi profiles found (or no Wi-Fi adapter).'; exit 0 } "
        "foreach ($p in $profiles) { "
        "  $detail = netsh wlan show profile name=\"$p\" key=clear 2>&1; "
        "  $keyLine = $detail | Select-String 'Key Content|Schlüsselinhalt' | Select-Object -First 1; "
        "  $pw = if ($keyLine) { ($keyLine.ToString() -split ':', 2)[1].Trim() } else { '(None / Open / Enterprise)' }; "
        "  Write-Output (\"{0,-28} Password: {1}\" -f $p, $pw) "
        "}"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Show Saved Wi-Fi Passwords",
            is_powershell=True,
        )
    ]


def task_test_custom_host(host: str, port: int | None, log: LogFn) -> tuple[bool, str]:
    """Resolve DNS, optionally test TCP port connectivity, and ping a custom host."""
    target = host.strip()
    if not target:
        return False, "No host entered."

    log("INFO", f"Resolving {target}...")
    try:
        infos = socket.getaddrinfo(target, port or 80, socket.AF_INET)
        ips = sorted({info[4][0] for info in infos})
        log("OK", f"DNS resolved {target} -> {', '.join(ips)}")
    except Exception as exc:
        log("ERR", f"DNS resolution failed for {target}: {exc}")

    tcp_ok = True
    if port is not None and port > 0:
        log("INFO", f"Testing TCP connection to {target}:{port} ...")
        try:
            with socket.create_connection((target, port), timeout=5.0):
                log("OK", f"TCP {target}:{port} is OPEN / reachable.")
        except Exception as exc:
            tcp_ok = False
            log("ERR", f"TCP {target}:{port} failed: {exc}")

    rc = run_streaming_command(ShellStep(f'ping -n 4 "{target}"', title=f"Ping {target}"), log)
    if tcp_ok and rc == 0:
        return True, f"{target} is reachable."
    return False, f"Connectivity issues detected for {target}."


def steps_rebuild_search_index() -> list[ShellStep]:
    """Restart Windows Search service and trigger index recovery."""
    ps_cmd = (
        "Stop-Service -Name WSearch -Force -ErrorAction SilentlyContinue; "
        "Set-ItemProperty -Path 'HKLM:\\SOFTWARE\\Microsoft\\Windows Search' -Name 'SetupCompletedSuccessfully' -Value 0 -ErrorAction SilentlyContinue; "
        "Start-Service -Name WSearch -ErrorAction Stop; "
        "Get-Service -Name WSearch | Format-Table Name, Status -AutoSize; "
        "Write-Output 'Windows Search service restarted and index rebuild scheduled.'"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Rebuild Windows Search Index",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def steps_reset_store_cache() -> list[ShellStep]:
    """Clear Microsoft Store and App Installer cache via wsreset.exe."""
    return [
        ShellStep("wsreset.exe -i", title="Reset Microsoft Store Cache")
    ]


def steps_chkdsk_readonly() -> list[ShellStep]:
    """Run read-only NTFS file system check on the Windows system drive (no reboot required)."""
    return [
        ShellStep("chkdsk %SystemDrive%", title="Check System Drive Health (Read-Only CHKDSK)", requires_admin=True)
    ]


def steps_dism_restore_health() -> list[ShellStep]:
    """Run DISM /Online /Cleanup-Image /RestoreHealth with elevation."""
    return [
        ShellStep(
            "DISM /Online /Cleanup-Image /RestoreHealth",
            title="DISM Component Store Repair",
            requires_admin=True,
        )
    ]


def steps_flush_icon_cache() -> list[ShellStep]:
    """Clear Windows icon & thumbnail cache databases and restart Explorer."""
    ps_cmd = (
        "Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue; "
        "Start-Sleep -Milliseconds 500; "
        "$local = $env:LocalAppData; "
        "Remove-Item -Path (Join-Path $local 'IconCache.db') -Force -ErrorAction SilentlyContinue; "
        "Remove-Item -Path (Join-Path $local 'Microsoft\\Windows\\Explorer\\iconcache_*.db') -Force -ErrorAction SilentlyContinue; "
        "Remove-Item -Path (Join-Path $local 'Microsoft\\Windows\\Explorer\\thumbcache_*.db') -Force -ErrorAction SilentlyContinue; "
        "Start-Process explorer.exe; "
        "Write-Output 'Icon and thumbnail caches cleared.'"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Flush Icon & Thumbnail Cache",
            is_powershell=True,
        )
    ]


def task_battery_power_report(log: LogFn) -> tuple[bool, str]:
    """Generate a Windows battery health report in %TEMP% and open it in the default browser."""
    if not IS_WINDOWS:
        return False, "Battery report requires Windows."
    temp_dir = os.environ.get("TEMP") or os.environ.get("TMP") or r"C:\Temp"
    report_path = os.path.join(temp_dir, "winfix_battery_report.html")
    rc = run_streaming_command(
        ShellStep(
            f'powercfg /batteryreport /output "{report_path}"',
            title="Generate Battery Health Report",
        ),
        log,
    )
    if rc == 0 and os.path.isfile(report_path):
        log("OK", f"Battery report saved to: {report_path}")
        try:
            os.startfile(report_path)  # type: ignore[attr-defined]
        except Exception as exc:
            log("WARN", f"Could not auto-open report: {exc}")
        return True, "Battery health report generated."

    log("INFO", "No battery detected or batteryreport unavailable; checking sleep states...")
    run_streaming_command(
        ShellStep("powercfg /availablesleepstates", title="Available Sleep States"),
        log,
    )
    return False, "No battery detected (desktop/VM) — printed available sleep states instead."


def steps_restart_phone_sync_services() -> list[ShellStep]:
    """Restart Windows Push Notification and Bluetooth services for Phone Sync / O+ Connect."""
    ps_cmd = (
        "foreach ($svc in @('WPNService', 'bthserv', 'BTAGService')) { "
        "  $s = Get-Service -Name $svc -ErrorAction SilentlyContinue; "
        "  if ($s) { "
        "    Restart-Service -Name $svc -Force -ErrorAction SilentlyContinue; "
        "    $after = Get-Service -Name $svc; "
        "    Write-Output (\"{0,-15} Status={1}\" -f $after.Name, $after.Status); "
        "  } else { "
        "    Write-Output (\"{0,-15} NOT FOUND\" -f $svc); "
        "  } "
        "}"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Restart Phone Sync & Bluetooth Services",
            requires_admin=True,
            is_powershell=True,
        )
    ]


def task_check_phone_sync_services(log: LogFn) -> tuple[bool, str]:
    """Verify WPNService, Bluetooth services, Wi-Fi Direct adapter, and Edge WebView2 runtime."""
    if not IS_WINDOWS:
        log("WARN", "Phone Sync Doctor is only supported on Windows.")
        return False, "Unsupported OS."

    ps_script = r"""
$services = @('WPNService', 'bthserv', 'BTAGService')
Write-Output '=== Services ==='
foreach ($svc in $services) {
    $s = Get-Service -Name $svc -ErrorAction SilentlyContinue
    if ($s) {
        Write-Output ("{0,-15} Status={1,-10} StartType={2}" -f $s.Name, $s.Status, $s.StartType)
    } else {
        Write-Output ("{0,-15} NOT FOUND" -f $svc)
    }
}
Write-Output ''
Write-Output '=== Wi-Fi Direct / Wireless Adapters ==='
$adapters = Get-NetAdapter -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceDescription -match 'Wi-Fi Direct|Wireless|Wi-Fi|WLAN|Bluetooth' }
if ($adapters) {
    $adapters | ForEach-Object { Write-Output ("{0} | {1} | Status={2}" -f $_.Name, $_.InterfaceDescription, $_.Status) }
} else {
    Write-Output 'No Wi-Fi Direct or Wireless adapters detected.'
}
"""
    rc = run_streaming_command(
        ShellStep(ps_script, title="Check Windows Services & Wi-Fi Direct", is_powershell=True),
        log,
    )

    # Check Edge WebView2 Runtime via registry
    webview_found = False
    webview_ver = ""
    guid = "{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}"
    candidates = [
        (winreg.HKEY_LOCAL_MACHINE, rf"SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{guid}"),
        (winreg.HKEY_LOCAL_MACHINE, rf"SOFTWARE\Microsoft\EdgeUpdate\Clients\{guid}"),
        (winreg.HKEY_CURRENT_USER, rf"Software\Microsoft\EdgeUpdate\Clients\{guid}"),
    ]
    for hive, subkey in candidates:
        try:
            with winreg.OpenKey(hive, subkey) as k:
                ver, _ = winreg.QueryValueEx(k, "pv")
                if ver:
                    webview_found = True
                    webview_ver = str(ver)
                    break
        except OSError:
            continue

    if webview_found:
        log("OK", f"Edge WebView2 Runtime detected (version {webview_ver}).")
    else:
        log("ERR", "Edge WebView2 Runtime NOT detected! O+ Connect and Phone Link require WebView2.")

    if rc == 0 and webview_found:
        return True, "Phone Sync & WebView2 checks completed."
    return False, "One or more Phone Sync prerequisites need attention."


def steps_fix_oplus_firewall() -> list[ShellStep]:
    """Add inbound/outbound Windows Firewall rules on Private networks for O+ Connect."""
    ps_cmd = (
        "$candidates = @("
        "\"$env:ProgramFiles\\O+ Connect\\O+ Connect.exe\", "
        "\"$env:ProgramFiles\\OPPO\\O+ Connect\\O+ Connect.exe\", "
        "\"$env:LocalAppData\\Programs\\O+ Connect\\O+ Connect.exe\""
        "); "
        "$exe = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1; "
        "if ($exe) { "
        "  Write-Output \"Found O+ Connect: $exe\"; "
        "  netsh advfirewall firewall delete rule name=\"WinFix - O+ Connect In\" 2>$null | Out-Null; "
        "  netsh advfirewall firewall delete rule name=\"WinFix - O+ Connect Out\" 2>$null | Out-Null; "
        "  netsh advfirewall firewall add rule name=\"WinFix - O+ Connect In\" dir=in action=allow program=\"$exe\" enable=yes profile=private; "
        "  netsh advfirewall firewall add rule name=\"WinFix - O+ Connect Out\" dir=out action=allow program=\"$exe\" enable=yes profile=private; "
        "} else { "
        "  Write-Output 'O+ Connect executable not found in standard paths; adding Private mDNS/discovery rule instead.'; "
        "  netsh advfirewall firewall delete rule name=\"WinFix - O+ Connect Discovery In\" 2>$null | Out-Null; "
        "  netsh advfirewall firewall add rule name=\"WinFix - O+ Connect Discovery In\" dir=in action=allow protocol=UDP localport=5353 profile=private enable=yes; "
        "}"
    )
    return [
        ShellStep(
            ps_cmd,
            title="Configure Windows Firewall (Private Profile) for O+ Connect",
            requires_admin=True,
            is_powershell=True,
        )
    ]


# ---------------------------------------------------------------------------
# Tab 3: Windows 10 UI & Safe Debloat
# ---------------------------------------------------------------------------

_CLASSIC_MENU_KEY = r"Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32"
_EXPLORER_ADV_KEY = r"Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
_ACCESSIBILITY_KEY = r"Software\Microsoft\Accessibility"
_ADVERTISING_KEY = r"Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo"
_CONTENT_DELIVERY_KEY = r"Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"
_PERSONALIZE_KEY = r"Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
_STICKY_KEYS_KEY = r"Control Panel\Accessibility\StickyKeys"
_TASKBAR_DEV_KEY = r"Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings"
_MOUSE_KEY = r"Control Panel\Mouse"


def _reg_read_dword(subkey: str, name: str, default: int | None = None) -> int | None:
    if not IS_WINDOWS:
        return default
    try:
        with winreg.OpenKey(winreg.HKEY_CURRENT_USER, subkey, 0, winreg.KEY_READ) as k:
            val, _ = winreg.QueryValueEx(k, name)
            return int(val)
    except OSError:
        return default


def _reg_write_dword(subkey: str, name: str, value: int) -> None:
    if not IS_WINDOWS:
        return
    with winreg.CreateKey(winreg.HKEY_CURRENT_USER, subkey) as k:
        winreg.SetValueEx(k, name, 0, winreg.REG_DWORD, int(value))


def _reg_read_sz(subkey: str, name: str, default: str = "") -> str:
    if not IS_WINDOWS:
        return default
    try:
        with winreg.OpenKey(winreg.HKEY_CURRENT_USER, subkey, 0, winreg.KEY_READ) as k:
            val, _ = winreg.QueryValueEx(k, name)
            return str(val)
    except OSError:
        return default


def _reg_write_sz(subkey: str, name: str, value: str) -> None:
    if not IS_WINDOWS:
        return
    with winreg.CreateKey(winreg.HKEY_CURRENT_USER, subkey) as k:
        winreg.SetValueEx(k, name, 0, winreg.REG_SZ, str(value))


def _reg_key_exists(subkey: str) -> bool:
    if not IS_WINDOWS:
        return False
    try:
        with winreg.OpenKey(winreg.HKEY_CURRENT_USER, subkey, 0, winreg.KEY_READ):
            return True
    except OSError:
        return False


def get_tweak_states() -> dict[str, object]:
    """Read current HKCU tweak states for Tab 3."""
    classic_menu = _reg_key_exists(_CLASSIC_MENU_KEY)
    taskbar_al = _reg_read_dword(_EXPLORER_ADV_KEY, "TaskbarAl", default=1)
    iris_rec = _reg_read_dword(_EXPLORER_ADV_KEY, "Start_IrisRecommendations", default=1)
    track_docs = _reg_read_dword(_EXPLORER_ADV_KEY, "Start_TrackDocs", default=1)
    text_scale = _reg_read_dword(_ACCESSIBILITY_KEY, "TextScaleFactor", default=100)
    ad_info = _reg_read_dword(_ADVERTISING_KEY, "Enabled", default=1)
    copilot_btn = _reg_read_dword(_EXPLORER_ADV_KEY, "ShowCopilotButton", default=1)
    hide_ext = _reg_read_dword(_EXPLORER_ADV_KEY, "HideFileExt", default=1)
    hidden_files = _reg_read_dword(_EXPLORER_ADV_KEY, "Hidden", default=2)
    apps_light = _reg_read_dword(_PERSONALIZE_KEY, "AppsUseLightTheme", default=1)
    sys_light = _reg_read_dword(_PERSONALIZE_KEY, "SystemUsesLightTheme", default=1)
    sticky_flags = _reg_read_sz(_STICKY_KEYS_KEY, "Flags", default="510")
    clock_secs = _reg_read_dword(_EXPLORER_ADV_KEY, "ShowSecondsInSystemClock", default=0)
    end_task = _reg_read_dword(_TASKBAR_DEV_KEY, "TaskbarEndTask", default=0)
    mouse_speed = _reg_read_sz(_MOUSE_KEY, "MouseSpeed", default="1")

    try:
        sticky_disabled = (int(sticky_flags) & 4) == 0
    except ValueError:
        sticky_disabled = False

    return {
        "classic_menu": classic_menu,
        "left_taskbar": taskbar_al == 0,
        "hide_start_recs": (iris_rec == 0 and track_docs == 0),
        "text_scale": text_scale if text_scale in (100, 125, 150) else (text_scale or 100),
        "ads_disabled": (ad_info == 0 and copilot_btn == 0),
        "show_file_ext": hide_ext == 0,
        "show_hidden_files": hidden_files == 1,
        "dark_mode": (apps_light == 0 and sys_light == 0),
        "disable_sticky_keys": sticky_disabled,
        "show_clock_seconds": clock_secs == 1,
        "taskbar_end_task": end_task == 1,
        "disable_mouse_accel": mouse_speed == "0",
    }


def task_toggle_classic_menu(enable: bool, log: LogFn) -> tuple[bool, str]:
    """Enable or disable Windows 10 Classic Right-Click Context Menu and restart Explorer."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."

    if enable:
        with winreg.CreateKey(winreg.HKEY_CURRENT_USER, _CLASSIC_MENU_KEY) as k:
            winreg.SetValueEx(k, "", 0, winreg.REG_SZ, "")
        log("OK", "Added Classic Context Menu CLSID registry key.")
    else:
        for path in (
            _CLASSIC_MENU_KEY,
            r"Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}",
        ):
            try:
                winreg.DeleteKey(winreg.HKEY_CURRENT_USER, path)
            except OSError:
                pass
        log("OK", "Removed Classic Context Menu CLSID registry key (restored Win 11 menu).")

    for step in steps_restart_explorer():
        run_streaming_command(step, log)

    return True, f"Classic Right-Click Menu {'Enabled' if enable else 'Disabled'}."


def _notify_shell_settings_changed() -> None:
    """Broadcast WM_SETTINGCHANGE and SHChangeNotify so Explorer/Taskbar apply HKCU tweaks immediately."""
    if not IS_WINDOWS:
        return
    try:
        HWND_BROADCAST = 0xFFFF
        WM_SETTINGCHANGE = 0x001A
        SMTO_ABORTIFHUNG = 0x0002
        ctypes.windll.user32.SendMessageTimeoutW(
            HWND_BROADCAST,
            WM_SETTINGCHANGE,
            0,
            "Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\Advanced",
            SMTO_ABORTIFHUNG,
            1000,
            None,
        )
        SHCNE_ASSOCCHANGED = 0x08000000
        SHCNF_IDLIST = 0x0000
        ctypes.windll.shell32.SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, None, None)
    except Exception:
        pass


def task_toggle_left_taskbar(enable: bool, log: LogFn) -> tuple[bool, str]:
    """Set Taskbar alignment to Left (0) or Center (1)."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 0 if enable else 1
    _reg_write_dword(_EXPLORER_ADV_KEY, "TaskbarAl", val)
    _notify_shell_settings_changed()
    log("OK", f"Set HKCU\\...\\Explorer\\Advanced\\TaskbarAl = {val}")
    return True, f"Left-Align Taskbar {'Enabled' if enable else 'Disabled'}."


def task_toggle_hide_start_recommendations(enable: bool, log: LogFn) -> tuple[bool, str]:
    """Hide or show Start Menu recommendations & recent items clutter."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 0 if enable else 1
    _reg_write_dword(_EXPLORER_ADV_KEY, "Start_IrisRecommendations", val)
    _reg_write_dword(_EXPLORER_ADV_KEY, "Start_TrackDocs", val)
    _reg_write_dword(_EXPLORER_ADV_KEY, "Start_AccountNotifications", val)
    _notify_shell_settings_changed()
    log("OK", f"Updated Start recommendation keys to {val}.")
    return True, f"Hide Start Recommendations {'Enabled' if enable else 'Disabled'}."


def task_set_text_scaling(percent: int, log: LogFn) -> tuple[bool, str]:
    """Set Windows Accessibility TextScaleFactor to 100, 125, or 150%."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    _reg_write_dword(_ACCESSIBILITY_KEY, "TextScaleFactor", percent)
    log("OK", f"Set TextScaleFactor = {percent}% in HKCU\\Software\\Microsoft\\Accessibility.")
    _notify_shell_settings_changed()
    run_streaming_command(
        ShellStep(
            "RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters",
            title="Refresh User System Parameters",
        ),
        log,
    )
    return True, f"Text scaling set to {percent}%."


# Strictly curated consumer bloat list; never touches Edge WebView2, Bluetooth, or ARM64 Prism dependencies.
CONSUMER_BLOAT_IDS = [
    ("TikTok", "BytedancePte.Ltd.TikTok_6yccndn6064se"),
    ("Clipchamp", "Clipchamp.Clipchamp_yxz26nhyzhsrt"),
    ("Microsoft News", "Microsoft.BingNews_8wekyb3d8bbwe"),
    ("Bing Weather", "Microsoft.BingWeather_8wekyb3d8bbwe"),
    ("Microsoft Solitaire Collection", "Microsoft.MicrosoftSolitaireCollection_8wekyb3d8bbwe"),
    ("Xbox App", "Microsoft.GamingApp_8wekyb3d8bbwe"),
    ("Xbox Game Bar", "Microsoft.XboxGamingOverlay_8wekyb3d8bbwe"),
    ("Movies & TV", "Microsoft.ZuneVideo_8wekyb3d8bbwe"),
    ("Microsoft Tips", "Microsoft.Getstarted_8wekyb3d8bbwe"),
]


def task_remove_consumer_bloat(log: LogFn) -> tuple[bool, str]:
    """Run targeted winget uninstall (with Get-AppxPackage fallback) for installed consumer bloat while preserving WebView2, Bluetooth, and Prism."""
    if not IS_WINDOWS:
        return False, "Requires Windows."

    log("INFO", "Preserving Edge WebView2, Bluetooth stack, and ARM64 Prism dependencies.")
    log("INFO", "Scanning installed packages to target only present consumer bloat...")
    try:
        proc = subprocess.run(
            ["winget", "list", "--accept-source-agreements"],
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            timeout=25,
            creationflags=CREATE_NO_WINDOW,
        )
        installed_text = proc.stdout.lower()
    except Exception:
        installed_text = ""

    removed_count = 0
    for label, pkg_id in CONSUMER_BLOAT_IDS:
        appx_name = pkg_id.split("_", 1)[0]
        winget_match = (
            not installed_text
            or pkg_id.lower()[:16] in installed_text
            or appx_name.lower()[:16] in installed_text
        )

        removed = False
        if winget_match:
            rc = run_streaming_command(
                ShellStep(
                    [
                        "winget",
                        "uninstall",
                        "--id",
                        pkg_id,
                        "--exact",
                        "--silent",
                        "--accept-source-agreements",
                    ],
                    title=f"Uninstall {label} ({pkg_id})",
                ),
                log,
            )
            if rc == 0:
                removed = True

        if not removed:
            ps_name = appx_name.replace("'", "''")
            ps_cmd = (
                f"$pkgs = @(Get-AppxPackage -Name '{ps_name}' -ErrorAction SilentlyContinue); "
                f"if ($pkgs.Count -eq 0) {{ exit 2 }}; "
                f"$pkgs | Remove-AppxPackage -ErrorAction Stop; "
                f"Write-Output 'Removed AppX package {ps_name}.'"
            )
            ps_rc = run_streaming_command(
                ShellStep(
                    ps_cmd,
                    title=f"Remove AppX {label} ({appx_name})",
                    is_powershell=True,
                ),
                log,
            )
            if ps_rc == 0:
                removed = True
            elif ps_rc == 2:
                log("INFO", f"Skipping {label} ({appx_name}) — not installed.")

        if removed:
            removed_count += 1

    return True, f"Consumer bloat cleanup finished ({removed_count} packages removed)."


def task_toggle_ads_telemetry(disable: bool, log: LogFn) -> tuple[bool, str]:
    """Disable or restore Windows Advertising ID, Start/Settings suggestions, and Copilot taskbar button."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."

    val = 0 if disable else 1
    _reg_write_dword(_ADVERTISING_KEY, "Enabled", val)
    _reg_write_dword(_EXPLORER_ADV_KEY, "ShowCopilotButton", val)

    suggestion_keys = [
        "SubscribedContent-338388Enabled",
        "SubscribedContent-338389Enabled",
        "SubscribedContent-338393Enabled",
        "SubscribedContent-353694Enabled",
        "SubscribedContent-353696Enabled",
        "SubscribedContent-353698Enabled",
        "SystemPaneSuggestionsEnabled",
        "SoftLandingEnabled",
    ]
    for name in suggestion_keys:
        _reg_write_dword(_CONTENT_DELIVERY_KEY, name, val)

    _notify_shell_settings_changed()
    log("OK", f"Set Advertising ID, ContentDeliveryManager suggestions, and Copilot button = {val}.")
    return True, f"Ads & Telemetry {'Disabled' if disable else 'Restored'}."


def task_toggle_file_extensions(show: bool, log: LogFn) -> tuple[bool, str]:
    """Show or hide known file extensions in File Explorer (HideFileExt)."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 0 if show else 1
    _reg_write_dword(_EXPLORER_ADV_KEY, "HideFileExt", val)
    _notify_shell_settings_changed()
    log("OK", f"Set HKCU\\...\\Explorer\\Advanced\\HideFileExt = {val}")
    return True, f"Show File Extensions {'Enabled' if show else 'Disabled'}."


def task_toggle_hidden_files(show: bool, log: LogFn) -> tuple[bool, str]:
    """Show or hide hidden files and folders in File Explorer (Hidden)."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 1 if show else 2
    _reg_write_dword(_EXPLORER_ADV_KEY, "Hidden", val)
    _notify_shell_settings_changed()
    log("OK", f"Set HKCU\\...\\Explorer\\Advanced\\Hidden = {val}")
    return True, f"Show Hidden Files {'Enabled' if show else 'Disabled'}."


def task_toggle_dark_mode(enable: bool, log: LogFn) -> tuple[bool, str]:
    """Enable or disable Windows Dark Mode for apps and system UI."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 0 if enable else 1
    _reg_write_dword(_PERSONALIZE_KEY, "AppsUseLightTheme", val)
    _reg_write_dword(_PERSONALIZE_KEY, "SystemUsesLightTheme", val)
    _notify_shell_settings_changed()
    log("OK", f"Set AppsUseLightTheme & SystemUsesLightTheme = {val}")
    return True, f"Windows Dark Mode {'Enabled' if enable else 'Disabled'}."


def task_toggle_disable_sticky_keys(disable: bool, log: LogFn) -> tuple[bool, str]:
    """Disable or restore the 5x-Shift Sticky Keys popup prompt."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    flag_val = "506" if disable else "510"
    _reg_write_sz(_STICKY_KEYS_KEY, "Flags", flag_val)
    _notify_shell_settings_changed()
    log("OK", f"Set StickyKeys Flags = {flag_val}")
    return True, f"Disable Sticky Keys Prompt {'Enabled' if disable else 'Disabled'}."


def task_toggle_clock_seconds(show: bool, log: LogFn) -> tuple[bool, str]:
    """Show or hide seconds in the Windows 11 taskbar system clock."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 1 if show else 0
    _reg_write_dword(_EXPLORER_ADV_KEY, "ShowSecondsInSystemClock", val)
    _notify_shell_settings_changed()
    log("OK", f"Set ShowSecondsInSystemClock = {val}")
    return True, f"Taskbar Clock Seconds {'Enabled' if show else 'Disabled'}."


def task_toggle_taskbar_end_task(enable: bool, log: LogFn) -> tuple[bool, str]:
    """Enable or disable the Windows 11 taskbar right-click 'End task' developer option."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    val = 1 if enable else 0
    _reg_write_dword(_TASKBAR_DEV_KEY, "TaskbarEndTask", val)
    _notify_shell_settings_changed()
    log("OK", f"Set TaskbarDeveloperSettings\\TaskbarEndTask = {val}")
    return True, f"Taskbar Right-Click End Task {'Enabled' if enable else 'Disabled'}."


def task_toggle_disable_mouse_accel(disable: bool, log: LogFn) -> tuple[bool, str]:
    """Disable or restore Windows Enhance Pointer Precision (mouse acceleration)."""
    if not IS_WINDOWS:
        return False, "Registry tweaks require Windows."
    if disable:
        _reg_write_sz(_MOUSE_KEY, "MouseSpeed", "0")
        _reg_write_sz(_MOUSE_KEY, "MouseThreshold1", "0")
        _reg_write_sz(_MOUSE_KEY, "MouseThreshold2", "0")
    else:
        _reg_write_sz(_MOUSE_KEY, "MouseSpeed", "1")
        _reg_write_sz(_MOUSE_KEY, "MouseThreshold1", "6")
        _reg_write_sz(_MOUSE_KEY, "MouseThreshold2", "10")
    _notify_shell_settings_changed()
    log("OK", f"Mouse acceleration {'disabled (0/0/0)' if disable else 'restored (1/6/10)'}.")
    return True, f"Disable Mouse Acceleration {'Enabled' if disable else 'Disabled'}."


# ---------------------------------------------------------------------------
# Tab 4: Windows Admin Shortcuts
# ---------------------------------------------------------------------------

ADMIN_SHORTCUTS: list[dict[str, str]] = [
    {"id": "devmgmt", "label": "Device Manager", "cmd": "devmgmt.msc", "desc": "Hardware & driver status"},
    {"id": "services", "label": "Services", "cmd": "services.msc", "desc": "Windows background services"},
    {"id": "ncpa", "label": "Network Adapters", "cmd": "ncpa.cpl", "desc": "Wi-Fi & Ethernet interfaces"},
    {"id": "appwiz", "label": "Programs & Features", "cmd": "appwiz.cpl", "desc": "Classic uninstall panel"},
    {"id": "startup", "label": "Startup Apps", "cmd": "ms-settings:startupapps", "desc": "Manage login items"},
    {"id": "winupdate", "label": "Windows Update", "cmd": "ms-settings:windowsupdate", "desc": "Check OS & driver updates"},
    {"id": "taskmgr", "label": "Task Manager", "cmd": "taskmgr.exe", "desc": "Processes, startup & GPU/CPU load"},
    {"id": "eventvwr", "label": "Event Viewer", "cmd": "eventvwr.msc", "desc": "System crash & driver error logs"},
    {"id": "diskmgmt", "label": "Disk Management", "cmd": "diskmgmt.msc", "desc": "Partitions, USB drives & volumes"},
    {"id": "resmon", "label": "Resource Monitor", "cmd": "resmon.exe", "desc": "Live disk, network & handle activity"},
    {"id": "reliability", "label": "Reliability Monitor", "cmd": "perfmon /rel", "desc": "Visual timeline of crashes & updates"},
    {"id": "msinfo32", "label": "System Information", "cmd": "msinfo32.exe", "desc": "Full BIOS, motherboard & driver inventory"},
    {"id": "firewall", "label": "Windows Firewall", "cmd": "wf.msc", "desc": "Inbound & outbound firewall rules"},
    {"id": "envvars", "label": "Environment Variables", "cmd": "rundll32 sysdm.cpl,EditEnvironmentVariables", "desc": "Edit user & system PATH variables"},
    {"id": "sound", "label": "Sound Settings", "cmd": "mmsys.cpl", "desc": "Classic playback & microphone devices"},
    {"id": "power", "label": "Power Options", "cmd": "powercfg.cpl", "desc": "Sleep, lid & power plan settings"},
    {"id": "regedit", "label": "Registry Editor", "cmd": "regedit.exe", "desc": "Open Windows Registry"},
    {"id": "admin_ps", "label": "Open Admin PowerShell", "cmd": "powershell.exe", "desc": "Elevated PowerShell console"},
]


def launch_admin_shortcut(shortcut_id: str, log: LogFn) -> None:
    """Launch a Windows admin tool or ms-settings URI."""
    entry = next((s for s in ADMIN_SHORTCUTS if s["id"] == shortcut_id), None)
    if not entry:
        log("ERR", f"Unknown shortcut: {shortcut_id}")
        return

    cmd = entry["cmd"]
    log("CMD", f"Launching {entry['label']} ({cmd})")

    if not IS_WINDOWS:
        log("WARN", f"Cannot launch '{cmd}' on non-Windows platform.")
        return

    try:
        if shortcut_id == "admin_ps":
            ok = shell_execute_elevated("powershell.exe", "-NoExit")
            log("OK" if ok else "ERR", "Elevated PowerShell launched." if ok else "UAC prompt cancelled.")
        elif cmd.startswith("ms-settings:"):
            os.startfile(cmd)  # type: ignore[attr-defined]
            log("OK", f"Opened {cmd}")
        else:
            subprocess.Popen(
                f'start "" {cmd}',
                shell=True,
                creationflags=CREATE_NO_WINDOW,
            )
            log("OK", f"Launched {cmd}")
    except Exception as exc:
        log("ERR", f"Failed to launch {cmd}: {exc}")
