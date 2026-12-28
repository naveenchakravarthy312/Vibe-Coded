# Vibe-Coded

A cross-platform collection of focused productivity, utility, and educational applications built with Kotlin, Python, TypeScript, and web technologies.

The repository emphasizes minimalist interfaces, keyboard-first workflows, local-first data, and consistent dark/light styling across Android, Linux, macOS, Windows, and Visual Studio Code.

## Projects

### Android

| Project | Description |
| --- | --- |
| [`deskterm`](Android/deskterm) | SSH terminal client with host and snippet management, an ANSI terminal parser, Room storage, themes, and a keyboard accessory bar. |
| [`fx-991de-x`](Android/fx-991de-x) | Casio ClassWiz-inspired scientific calculator with natural math rendering, specialized modes, statistics, and symbolic evaluation. |
| [`music-player`](Android/music-player) | Zero-chrome, zero-cover-art offline music player with a hideable 4-column playlist table, saved playlists, `.m3u8` export/import, background `MediaSession` controls, and hardware keyboard shortcuts. |
| [`omnicalc`](Android/omnicalc) | Calculator and unit converter with calculation history, Room persistence, and customizable themes. |
| [`rally-timer`](Android/rally-timer) | WRC 7 stage timing app with sticky sessions, leaderboards, JSON/CSV export, and zero-touch LAN PC Auto-Sync receiver (pairs with [`Cross-Platform/Rally-Sync`](Cross-Platform/Rally-Sync)). |
| [`scratchpad`](Android/scratchpad) | Distraction-free text editor with find/replace, saved notes, keyboard checklists, themes, Room storage, and file import/export. |
| [`vibehabits`](Android/vibehabits) | Habit tracker with streaks, completion history, habit details, themes, Room storage, and JSON export/import. |
| [`vibestore`](Android/vibestore) | Zero-chrome Android micro-store for installing and updating Vibe-Coded APKs via PackageInstaller or Shizuku. |
| [`yt-downloader`](Android/yt-downloader) | LAN server-first YouTube / playlist downloader and auto-sync companion for Android. |

All Android apps are Jetpack Compose projects with Gradle wrapper files and built APK artifacts in their project directories.

### Linux

| Project | Description |
| --- | --- |
| [`Auto-Clicker`](Linux/Auto-Clicker) | Desktop automation utility for configuring and running repeated pointer actions. |
| [`MegaPad`](Linux/MegaPad) | Minimal large text-pad-style desktop editor with a zero-chrome interface. |
| [`Music-Player`](Linux/Music-Player) | Minimal local music player with desktop launcher support. |
| [`Notepad`](Linux/Notepad) | Keyboard-driven ephemeral scratchpad with find/replace, themes, timestamps, and copy-all controls. |
| [`OmniCalc`](Linux/OmniCalc) | Lightweight desktop calculator and utility. |
| [`VibeMail`](Linux/VibeMail) | Zero-chrome Linux desktop email client with IMAP/SMTP, SQLite FTS5 search, KDE KWallet integration, and inline compose/reader views. |
| [`VibeWatch`](Linux/VibeWatch) | Activity monitoring and dashboard with a background daemon, core tracking library, setup utility, import support, and tests. |
| [`YT-Downloader`](Linux/YT-Downloader) | YouTube download utility with desktop launcher and dependency instructions. |

### macOS

| Project | Description |
| --- | --- |
| [`Music-Player`](MacOS/Music-Player) | Native-style macOS application bundle and source for a minimal local music player. |
| [`Notepad`](MacOS/Notepad) | macOS application bundle and command launcher for the Scratchpad editor. |
| [`OmniCalc`](MacOS/OmniCalc) | macOS application bundle and command launcher for OmniCalc. |

The macOS projects include both source scripts and prebuilt `.app` bundles where available.

### Windows

| Project | Description |
| --- | --- |
| [`WinFix`](Windows/WinFix) | Windows maintenance and repair utility with quick fixes, system tweaks, app installation, administrator shortcuts, live logs, and a portable build workflow. |

WinFix combines a Python/PySide-style backend with a React and TypeScript interface and includes portable packaging scripts.

### Cross-Platform

