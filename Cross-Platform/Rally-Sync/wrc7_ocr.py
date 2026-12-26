#!/usr/bin/env python3
"""1080p WRC 7 screen capture, OCR preprocessing, finish-screen parser, and watcher state machine.

Works zero-touch on both Linux (KDE Plasma Wayland / wlroots / X11 via Tesseract)
and Windows 10/11 (native Qt/ImageGrab capture + Tesseract or built-in Windows Media OCR).
"""

from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Optional

from rally_data import (
    RallyInfo,
    StageInfo,
    format_millis,
    match_car,
    match_driver_car,
    match_stage_and_rally,
    match_weather,
    normalize_text,
)

# Normalized 1080p (1920x1080) Regions of Interest: (x, y, width, height)
ROI_1080P_HEADER = (0.00, 0.00, 1.00, 0.34)       # Title + Rally + Stage banner bars
ROI_1080P_RESULTS = (0.04, 0.14, 0.92, 0.74)      # Stage classification table / time card
ROI_1080P_FOOTER = (0.00, 0.86, 1.00, 0.14)       # Action prompts (CONTINUE / START AGAIN / REPLAY MODE)

MIN_STAGE_TIME_MS = 15_000     # Shortest SSS (Coffs 1.8km) is > 1 min; 15s safely filters noise
MAX_STAGE_TIME_MS = 2_400_000  # 40 min upper bound (longest epic stage Kruklanki ~13-18 min)

FINISH_SCREEN_MARKERS: tuple[str, ...] = (
    "quick game results",
    "stage classification",
    "stage results",
    "stage result",
    "special stage results",
    "stage time",
    "stage info",
    "number of entries",
    "total time",
    "overall classification",
    "overall standings",
    "rally classification",
    "personal best",
    "new record",
    "sector times",
    "split times",
    "stage complete",
    "stage finished",
    "finish time",
    "your time",
    "penalties",
    "penalty",
    "leaderboard",
)

FOOTER_ACTION_MARKERS: tuple[str, ...] = (
    "continue",
    "start again",
    "select a player",
    "replay mode",
    "retry",
    "restart",
    "replay",
    "next stage",
    "leaderboard",
    "quit",
)

# Match WRC 7 prime/double-prime times (03'53"784, 03°53°784, 03'36"500) as well as standard 03:53.784.
# Requires 3 millisecond digits so clocks (12:11) or distances (6.73 Km) never false-match.
_SEP_MIN_SEC = r"(?:[:;'’`°\"”]{1,2})"
_SEP_SEC_MS = r"(?:[.,:;'’`°\"”]{1,2})"
_TIME_TOKEN_RE = re.compile(
    rf"(?P<sign>[+\-])?\s*(?P<min>[0-9OolI]{{1,2}})\s*{_SEP_MIN_SEC}\s*(?P<sec>[0-9OolIS]{{2}})\s*{_SEP_SEC_MS}\s*(?P<ms>[0-9OolIS]{{3}})(?!\d)"
)

_PRIORITY_TIME_LABELS: tuple[str, ...] = (
    "stage time",
    "your time",
    "finish time",
    "final time",
    "personal best",
    "best time",
    "time",
)


@dataclass
class StageContext:
    """Rolling context learned from WRC 7 loading/pre-stage screens before the finish screen."""

    rally_id: Optional[str] = None
    rally_name: Optional[str] = None
    stage_name: Optional[str] = None
    stage_distance_km: Optional[float] = None
    car_name: Optional[str] = None
    car_class: Optional[str] = None
    weather: Optional[str] = None
    updated_at: float = 0.0

    def apply_detected(
        self,
        rally: Optional[RallyInfo],
        stage: Optional[StageInfo],
        car_name: Optional[str],
        car_class: Optional[str],
        weather: Optional[str],
        now: Optional[float] = None,
    ) -> bool:
        changed = False
        ts = now if now is not None else time.time()
        if rally is not None:
            if self.rally_id != rally.rally_id:
                changed = True
            self.rally_id = rally.rally_id
            self.rally_name = rally.name
        if stage is not None:
            if self.stage_name != stage.name:
                changed = True
            self.stage_name = stage.name
            self.stage_distance_km = stage.distance_km
        if car_name:
            if self.car_name != car_name:
                changed = True
            self.car_name = car_name
            if car_class:
                self.car_class = car_class
        if weather:
            if self.weather != weather:
                changed = True
            self.weather = weather
        if changed or rally or stage or car_name or weather:
            self.updated_at = ts
        return changed


