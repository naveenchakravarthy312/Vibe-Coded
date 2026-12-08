# Scratchpad — Windows 11

An ultra-minimalist, zero-chrome text & markdown scratchpad built with **PyQt6** for **Windows 11**.

## Design & Windows 11 Integration

- **Zero Chrome**: Matte dark `#141414` (or soft light `#f2f2f0`) full-bleed writing surface with 24px viewport margins and whisper-quiet bottom-right word count (`#585858`).
- **Native DWM Window Styling**: Automatically sets Windows 11 `DwmSetWindowAttribute` dark/light mode (`DWMWA_USE_IMMERSIVE_DARK_MODE`) plus matched caption & border colors (`DWMWA_CAPTION_COLOR`, `DWMWA_BORDER_COLOR`) so the title bar blends flush into `#141414` / `#f2f2f0`.
- **Instant Startup (~15–25ms after first warm)**: Pre-PyQt6 loopback TCP daemon (`127.0.0.1` + per-user random token in `%LOCALAPPDATA%\ephemeral-scratchpad\daemon.json`), lazy secondary views (`SavedNotesView`, `ShortcutsHelpView`, Find/Save bars), and deferred secondary TTF font loading.
- **No Unsaved Prompts**: Edits to disk files save **only** when you press `Ctrl+S`. Pressing `Esc` or `Ctrl+Q` closes immediately without confirmation prompts.

## Quick Setup (Windows 11)

Open PowerShell in `Windows\Notepad` and run:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\install_windows.ps1
```

To also register `scratchpad-editor.cmd` as your default `EDITOR` / `VISUAL`:

```powershell
.\install_windows.ps1 -SetDefaultEditor
```

Or double-click **`Scratchpad.vbs`** (or **`Scratchpad.bat`**) after installing `PyQt6>=6.4.0` into `.venv`.

## CLI & `$EDITOR` Usage

```bat
scratchpad-editor.cmd notes.txt
scratchpad-editor.cmd +12,4 notes.txt
pythonw.exe ephemeral_pad.py --frameless
```

Daemon flags:
- `--no-daemon` — run standalone process without contacting/spawning background daemon
- `--stop-daemon` — shut down the warm background daemon immediately

## Data Storage

Notes, preferences, and daemon state are stored in:
`%LOCALAPPDATA%\ephemeral-scratchpad\scratchpad.db`

## Keyboard Shortcuts

| Action | Shortcut |
|---|---|
| New pad | `Ctrl+N` |
| Open `.txt` / `.md` | `Ctrl+O` |
| Save note / file | `Ctrl+S` |
| Save As file | `Ctrl+Shift+S` |
| Saved Notes Library | `Ctrl+L` |
| Find & Replace | `Ctrl+F` / `Ctrl+H` |
| Wipe buffer (undoable) | `Ctrl+W` / `Ctrl+Shift+Backspace` |
| Copy all | `Ctrl+Shift+C` |
| Insert timestamp | `Ctrl+T` |
| Insert checklist / bullet | `Ctrl+Shift+L` / `Ctrl+Shift+B` |
| Zoom font | `Ctrl+=` / `Ctrl+-` / `Ctrl+0` / `Ctrl+Wheel` |
| Toggle Mono / Sans | `Ctrl+M` |
| Toggle Dark / Light | `Ctrl+Shift+D` |
| Cycle bottom-right stats | `Ctrl+I` (or click counter) |
| Toggle Frameless mode | `Ctrl+Shift+F` / `F11` |
| Shortcuts help | `Ctrl+/` / `F1` |
| Close overlay / Quit | `Esc` / `Ctrl+Q` |
