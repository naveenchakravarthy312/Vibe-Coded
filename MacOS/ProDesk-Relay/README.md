# ProDesk Relay (macOS)

Lightweight matte-dark **menu-bar + Quick-Share popup** app for macOS (`ProDesk Relay.app`), powered by the shared [`Linux/ProDesk-Relay/app/relay_app.py`](../../Linux/ProDesk-Relay/app/relay_app.py) and [`agent/relay_agent.py`](../../Linux/ProDesk-Relay/agent/relay_agent.py).

- **Zero Accessibility or Screen Recording TCC permissions required.**
- Automatically detects **Finder-copied files** (`«class furl»` / `QClipboard` URLs), **clipboard screenshots/images** (`Cmd+Ctrl+Shift+4` `PNGf`), **URLs** (including YouTube), and **text snippets**.
- Press **`Cmd + Shift + R`** → press **`1`–`9`** → sent!

## Install

```bash
./install-macos.sh
```

Then set `"device_name": "MacBook Air"` in `~/.config/prodesk-relay-agent/config.json` and start the menu-bar icon + SSE listener:

```bash
launchctl load -w ~/Library/LaunchAgents/com.prodesk.relay-app.plist
```

## Bind `Cmd + Shift + R` (Zero Permissions)
1. Open the built-in **Shortcuts** app → **New Shortcut**.
2. Add action **Run Shell Script**:
   ```bash
   "$HOME/Applications/ProDesk Relay.app/Contents/MacOS/prodesk-relay" --popup
   ```
3. Click **Shortcut Details (i)** → **Add Keyboard Shortcut** → **`⌘ + ⇧ + R`**.
4. *(Optional Finder right-click "Send to Relay")*: Enable **Use as Quick Action → Finder** with input **Files** passed as arguments.

## Keyboard Shortcuts Inside Popup
- **`1`–`9`** — Send immediately to that device
- **`↑` / `↓`** + **`Enter`** — Select & send
- **`W`** — Wake selected WoL device (e.g., `hphouse`)
- **`Tab`** — Add optional note/caption
- **`⌘ + O`** — Attach file(s)
- **`⌘ + Shift + D`** — Toggle Matte Dark / Light
- **`Esc`** — Close immediately