@dataclass
class DetectedStageRun:
    rally_id: Optional[str]
    rally_name: Optional[str]
    stage_name: Optional[str]
    stage_distance_km: Optional[float]
    time_millis: int
    car_name: Optional[str] = None
    car_class: Optional[str] = None
    weather: Optional[str] = None
    confidence: float = 0.0
    source: str = "pc-auto-sync-1080p"
    raw_snippet: str = ""
    detected_at: float = field(default_factory=time.time)

    @property
    def formatted_time(self) -> str:
        return format_millis(self.time_millis)

    @property
    def dedupe_key(self) -> str:
        r = self.rally_id or "active"
        s = self.stage_name or "stage"
        return f"{r}__{s}__{self.time_millis}"

    def to_payload(
        self,
        camera: Optional[str] = None,
        transmission: Optional[str] = None,
        notes: Optional[str] = None,
    ) -> dict:
        payload: dict = {
            "timeMillis": int(self.time_millis),
            "formattedTime": self.formatted_time,
            "dedupeKey": self.dedupe_key,
            "source": self.source,
        }
        if self.rally_id:
            payload["rallyId"] = self.rally_id
        if self.rally_name:
            payload["rallyName"] = self.rally_name
        if self.stage_name:
            payload["stageName"] = self.stage_name
        if self.stage_distance_km and self.stage_distance_km > 0:
            payload["stageDistanceKm"] = float(self.stage_distance_km)
        if self.car_name:
            payload["carName"] = self.car_name
        if self.car_class:
            payload["carClass"] = self.car_class
        if self.weather:
            payload["weather"] = self.weather
        if camera:
            payload["camera"] = camera
        if transmission:
            payload["transmission"] = transmission
        if notes:
            payload["notes"] = notes
        else:
            payload["notes"] = "Auto-captured from WRC 7 (1080p PC)"
        return payload


def _clean_ocr_digits(token: str) -> str:
    return (
        token.replace("O", "0")
        .replace("o", "0")
        .replace("I", "1")
        .replace("l", "1")
        .replace("|", "1")
        .replace("S", "5")
    )


def extract_stage_times_from_line(line: str) -> list[tuple[int, bool]]:
    """Extract (time_millis, is_delta) tuples from a single OCR text line."""
    results: list[tuple[int, bool]] = []
    for m in _TIME_TOKEN_RE.finditer(line):
        sign = m.group("sign")
        mins_s = _clean_ocr_digits(m.group("min"))
        secs_s = _clean_ocr_digits(m.group("sec"))
        ms_s = _clean_ocr_digits(m.group("ms"))
        if not (mins_s.isdigit() and secs_s.isdigit() and ms_s.isdigit()):
            continue
        mins = int(mins_s)
        secs = int(secs_s)
        if secs >= 60:
            continue
        ms = int(ms_s.ljust(3, "0")[:3])
        total_ms = (mins * 60_000) + (secs * 1_000) + ms
        is_delta = sign in ("+", "-")
        if not is_delta and (total_ms < MIN_STAGE_TIME_MS or total_ms > MAX_STAGE_TIME_MS):
            continue
        results.append((total_ms, is_delta))
    return results


def is_finish_screen_text(text: str) -> tuple[bool, int]:
    """Determine if OCR text comes from a WRC 7 end-of-stage results/classification screen.

    Returns (is_finish, marker_score).
    """
    norm = normalize_text(text)
    if not norm:
        return False, 0

    score = 0
    for marker in FINISH_SCREEN_MARKERS:
        if marker in norm:
            score += 2

    footer_hits = sum(1 for kw in FOOTER_ACTION_MARKERS if f" {kw} " in f" {norm} ")
    if footer_hits >= 2:
        score += 2
    elif footer_hits == 1:
        score += 1

    # Classification table structure: at least 1 absolute stage time + at least 1 relative gap (+00:0x.xxx)
    abs_times = 0
    delta_times = 0
    for line in text.splitlines():
        for _, is_delta in extract_stage_times_from_line(line):
            if is_delta:
                delta_times += 1
            else:
                abs_times += 1
    if abs_times >= 1 and delta_times >= 1:
        score += 2

    return score >= 2, score


def select_player_stage_time(
    text: str,
    player_name: str = "",
) -> Optional[int]:
    """Select the player's stage completion time (in ms) from finish-screen OCR text."""
    lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
    norm_player = normalize_text(player_name) if player_name else ""

    # 1. If user configured their WRC 7 driver/Steam name, find that exact row first
    if norm_player and len(norm_player) >= 2:
        for idx, line in enumerate(lines):
            if norm_player in normalize_text(line):
                times = [ms for ms, is_delta in extract_stage_times_from_line(line) if not is_delta]
                if times:
                    return times[0]
                # Sometimes OCR splits driver name and time onto adjacent lines
                if idx + 1 < len(lines):
                    next_times = [ms for ms, is_delta in extract_stage_times_from_line(lines[idx + 1]) if not is_delta]
                    if next_times:
                        return next_times[0]

    # 2. Explicit labeled stage time lines ("STAGE TIME 03:45.123", "YOUR TIME 04:12.880")
    for label in _PRIORITY_TIME_LABELS:
        for idx, line in enumerate(lines):
            nline = normalize_text(line)
            if label in nline and "total rally" not in nline and "overall" not in nline:
                times = [ms for ms, is_delta in extract_stage_times_from_line(line) if not is_delta]
                if times:
                    return times[0]
                if idx + 1 < len(lines):
                    next_times = [ms for ms, is_delta in extract_stage_times_from_line(lines[idx + 1]) if not is_delta]
                    if next_times:
                        return next_times[0]

    # 3. Fallback: first non-delta absolute stage time in the results table (skipping overall cumulative lines)
    fallback_candidates: list[int] = []
    for line in lines:
        nline = normalize_text(line)
        times = [ms for ms, is_delta in extract_stage_times_from_line(line) if not is_delta]
        if not times:
            continue
        if "overall" in nline or "rally total" in nline:
            fallback_candidates.append(times[0])
            continue
        return times[0]

    return fallback_candidates[0] if fallback_candidates else None


