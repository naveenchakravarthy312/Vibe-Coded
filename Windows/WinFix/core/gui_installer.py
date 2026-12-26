"""GUI Installer Auto-Clicker using Win32 APIs, hardware SendInput mouse clicks, and Windows UI Automation."""

from __future__ import annotations

import ctypes
import ctypes.wintypes as wt
import json
import os
import re
import subprocess
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Callable

import psutil

from core.system_info import IS_WINDOWS
from core.workers import CREATE_NO_WINDOW, is_current_worker_cancelled, run_cancellable_subprocess

LogFn = Callable[[str, str], None]

# Default multilingual (English + German) installer button labels
DEFAULT_CHECKBOX_PATTERNS: list[str] = [
    "i accept",
    "i agree",
    "accept the terms",
    "accept the license",
    "agree to the",
    "ich akzeptiere",
    "ich stimme",
    "lizenzvereinbarung",
    "lizenzbedingungen",
    "nutzungsbedingungen",
]

DEFAULT_NEXT_PATTERNS: list[str] = [
    "install for me only",
    "install for me",
    "installation nur für sie",
    "nur für sie",
    "nur für mich",
    "for me only",
    "only for me",
    "current user",
    "aktueller benutzer",
    "install now",
    "installieren",
    "jetzt installieren",
    "install",
    "i agree",
    "ich stimme zu",
    "accept",
    "akzeptieren",
    "agree",
    "next",
    "weiter",
    "continue",
    "fortfahren",
    "extract",
    "entpacken",
    "ok",
    "yes",
    "ja",
]

DEFAULT_FINISH_PATTERNS: list[str] = [
    "finish",
    "fertigstellen",
    "fertig",
    "complete",
    "done",
    "close",
    "schließen",
    "schliessen",
    "beenden",
]

DEFAULT_AVOID_PATTERNS: list[str] = [
    "cancel",
    "abbrechen",
    "decline",
    "ablehnen",
    "disagree",
    "uninstall",
    "deinstallieren",
    "remove",
    "entfernen",
    "restart",
    "reboot",
    "neu starten",
    "back",
    "zurück",
    "zurueck",
    "previous",
    "no",
    "nein",
    "help",
    "hilfe",
    "browse",
    "durchsuchen",
    "change",
    "ändern",
    "aendern",
    "donate",
    "spenden",
    "abort",
    "exit setup",
    "launch",
    "starten",
    "run ",
    "ausführen",
    "ausfuehren",
    "open ",
    "öffnen",
    "readme",
]


@dataclass
class WindowInfo:
    hwnd: int
    pid: int
    title: str
    rect: tuple[int, int, int, int]  # left, top, right, bottom


@dataclass
class ControlInfo:
    name: str
    kind: str  # "button" | "checkbox" | "radio"
    cx: int
    cy: int
    checked: bool = False
    hwnd: int = 0


def normalize_label(text: str) -> str:
    """Normalize Win32/UIA button labels by stripping mnemonic '&', arrows, and ellipses."""
    cleaned = text.replace("&", "")
    cleaned = re.sub(r"[<>»«…]+", " ", cleaned)
    cleaned = cleaned.replace("...", " ")
    cleaned = re.sub(r"\s+", " ", cleaned).strip().lower()
    return cleaned


def _matches_any(label: str, patterns: list[str]) -> tuple[bool, int]:
    """Return (matched, score) where exact matches score higher than substring matches."""
    if not label:
        return False, 0
    for idx, pat in enumerate(patterns):
        p = pat.strip().lower()
        if not p:
            continue
        if label == p:
            return True, 200 - idx
        # Match whole word or clean prefix (e.g. "next" in "next step", avoiding "no" inside "notes")
        if re.search(rf"(?:^|\b){re.escape(p)}(?:\b|$)", label):
            return True, 100 - idx
    return False, 0


