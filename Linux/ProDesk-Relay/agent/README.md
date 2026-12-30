# ProDesk Relay Desktop Agent

Zero-dependency **Python 3 stdlib** background companion & CLI for [ProDesk Relay](../README.md) (`http://192.168.2.66:8083`).

- Runs on **Linux (KDE Wayland / X11)**, **macOS**, and **Windows**.
- **Zero pip packages**, **zero screen capture**, **zero mouse/keyboard control**, **zero macOS Accessibility/Screen Recording TCC permissions**.
- Handles SSE live delivery with quiet `22:00–06:00` reconnect backoff, offline catch-up notifications with deduplication, native OS notifications, clipboard send/receive (with anti-echo suppression), file upload/auto-download, and Wake-on-LAN.

---

## Config File

Auto-created on first run:
- **Linux / macOS:** `~/.config/prodesk-relay-agent/config.json` (or `$XDG_CONFIG_HOME/prodesk-relay-agent/config.json`)
- **Windows:** `%APPDATA%\ProDeskRelay\config.json`

Initialize explicitly with:
```bash
python3 relay_agent.py init-config
```

Key options:
```json
{
  "server_url": "http://192.168.2.66:8083",
  "token": "",
  "device_name": "hphouse",
  "include_shared": true,
  "auto_copy_incoming": false,
  "auto_push_clipboard": false,
  "clipboard_poll_seconds": 2.0,
  "auto_download_files": false,
  "download_dir": "~/Downloads/ProDeskRelay",
  "notify_on_startup_catchup": true,
  "quiet_hours_start": 22,
  "quiet_hours_end": 6
}
```

> `auto_push_clipboard` defaults to **`false`** so passwords or secrets are never silently broadcast unless you explicitly turn it on.

---

## CLI Commands

```bash
relay_agent.py run                                    # Run background SSE daemon
relay_agent.py send "MacBook Air" "Check this note"   # Send text / URL (or pipe stdin)
relay_agent.py send-clipboard "Redmi Note 13"         # Push current OS clipboard
relay_agent.py send-file "hphouse" ~/notes.pdf        # Upload a file (optional --note "...")
relay_agent.py inbox                                  # Print unread items for this device
relay_agent.py done <item_id>                         # Mark an item done
relay_agent.py wake hphouse                           # Send Wake-on-LAN magic packet
```

---

## Setup by OS

### Linux (KDE Plasma Wayland / X11)

Optional native tools (usually already installed on KDE):
- `libnotify-bin` (`notify-send` with action buttons `Copy` / `Open` / `YT-DLP` / `Done`)
- `wl-clipboard` (`wl-copy` / `wl-paste` on Wayland) or `xclip` / `xsel` on X11

Install as a `systemd --user` service:
```bash
mkdir -p ~/.local/share/prodesk-relay-agent ~/.config/systemd/user
cp relay_agent.py ~/.local/share/prodesk-relay-agent/
chmod +x ~/.local/share/prodesk-relay-agent/relay_agent.py
cp prodesk-relay-agent.service ~/.config/systemd/user/
python3 ~/.local/share/prodesk-relay-agent/relay_agent.py init-config
# Edit ~/.config/prodesk-relay-agent/config.json (set device_name to "hphouse")
systemctl --user daemon-reload
systemctl --user enable --now prodesk-relay-agent
systemctl --user status prodesk-relay-agent
```

#### KDE Plasma Hotkey (`Super + Shift + R`)
1. Open **System Settings → Keyboard → Shortcuts → Add New → Command or Script…**
2. Command:
   ```bash
   python3 /home/YOUR_USER/.local/share/prodesk-relay-agent/relay_agent.py send-clipboard "Any / Shared"
   ```
   *(Or replace `"Any / Shared"` with `"Redmi Note 13"` / `"MacBook Air"`.)*
3. Assign shortcut **`Meta + Shift + R`**.

### macOS (`launchd`, zero TCC permissions)

Uses native `osascript` notifications (`display notification` via parameterized `argv`) and `pbcopy` / `pbpaste` — **no Accessibility or Screen Recording permissions required**.

```bash
mkdir -p ~/.local/share/prodesk-relay-agent ~/Library/LaunchAgents
cp relay_agent.py ~/.local/share/prodesk-relay-agent/
cp com.prodesk.relay-agent.plist ~/Library/LaunchAgents/
# Replace REPLACE_USER in ~/Library/LaunchAgents/com.prodesk.relay-agent.plist
python3 ~/.local/share/prodesk-relay-agent/relay_agent.py init-config
# Set "device_name": "MacBook Air" in ~/.config/prodesk-relay-agent/config.json
launchctl load -w ~/Library/LaunchAgents/com.prodesk.relay-agent.plist
```

### Windows (PowerShell + Task Scheduler / Startup)

Uses native WinRT toast notifications (with automatic `NotifyIcon` balloon fallback) and PowerShell `Get-Clipboard` / `Set-Clipboard`.

1. Copy `relay_agent.py` to `%LOCALAPPDATA%\ProDeskRelay\relay_agent.py`.
2. Run `python %LOCALAPPDATA%\ProDeskRelay\relay_agent.py init-config` and edit `%APPDATA%\ProDeskRelay\config.json`.
3. Create a silent launcher `start-relay-agent.vbs` in `shell:startup` (or create a Task Scheduler logon task running `pythonw.exe`):
   ```text
   Program: pythonw.exe
   Arguments: "%LOCALAPPDATA%\ProDeskRelay\relay_agent.py" run
   Trigger: At log on
   ```

---

## Tests

```bash
python3 -m py_compile relay_agent.py
python3 -m unittest -v test_agent.py
```