def parse_wrc7_screen_text(
    text: str,
    context: Optional[StageContext] = None,
    player_name: str = "",
    allow_without_markers: bool = False,
) -> tuple[Optional[DetectedStageRun], bool]:
    """Parse raw OCR text from a 1080p WRC 7 frame.

    Always updates `context` if rally/stage/car/weather cues are spotted (e.g., on loading screens).
    Returns `(detected_run_or_None, context_updated)`.
    """
    hint_rally = None
    if context and context.rally_id:
        from rally_data import RALLIES

        hint_rally = next((r for r in RALLIES if r.rally_id == context.rally_id), None)

    is_finish, marker_score = is_finish_screen_text(text)

    rally, stage, stage_conf = match_stage_and_rally(text, hint_rally=hint_rally)
    car_name, car_class = match_car(text)
    if car_name is None:
        # Check explicit green-highlighted PLAYER ROW driver name first (avoids matching AI drivers)
        for line in text.splitlines():
            if line.upper().startswith("PLAYER ROW:"):
                car_name, car_class = match_driver_car(line.split(":", 1)[1])
                break
    # WRC 7 results screens do not show weather — only learn weather from loading/pre-stage screens
    weather = None if is_finish else match_weather(text)

    ctx_updated = False
    if context is not None:
        ctx_updated = context.apply_detected(rally, stage, car_name, car_class, weather)

    if not is_finish and not allow_without_markers:
        return None, ctx_updated

    time_ms = select_player_stage_time(text, player_name=player_name)
    if time_ms is None:
        return None, ctx_updated

    final_rally_id = rally.rally_id if rally else (context.rally_id if context else None)
    final_rally_name = rally.name if rally else (context.rally_name if context else None)
    final_stage_name = stage.name if stage else (context.stage_name if context else None)
    final_dist = stage.distance_km if stage else (context.stage_distance_km if context else None)
    final_car = car_name or (context.car_name if context else None)
    final_car_class = car_class or (context.car_class if context else None)
    final_weather = weather or (context.weather if context else None)

    confidence = min(1.0, 0.45 + (0.1 * marker_score) + (0.3 * stage_conf))
    snippet = " | ".join(ln.strip() for ln in text.splitlines() if ln.strip())[:240]

    run = DetectedStageRun(
        rally_id=final_rally_id,
        rally_name=final_rally_name,
        stage_name=final_stage_name,
        stage_distance_km=final_dist,
        time_millis=time_ms,
        car_name=final_car,
        car_class=final_car_class,
        weather=final_weather,
        confidence=confidence,
        raw_snippet=snippet,
    )
    return run, ctx_updated


class Wrc7WatcherSession:
    """Stateful debouncer & deduplicator for continuous 1080p WRC 7 auto-watching."""

    def __init__(
        self,
        player_name: str = "",
        stability_frames: int = 2,
        dedupe_cooldown_sec: float = 120.0,
    ) -> None:
        self.player_name = player_name
        self.stability_frames = max(1, stability_frames)
        self.dedupe_cooldown_sec = dedupe_cooldown_sec
        self.context = StageContext()
        self._pending_key: Optional[str] = None
        self._pending_hits: int = 0
        self._recent_emitted: dict[str, float] = {}

    def process_ocr_text(
        self,
        text: str,
        immediate: bool = False,
        now: Optional[float] = None,
    ) -> tuple[Optional[DetectedStageRun], bool]:
        """Feed OCR text from a captured frame.

        Returns `(confirmed_run_or_None, context_changed)`.
        When `immediate=True` (e.g. Steam F12 screenshot or manual F9 scan), skips multi-frame debounce.
        """
        ts = now if now is not None else time.time()
        run, ctx_changed = parse_wrc7_screen_text(
            text,
            context=self.context,
            player_name=self.player_name,
            allow_without_markers=immediate,
        )
        if run is None:
            self._pending_key = None
            self._pending_hits = 0
            return None, ctx_changed

        key = run.dedupe_key
        # Prune expired dedupe keys
        self._recent_emitted = {
            k: t for k, t in self._recent_emitted.items() if (ts - t) < self.dedupe_cooldown_sec
        }
        if key in self._recent_emitted:
            return None, ctx_changed

        if immediate or self.stability_frames <= 1:
            self._recent_emitted[key] = ts
            self._pending_key = None
            self._pending_hits = 0
            return run, ctx_changed

        if key == self._pending_key:
            self._pending_hits += 1
        else:
            self._pending_key = key
            self._pending_hits = 1

        if self._pending_hits >= self.stability_frames:
            self._recent_emitted[key] = ts
            self._pending_key = None
            self._pending_hits = 0
            return run, ctx_changed

        return None, ctx_changed


