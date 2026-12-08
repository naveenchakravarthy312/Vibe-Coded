# VibeRoutines

Native Linux automation app for **Kubuntu / KDE Plasma 6 (Wayland)** modeled after **Samsung Modes & Routines** (`If → Then → When Routine Ends`).

## Architecture

- **`daemon.py`** — Lightweight headless `systemd --user` background engine evaluating triggers every `2.0s` with instant wakeups via `pyudev` (USB/block devices), D-Bus (`org.freedesktop.login1` wake-from-sleep & `org.freedesktop.ScreenSaver`), and Linux `inotify` (`~/.config/viberoutines/routines.json` auto-reload). Logs all transitions to `~/.local/share/viberoutines/history.log`.
- **`ui.py`** — Native PyQt6 rule builder and live dashboard styled with **KDE Plasma 6 Breeze** theme support: reads `~/.config/kdeglobals` live (including custom color schemes and wallpaper-derived accent colors), uses native Breeze / Breeze Dark icons (`QIcon.fromTheme`), and supports switching between Plasma System (Breeze), Breeze Dark, and Breeze Light.
- **`core.py`** — Shared stateful `RoutineEngine`, system probes, action executors, JSON store, and installer.

## Quick Start & System Integration

```bash
cd Linux/VibeRoutines
python3 daemon.py --install
```

`--install` will:
1. Create a local `.venv` and install `requirements.txt` (`PyQt6`, `psutil`, `pyudev`).
2. Seed `~/.config/viberoutines/routines.json` with 3 starter routines if not already present.
3. Install and enable `~/.config/systemd/user/viberoutines.service` (`systemctl --user enable --now viberoutines.service`).
4. Install `~/.local/share/applications/viberoutines.desktop` (`StartupWMClass=VibeRoutines`) for KRunner (`Alt+Space`) and the KDE application menu.

To preview without modifying system files:
```bash
python3 daemon.py --install --dry-run
```

To uninstall the service and launcher (preserving `routines.json`):
```bash
python3 daemon.py --uninstall
```

## Starter Routines (Auto-Seeded on First Run)

1. **Winter Daylight Monitor Brightness** *(Enabled)* — Multi-step `ddcutil` brightness schedule (`06:00–08:00` → `10%`, `08:00–10:00` → `25%`, `10:00–15:30` → `50%`, `15:30–16:30` → `30%`, `16:30–20:30` → `15%`, `20:30–06:00` → `5%`).
2. **scrcpy Tablet Session** *(Disabled example)* — `If` `scrcpy` is running → `Then` hold `systemd-inhibit --what=idle:sleep` & launch `Auto-Clicker` → `When Routine Ends` release lock & close `Auto-Clicker`.
3. **PORTABLE USB Workspace** *(Disabled example)* — `If` volume `PORTABLE` is mounted → `Then` send desktop notification (`notify-send`) & open workspace in Dolphin.

## Keyboard Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Ctrl + N` | New routine |
| `Space` | Toggle selected routine enabled / disabled |
| `Up / Down` | Navigate routine cards |
| `Ctrl + T` | Test / Trigger selected routine once |
| `Ctrl + L` | Toggle collapsible live execution log drawer |
| `Ctrl + Shift + D` | Cycle Plasma System (Breeze) / Breeze Dark / Breeze Light |
| `F11` | Toggle frameless window mode |
| `Ctrl + = / - / 0` | Dynamic font zoom (`8pt`–`48pt`) |
| `F1` | Shortcuts overlay |
| `Esc` | Close modal / log drawer / clear filter / quit |
| `Ctrl + Q` | Quit immediately |

## Prerequisites (Kubuntu / KDE Plasma 6)

Optional system utilities used by specific triggers/actions:
- `ddcutil` (external monitor DDC/CI brightness — ensure your user is in the `i2c` group)
- `wpctl` / `pactl` (PipeWire / PulseAudio volume & mute)
- `powerprofilesctl` (KDE power profiles)
- `nmcli`, `bluetoothctl`, `tailscale` (network & Bluetooth triggers)
- `kdotool` (optional, for active Wayland window matching)
- `notify-send` (`libnotify-bin`)
