#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LINUX_RELAY="$(cd "$SCRIPT_DIR/../../Linux/ProDesk-Relay" && pwd)"
DEST_APP="$HOME/.local/share/prodesk-relay-app"
DEST_AGENT="$HOME/.local/share/prodesk-relay-agent"
DEST_APPS="$HOME/Applications"
LAUNCH_AGENTS="$HOME/Library/LaunchAgents"

mkdir -p "$DEST_APP" "$DEST_AGENT" "$DEST_APPS" "$LAUNCH_AGENTS"

cp "$LINUX_RELAY/app/relay_app.py" "$LINUX_RELAY/app/clipboard_detect.py" "$LINUX_RELAY/app/icon.svg" "$DEST_APP/"
cp "$LINUX_RELAY/agent/relay_agent.py" "$DEST_AGENT/"
chmod +x "$DEST_APP/relay_app.py" "$DEST_AGENT/relay_agent.py"

rm -rf "$DEST_APPS/ProDesk Relay.app"
cp -R "$SCRIPT_DIR/ProDesk Relay.app" "$DEST_APPS/ProDesk Relay.app"
chmod +x "$DEST_APPS/ProDesk Relay.app/Contents/MacOS/prodesk-relay"

if [ ! -d "$DEST_APP/.venv" ]; then
  echo "Creating virtualenv and installing PyQt6..."
  python3 -m venv "$DEST_APP/.venv"
  "$DEST_APP/.venv/bin/pip" install --quiet --upgrade pip PyQt6
fi

"$DEST_APP/.venv/bin/python3" "$DEST_AGENT/relay_agent.py" init-config

# Launch menu-bar tray icon + SSE listener at login (zero TCC permissions!)
cat > "$LAUNCH_AGENTS/com.prodesk.relay-app.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.prodesk.relay-app</string>
  <key>ProgramArguments</key>
  <array>
    <string>$DEST_APP/.venv/bin/python3</string>
    <string>$DEST_APP/relay_app.py</string>
    <string>--tray</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
  <key>KeepAlive</key>
  <true/>
  <key>StandardOutPath</key>
  <string>/tmp/prodesk-relay-app.log</string>
  <key>StandardErrorPath</key>
  <string>/tmp/prodesk-relay-app.err</string>
</dict>
</plist>
EOF

echo ""
echo "Installed ProDesk Relay on macOS!"
echo "  App bundle: $DEST_APPS/ProDesk Relay.app"
echo "  Config:     $HOME/.config/prodesk-relay-agent/config.json  (set device_name to \"MacBook Air\")"
echo ""
echo "Start menu-bar tray + live SSE listener:"
echo "  launchctl load -w $LAUNCH_AGENTS/com.prodesk.relay-app.plist"
echo ""
echo "Bind Cmd+Shift+R in macOS Shortcuts (zero Accessibility permissions):"
echo "  Shortcuts app → New Shortcut → Add 'Run Shell Script':"
echo "    \"$DEST_APPS/ProDesk Relay.app/Contents/MacOS/prodesk-relay\" --popup"
echo "  Details (i) → Add Keyboard Shortcut → Cmd + Shift + R"