# ---------------------------------------------------------------------------
# Process Detection (WRC7.exe on Windows or Linux Steam/Proton)
# ---------------------------------------------------------------------------
def is_wrc7_running() -> bool:
    """Return True if WRC 7 (WRC7.exe) is currently running on Windows or Linux/Proton."""
    try:
        import psutil

        for proc in psutil.process_iter(["name", "cmdline"]):
            try:
                name = (proc.info.get("name") or "").lower()
                if "wrc7" in name:
                    return True
                cmdline = " ".join(proc.info.get("cmdline") or []).lower()
                if "wrc7.exe" in cmdline:
                    return True
            except (psutil.NoSuchProcess, psutil.AccessDenied):
                continue
        return False
    except ImportError:
        pass

    if sys.platform == "win32":
        try:
            res = subprocess.run(
                ["tasklist", "/FI", "IMAGENAME eq WRC7.exe"],
                capture_output=True,
                text=True,
                timeout=3,
                check=False,
            )
            return "wrc7.exe" in res.stdout.lower()
        except Exception:
            return False

    # Linux /proc fallback
    proc_root = Path("/proc")
    if proc_root.is_dir():
        for entry in proc_root.iterdir():
            if not entry.name.isdigit():
                continue
            try:
                cmd = (entry / "cmdline").read_bytes().decode("utf-8", errors="ignore").lower()
                if "wrc7.exe" in cmd:
                    return True
            except OSError:
                continue
    return False


# ---------------------------------------------------------------------------
# Cross-Platform 1080p Screen Capture & Image Preprocessing
# ---------------------------------------------------------------------------
def find_tesseract_binary() -> Optional[str]:
    found = shutil.which("tesseract")
    if found:
        return found
    if sys.platform == "win32":
        for cand in (
            r"C:\Program Files\Tesseract-OCR\tesseract.exe",
            r"C:\Program Files (x86)\Tesseract-OCR\tesseract.exe",
        ):
            if Path(cand).is_file():
                return cand
    return None


def detect_ocr_backend() -> str:
    if find_tesseract_binary():
        return "tesseract"
    if sys.platform == "win32":
        return "windows-ocr"
    return "unavailable"


def _run_capture_cmd(cmd: list[str], dest_path: Path) -> bool:
    try:
        res = subprocess.run(cmd, capture_output=True, timeout=6, check=False)
        return res.returncode == 0 and dest_path.is_file() and dest_path.stat().st_size > 0
    except (subprocess.TimeoutExpired, OSError):
        return False


def capture_screen_to_png(dest_path: Path) -> bool:
    """Capture the primary screen to `dest_path` (works on KDE Wayland, wlroots, X11, Windows)."""
    dest_path.parent.mkdir(parents=True, exist_ok=True)

    if sys.platform == "win32":
        # Prefer Qt primaryScreen (thread-safe marshaled to GUI thread) or Pillow ImageGrab
        if _capture_via_qt(dest_path):
            return True
        try:
            from PIL import ImageGrab  # type: ignore

            img = ImageGrab.grab()
            img.save(str(dest_path), format="PNG")
            return dest_path.is_file() and dest_path.stat().st_size > 0
        except Exception:
            return False

    # Linux: Wayland-aware capture first
    is_wayland = bool(os.environ.get("WAYLAND_DISPLAY")) or os.environ.get("XDG_SESSION_TYPE") == "wayland"
    if is_wayland:
        if shutil.which("spectacle"):
            if _run_capture_cmd(["spectacle", "-b", "-n", "-f", "-o", str(dest_path)], dest_path):
                return True
        if shutil.which("grim"):
            if _run_capture_cmd(["grim", str(dest_path)], dest_path):
                return True

    # X11 / generic fallback
    if _capture_via_qt(dest_path):
        return True
    for cmd in (
        ["scrot", "-o", str(dest_path)],
        ["spectacle", "-b", "-n", "-f", "-o", str(dest_path)],
        ["gnome-screenshot", "-f", str(dest_path)],
    ):
        if shutil.which(cmd[0]) and _run_capture_cmd(cmd, dest_path):
            return True
    return False