def classify_control(
    control: ControlInfo,
    *,
    checkbox_patterns: list[str] = DEFAULT_CHECKBOX_PATTERNS,
    next_patterns: list[str] = DEFAULT_NEXT_PATTERNS,
    finish_patterns: list[str] = DEFAULT_FINISH_PATTERNS,
    avoid_patterns: list[str] = DEFAULT_AVOID_PATTERNS,
) -> tuple[str, int] | None:
    """Classify a UI control into ('checkbox' | 'next' | 'finish', priority) or None."""
    label = normalize_label(control.name)
    if not label:
        return None

    # Never click unsafe/destructive buttons (Cancel, Back, Restart, Launch-app checkboxes, etc.)
    avoided, _ = _matches_any(label, avoid_patterns)
    if avoided:
        return None

    if control.kind in ("checkbox", "radio"):
        if control.checked:
            return None
        ok_cb, score_cb = _matches_any(label, checkbox_patterns)
        if ok_cb:
            return "checkbox", 500 + score_cb
        return None

    ok_fin, score_fin = _matches_any(label, finish_patterns)
    if ok_fin:
        return "finish", 300 + score_fin

    ok_next, score_next = _matches_any(label, next_patterns)
    if ok_next:
        return "next", 100 + score_next

    return None


def pick_best_control(
    controls: list[ControlInfo],
    *,
    checkbox_patterns: list[str] = DEFAULT_CHECKBOX_PATTERNS,
    next_patterns: list[str] = DEFAULT_NEXT_PATTERNS,
    finish_patterns: list[str] = DEFAULT_FINISH_PATTERNS,
    avoid_patterns: list[str] = DEFAULT_AVOID_PATTERNS,
) -> tuple[ControlInfo, str] | None:
    """Select the highest-priority actionable control (checkboxes first, then finish/next)."""
    candidates: list[tuple[int, ControlInfo, str]] = []
    for ctrl in controls:
        res = classify_control(
            ctrl,
            checkbox_patterns=checkbox_patterns,
            next_patterns=next_patterns,
            finish_patterns=finish_patterns,
            avoid_patterns=avoid_patterns,
        )
        if res is not None:
            action, score = res
            candidates.append((score, ctrl, action))
    if not candidates:
        return None
    candidates.sort(key=lambda item: item[0], reverse=True)
    _, best_ctrl, best_action = candidates[0]
    return best_ctrl, best_action


# ---------------------------------------------------------------------------
# Win32 API Mouse & Window Helpers (Windows-only runtime)
# ---------------------------------------------------------------------------

if IS_WINDOWS:
    _user32 = ctypes.windll.user32

    class _MOUSEINPUT(ctypes.Structure):
        _fields_ = [
            ("dx", wt.LONG),
            ("dy", wt.LONG),
            ("mouseData", wt.DWORD),
            ("dwFlags", wt.DWORD),
            ("time", wt.DWORD),
            ("dwExtraInfo", ctypes.POINTER(ctypes.c_ulong)),
        ]

    class _INPUT_UNION(ctypes.Union):
        _fields_ = [("mi", _MOUSEINPUT)]

    class _INPUT(ctypes.Structure):
        _fields_ = [
            ("type", wt.DWORD),
            ("union", _INPUT_UNION),
        ]

    _INPUT_MOUSE = 0
    _MOUSEEVENTF_LEFTDOWN = 0x0002
    _MOUSEEVENTF_LEFTUP = 0x0004
    _SW_RESTORE = 9
    _GWL_STYLE = -16
    _BS_TYPEMASK = 0x0F
    _BM_GETCHECK = 0x00F0
    _BM_CLICK = 0x00F5


def _send_mouse_click(x: int, y: int) -> bool:
    """Move cursor to screen (x, y) and synthesize a real hardware left mouse click via SendInput."""
    if not IS_WINDOWS:
        return False
    try:
        _user32.SetCursorPos(int(x), int(y))
        time.sleep(0.06)
        extra = ctypes.pointer(ctypes.c_ulong(0))
        down = _INPUT(
            type=_INPUT_MOUSE,
            union=_INPUT_UNION(mi=_MOUSEINPUT(0, 0, 0, _MOUSEEVENTF_LEFTDOWN, 0, extra)),
        )
        up = _INPUT(
            type=_INPUT_MOUSE,
            union=_INPUT_UNION(mi=_MOUSEINPUT(0, 0, 0, _MOUSEEVENTF_LEFTUP, 0, extra)),
        )
        sent = _user32.SendInput(1, ctypes.byref(down), ctypes.sizeof(_INPUT))
        time.sleep(0.04)
        sent += _user32.SendInput(1, ctypes.byref(up), ctypes.sizeof(_INPUT))
        if sent == 2:
            return True
        # Fallback to mouse_event if SendInput returned fewer events
        _user32.mouse_event(_MOUSEEVENTF_LEFTDOWN, 0, 0, 0, 0)
        time.sleep(0.04)
        _user32.mouse_event(_MOUSEEVENTF_LEFTUP, 0, 0, 0, 0)
        return True
    except Exception:
        return False


