# YT-Downloader (macOS)

Zero-chrome, keyboard-driven desktop companion for macOS focused on copying, renaming, and syncing playlists/folders from your LAN `YT-Downloader-Web` server, with an optional URL bar (`⌘U`) for direct internet downloads via `yt-dlp` + `ffmpeg`.

## Features
- **Server-Copy-First:** Select any playlist or folder on your headless LAN server and press `Return` to copy missing tracks, match existing local files by YouTube ID/title, apply collision-safe two-pass renaming/re-indexing, and optionally prune unlisted files (`Sync`).
- **Optional URL Bar (`⌘U`):** Toggle the URL input anytime to download directly from YouTube / supported sites (still checks your LAN server first before touching the internet).
- **Native macOS Integration:** Stores state in `~/Library/Application Support/YT-Downloader/state.json`, automatically discovers Homebrew `ffmpeg`/`deno`/`node`/`yt-dlp`, and supports macOS browser cookies (`Safari`, `Firefox`, `Zen`, `Chrome`, `Brave`, `Arc`, `Edge`, `Vivaldi`).

## Keyboard Shortcuts
- `Return` — Copy/sync from server or download URL
- `Esc` — Cancel / close panel / hide optional URL bar / quit
- `⌘U` — Toggle optional URL bar
- `⌘R` — Refresh server library list
- `⌘B` — Browse local destination folder
- `⌘O` — Open destination folder in Finder
- `⌘,` — Configure LAN server URL, token & browser cookies
- `⌘⇧B` — Browse `cookies.txt`
- `⌘P` / `⌘N` / `⌘S` — Toggle Playlist / Number tracks / Sync (prune)
- `⌘L` / `⌘K` — Toggle / clear live log console
- `F1` — Toggle inline shortcuts reference

## Manual Run
```bash
brew install ffmpeg   # optional, required only for MP3/FLAC transcoding via URL
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python3 yt_downloader.py
```