_qt_capture_bridge: Any = None


def _capture_via_qt(dest_path: Path) -> bool:
    try:
        from PyQt6.QtCore import QMetaObject, QObject, Qt, QThread, pyqtSlot
        from PyQt6.QtGui import QGuiApplication

        app = QGuiApplication.instance()
        if app is None:
            return False

        def _do_grab() -> bool:
            screen = QGuiApplication.primaryScreen()
            if screen is None:
                return False
            pix = screen.grabWindow(0)
            if pix.isNull():
                return False
            return bool(pix.save(str(dest_path), "PNG"))

        if QThread.currentThread() == app.thread():
            return _do_grab()

        # Marshal QPixmap grabWindow onto the Qt GUI thread safely
        global _qt_capture_bridge
        if _qt_capture_bridge is None:
            class _QtScreenCaptureBridge(QObject):
                def __init__(self) -> None:
                    super().__init__()
                    self.dest_path: Optional[Path] = None
                    self.result: bool = False

                @pyqtSlot()
                def capture(self) -> None:
                    self.result = False
                    if self.dest_path is None:
                        return
                    try:
                        screen = QGuiApplication.primaryScreen()
                        if screen is None:
                            return
                        pix = screen.grabWindow(0)
                        if not pix.isNull():
                            self.result = bool(pix.save(str(self.dest_path), "PNG"))
                    except Exception:
                        self.result = False

            bridge = _QtScreenCaptureBridge()
            bridge.moveToThread(app.thread())
            _qt_capture_bridge = bridge

        _qt_capture_bridge.dest_path = dest_path
        _qt_capture_bridge.result = False
        ok = QMetaObject.invokeMethod(
            _qt_capture_bridge,
            "capture",
            Qt.ConnectionType.BlockingQueuedConnection,
        )
        return bool(ok and _qt_capture_bridge.result)
    except Exception:
        return False


