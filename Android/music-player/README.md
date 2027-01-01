# Minimal Music Player (Android)

A zero-chrome, distraction-free, **zero-cover-art** offline music player for Android built with Jetpack Compose and Android's native `MediaPlayer` + `MediaSession` APIs.

## Features

- **Zero Cover Art**: Never extracts, decodes, caches, or displays album art — minimal memory footprint and instant library loads.
- **Minimal Matte Canvas**: Edge-to-edge full-bleed layout with 4 theme modes (**Matte Dark**, **AMOLED**, **Light**, **System**), bundled **Roboto** & **JetBrains Mono** fonts, and adjustable font scaling.
- **Razor-Thin Interactive Progress Bar**: `2dp` flat scrub bar with tap-to-seek and horizontal drag-to-seek inside a comfortable `24dp` touch target.
- **Hideable 4-Column Playlist Table (`H`)**: Pixel-aligned virtualized table (`#`, `Title`, `Artist`, `Duration`) with active track highlight, tap-to-play, and long-press reorder/remove with undo.
- **Offline Sources & Portable Playlists**:
  - Recursive Storage Access Framework (SAF) folder scanning
  - Instant `MediaStore` device music library scan
  - Individual audio file append & `ACTION_VIEW` intent support
  - Local SQLite Saved Playlists Library (search, pin, update, delete + undo)
  - UTF-8 `.m3u` / `.m3u8` import and export
- **Sleep Timer (`T`)**: Preset countdowns (`5m`–`2h`), custom duration (`1`–`480m`), **End of current track** mode, quick `+5m` / `+15m` extend & cancel controls, live countdown indicator, and optional 10-second gentle audio fade-out running safely in the background.
- **Background Playback & System Controls**: `ForegroundService` (`mediaPlayback`) with `MediaSession` lock-screen, Quick Settings, Bluetooth/headset controls, audio focus ducking/pause, and automatic pause on headphone disconnect.
- **Hardware Keyboard Shortcuts**: `Space` (play/pause), `←`/`→` (±5s, `Shift` ±15s), `N`/`P`/`↑`/`↓` (next/prev), `S` (shuffle), `R` (repeat), `H` (hide/show playlist), `T` (sleep timer), `/` or `L` (search queue), `Ctrl+L` (saved playlists), `Ctrl+S` (save playlist), `Ctrl+Shift+D` (cycle theme), `Ctrl+M` (Sans/Mono), `Ctrl+=`/`-`/`0` (font size), plus hardware `KEYCODE_MEDIA_*` keys.

## Building

```bash
./gradlew testDebugUnitTest assembleRelease
```

The release APK is published automatically to **VibeStore** via GitHub Releases (`music-player-android.apk`).
