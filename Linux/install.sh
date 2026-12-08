#!/usr/bin/env bash
# Dynamic XDG .desktop installer for Vibe-Coding Linux apps.
# Resolves paths relative to this script directory so launchers work on any machine.
set -euo pipefail

LINUX_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_SHARE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
DRY_RUN=0
UNINSTALL=0

for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=1 ;;
        --uninstall) UNINSTALL=1 ;;
        -h|--help)
            echo "Usage: $(basename "$0") [--dry-run] [--uninstall]"
            exit 0
            ;;
        *)
            echo "Unknown option: $arg" >&2
            exit 1
            ;;
    esac
done

APPS=(
    "vibe-autoclicker.desktop|Auto-Clicker|AutoClicker|autoclicker.py|icon.png|Zero-chrome auto-clicker for Wayland & X11|Utility;|autoclicker|"
    "vibe-megapad.desktop|MegaPad|MegaPad|megapad.py|icon.png|Ultra-lightweight massive plain-text editor (10M+ words)|Utility;TextEditor;|megapad|%F"
    "minimal-music-player.desktop|Music-Player|Minimal Music Player|music_player.py|icon.svg|Zero-chrome keyboard-driven local music player|AudioVideo;Audio;Player;|minimal-music-player|%F"
    "vibe-scratchpad.desktop|Notepad|Scratchpad|ephemeral_pad.py|icon.png|Zero-chrome ephemeral scratchpad & fast text editor|Utility;TextEditor;|ephemeral-pad|%F"
    "vibe-omnicalc.desktop|OmniCalc|OmniCalc|omnicalc.py|icon.png|Zero-chrome keyboard-driven math & unit scratchpad|Utility;Calculator;|omnicalc|%F"
    "vibe-ytdownloader.desktop|YT-Downloader|YT-Downloader|yt_downloader.py|icon.png|Minimalist YouTube audio & video downloader|AudioVideo;Network;|ytdownloader|"
)

if [[ "$UNINSTALL" -eq 1 ]]; then
    for spec in "${APPS[@]}"; do
        IFS='|' read -r desktop_name _ <<< "$spec"
        target="$APP_SHARE_DIR/$desktop_name"
        if [[ -e "$target" ]]; then
            if [[ "$DRY_RUN" -eq 1 ]]; then
                echo "[dry-run] rm -f $target"
            else
                rm -f "$target"
                echo "Removed $target"
            fi
        fi
    done
    exit 0
fi

if [[ "$DRY_RUN" -eq 0 ]]; then
    mkdir -p "$APP_SHARE_DIR"
fi

for spec in "${APPS[@]}"; do
    IFS='|' read -r desktop_name folder display_name script icon_file comment categories wm_class exec_arg <<< "$spec"
    app_dir="$LINUX_DIR/$folder"
    script_path="$app_dir/$script"
    icon_path="$app_dir/$icon_file"
    if [[ -x "$app_dir/.venv/bin/python3" ]]; then
        py_cmd="\"$app_dir/.venv/bin/python3\""
    else
        py_cmd="/usr/bin/env python3"
    fi
    exec_line="$py_cmd \"$script_path\""
    if [[ -n "$exec_arg" ]]; then
        exec_line="$exec_line $exec_arg"
    fi

    content="[Desktop Entry]
Version=1.0
Type=Application
Name=$display_name
Comment=$comment
Exec=$exec_line
Path=$app_dir
Icon=$icon_path
Terminal=false
Categories=$categories
StartupWMClass=$wm_class
"
    target="$APP_SHARE_DIR/$desktop_name"
    if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "=== $target ==="
        printf '%s\n' "$content"
    else
        printf '%s' "$content" > "$target"
        chmod +x "$script_path" 2>/dev/null || true
        echo "Installed $target"
    fi
done