def preprocess_roi_image(
    src_path: Path,
    dest_path: Path,
    roi: Optional[tuple[float, float, float, float]] = None,
    invert_dark_ui: bool = True,
    scale: float = 1.5,
) -> bool:
    """Crop normalized ROI, upscale, convert to crisp grayscale/inverted for dark-background WRC 7 HUD."""
    try:
        from PyQt6.QtCore import Qt
        from PyQt6.QtGui import QImage

        img = QImage(str(src_path))
        if img.isNull():
            return False

        if roi is not None:
            w, h = img.width(), img.height()
            rx = max(0, int(w * roi[0]))
            ry = max(0, int(h * roi[1]))
            rw = max(1, min(w - rx, int(w * roi[2])))
            rh = max(1, min(h - ry, int(h * roi[3])))
            img = img.copy(rx, ry, rw, rh)

        if scale > 1.0:
            img = img.scaled(
                int(img.width() * scale),
                int(img.height() * scale),
                Qt.AspectRatioMode.IgnoreAspectRatio,
                Qt.TransformationMode.SmoothTransformation,
            )

        gray = img.convertToFormat(QImage.Format.Format_Grayscale8)
        if invert_dark_ui:
            # Sample average luminance across a sparse grid; invert only if dark WRC 7 background
            sample_vals: list[int] = []
            step_x = max(1, gray.width() // 24)
            step_y = max(1, gray.height() // 24)
            for y in range(0, gray.height(), step_y):
                for x in range(0, gray.width(), step_x):
                    sample_vals.append(gray.pixelColor(x, y).red())
            mean_luma = (sum(sample_vals) / len(sample_vals)) if sample_vals else 128
            if mean_luma < 120:
                gray.invertPixels(QImage.InvertMode.InvertRgb)

        return bool(gray.save(str(dest_path), "PNG"))
    except Exception:
        # Fallback: copy original image if Qt is unavailable
        try:
            shutil.copy2(src_path, dest_path)
            return True
        except Exception:
            return False


def _run_tesseract(image_path: Path, psm: int = 6) -> str:
    tess = find_tesseract_binary()
    if not tess:
        return ""
    try:
        res = subprocess.run(
            [tess, str(image_path), "stdout", "--oem", "1", "--psm", str(psm), "-l", "eng"],
            capture_output=True,
            text=True,
            timeout=12,
            check=False,
        )
        return res.stdout if res.returncode == 0 else ""
    except (subprocess.TimeoutExpired, OSError):
        return ""


def _run_windows_native_ocr(image_path: Path) -> str:
    """Built-in Windows 10/11 WinRT OCR via PowerShell (zero external dependencies)."""
    if sys.platform != "win32":
        return ""
    escaped = str(image_path.resolve()).replace("'", "''")
    ps_script = (
        "Add-Type -AssemblyName System.Runtime.WindowsRuntime; "
        "$null = [Windows.Storage.StorageFile,Windows.Storage,ContentType=WindowsRuntime]; "
        "$null = [Windows.Graphics.Imaging.BitmapDecoder,Windows.Graphics.Imaging,ContentType=WindowsRuntime]; "
        "$null = [Windows.Media.Ocr.OcrEngine,Windows.Foundation,ContentType=WindowsRuntime]; "
        "function Await($Op, $Type) { "
        "  $m = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0].MakeGenericMethod($Type); "
        "  $t = $m.Invoke($null, @($Op)); $t.Wait(); return $t.Result "
        "}; "
        f"$file = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync('{escaped}')) ([Windows.Storage.StorageFile]); "
        "$stream = Await ($file.OpenAsync([Windows.Storage.FileAccessMode]::Read)) ([Windows.Storage.Streams.IRandomAccessStream]); "
        "$decoder = Await ([Windows.Graphics.Imaging.BitmapDecoder]::CreateAsync($stream)) ([Windows.Graphics.Imaging.BitmapDecoder]); "
        "$bmp = Await ($decoder.GetSoftwareBitmapAsync()) ([Windows.Graphics.Imaging.SoftwareBitmap]); "
        "$engine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromUserProfileLanguages(); "
        "$res = Await ($engine.RecognizeAsync($bmp)) ([Windows.Media.Ocr.OcrResult]); "
        "$res.Lines | ForEach-Object { $_.Text }"
    )
    try:
        creation_flags = getattr(subprocess, "CREATE_NO_WINDOW", 0)
        res = subprocess.run(
            ["powershell", "-NoProfile", "-NonInteractive", "-Command", ps_script],
            capture_output=True,
            text=True,
            timeout=15,
            creationflags=creation_flags,
            check=False,
        )
        return res.stdout if res.returncode == 0 else ""
    except Exception:
        return ""


def _run_ocr_backend(image_path: Path, backend: str, psm: int = 6) -> str:
    if backend == "tesseract":
        return _run_tesseract(image_path, psm=psm)
    if backend == "windows-ocr":
        return _run_windows_native_ocr(image_path)
    return ""


def _detect_wrc7_green_row_band(img) -> Optional[tuple[int, int]]:
    """Locate WRC 7's bright lime-green highlighted player row (y0, y1) inside the results table.

    WRC 7 highlights the player's classification row in solid lime green (~rgb(118,159,19))
    spanning x=25%..93% with height ~5% of the frame.
    """
    w, h = img.width(), img.height()
    if w < 320 or h < 180:
        return None

    x_start = int(w * 0.26)
    x_end = int(w * 0.92)
    step_x = max(4, (x_end - x_start) // 90)
    y_start = int(h * 0.30)
    y_end = int(h * 0.90)

    green_ys: list[int] = []
    for y in range(y_start, y_end):
        hits = 0
        total = 0
        for x in range(x_start, x_end, step_x):
            c = img.pixelColor(x, y)
            r, g, b = c.red(), c.green(), c.blue()
            total += 1
            if g > 110 and g > r + 15 and g > b + 55:
                hits += 1
        if total > 0 and (hits / total) >= 0.45:
            green_ys.append(y)

    if not green_ys:
        return None

    # Find the longest contiguous vertical green band
    best_band: tuple[int, int] = (green_ys[0], green_ys[0])
    cur_start = green_ys[0]
    prev_y = green_ys[0]
    for y in green_ys[1:]:
        if y <= prev_y + 2:
            prev_y = y
        else:
            if (prev_y - cur_start) > (best_band[1] - best_band[0]):
                best_band = (cur_start, prev_y)
            cur_start = y
            prev_y = y
    if (prev_y - cur_start) > (best_band[1] - best_band[0]):
        best_band = (cur_start, prev_y)

    band_h = best_band[1] - best_band[0] + 1
    ratio = band_h / float(h)
    # Real WRC 7 highlighted row is ~4.5%..6.5% of frame height; reject full-screen grass/menus
    if 0.025 <= ratio <= 0.10:
        return best_band
    return None


def _isolate_white_on_green(crop, scale: float = 3.5):
    """Extract white player text on WRC 7's lime-green highlight using the Blue channel.

    Both the lime-green highlight (~rgb(118,159,19)) and red gap text (~rgb(220,45,20))
    have tiny Blue values (~15-30), while white text has Blue > 160. Thresholding on Blue
    makes both the green bar and red delta vanish cleanly into pure white.
    """
    from PyQt6.QtCore import Qt
    from PyQt6.QtGui import QColor, QImage

    out = QImage(crop.width(), crop.height(), QImage.Format.Format_Grayscale8)
    for yy in range(crop.height()):
        for xx in range(crop.width()):
            b = crop.pixelColor(xx, yy).blue()
            v = 0 if b >= 115 else 255
            out.setPixelColor(xx, yy, QColor(v, v, v))
    return out.scaled(
        max(1, int(out.width() * scale)),
        max(1, int(out.height() * scale)),
        Qt.AspectRatioMode.IgnoreAspectRatio,
        Qt.TransformationMode.SmoothTransformation,
    )


def _threshold_bright_text(crop, luma_threshold: int = 160, scale: float = 3.0):
    """Isolate bright white text on translucent dark/brown WRC 7 banner bars."""
    from PyQt6.QtCore import Qt
    from PyQt6.QtGui import QColor, QImage

    out = QImage(crop.width(), crop.height(), QImage.Format.Format_Grayscale8)
    for yy in range(crop.height()):
        for xx in range(crop.width()):
            c = crop.pixelColor(xx, yy)
            luma = (c.red() * 299 + c.green() * 587 + c.blue() * 114) // 1000
            v = 0 if luma >= luma_threshold else 255
            out.setPixelColor(xx, yy, QColor(v, v, v))
    return out.scaled(
        max(1, int(out.width() * scale)),
        max(1, int(out.height() * scale)),
        Qt.AspectRatioMode.IgnoreAspectRatio,
        Qt.TransformationMode.SmoothTransformation,
    )


def _extract_wrc7_green_results_ocr(image_path: Path, backend: str, tmp_dir: Path) -> Optional[str]:
    """Fast, pixel-exact OCR for WRC 7 results screens with a lime-green highlighted player row."""
    try:
        from PyQt6.QtGui import QImage

        img = QImage(str(image_path))
        if img.isNull():
            return None
        band = _detect_wrc7_green_row_band(img)
        if band is None:
            return None

        w, h = img.width(), img.height()
        y0, y1 = band
        pad = max(2, int((y1 - y0) * 0.15))
        ry = max(0, y0 - pad)
        rh = min(h - ry, (y1 - y0) + 2 * pad)

        # 1. Exact player time column (before red delta column)
        time_crop = img.copy(int(w * 0.63), ry, int(w * 0.155), rh)
        time_png = tmp_dir / "wrc7_green_time.png"
        _isolate_white_on_green(time_crop, scale=4.0).save(str(time_png), "PNG")
        time_text = _run_ocr_backend(time_png, backend, psm=7).strip()

        # Backup: full green row in case resolution/aspect shifts columns slightly
        row_crop = img.copy(int(w * 0.25), ry, int(w * 0.68), rh)
        row_png = tmp_dir / "wrc7_green_row.png"
        _isolate_white_on_green(row_crop, scale=3.0).save(str(row_png), "PNG")
        row_text = _run_ocr_backend(row_png, backend, psm=7).strip()

        # Verify at least one valid WRC 7 stage time was read from the green row
        time_candidates = [ms for ms, is_d in extract_stage_times_from_line(time_text) if not is_d]
        if not time_candidates:
            time_candidates = [ms for ms, is_d in extract_stage_times_from_line(row_text) if not is_d]
        if not time_candidates:
            return None

        # 2. Exact driver name column on the green row
        driver_crop = img.copy(int(w * 0.31), ry, int(w * 0.33), rh)
        driver_png = tmp_dir / "wrc7_green_driver.png"
        _isolate_white_on_green(driver_crop, scale=3.0).save(str(driver_png), "PNG")
        driver_text = _run_ocr_backend(driver_png, backend, psm=7).strip() or row_text

        # 3. Rally & Stage title banners (y=12%..33.5%, x=22%..76%)
        banner_crop = img.copy(int(w * 0.22), int(h * 0.12), int(w * 0.54), int(h * 0.22))
        banner_png = tmp_dir / "wrc7_banner.png"
        _threshold_bright_text(banner_crop, luma_threshold=160, scale=3.0).save(str(banner_png), "PNG")
        banner_text = _run_ocr_backend(banner_png, backend, psm=6).strip()

        # 4. Top header title (e.g. QUICK GAME RESULTS / STAGE CLASSIFICATION)
        top_crop = img.copy(int(w * 0.04), int(h * 0.02), int(w * 0.50), int(h * 0.15))
        top_png = tmp_dir / "wrc7_top.png"
        _threshold_bright_text(top_crop, luma_threshold=165, scale=2.0).save(str(top_png), "PNG")
        top_text = _run_ocr_backend(top_png, backend, psm=6).strip()

        parts = [
            "STAGE CLASSIFICATION",
            f"PLAYER ROW: {driver_text}",
            f"STAGE TIME: {format_millis(time_candidates[0])}",
        ]
        if top_text:
            parts.append(top_text)
        if banner_text:
            parts.append(banner_text)
        return "\n".join(parts)
    except Exception:
        return None


def ocr_image_file(image_path: Path, multi_roi: bool = True) -> str:
    """Run OCR on a 1080p WRC 7 frame or screenshot file, combining green-row + header + results."""
    backend = detect_ocr_backend()
    if backend == "unavailable" or not image_path.is_file():
        return ""

    with tempfile.TemporaryDirectory(prefix="rally_ocr_") as tmp:
        tmp_dir = Path(tmp)

        # Fast path: pixel-exact WRC 7 lime-green highlighted results row extractor
        green_text = _extract_wrc7_green_results_ocr(image_path, backend, tmp_dir)
        if green_text:
            return green_text

        chunks: list[str] = []

        if multi_roi:
            regions = (
                ("header", ROI_1080P_HEADER, 6),
                ("results", ROI_1080P_RESULTS, 6),
                ("footer", ROI_1080P_FOOTER, 6),
            )
            for name, roi, psm in regions:
                out_png = tmp_dir / f"{name}.png"
                if preprocess_roi_image(image_path, out_png, roi=roi, invert_dark_ui=True, scale=1.5):
                    text = _run_ocr_backend(out_png, backend, psm=psm)
                    if text.strip():
                        chunks.append(text.strip())
        else:
            out_png = tmp_dir / "full.png"
            if preprocess_roi_image(image_path, out_png, roi=None, invert_dark_ui=True, scale=1.5):
                text = _run_ocr_backend(out_png, backend, psm=6)
                if text.strip():
                    chunks.append(text.strip())

        combined = "\n".join(chunks)
        # Fallback to full-frame sparse OCR if ROI pass found no time tokens
        if not any(extract_stage_times_from_line(ln) for ln in combined.splitlines()):
            full_png = tmp_dir / "fallback.png"
            if preprocess_roi_image(image_path, full_png, roi=None, invert_dark_ui=True, scale=1.5):
                fallback_text = _run_ocr_backend(full_png, backend, psm=11)
                if fallback_text.strip():
                    combined = f"{combined}\n{fallback_text.strip()}".strip()
        return combined


# ---------------------------------------------------------------------------
# Steam WRC 7 Screenshot Folder Watcher (Steam App ID 621830)
# ---------------------------------------------------------------------------
def find_steam_wrc7_screenshot_dirs() -> list[Path]:
    """Locate Steam screenshot directories for WRC 7 (App ID 621830) on Linux and Windows."""
    roots: list[Path] = []
    if sys.platform == "win32":
        for base in (
            Path(r"C:\Program Files (x86)\Steam\userdata"),
            Path(r"C:\Program Files\Steam\userdata"),
        ):
            if base.is_dir():
                roots.append(base)
    else:
        home = Path.home()
        for base in (
            home / ".local" / "share" / "Steam" / "userdata",
            home / ".steam" / "steam" / "userdata",
            home / ".var" / "app" / "com.valvesoftware.Steam" / ".local" / "share" / "Steam" / "userdata",
        ):
            if base.is_dir():
                roots.append(base)

    found: list[Path] = []
    seen: set[Path] = set()
    for root in roots:
        for candidate in root.glob("*/760/remote/621830/screenshots"):
            resolved = candidate.resolve()
            if resolved.is_dir() and resolved not in seen:
                seen.add(resolved)
                found.append(resolved)
    return found


class SteamScreenshotWatcher:
    """Watches Steam's WRC 7 screenshots folder for newly saved F12 screenshots."""

    def __init__(self, extra_dirs: Optional[list[Path]] = None) -> None:
        self.dirs = find_steam_wrc7_screenshot_dirs()
        if extra_dirs:
            for d in extra_dirs:
                if d.is_dir() and d not in self.dirs:
                    self.dirs.append(d)
        self._seen: set[Path] = set()
        self._pending: dict[Path, tuple[int, int]] = {}
        self.prime_existing()

    def prime_existing(self) -> None:
        for folder in self.dirs:
            for img in folder.iterdir():
                if img.is_file() and img.suffix.lower() in (".png", ".jpg", ".jpeg"):
                    self._seen.add(img)

    def poll_new_screenshots(self) -> list[Path]:
        fresh: list[Path] = []
        active_pending: set[Path] = set()
        for folder in self.dirs:
            if not folder.is_dir():
                continue
            for img in sorted(folder.iterdir()):
                if img.is_file() and img.suffix.lower() in (".png", ".jpg", ".jpeg") and img not in self._seen:
                    # Wait until file size & mtime are stable across consecutive polls
                    try:
                        st = img.stat()
                        if st.st_size <= 1024:
                            continue
                        sig = (st.st_size, st.st_mtime_ns)
                        active_pending.add(img)
                        if self._pending.get(img) == sig:
                            self._pending.pop(img, None)
                            self._seen.add(img)
                            fresh.append(img)
                        else:
                            self._pending[img] = sig
                    except OSError:
                        continue
        for stale in list(self._pending.keys()):
            if stale not in active_pending:
                self._pending.pop(stale, None)
        return fresh