| Project | Description |
| --- | --- |
| [`VibeStore`](Cross-Platform/VibeStore) | Unified zero-chrome personal app store GUI & CLI for Vibe-Coded applications across Linux, macOS, and Windows. |
| [`Rally-Sync`](Cross-Platform/Rally-Sync) | Zero-touch 1080p WRC 7 stage OCR auto-logger & Wi-Fi sync companion for Android [`rally-timer`](Android/rally-timer) on Linux and Windows. |

### Developer Tooling

| Project | Description |
| --- | --- |
| [`tigerjython-companion`](tigerjython-companion) | Visual Studio Code extension for running TigerJython scripts, portable runtime discovery, IntelliSense stubs, diagnostics, and TigerJython-specific syntax support. |

## Design Guidelines

- [`ANDROID-STYLE.md`](ANDROID-STYLE.md) defines the shared Jetpack Compose color, typography, theme, inset, layout, sheet, and storage conventions used by Android apps.
- [`DESKTOP-STYLE.md`](DESKTOP-STYLE.md) defines the shared zero-chrome, keyboard-first, palette, font, window, shortcut, and Linux integration conventions used by desktop apps.

## Technology

- **Kotlin:** Android applications built primarily with Jetpack Compose.
- **Python:** Linux and macOS desktop utilities, Windows maintenance tools, and activity monitoring.
- **TypeScript / React:** WinFix's interface and the TigerJython VS Code extension.
- **Shell / Batch:** Packaging and installation helpers.
- **HTML / CSS:** Desktop and portable UI assets.

## Language Composition

- Kotlin — 46.6%
- Python — 44.1%
- TypeScript — 9%
- Shell — 0.2%
- Batchfile — 0.1%
- HTML — less than 0.1%

## Getting Started

Projects are maintained independently. Use the instructions in each project directory for its dependencies and launch method.

### Android

Open an application directory such as `Android/scratchpad` or `Android/fx-991de-x` in Android Studio. Sync the Gradle project, select an emulator or physical device, and run the app module. Prebuilt `.apk` files are included in some Android project directories.

```bash
cd Android/scratchpad
./gradlew assembleDebug
```

### Linux

Most Linux utilities are standalone Python programs. Check the project's `README.md` and `requirements.txt`, then create a virtual environment when needed.

```bash
cd Linux/OmniCalc
python3 -m venv .venv
source .venv/bin/bin 2>/dev/null || source .venv/bin/activate
python3 omnicalc.py
```

Some directories also include desktop launcher (`.desktop`) files and icons.

### macOS

Use the included `.app` bundle or `.command` launcher when available. Source-based projects can also be run through Python after installing their requirements.

```bash
cd MacOS/OmniCalc
python3 omnicalc.py
```

### Windows

WinFix includes Python and portable build instructions.

```powershell
cd Windows\WinFix
py -m pip install -r requirements.txt
py main.py
```

Use `build_portable.bat` to generate its portable package.

### TigerJython Companion

```bash
cd tigerjython-companion
chmod +x build_and_install.sh
./build_and_install.sh
```

The script builds the TypeScript extension, runs tests, and prepares a local `.vsix` package.

## Repository Structure

```text
Vibe-Coded/
├── Android/                 # Jetpack Compose Android applications
├── Linux/                   # Python desktop applications and utilities
├── MacOS/                   # macOS apps, bundles, launchers, and sources
├── Windows/                 # Windows maintenance tools
├── tigerjython-companion/   # TigerJython Visual Studio Code extension
├── ANDROID-STYLE.md         # Android design specification
├── DESKTOP-STYLE.md         # Desktop design specification
└── README.md
```

## Contributing

Keep changes scoped to the application or shared specification you are modifying.

1. Use the existing project structure and build system.
2. Follow [`ANDROID-STYLE.md`](ANDROID-STYLE.md) for Android UI work.
3. Follow [`DESKTOP-STYLE.md`](DESKTOP-STYLE.md) for desktop UI work.
4. Avoid committing local IDE, virtual environment, cache, build, or secret files.
5. Test on the intended platform and document new dependencies.

## License

No repository-wide license is currently specified. Individual projects may contain their own license files. Check the relevant project and the repository owner before redistributing or modifying any application.
