#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RELAY_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DEST_APP="$HOME/.local/share/prodesk-relay-app"
DEST_AGENT="$HOME/.local/share/prodesk-relay-agent"
APPS_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/scalable/apps"
AUTOSTART_DIR="$HOME/.config/autostart"

mkdir -p "$DEST_APP" "$DEST_AGENT" "$APPS_DIR" "$ICON_DIR" "$AUTOSTART_DIR"

cp "$SCRIPT_DIR/relay_app.py" "$SCRIPT_DIR/clipboard_detect.py" "$SCRIPT_DIR/icon.svg" "$DEST_APP/"
cp "$RELAY_ROOT/agent/relay_agent.py" "$DEST_AGENT/"
chmod +x "$DEST_APP/relay_app.py" "$DEST_AGENT/relay_agent.py"
cp "$SCRIPT_DIR/icon.svg" "$ICON_DIR/prodesk-relay.svg"

# Install launcher with expanded $HOME (some DEs don't expand %h in Exec=)
cat > "$APPS_DIR/prodesk-relay-app.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=ProDesk Relay
Comment=Instant clipboard & file Quick-Share popup for LAN devices
Exec=/usr/bin/python3 $DEST_APP/relay_app.py --popup %F
Icon=prodesk-relay
Terminal=false
Categories=Network;Utility;
StartupWMClass=ProDesk Relay
EOF

# Install tray autostart entry (background SSE listener + instant hotkey wake)
cat > "$AUTOSTART_DIR/prodesk-relay-tray.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=ProDesk Relay Tray
Comment=ProDesk Relay tray icon & live LAN inbox notifications
Exec=/usr/bin/python3 $DEST_APP/relay_app.py --tray
Icon=prodesk-relay
Terminal=false
X-GNOME-Autostart-enabled=true
EOF

# Ensure agent config exists
python3 "$DEST_AGENT/relay_agent.py" init-config

echo ""
echo "Installed ProDesk Relay Desktop App!"
echo "  Popup command: /usr/bin/python3 $DEST_APP/relay_app.py --popup"
echo "  Tray autostart: $AUTOSTART_DIR/prodesk-relay-tray.desktop"
echo ""
echo "To bind Super+Shift+R in KDE Plasma:"
echo "  System Settings → Keyboard → Shortcuts → Add New → Command or Script…"
echo "  Command: /usr/bin/python3 $DEST_APP/relay_app.py --popup"
echo "  Shortcut: Meta+Shift+R"
echo ""
echo "Optional Dolphin right-click 'Send to Relay': run with file path(s) via %F."