def _focus_window(hwnd: int) -> None:
    """Bring an installer window to the foreground."""
    if not IS_WINDOWS or not hwnd:
        return
    try:
        if _user32.IsIconic(hwnd):
            _user32.ShowWindow(hwnd, _SW_RESTORE)
        _user32.BringWindowToTop(hwnd)
        _user32.SetForegroundWindow(hwnd)
        time.sleep(0.08)
    except Exception:
        pass


def _get_window_text(hwnd: int) -> str:
    length = _user32.GetWindowTextLengthW(hwnd)
    if length <= 0:
        return ""
    buf = ctypes.create_unicode_buffer(length + 1)
    _user32.GetWindowTextW(hwnd, buf, length + 1)
    return buf.value


def _get_class_name(hwnd: int) -> str:
    buf = ctypes.create_unicode_buffer(256)
    _user32.GetClassNameW(hwnd, buf, 256)
    return buf.value


def _get_window_rect(hwnd: int) -> tuple[int, int, int, int] | None:
    rect = wt.RECT()
    if not _user32.GetWindowRect(hwnd, ctypes.byref(rect)):
        return None
    if rect.right <= rect.left or rect.bottom <= rect.top:
        return None
    return (int(rect.left), int(rect.top), int(rect.right), int(rect.bottom))


def _collect_process_tree_pids(root_pid: int) -> set[int]:
    """Return {root_pid} plus all currently alive child/descendant PIDs."""
    pids = {root_pid}
    try:
        proc = psutil.Process(root_pid)
        for child in proc.children(recursive=True):
            pids.add(child.pid)
    except (psutil.NoSuchProcess, psutil.AccessDenied):
        pass
    return pids


def find_installer_windows(
    target_pids: set[int],
    title_hints: list[str],
    exclude_pid: int,
) -> list[WindowInfo]:
    """Find visible top-level windows belonging to target_pids or matching title_hints."""
    if not IS_WINDOWS:
        return []

    found: list[WindowInfo] = []
    lower_hints = [h.strip().lower() for h in title_hints if h.strip()]

    @ctypes.WINFUNCTYPE(wt.BOOL, wt.HWND, wt.LPARAM)
    def _enum_cb(hwnd: int, _lparam: int) -> bool:
        if not _user32.IsWindowVisible(hwnd):
            return True
        pid = wt.DWORD()
        _user32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
        wpid = int(pid.value)
        if wpid == exclude_pid:
            return True

        title = _get_window_text(hwnd).strip()
        rect = _get_window_rect(hwnd)
        if not rect:
            return True
        width = rect[2] - rect[0]
        height = rect[3] - rect[1]
        if width < 120 or height < 80:
            return True

        pid_match = wpid in target_pids
        title_match = bool(title) and any(h in title.lower() for h in lower_hints)
        if pid_match or title_match:
            found.append(WindowInfo(hwnd=hwnd, pid=wpid, title=title, rect=rect))
        return True

    _user32.EnumWindows(_enum_cb, 0)
    # Prefer direct PID matches first, then dialogs with explicit titles
    found.sort(key=lambda w: (w.pid in target_pids, bool(w.title)), reverse=True)
    return found


