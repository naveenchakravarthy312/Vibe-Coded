# VibeStore

Unified, zero-chrome personal app store & CLI for **Linux**, **macOS**, **Windows**, and **VS Code** extensions, synced directly from `naveenchakravarthy312/Vibe-Coded` (`catalog.json` + GitHub Releases).

## Features
- **Live Repo Sync & Offline Cache:** Fetches `catalog.json` from GitHub Raw and caches locally to `~/.cache/vibestore/catalog.json`. Supports optional GitHub Personal Access Token (`VIBESTORE_GITHUB_TOKEN` / `GH_TOKEN` / `gh auth token` / Settings) for private repositories.
- **OS-Aware Version Detection:**
  - **Linux:** `dpkg-query` version check + `pkexec apt install -y <deb>`
  - **macOS:** `~/Applications/*.app` `Info.plist` check + clean `.zip`/`.dmg` extraction & `xattr -dr com.apple.quarantine`
  - **Windows:** `%LOCALAPPDATA%\VibeStore\bin\` & manifest tracking + Start Menu shortcut creation
  - **VS Code:** `code --list-extensions --show-versions` + `code --install-extension <.vsix> --force`
- **Strict SHA-256 Verification:** Every artifact checksum is verified before touching the system.
- **Zero-Chrome Desktop Design (`DESKTOP-STYLE.md`):** Matte `#141414` canvas (`Ctrl+Shift+D` light toggle), `24px` margins, frameless toggle (`F11`), `Ctrl+U` **Update All**, inline filter (`Ctrl+F`).

## Usage

### GUI
```bash
python3 vibestore.py
```

### Headless CLI
```bash
python3 vibestore.py --check
python3 vibestore.py --update-all
python3 vibestore.py --install notepad-linux --dry-run
```
