# ProDesk Relay Desktop App (Linux & macOS)

Zero-chrome, matte-dark **Quick-Share popup & tray companion** (styled per `DESKTOP-STYLE.md`, `#141414` charcoal + `JetBrains Mono`) that **automatically knows what's on your clipboard or copied in your file manager** and sends it to any LAN device with one keyboard shortcut.

- **Auto-detects:**
  1. Explicit file paths (drag-and-drop, CLI args, Dolphin/Finder quick actions)
  2. Copied files in **Dolphin / Nautilus / Thunar** (`text/uri-list`) or **Finder** (`«class furl»` / `QClipboard` URLs)
  3. **Clipboard images / screenshots** (`wl-paste` / `xclip` / macOS `PNGf`)
  4. **URLs** (flags YouTube / YT Music links) & **plain text snippets**
- **Instant hotkey popup:** When `--tray` is running, pressing your shortcut wakes the popup in **~15 ms** via a local socket (`QLocalServer`).
- **Keyboard-first:** Press **`1`–`9`** to send immediately, **`Up`/`Down`** + **`Enter`**, **`W`** to wake a sleeping WoL device (`hphouse`), **`Ctrl+O`** to attach file(s), **`Tab`** for optional note, **`Ctrl+Shift+D`** to toggle dark/light, **`Esc`** to dismiss.
- **Zero TCC / Accessibility / Screen Recording permissions required** on macOS.

---

## Install on Linux (KDE Plasma Wayland / X11)

Prerequisites:
```bash
sudo apt install -y python3-pyqt6 wl-clipboard libnotify-bin
```

Install:
```bash
./install-linux.sh
```

Bind **`Meta + Shift + R`** in KDE Plasma:
1. **System Settings → Keyboard → Shortcuts → Add New → Command or Script…**
2. Command:
   ```bash
   /usr/bin/python3 ~/.local/share/prodesk-relay-app/relay_app.py --popup
   ```
3. Shortcut: **`Meta + Shift + R`**

*(Start the tray + background SSE listener immediately with `python3 ~/.local/share/prodesk-relay-app/relay_app.py --tray &`; it also autostarts on next login.)*

---

## Usage

```bash
python3 relay_app.py --popup                  # Open Quick-Share popup for clipboard
python3 relay_app.py --popup ~/file.pdf       # Open popup preloaded with file(s)
python3 relay_app.py --tray                   # Run system tray + live SSE listener
python3 relay_app.py --send-cli "hphouse"     # Headless: auto-detect & send right away
```

Reuses `~/.config/prodesk-relay-agent/config.json` (shared with [`../agent/relay_agent.py`](../agent/relay_agent.py)).

---

## macOS

See [`MacOS/ProDesk-Relay/`](../../../MacOS/ProDesk-Relay/README.md) for the double-click `ProDesk Relay.app` bundle, installer, and `Cmd+Shift+R` Shortcuts setup.

---

## Tests

```bash
python3 -m py_compile clipboard_detect.py relay_app.py
python3 -m unittest -v test_app.py
```