def enum_win32_controls(hwnd: int) -> list[ControlInfo]:
    """Enumerate visible, enabled Win32 child Button/CheckBox/Radio controls inside hwnd."""
    if not IS_WINDOWS:
        return []

    controls: list[ControlInfo] = []

    @ctypes.WINFUNCTYPE(wt.BOOL, wt.HWND, wt.LPARAM)
    def _child_cb(child: int, _lparam: int) -> bool:
        if not _user32.IsWindowVisible(child) or not _user32.IsWindowEnabled(child):
            return True
        cls = _get_class_name(child).lower()
        if "button" not in cls:
            return True
        text = _get_window_text(child).strip()
        if not text:
            return True
        rect = _get_window_rect(child)
        if not rect:
            return True

        style = _user32.GetWindowLongW(child, _GWL_STYLE) & _BS_TYPEMASK
        if style in (2, 3, 5, 6):  # BS_CHECKBOX / BS_AUTOCHECKBOX / BS_3STATE
            kind = "checkbox"
            checked = bool(_user32.SendMessageW(child, _BM_GETCHECK, 0, 0))
        elif style in (4, 9):  # BS_RADIOBUTTON / BS_AUTORADIOBUTTON
            kind = "radio"
            checked = bool(_user32.SendMessageW(child, _BM_GETCHECK, 0, 0))
        else:
            kind = "button"
            checked = False

        width = rect[2] - rect[0]
        if kind in ("checkbox", "radio"):
            # Click the left checkbox/radio indicator rather than the center of a stretched box
            cx = rect[0] + min(12, max(4, width // 4))
        else:
            cx = (rect[0] + rect[2]) // 2
        cy = (rect[1] + rect[3]) // 2
        controls.append(
            ControlInfo(name=text, kind=kind, cx=cx, cy=cy, checked=checked, hwnd=child)
        )
        return True

    _user32.EnumChildWindows(hwnd, _child_cb, 0)
    return controls


def query_uia_controls(
    hwnd: int, win_rect: tuple[int, int, int, int] | None = None
) -> list[ControlInfo]:
    """Fallback Windows UI Automation query for WPF / Electron / Qt / MSIX installer windows."""
    if not IS_WINDOWS:
        return []

    ps_script = f"""
Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
$root = [System.Windows.Automation.AutomationElement]::FromHandle([IntPtr]{int(hwnd)})
if (-not $root) {{ Write-Output '{{}}'; exit 0 }}
$desk = [System.Windows.Automation.AutomationElement]::RootElement.Current.BoundingRectangle
$types = @(
    [System.Windows.Automation.ControlType]::Button,
    [System.Windows.Automation.ControlType]::CheckBox,
    [System.Windows.Automation.ControlType]::RadioButton
)
$conds = $types | ForEach-Object {{ New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, $_) }}
$orCond = New-Object System.Windows.Automation.OrCondition($conds)
$els = $root.FindAll([System.Windows.Automation.TreeScope]::Descendants, $orCond)
$items = @()
foreach ($el in $els) {{
    try {{
        if (-not $el.Current.IsEnabled -or $el.Current.IsOffscreen) {{ continue }}
        $name = [string]$el.Current.Name
        if (-not $name) {{ continue }}
        $r = $el.Current.BoundingRectangle
        if ($r.Width -le 0 -or $r.Height -le 0) {{ continue }}
        $ct = $el.Current.ControlType.ProgrammaticName
        $kind = 'button'
        $checked = $false
        if ($ct -like '*CheckBox*') {{
            $kind = 'checkbox'
            $tp = $null
            if ($el.TryGetCurrentPattern([System.Windows.Automation.TogglePattern]::Pattern, [ref]$tp)) {{
                $checked = ($tp.Current.ToggleState -eq [System.Windows.Automation.ToggleState]::On)
            }}
        }} elseif ($ct -like '*RadioButton*') {{
            $kind = 'radio'
            $sp = $null
            if ($el.TryGetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern, [ref]$sp)) {{
                $checked = [bool]$sp.Current.IsSelected
            }}
        }}
        $targetX = if ($kind -eq 'checkbox' -or $kind -eq 'radio') {{
            [double]($r.X + [Math]::Min(12.0, [Math]::Max(4.0, $r.Width / 4.0)))
        }} else {{
            [double]($r.X + ($r.Width / 2.0))
        }}
        $items += [PSCustomObject]@{{
            name = $name
            kind = $kind
            checked = $checked
            cx = $targetX
            cy = [double]($r.Y + ($r.Height / 2.0))
        }}
    }} catch {{}}
}}
$payload = [PSCustomObject]@{{
    desk = [PSCustomObject]@{{ w = [double]$desk.Width; h = [double]$desk.Height }}
    items = $items
}}
ConvertTo-Json -InputObject $payload -Depth 4 -Compress
"""
    try:
        rc, stdout, _err = run_cancellable_subprocess(
            [
                "powershell.exe",
                "-NoProfile",
                "-ExecutionPolicy",
                "Bypass",
                "-Command",
                ps_script,
            ],
            timeout=8.0,
            encoding="utf-8",
            creationflags=CREATE_NO_WINDOW,
        )
        if rc != 0 or not stdout.strip():
            return []
        payload = json.loads(stdout.strip())
        if not isinstance(payload, dict):
            return []
        raw_items = payload.get("items") or []
        if isinstance(raw_items, dict):
            raw_items = [raw_items]
        desk = payload.get("desk") or {}
        dw = float(desk.get("w", 0.0))
        dh = float(desk.get("h", 0.0))
        sm_w = float(_user32.GetSystemMetrics(0))
        sm_h = float(_user32.GetSystemMetrics(1))
        sx = (sm_w / dw) if (dw > 0 and sm_w > 0) else 1.0
        sy = (sm_h / dh) if (dh > 0 and sm_h > 0) else 1.0

        out: list[ControlInfo] = []
        for item in raw_items:
            name = str(item.get("name", ""))
            if not name:
                continue
            cx = int(round(float(item.get("cx", 0.0)) * sx))
            cy = int(round(float(item.get("cy", 0.0)) * sy))
            out.append(
                ControlInfo(
                    name=name,
                    kind=str(item.get("kind", "button")),
                    cx=cx,
                    cy=cy,
                    checked=bool(item.get("checked", False)),
                )
            )
        return out
    except Exception:
        return []


def click_control(win: WindowInfo, ctrl: ControlInfo, log: LogFn) -> bool:
    """Focus window and click the target control using hardware mouse SendInput (with BM_CLICK fallback)."""
    _focus_window(win.hwnd)
    log("OK", f"Mouse click [{ctrl.kind}] '{ctrl.name}' at ({ctrl.cx}, {ctrl.cy}) in '{win.title}'")
    clicked = _send_mouse_click(ctrl.cx, ctrl.cy)
    if not clicked and ctrl.hwnd and IS_WINDOWS:
        try:
            _user32.SendMessageW(ctrl.hwnd, _BM_CLICK, 0, 0)
            clicked = True
        except Exception:
            pass
    return clicked


def automate_installer_window(
    root_pid: int | None,
    title_hints: list[str],
    log: LogFn,
    config: dict[str, Any] | None = None,
) -> tuple[bool, str]:
    """Monitor an installer process/window and click through wizard buttons automatically."""
    if not IS_WINDOWS:
        return False, "GUI installer automation requires Windows."

    cfg = config or {}
    timeout_sec = float(cfg.get("timeout_sec", 120.0))
    checkbox_patterns = list(cfg.get("accept_checkboxes", DEFAULT_CHECKBOX_PATTERNS))
    next_patterns = list(cfg.get("click_sequence", DEFAULT_NEXT_PATTERNS))
    finish_patterns = list(cfg.get("finish_buttons", DEFAULT_FINISH_PATTERNS))
    avoid_patterns = list(cfg.get("avoid_buttons", DEFAULT_AVOID_PATTERNS))
    relative_clicks: list[dict[str, Any]] = list(cfg.get("relative_clicks", []))
    rel_idx = 0

    exclude_pid = os.getpid()
    deadline = time.monotonic() + timeout_sec
    last_click_sig: tuple[int, str, int, int] | None = None
    last_click_time = 0.0
    clicks_performed = 0
    saw_window = False
    finished_clicked = False

    log("INFO", f"GUI Auto-Clicker active (timeout {int(timeout_sec)}s). Waiting for installer window...")

    while time.monotonic() < deadline:
        if is_current_worker_cancelled():
            return False, "GUI installer automation cancelled by user."

        target_pids: set[int] = set()
        root_alive = False
        if root_pid is not None:
            try:
                p = psutil.Process(root_pid)
                root_alive = p.is_running() and p.status() != psutil.STATUS_ZOMBIE
            except (psutil.NoSuchProcess, psutil.AccessDenied):
                root_alive = False
            if root_alive:
                target_pids = _collect_process_tree_pids(root_pid)

        windows = find_installer_windows(target_pids, title_hints, exclude_pid=exclude_pid)

        if not windows:
            if saw_window and (finished_clicked or (root_pid is not None and not root_alive)):
                return True, f"GUI installer completed ({clicks_performed} automated click(s))."
            if root_pid is not None and not root_alive and clicks_performed > 0:
                return True, f"GUI installer exited after {clicks_performed} click(s)."
            time.sleep(0.5)
            continue

        saw_window = True
        win = windows[0]
        controls = enum_win32_controls(win.hwnd)
        best = pick_best_control(
            controls,
            checkbox_patterns=checkbox_patterns,
            next_patterns=next_patterns,
            finish_patterns=finish_patterns,
            avoid_patterns=avoid_patterns,
        )
        if best is None:
            uia_controls = query_uia_controls(win.hwnd, win_rect=win.rect)
            best = pick_best_control(
                uia_controls,
                checkbox_patterns=checkbox_patterns,
                next_patterns=next_patterns,
                finish_patterns=finish_patterns,
                avoid_patterns=avoid_patterns,
            )

        if best is not None:
            ctrl, action = best
            sig = (win.hwnd, normalize_label(ctrl.name), ctrl.cx, ctrl.cy)
            now = time.monotonic()
            # Debounce identical clicks within 2.5s while installer transitions pages
            if sig != last_click_sig or (now - last_click_time) >= 2.5:
                click_control(win, ctrl, log)
                clicks_performed += 1
                last_click_sig = sig
                last_click_time = now
                if action == "finish":
                    finished_clicked = True
                    time.sleep(1.0)
                    return True, f"GUI installer finished via '{ctrl.name}' ({clicks_performed} click(s))."
                time.sleep(0.75)
                continue

        elif rel_idx < len(relative_clicks):
            step = relative_clicks[rel_idx]
            rx = float(step.get("x_ratio", 0.5))
            ry = float(step.get("y_ratio", 0.85))
            wait_s = float(step.get("wait_sec", 1.5))
            l, t, r, b = win.rect
            cx = int(l + (r - l) * rx)
            cy = int(t + (b - t) * ry)
            _focus_window(win.hwnd)
            log("OK", f"Relative mouse click #{rel_idx + 1} at ({cx}, {cy}) in '{win.title}'")
            _send_mouse_click(cx, cy)
            clicks_performed += 1
            rel_idx += 1
            time.sleep(wait_s)
            continue

        time.sleep(0.5)

    if clicks_performed > 0:
        return True, f"GUI automation timed out after {clicks_performed} click(s) — installer may still be finishing."
    return False, "No clickable installer window appeared before timeout."


def launch_and_automate_installer(
    installer_path: str | Path,
    log: LogFn,
    config: dict[str, Any] | None = None,
) -> tuple[bool, str]:
    """Launch a local .exe/.msi installer and click through its GUI wizard automatically."""
    if not IS_WINDOWS:
        return False, "GUI installer automation requires Windows."

    path = Path(installer_path)
    if not path.is_file():
        return False, f"Installer file not found: {path}"

    cfg = dict(config or {})
    title_hints = list(cfg.get("window_title_match", []))
    stem_hint = path.stem.split("-")[0].split("_")[0]
    if stem_hint and len(stem_hint) >= 3 and stem_hint not in title_hints:
        title_hints.append(stem_hint)
    for generic in ("Setup", "Install", "Wizard"):
        if generic not in title_hints:
            title_hints.append(generic)

    ext = path.suffix.lower()
    log("INFO", f"Launching GUI installer: {path.name}")
    try:
        if ext == ".msi":
            proc = subprocess.Popen(["msiexec.exe", "/i", str(path)])
        else:
            proc = subprocess.Popen([str(path)])
        root_pid: int | None = proc.pid
    except OSError as exc:
        # Handle WinError 740 (installer manifest requires UAC elevation) via ShellExecuteW
        if getattr(exc, "winerror", None) == 740:
            log("WARN", "Installer requires UAC elevation — launching via ShellExecute...")
            os.startfile(str(path))  # type: ignore[attr-defined]
            root_pid = None
        else:
            return False, f"Failed to launch {path.name}: {exc}"

    time.sleep(1.2)
    return automate_installer_window(root_pid, title_hints, log, config=cfg)
