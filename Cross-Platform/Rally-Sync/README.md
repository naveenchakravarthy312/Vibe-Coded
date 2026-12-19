# Rally Sync (WRC 7 1080p Auto-Logger)

Zero-touch PC companion for **Rally Timer** (`Android/rally-timer`). Automatically watches **WRC 7** at `1920x1080`, reads your end-of-stage results screen via local OCR, and syncs stage times silently over Wi-Fi to your phone — with zero manual data entry.

## How It Works

1. **Auto-Discovery on LAN:** Broadcasts a UDP beacon on port `18766` to locate **Rally Timer** on your local Wi-Fi automatically (manual IP entry is also supported).
2. **Process-Aware 1080p Watching:** Only captures and OCRs when `WRC7.exe` is running (supports native Windows and Linux Steam/Proton). Toggle **Always Watch** (`Ctrl+W`) to test without the game running.
3. **Two-Phase Context Capture:** Learns the active rally, stage, car, and weather from WRC 7's loading/pre-stage screens, then captures your exact `MM:SS.mmm` stage time when the Stage Classification / Finish screen appears.
4. **Steam `F12` Screenshot Trigger:** Also watches Steam's WRC 7 screenshots folder (`App ID 621830`) so pressing `F12` on any finish screen immediately scans and syncs it.
5. **Offline Queue & Deduplication:** If your phone isn't open when you finish a stage, Rally Sync queues the run locally (`~/.config/vibe-rally-sync/queue.json` or `%APPDATA%\VibeRallySync\queue.json`) and flushes it automatically as soon as Rally Timer comes online.

## Keyboard Shortcuts (`DESKTOP-STYLE.md`)

| Shortcut | Action |
| :--- | :--- |
| `F8` | Pause / Resume auto-watcher |
| `F9` | Scan screen immediately |
| `Ctrl+W` | Toggle Always-Watch vs `WRC7.exe`-only |
| `Ctrl+P` | Rediscover / ping phone on LAN |
| `Ctrl+Shift+T` | Send test stage run to phone |
| `Ctrl+O` | Test OCR on an existing 1080p screenshot file |
| `Ctrl+Shift+D` | Toggle Dark (`#141414`) / Light (`#f2f2f0`) theme |
| `F11` / `Ctrl+Shift+F` | Toggle frameless mode |
| `Ctrl+=` / `Ctrl+-` / `Ctrl+0` | Zoom typography |
| `Escape` / `Ctrl+Q` | Exit |

## CLI Usage

```bash
# Launch zero-chrome desktop app
python3 rally_sync.py

# Run completely headless in background
python3 rally_sync.py --headless

# Test OCR on a saved 1080p WRC 7 screenshot
python3 rally_sync.py --scan stage_finish_1080p.png --push

# Discover Rally Timer phones on LAN
python3 rally_sync.py --discover
```

## Platform Notes

- **Linux (`.deb` via VibeStore):** Uses `tesseract-ocr` + `spectacle` (KDE Plasma Wayland), `grim` (wlroots Wayland), or Qt/X11 capture. Installed dependencies: `python3`, `python3-pyqt6`, `python3-psutil`, `tesseract-ocr`, `tesseract-ocr-eng`.
- **Windows (`.exe` via VibeStore):** Standalone single-file executable. Uses native Qt screen capture and built-in Windows 10/11 Media OCR (`Windows.Media.Ocr.OcrEngine`) — or `tesseract.exe` automatically if installed.
