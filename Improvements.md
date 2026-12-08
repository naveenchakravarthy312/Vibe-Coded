# Vibe-Coding Repository Audit — Bugs, Optimizations & Improvements

Comprehensive code, architecture, security, and performance audit across **all 20 projects and subfolders** in the `Vibe-Coding` monorepo, spanning **Android**, **Linux**, **macOS**, **Windows**, and **VS Code (Cross-Platform)**.

---

## Table of Contents

1. [Executive Overview](#executive-overview)
2. [Repository-Wide & Cross-Platform Hygiene](#1-repository-wide--cross-platform-hygiene)
3. [Android Applications (6 Apps)](#2-android-applications-6-apps)
   - [Shared Android Build & Configuration Findings](#20-shared-android-build--configuration-findings)
   - [2.1 `Android/deskterm`](#21-androiddeskterm)
   - [2.2 `Android/fx-991de-x`](#22-androidfx-991de-x)
   - [2.3 `Android/omnicalc`](#23-androidomnicalc)
   - [2.4 `Android/rally-timer`](#24-androidrally-timer)
   - [2.5 `Android/scratchpad`](#25-androidscratchpad)
   - [2.6 `Android/vibehabits`](#26-androidvibehabits)
4. [Linux Applications (8 Apps)](#3-linux-applications-8-apps)
   - [3.1 `Linux/Auto-Clicker`](#31-linuxauto-clicker)
   - [3.2 `Linux/MegaPad`](#32-linuxmegapad)
   - [3.3 `Linux/Music-Player`](#33-linuxmusic-player)
   - [3.4 `Linux/Notepad` (Scratchpad & `scratchpad-editor`)](#34-linuxnotepad-scratchpad--scratchpad-editor)
   - [3.5 `Linux/OmniCalc`](#35-linuxomnicalc)
   - [3.6 `Linux/VibeRoutines`](#36-linuxviberoutines)
   - [3.7 `Linux/VibeWatch`](#37-linuxvibewatch)
   - [3.8 `Linux/YT-Downloader`](#38-linuxyt-downloader)
5. [macOS Applications (3 Apps)](#4-macos-applications-3-apps)
   - [Shared macOS `.app` Bundle & Cocoa Findings](#40-shared-macos-app-bundle--cocoa-findings)
   - [4.1 `MacOS/Music-Player`](#41-macosmusic-player)
   - [4.2 `MacOS/Notepad` (Scratchpad)](#42-macosnotepad-scratchpad)
   - [4.3 `MacOS/OmniCalc`](#43-macosomnicalc)
6. [Windows Applications (2 Apps)](#5-windows-applications-2-apps)
   - [5.1 `Windows/Notepad` (Scratchpad)](#51-windowsnotepad-scratchpad)
   - [5.2 `Windows/WinFix`](#52-windowswinfix)
7. [Cross-Platform / VS Code Extension (1 Project)](#6-cross-platform--vs-code-extension-1-project)
   - [6.1 `tigerjython-companion`](#61-tigerjython-companion)

---

## Executive Overview

| Platform | Project Folder | Tech Stack | Top-Priority Findings |
| :--- | :--- | :--- | :--- |
| **Android** | `Android/deskterm` | Kotlin, Compose, JSch, Room | Unconditional `StrictHostKeyChecking="no"` (MITM risk); plaintext SSH secrets in Room; missing `CSI H`/`CSI f` cursor ANSI codes; $O(N)$ full-buffer snapshot & regex re-parse per SSH chunk. |
| **Android** | `Android/fx-991de-x` | Kotlin, Compose, DataStore | Matrix `DEFINE_DIM` skips column selection (cannot create $3\times 3$ or $4\times 4$ matrices via keypad); recursive 60fps `rememberInfiniteTransition` per AST node; dead loop in `Rational.simplifySquareRoot`; missing `gradlew`. |
| **Android** | `Android/omnicalc` | Kotlin, Compose, Room | `onBackspace().trimEnd()` breaks operator token spacing; `tan(90°)` returns `1.633E16` instead of `Undefined`; in-memory history search instead of SQL `LIKE`. |
| **Android** | `Android/rally-timer` | Kotlin, Compose, Room | Quick/Full car pickers truncate 10 cars to `.take(6)` and fail to update `carClass`; CSV export allows newline/quote injection and writes raw epoch ms; async JSON import returns success before DB insert completes. |
| **Android** | `Android/scratchpad` | Kotlin, Compose, Room | Screen rotation re-runs `ACTION_SEND` intent and wipes user edits; active note ID/title lost on restart; un-debounced `SharedPreferences` writes and full-text word/regex scans on every keystroke. |
| **Android** | `Android/vibehabits` | Kotlin, Compose, Room | StateFlow mutation side-effect inside `combine` lambda; category filter stuck when deleting last habit; eager full-DB JSON serialization on every habit toggle; `LocalDate.now()` stale across midnight. |
| **Linux** | `Linux/Auto-Clicker` | Python, PyQt6, evdev/uinput/X11 | Click counter increments even when `backend` is `None` or `"none"`; hardcoded workspace path in `.desktop`; unguarded X11 `ctypes` error handler. |
| **Linux** | `Linux/MegaPad` | Python, PyQt6 | Unsaved-changes prompt unconditionally quits the app on `New`/`Open`; file drag-and-drop silently overwrites unsaved edits; undo stack retains old multi-million-word files in RAM; `ru_maxrss` reports peak RSS instead of current RSS. |
| **Linux** | `Linux/Music-Player` | Python, PyQt6, Multimedia, mutagen | `SavedPlaylistsView` rows ignore mouse clicks; M3U export drops cached artist/title/duration metadata; full `session_tracks` JSON rewritten to SQLite on every volume/mute step; cached font family never re-validated. |
| **Linux** | `Linux/Notepad` | Python, PyQt6, SQLite, Unix socket | Hardcoded `.venv` shebang; daemon mode blocks normal CLI callers until the window closes; multiple daemon windows clobber single `draft_text` key; `scratchpad-editor` delegates `--version`/`--help` to `nano`. |
| **Linux** | `Linux/OmniCalc` | Python, PyQt6, SQLite | `splitlines()` vs `QTextDocument` block-index mismatch misaligns inline `= result` on `\f`/`\v`/`\x85`; `Ctrl+D` shortcut collision; multi-word units (`fl oz`, `imp gal`) fail regex; wrapped lines hide results. |
| **Linux** | `Linux/VibeRoutines` | Python, PyQt6, systemd, D-Bus | Unreaped `Popen` child processes create zombies; KDE Wayland `GetSessionIdleTime` returns `NotSupported` so idle triggers never fire; `23:59` end-time has 1-minute blind spot & `start==end` fires all day; UI destroys/rebuilds cards every 2s. |
| **Linux** | `Linux/VibeWatch` | Python, PyQt6, asyncio, Wayland/D-Bus | Blocking subprocesses inside `asyncio` poll loop; `read_daemon_status` skips PID liveness check; `ActivityDatabase` reconnects + re-runs `PRAGMA` every 2s; dashboard rebuilds all widgets every 5s; unquoted paths in `setup.py`. |
| **Linux** | `Linux/YT-Downloader` | Python, PyQt6, yt-dlp, FFmpeg | Sync Mode permanently deletes unmatched local audio files without confirmation/dry-run; `_last_filename` points to deleted pre-transcode file; window-wide `Enter` shortcut hijacks button focus; hardcoded author path. |
| **macOS** | `MacOS/Music-Player` | Python, PyQt6, ctypes ObjC/CoreGraphics | `CGEventTap` never re-enables on `kCGEventTapDisabledByTimeout` after sleep; `update_now_playing` leaks autoreleased ObjC dicts outside `NSAutoreleasePool`; M3U export drops cached metadata; non-relocatable `.app` bundle. |
| **macOS** | `MacOS/Notepad` | Python, PyQt6, SQLite | Daemon fast-path exits before `QApplication` starts, dropping Finder `QFileOpenEvent` (`Open With`); `$TMPDIR` socket path risks exceeding macOS 104-byte `AF_UNIX` limit; missing manual frameless resize fallback on Cocoa. |
| **macOS** | `MacOS/OmniCalc` | Python, PyQt6, SQLite | Unmodified copy of Linux `omnicalc.py`: missing `AA_DontUseNativeMenuBar`, trackpad pinch-zoom, `QFileOpenEvent`, Cocoa manual frameless drag/resize, `Cmd` labels, and `CFBundleIconFile`/`icon.png` in `OmniCalc.app`. |
| **Windows** | `Windows/Notepad` | Python, PyQt6, ctypes DWM, TCP daemon | `os.execv` on Windows spawns detached child & exits parent immediately, breaking `git commit` (`$EDITOR`); infinite `recv()` hang if stale port is reused; multi-window `draft_text` clobbering. |
| **Windows** | `Windows/WinFix` | Python, PyQt6, React/TS/Vite | **Zip Slip** path traversal in `core/apps_manager.py`; `%TEMP%` cleaner deletes WinFix's own active PyInstaller `_MEIPASS` folder; apostrophe path injection in elevated PowerShell wrapper; 3 drifting implementations in one folder. |
| **VS Code** | `tigerjython-companion` | TypeScript, Node.js, Python AST | `isTigerJythonDocument` & `repeat` preprocessor match inside strings/docstrings; `&` prefix breaks Git Bash on Windows; Python 3 `ast.parse` flags valid Jython 2 `print` statements as `SyntaxError`; sync `D:\–Z:\` & `java -version` block Extension Host. |

---

## 1. Repository-Wide & Cross-Platform Hygiene

### Bugs & Portability Blockers
1. **Hardcoded Machine-Specific Absolute Paths (`/mnt/BA5EF38D5EF340A5/...`)**:
   - `Linux/Notepad/ephemeral_pad.py` (line 1): Shebang is hardcoded to `#!/mnt/BA5EF38D5EF340A5/Antigravity/Vibe-Coding/Linux/Notepad/.venv/bin/python3`, causing `./ephemeral_pad.py` to fail with `bad interpreter` on any other machine or directory layout. Replace with `#!/usr/bin/env python3` (lines 131–137 already auto-re-exec `.venv/bin/python3`).
   - `Linux/Auto-Clicker/AutoClicker.desktop`, `Linux/MegaPad/MegaPad.desktop`, `Linux/Music-Player/minimal-music-player.desktop`, `Linux/OmniCalc/OmniCalc.desktop`, `Linux/YT-Downloader/YTDownloader.desktop`, and `Linux/Notepad/scratchpad-editor`: Hardcode `/mnt/BA5EF38D5EF340A5/Antigravity/Vibe-Coding/...` in `Exec=`, `Icon=`, and wrapper variables. Provide an `install.sh` (like `Linux/VibeWatch/setup.py`) that renders `.desktop` files dynamically from `$(cd "$(dirname "$0")" && pwd)`.
   - `Linux/YT-Downloader/yt_downloader.py` (line 132): `DEFAULT_DESTINATION = "/mnt/BA5EF38D5EF340A5/Media/Music/"` points to the author's local partition instead of `QStandardPaths.writableLocation(MusicLocation)` / `Path.home() / "Music"`.
   - `Android/*/local.properties`: Hardcodes `sdk.dir=/mnt/BA5EF38D5EF340A5/Android-Studio` and should be untracked.
2. **Fragile Cross-Folder Font Path Coupling**:
   - `Linux/Notepad/ephemeral_pad.py` (line 443), `MacOS/Notepad/ephemeral_pad.py` (line 454), `Windows/Notepad/ephemeral_pad.py` (line 536), `Linux/OmniCalc/omnicalc.py`, and `MacOS/OmniCalc/omnicalc.py` reach across the monorepo into `APP_DIR.parent.parent / "Android" / "scratchpad" / "app" / "src" / "main" / "res" / "font"`. If any desktop app folder is distributed standalone, bundled `.ttf` discovery silently fails because no local `fonts/` subfolder exists.

### Repository Cleanliness & Documentation Improvements
1. **Add a Root `.gitignore` & Remove Committed Build/OS Junk**:
   - `.DS_Store` files exist at `./.DS_Store`, `Linux/.DS_Store`, and `MacOS/.DS_Store`.
   - `__pycache__/` bytecode folders are present in `Linux/*`, `MacOS/Music-Player`, `MacOS/Notepad`, and `Windows/Notepad`.
   - Redundant 882 KB archive `Linux/VibeWatch.zip` duplicates `Linux/VibeWatch/`.
   - Compiled binaries & dependency trees are present in the working tree: `Android/fx-991de-x/fx-991de-x.apk`, `Android/fx-991de-x/build/`, `Android/fx-991de-x/debug.keystore`, `Android/.idea/`, `Windows/WinFix/dist/WinFix.exe`, `tigerjython-companion/node_modules/`, `tigerjython-companion/out/`, and `tigerjython-companion/tigerjython-companion-1.0.0.vsix`.
2. **Remove Leftover AI Studio Export Artifacts**:
   - All 6 Android apps (`deskterm`, `fx-991de-x`, `omnicalc`, `rally-timer`, `scratchpad`, `vibehabits`) and `Windows/WinFix` contain unused web-export `metadata.json` and `public/assets/aistudio/*` files.
3. **Update Outdated Root `README.md`**:
   - Missing 5 projects from the directory map and platform tables: `Android/fx-991de-x`, `Linux/VibeRoutines`, `Linux/VibeWatch`, `Windows/Notepad`, and `tigerjython-companion`.
   - Omits **TypeScript / React** (`tigerjython-companion` and `Windows/WinFix`) from the Language Composition breakdown.
4. **Deduplicate Shared Core Engines Across Desktop Platforms**:
   - `ephemeral_pad.py` (~2,400 lines × 3 OSes), `omnicalc.py` (2,738 lines × 2 OSes), and `music_player.py` (~4,650 lines × 2 OSes) duplicate 90%+ of their SQLite repositories, parsers, and Qt widgets. Fixes applied to `MacOS/Notepad` and `Windows/Notepad` (such as non-blocking daemon client sockets) did not propagate back to `Linux/Notepad`, and `MacOS/OmniCalc` never received macOS adaptations at all.

---

## 2. Android Applications (6 Apps)

### 2.0 Shared Android Build & Configuration Findings
Applies across `deskterm`, `fx-991de-x`, `omnicalc`, `rally-timer`, `scratchpad`, and `vibehabits`:
- **Release Builds Disable R8 Shrinking & Obfuscation**: Every `app/build.gradle.kts` sets `isMinifyEnabled = false` (and omits `isShrinkResources = true`) in `buildTypes.release`, shipping unshrunk Jetpack Compose + Material Icons Extended (`androidx.compose.material.icons.extended`) binaries that add tens of megabytes to APK size and degrade cold-start DEX loading.
- **Generic Package Namespace & AI Studio Application IDs**: All 6 projects use `namespace = "com.example"`, `@style/Theme.MyApplication`, boilerplate `ExampleUnitTest.kt` / `ExampleInstrumentedTest.kt`, and random AI Studio suffixes in `applicationId` (e.g., `com.aistudio.deskterm.qrvm`, `com.aistudio.fx991dex.k7m4qr`).
- **Unused Gradle Plugins & Commented Dependency Bloat**: `fx-991de-x`, `omnicalc`, `rally-timer`, and `vibehabits` apply `libs.plugins.google.services` and `libs.plugins.secrets` without using Firebase or `.env` secrets, slowing Gradle configuration, and keep 20–30 lines of commented-out CameraX/Firebase/Retrofit/Moshi dependencies.
- **Bleeding-Edge Gradle Daemon Toolchain Pin**: `gradle/gradle-daemon-jvm.properties` pins `toolchainVersion=25` (JDK 25), which fails out-of-the-box on standard Android Studio installations bundling JBR 21 unless JDK 25 is installed or auto-provisioned.

---

### 2.1 `Android/deskterm`

#### Bugs
1. **Critical Security — Unconditional SSH `StrictHostKeyChecking = "no"`** (`SshClientManager.kt`, lines 81 & 232):
   - Both interactive SSH sessions and connection tests disable host key verification completely, exposing passwords, private keys, and shell sessions to trivial Man-in-the-Middle (MITM) interception on untrusted Wi-Fi networks. Implement Trust-On-First-Use (TOFU) backed by an app-private `known_hosts` file with a fingerprint confirmation dialog when a host key changes.
2. **Critical Security — Plaintext Passwords & Private Keys in Unencrypted Room DB** (`AppDatabase.kt` / `ConnectionProfile` entity):
   - SSH passwords, private key PEMs, and passphrases are stored in cleartext SQLite (`deskterm.db`) with `android:allowBackup="true"` in `AndroidManifest.xml`. Encrypt sensitive fields with Android Keystore (`Cipher` AES-GCM) and exclude the database or sensitive prefs in `backup_rules.xml` / `data_extraction_rules.xml`.
3. **Missing Core VT100/ANSI Cursor Positioning Sequences** (`TerminalBuffer.kt`, `handleCsiSequence`, lines 227–358):
   - `CSI H` and `CSI f` (`CUP` / `HVP` absolute cursor home/row-col positioning, e.g. `\u001b[H\u001b[2J` emitted by `clear`, `top`, `htop`, `nano`), `CSI d` (`VPA`), and `CSI J` mode `1` (erase from start of screen to cursor) are unhandled. Running `clear` erases lines via `2J` without homing the cursor when `H` arrives!
4. **Incorrect UTF-8 Received Byte Telemetry** (`SshClientManager.kt`, line 175):
   - `startReader` reads decoded UTF-16 `Char`s from `InputStreamReader(channelStream, Charsets.UTF_8)` and adds `count` (`Char` count) to `bytesReceived`, undercounting multi-byte UTF-8 box-drawing characters, CJK text, and emojis by 2×–3×. Count raw bytes on a counting `InputStream` wrapper instead.
5. **Soft Keyboard Covers Terminal Input Area** (`AndroidManifest.xml`, lines 16–25):
   - `.MainActivity` omits `android:windowSoftInputMode="adjustResize"` (and Compose root lacks `imePadding()`), causing the software keyboard to obscure the bottom terminal prompt lines.
6. **SSH Socket Dropped When Backgrounded**:
   - Active SSH sessions run purely inside `viewModelScope` without a `connectedDevice` / `specialUse` Foreground Service, so Android aggressively suspends or kills active SSH connections shortly after switching apps.

#### Optimizations
1. **$O(N)$ Full-Buffer Snapshot + Regex ANSI Parse on Every Network Read** (`TerminalBuffer.kt` line 46, `TerminalCanvas.kt`, `AnsiTerminalParser.kt`):
   - Every incoming SSH chunk acquires `@Synchronized`, rebuilds a single concatenated `String` across all 1,500 scrollback lines (`buildSnapshot()`), emits it to UI state, and re-runs regex `AnsiTerminalParser.parse()` + Compose `Text(annotatedOutput)` layout across the entire 1,500-line document inside a non-virtualized `Column(Modifier.verticalScroll(...))`.
   - **Fix**: Store pre-styled immutable `TerminalLine` objects per row (updating only dirty rows in `TerminalBuffer`) and render via a virtualized `LazyColumn` so only the ~35 visible lines are composed and laid out.

#### Other Improvements
- Add SFTP/SCP file upload/download or terminal selection copy-on-long-press, port-forwarding (`-L`/`-R`) configuration, and SSH keepalive (`session.setServerAliveInterval(30_000)`).

---

### 2.2 `Android/fx-991de-x`

#### Bugs
1. **Cannot Configure Matrix Column Count via Keypad** (`SpecializedModeHandler.kt`, lines 99–128):
   - In `MatrixSubView.DEFINE_DIM`, pressing a digit `1..4` sets `editRows = num` and immediately transitions `subView = MatrixSubView.DEFINE_EDIT` using `ms.editCols` (default `2`), completely skipping column count entry! Users using the ClassWiz hardware keypad can only ever create $N \times 2$ matrices, causing `Det(MatA)` and `MatA⁻¹` to fail with `Dimension FEHLER` for 3-row and 4-row matrices. Add a two-step dimension state (`DEFINE_ROWS` $\to$ `DEFINE_COLS`).
2. **System Bar Icons Hardcoded to Dark Style Regardless of Theme** (`MainActivity.kt`, lines 29–32):
   - `enableEdgeToEdge` hardcodes `SystemBarStyle.dark(TRANSPARENT)` (light/white icons), making status bar clock/battery icons low-contrast or invisible when switching to a bright theme (`CLASSIC_LCD` / light). Update `enableEdgeToEdge` dynamically when `state.themeMode` changes.
3. **`BaseNEngine` Silently Ignores Trailing Invalid Tokens** (`ModeEngines.kt`, lines 29–33):
   - `BaseNEngine.evaluate` calls `parser.parseOr()` without verifying `!parser.hasMore()`. Inputs like `10 ) 5` or `101 11` return `10` / `101` instead of throwing `"Syntax FEHLER"`.
4. **`VectorEngine.crossProduct` Silently Accepts 2D or Mismatched Vectors** (`ModeEngines.kt`, lines 249–257):
   - `crossProduct` uses `getOrElse(2) { 0.0 }` without checking `a.size != b.size`, silently promoting 2D×3D vectors instead of raising `Dimension FEHLER` when dimensions mismatch.
5. **Dead `"▸"` Unit-Conversion Branch in `MathEvaluator`** (`MathEvaluator.kt`, lines 196–203):
   - Checks `n.text == "▸"` and searches `ScientificCatalog.conversions` for `it.label == "▸"`, which never matches because conversion tokens carry full labels like `"in ▸ cm"` (handled at lines 206–211).
6. **Missing Gradle Wrapper Binaries & Tracked Signing/APK Artifacts**:
   - Missing `gradlew`, `gradlew.bat`, and `gradle/wrapper/gradle-wrapper.jar` (only `gradle-wrapper.properties` is present, breaking CLI `./gradlew test`).
   - Tracks `fx-991de-x.apk`, `debug.keystore`, `build/reports/*`, and unused `res/drawable/fx991_launcher_icon_1795336123089.jpg`.

#### Optimizations
1. **Recursive 60fps `rememberInfiniteTransition` Created per AST Sub-Sequence** (`NaturalMathRenderer.kt`, lines 49–58):
   - `NaturalMathSequenceView` unconditionally creates an infinite 520ms alpha animation (`lcd_cursor_blink`) even when `isCursorHere == false`. Because `NaturalMathSequenceView` recurses into every fraction numerator/denominator, exponent, root, integral bound, and matrix cell, a single expression spawns 10–20 concurrent 60fps animations and recomposes the entire math tree every frame!
   - **Fix**: Hoist a single `cursorAlpha` animation to `CalculatorDisplay` (or only instantiate `rememberInfiniteTransition` inside `BlinkingCursorBar` when focused).
2. **Redundant Trial-Division Factorization in `Rational.simplifySquareRoot`** (`Rational.kt`, lines 173–195):
   - `simplifySquareRoot(n)` executes a full `BigInteger` trial-division loop up to `100_000` (lines 178–192), discards `outside` and `remaining`, and immediately calls `return exactSquareFactor(n)` (lines 197–237), doing double `BigInteger` division work on every radical evaluation. Delete lines 175–193 and delegate directly to `exactSquareFactor(n)`.

#### Other Improvements
- Persist calculation history and user variables (`A`–`F`, `X`, `Y`, `M`, `Ans`) in `CalculatorSettingsStore` so rotating/restarting the app preserves active work like physical Casio ClassWiz non-volatile memory.
- Add optional subtle haptic feedback (`HapticFeedbackType.KeyboardTap`) on ClassWiz keypad presses.

---

### 2.3 `Android/omnicalc`

#### Bugs
1. **`onBackspace()` Strips Operator Trailing Space and Corrupts Token Editing** (`CalculatorViewModel.kt`, line 266):
   - Binary operators are inserted as 3-character padded tokens (`" + "`, `" − "`, `" × "`, `" ÷ "`). When deleting a digit after an operator (`"5 + 2"`), `.dropLast(1).trimEnd()` strips the trailing space too, leaving `"5 +"`. Typing `3` next produces `"5 +3"`, and pressing Backspace again deletes `+` character-by-character instead of removing `" + "` atomically. Remove `.trimEnd()` when dropping a single non-space character.
2. **`tan(90°)` / `tan(270°)` Returns `1.6331239E16` Instead of `Undefined`** (`CalculatorEngine.kt`, lines 238–240):
   - `Math.toRadians(90.0)` is not exact $\pi/2$ in IEEE-754 float64, so `tan(rad)` returns $1.633\times 10^{16}$ instead of throwing `ArithmeticException("Undefined")` when `abs(cos(rad)) < 1e-12` (compare `fx-991de-x`'s `MathEvaluator.kt` line 962, which handles this properly).
3. **`memoryRecall()` Missing `'%'` Implicit Multiplication Check** (`CalculatorViewModel.kt`, line 332):
   - Unlike `onDigit()` and `recallResult()`, `memoryRecall()` checks `last.isDigit() || last == ')' || last == '!'` but omits `last == '%'`, so recalling `M=5` after `50%` produces `"50%5"` instead of `"50% × 5"`.
4. **`recallResult()` Injects Non-Numeric Error Text** (`CalculatorViewModel.kt`, line 660):
   - If a history or converter item contains `"Undefined"` or `"-Infinity"`, `takeWhile` either injects `"-" ` (from `"-Infinity"`) or empty string into `_expression`. Guard against non-numeric strings before appending.

#### Optimizations
1. **Full-Table In-Memory History Filtering** (`CalculatorViewModel.kt` / `CalculationDao.kt`):
   - All saved calculations are loaded from Room into memory and filtered in Kotlin via `.contains(query, ignoreCase = true)`. Move search filtering into a parameterized SQL `WHERE expression LIKE '%' || :query || '%' OR result LIKE '%' || :query || '%'` Room query with a `LIMIT`.

#### Other Improvements
- Persist `memoryValue` (`M`), `angleMode` (`DEG`/`RAD`), and converter unit selections in `DataStore` / `SharedPreferences` across restarts.

---

### 2.4 `Android/rally-timer`

#### Bugs
1. **Car Picker Truncates 40% of Preset Cars & Leaves `carClass` Stale** (`RecordTimeSheet.kt` line 725 & `QuickRecordCard.kt` line 557):
   - Both car chip selectors flatten `RallyPresets.CAR_CLASSES` (10 cars across 5 classes) and slice `.take(6)`, permanently hiding 4 preset cars (`Peugeot 208 T16 R5`, `Ford Fiesta R2`, `Classic 4WD Turbo`, `Rally Spec 4WD`).
   - Selecting a car chip updates `carName` **without** updating `carClass` to its matching class from `RallyPresets.CAR_CLASSES`, causing WRC 2 / Historic cars to be saved under `WRC (Premier)` or `Class 1`.
2. **CSV Export Broken by Newlines/Quotes & Raw Epoch Timestamps** (`WrcViewModel.kt`, lines 488–489):
   - `exportRecordsToCsv()` wraps `"${r.notes.replace("\"", "\"\"")}"` without normalizing `\r`/`\n` or escaping quotes in `stageName`/`carName`, and writes raw epoch milliseconds (`${r.recordedAt}`) into the `Date` column instead of formatted ISO-8601 (`Instant.ofEpochMilli(r.recordedAt).toString()`).
3. **Async Race in `importRecordsFromJson()`** (`WrcViewModel.kt`, lines 519–522):
   - Launches `viewModelScope.launch { repository.insertAll(list) }` and **immediately returns** `Pair(true, "Successfully imported ${list.size} records")` synchronously before the database transaction runs—reporting success even if `insertAll` fails or is cancelled. Make `importRecordsFromJson` `suspend` or emit completion via UI state/snackbar inside the coroutine.

#### Optimizations
1. **Repeated Stage/Leaderboard Grouping & Sorting During Recomposition**:
   - Memoize per-stage personal bests, delta calculations, and filtered leaderboards inside `WrcViewModel` via `combine(...).stateIn(...)` on `Dispatchers.Default` rather than recomputing list sorts during Compose UI passes.

#### Other Improvements
- Add split/sector timing support and swipe-to-delete with Undo snackbar on recorded stage times.

---

### 2.5 `Android/scratchpad`

#### Bugs
1. **Screen Rotation Overwrites User Edits After `ACTION_SEND` Share** (`MainActivity.kt`, line 27):
   - `onCreate` invokes `handleIncomingIntent(intent)` unconditionally even when `savedInstanceState != null`. If a user shares text into Scratchpad, edits it for 10 minutes, and rotates their phone, `MainActivity` re-processes the original `ACTION_SEND` intent and overwrites their edits! Only call `handleIncomingIntent(intent)` when `savedInstanceState == null` (and inside `onNewIntent`).
2. **Active Note Identity Lost Across Process Death / App Restart** (`ScratchpadViewModel.kt`):
   - `SharedPreferences` only persists `draft_text`, discarding `activeNoteId`, `activeNoteTitle`, and `isModified`. After Android reclaims the backgrounded app, pressing Save creates a **duplicate** note in Room instead of updating the open note.

#### Optimizations
1. **Uncached $O(N)$ `wordCount` / `lineCount` Getters on `ScratchpadUiState`** (`ScratchpadUiState.kt`, lines 32–55):
   - `wordCount` and `lineCount` are computed properties that scan every character of `text` on each property read (`ScratchpadTopBar` + `saveCurrentNote`), running multiple full-buffer scans per keystroke. Compute once when `text` updates (or debounce for large notes).
2. **Un-Debounced `SharedPreferences` Serialization & Main-Thread Regex Find on Every Keystroke** (`ScratchpadViewModel.kt`):
   - Every keystroke writes the full document string to `prefs.edit().putString("draft_text", ...)` and synchronously runs `Regex.findAll(text).toList()` on the main thread when Find is open. Debounce draft writes (`500ms`) and move regex matching onto `Dispatchers.Default` via `collectLatest`.
3. **Redundant Font Weight Loading**:
   - `res/font` bundles 14 `.ttf` files (`jetbrains_mono_*` and `roboto_*`), several weights of which are unused in `Type.kt`.

#### Other Improvements
- Add Undo/Redo history stack (or migrate editor state to `TextFieldState` in Compose Foundation, which provides native undo/redo).

---

### 2.6 `Android/vibehabits`

#### Bugs
1. **State Mutation Side-Effect Inside `combine` + Stuck Category Filter** (`HabitViewModel.kt`, lines 54–56):
   - Inside the `filteredHabits` `combine` transform lambda, `_selectedCategoryFilter.value = null` is mutated directly as a side-effect, and is guarded by `if (category != null && allHabits.isNotEmpty() && ...)`. When the user deletes the **last remaining habit** in a filtered category (making `allHabits` empty), the filter stays stuck on the deleted category instead of resetting to `"All"`. Derive the effective filter cleanly without mutating StateFlows inside `combine`.
2. **Stale `LocalDate.now()` Across Midnight** (`HabitsScreen.kt`, `HabitDetailSheet.kt`, `Habit.kt`):
   - `LocalDate.now()` is read directly during composition and model helper calls without observing `Intent.ACTION_DATE_CHANGED` / `ACTION_TIMEZONE_CHANGED`. If VibeHabits remains open overnight, `"today"` checkmarks and current streak calculations remain stuck on yesterday's date until the UI is forced to recompose.

#### Optimizations
1. **Eager Full-Database JSON Serialization on Every Habit Toggle** (`HabitViewModel.kt`):
   - `exportJsonString` maps the live `habits` Room Flow through `repository.exportToJson(it)` (`stateIn(..., SharingStarted.WhileSubscribed(5000))`), re-serializing the entire database to pretty-printed JSON every time a user taps a daily completion checkbox—even when the Backup/Export sheet is never opened! Generate the export JSON lazily on-demand when the user taps Export.
2. **Repeated `LocalDate.parse` & Sorting in `Habit.longestStreak()`** (`Habit.kt`):
   - Every card render parses all historical `completedDates` strings into `LocalDate` instances and sorts them to compute `longestStreak()` and `currentStreak()`. Precompute or cache parsed/sorted `LocalDate` sets (or streak counts) when mapping Room entities to domain models.

#### Other Improvements
- Add configurable daily reminder notifications (`WorkManager` / `AlarmManager`) per habit and weekly target frequencies (e.g., 3×/week in addition to daily streaks).

---

## 3. Linux Applications (8 Apps)

### 3.1 `Linux/Auto-Clicker`

#### Bugs
1. **Click Counter Increments When No Backend Is Active** (`autoclicker.py`, `_click_loop`):
   - `self.click_count += 1` executes on every timer tick even when `self.backend is None` (before asynchronous backend initialization finishes) or when `self.backend.method == "none"` (neither `uinput`, `ydotool`, `xdotool`, nor XTest is available), displaying fake click counts when zero clicks are actually emitted.
2. **Unguarded X11 `ctypes` Display Error Handling** (`autoclicker.py`):
   - The `libX11` / `libXtst` `ctypes` backend does not install an Xlib error handler (`XSetErrorHandler`); if the XWayland/X11 server closes the connection mid-burst, Xlib's default handler calls `exit(1)` and terminates the process abruptly.
3. **Non-Portable `.desktop` File** (`AutoClicker.desktop`):
   - Hardcodes `/mnt/BA5EF38D5EF340A5/Antigravity/Vibe-Coding/Linux/Auto-Clicker/...`.

#### Optimizations
1. **High-Frequency Timer Drift & Subprocess Overhead on Fallback Backends**:
   - When falling back to CLI `xdotool`/`ydotool`, spawning a subprocess inside a tight `<20ms` interval loop saturates CPU and queues overlapping processes. Enforce a safe minimum interval floor (e.g., `25ms`) when `backend.method` is subprocess-based while allowing sub-millisecond/1ms rates only on persistent in-process `uinput` / `XTest`.

#### Other Improvements
- Add an optional safety max-click limit ("Stop after $N$ clicks") and cursor-movement emergency stop threshold so users cannot accidentally lock themselves out at `1ms` intervals if global hotkey capture (`evdev`) lacks `/dev/input` permissions.

---

### 3.2 `Linux/MegaPad`

#### Bugs
1. **Critical — Unsaved-Changes Prompt Unconditionally Quits the Application** (`megapad.py`, lines 602, 651, 900–911):
   - `open_file_dialog()` (`Ctrl+O`) and `new_file()` (`Ctrl+N`) call `_confirm_discard_changes()`, which opens `self.prompt_bar` and returns `False`. Inside `eventFilter` (lines 900–911), pressing `Enter` (Save) or `Ctrl+D` (Discard) in `prompt_bar` **unconditionally calls `self.instant_quit()`** instead of executing the pending `Open` or `New` callback!
2. **Drag-and-Drop File Load Silently Wipes Unsaved Work** (`megapad.py`):
   - `fileDropped` connects directly to `self.load_file(Path(p))` without checking `self._is_modified`, immediately destroying unsaved edits in multi-million-word buffers.
3. **Undo Stack Retains Previous Multi-Gigabyte Document Across File Loads** (`megapad.py`, `load_file`, lines 613–620):
   - `load_file()` calls `self.editor.setPlainText(content)` without suppressing `_on_text_changed` during replacement and without calling `doc.clearUndoRedoStacks()`. Opening a second file keeps the previous 10M-word buffer pinned in Qt's undo stack and allows `Ctrl+Z` to revert into the previously opened file!
4. **RAM Telemetry Reports Lifetime Peak RSS Instead of Current RSS** (`megapad.py`, `get_current_rss_mb`):
   - Uses `resource.getrusage(resource.RUSAGE_SELF).ru_maxrss`, which on Linux is the **high-water mark (peak RSS)** since process start—so the RAM badge never drops even after clearing a 10M-word buffer and running `gc.collect()`! Read `/proc/self/statm` (`resident_pages * os.sysconf("SC_PAGE_SIZE")`) for true live resident memory.

#### Optimizations
1. **Full-String Copy on Every `load_file` & Save (`toPlainText()`)**:
   - Stream writes block-by-block (`doc.firstBlock()` $\to$ `block.next()`) when saving multi-hundred-megabyte files to disk so MegaPad avoids allocating a contiguous ~100+ MB Python `str` copy alongside `QTextDocument`'s UTF-16 buffer.

#### Other Improvements
- Add a read-only memory-mapped (`mmap`) viewer mode for >100 MB log files where editing isn't required, keeping RAM under ~30 MB regardless of file size.

---

### 3.3 `Linux/Music-Player`

#### Bugs
1. **`SavedPlaylistsView` Rows Cannot Be Clicked With the Mouse** (`music_player.py`, lines 2336–2343):
   - Unlike `ZeroChromePlaylistTable` and `Scratchpad`'s `ClickableLabel`, `SavedPlaylistsView` populates rows using plain `QLabel` instances with `setMouseTracking(True)` but **no `mousePressEvent` handler or `clicked` signal**, so clicking a saved playlist does nothing.
2. **Exporting a Saved Playlist to `.m3u` Drops All Cached Artist/Title/Duration Metadata** (`music_player.py`, line 3598):
   - `export_saved_playlist_to_m3u` constructs `[Track(path=Path(p), title=clean_filename_title(Path(p))) for p in playlist.track_paths]` without calling `self._hydrate_tracks_from_cache(tracks)`. Exported `.m3u` files write `#EXTINF:-1,Unknown Artist - <filename>` for every track even when full metadata is already cached in SQLite!
3. **Permanently Cached Font Family Breaks If Fonts Change** (`music_player.py`, lines 2571–2581):
   - `mono_family` and `sans_family` are written once to SQLite `preferences` on first run and never checked against `QFontDatabase.families()` on subsequent launches.
4. **32-Bit `time64` `evdev` Struct Mismatch** (`music_player.py`):
   - `_INPUT_EVENT_STRUCT = struct.Struct("llHHi")` assumes C `long` matches `struct input_event` timestamps, which fails on 32-bit ARM Linux kernels using 64-bit `time_t`.

#### Optimizations
1. **Full `session_tracks` JSON Rewritten to SQLite on Every Volume/Mute/Shuffle Step** (`music_player.py`, `_save_session_state`):
   - Adjusting volume (`+`/`-`) or toggling mute (`M`) serializes the entire `session_tracks` path list (up to 50,000 paths!) to JSON and writes 10 preference keys synchronously on the UI thread. Split `_save_playback_prefs()` (volume, mute, shuffle, repeat) from `_save_queue_state()` (only when tracks/index change), and debounce volume persistence by `300ms`.

#### Other Improvements
- Persist and restore playback position (`_last_position_ms`) across restarts so long mixes, audiobooks, or podcasts resume where paused.

---

### 3.4 `Linux/Notepad` (Scratchpad & `scratchpad-editor`)

#### Bugs
1. **Critical — Daemon Mode Blocks Normal CLI Callers Until the Window Closes** (`ephemeral_pad.py`, lines 62–79 & 2242–2262):
   - `_try_fast_daemon_dispatch()` sends `{"cmd": "open", ...}` and blocks on `s.recv(64)` with `settimeout(None)`. In `_run_daemon()`, `conn.sendall(b"0\n")` is **only** called inside `on_closed=_notify_client` when the window closes—even when `editor_mode` is `False`! Launching `ephemeral_pad.py` from a terminal or script without `--editor` hangs the caller process until the GUI window is closed. Reply `b"0\n"` immediately after `win.show()` unless `editor_mode` is `True` (matching `MacOS/Notepad` lines 2380–2387).
2. **Hardcoded `.venv` Shebang** (`ephemeral_pad.py`, line 1):
   - `#!/mnt/BA5EF38D5EF340A5/.../.venv/bin/python3` breaks direct execution outside this machine; change to `#!/usr/bin/env python3`.
3. **Multiple Daemon Windows Clobber Shared `draft_text` in SQLite** (`ephemeral_pad.py`, lines 1787–1798 & 2254–2265):
   - Multiple concurrent non-editor windows spawned by `_run_daemon()` all read and overwrite the single `draft_text` / `draft_note_id` preference keys; closing an older blank window wipes the draft of an active window.
4. **Unchecked Buffer Overwrite on `Ctrl+N`, `Ctrl+O`, Library Load, and Drag-and-Drop** (`ephemeral_pad.py`, lines 1043, 1365, 1548, 1581):
   - Dropping a file onto the editor or pressing `Ctrl+N` / `Ctrl+O` replaces unsaved file edits (`_active_file_path` with `_is_modified == True`) without confirmation.
5. **`_parse_cli_args` Misinterprets Arguments to Valued `nano` Flags as Filenames** (`ephemeral_pad.py`, lines 2141–2146):
   - `elif arg.startswith("-"): continue` ignores `-T`, `-r`, or `-C`, causing their value (`4`, `72`, `/tmp/dir`) in `nano -T 4 file.txt` to be opened as `initial_file` instead of `file.txt`.
6. **`scratchpad-editor` Wrapper Hardcodes Paths & Delegates `--version`/`--help` to `/usr/bin/nano`** (`scratchpad-editor`):
   - Hardcodes `/mnt/BA5EF38D5EF340A5/...` and `exec /usr/bin/nano "$@"` for `-V`/`--version`/`-h`/`--help`, failing if `nano` is not installed and misreporting Scratchpad as GNU nano.

#### Optimizations
1. **Full-Buffer `text.split()` Allocation in `_update_word_count` & `upsert_note`** (`ephemeral_pad.py`, lines 358 & 1819–1820):
   - `len(text.split())` allocates a Python list of every word in the document. Count whitespace-to-non-whitespace transitions or iterate `QTextBlock`s incrementally to eliminate transient list allocations on large pastes.

#### Other Improvements
- Persist `_active_file_path` in session preferences (when launched normally and a file is opened via `Ctrl+O`) and add external file-modification detection (`QFileSystemWatcher`).

---

### 3.5 `Linux/OmniCalc`

#### Bugs
1. **Inline Result Line-Misalignment (`splitlines()` vs `QTextDocument` Blocks)** (`omnicalc.py`, lines 759 & 1224):
   - `OmniCalcEngine.evaluate_document` splits lines with `text.splitlines()`, which splits on `\v`, `\f`, `\x1c`–`\x1e`, `\x85`, and `\u2028`, whereas `QTextDocument` only creates blocks on `\n` and `\u2029`. Pasting text containing form-feed (`\f`) or vertical-tab (`\v`) shifts `_line_evals` indices so every subsequent `= result` renders on the **wrong line**! Replace `text.splitlines()` with `text.split("\n")` (stripping trailing `\r`).
2. **Shortcut Collision on `Ctrl+D`** (`omnicalc.py`, lines 1519 & 2477):
   - `Ctrl+D` is bound with `Qt.ShortcutContext.ApplicationShortcut` to `toggle_angle_mode`, conflicting with `Ctrl+D` delete-sheet inside `SavedCalculationsView.eventFilter`.
3. **Multi-Word Unit Conversions Fail Regex Matching** (`omnicalc.py`, line 718):
   - `_CONVERSION_PATTERN` requires `from_unit` to have no spaces (`[°µa-zA-Z0-9_/\²\³]+`), rejecting defined units like `10 fl oz in ml`, `2 imp gal to l`, and `35 mpg imp to km/l`, and `to_unit` rejects `10 l in imp gal` (only allowing trailing `imp`/`us`/`oz` after a single token, which fails `"imp gal"`!).
4. **Zero Fuel-Economy Conversion Returns `0` Instead of `infinity` / `undefined`** (`omnicalc.py`, lines 352–371):
   - `0 mpg in L/100km` evaluates `to_base(0) -> 0.0 -> 0 L/100km`, which is physically inverted ($0\text{ mpg} = \infty\text{ L/100km}$).
5. **`tan(90°)` Singularity & `gcd`/`lcm` Silent Float Truncation** (`omnicalc.py`, lines 639–641 & 697–704):
   - `tan(90)` in `DEG` mode evaluates to `1.633124E16` instead of raising a domain error; `gcd(4.9, 6.8)` silently truncates floats via `int()` to `gcd(4, 6) = 2`, and `gcd(12, 18, 5)` ignores the 3rd argument (`math.gcd(*int_args)` supports variadic ints natively in Python 3.9+!).
6. **Wrapped Expressions Hide Their Inline Result** (`omnicalc.py`, line 1233):
   - `paintEvent` checks `available_x > input_fm.horizontalAdvance(line_text) + 24` using the unwrapped full-line width; when an expression wraps onto a second visual line, `horizontalAdvance(line_text)` exceeds the viewport width and the result disappears even though the last wrapped line has plenty of room on the right. Use `block.layout().lineAt(lineCount - 1).naturalTextWidth()`.

#### Optimizations
1. **Un-Debounced Full-Document Re-Evaluation on Every Keystroke & Wheel Zoom** (`omnicalc.py`):
   - Every keystroke re-parses the entire sheet from line 0, and every `Ctrl+Wheel` tick writes 4 preference rows synchronously to SQLite and re-evaluates all math (even though font size cannot change math results!). Cache per-line AST/tokens or debounce evaluation for sheets >200 lines, and remove `_recalculate_math()` from font-size changes.

#### Other Improvements
- Add hex/binary literal support (`0xff`, `0b1010`), currency/percentage-change syntax (`200 + 15%` = `230` vs `200 * 15%` = `30`—currently `200 + 15%` evaluates to `200.15`!), and date/time duration math.

---

### 3.6 `Linux/VibeRoutines`

#### Bugs
1. **Critical — Idle Trigger Never Fires on KDE Plasma 6 Wayland** (`core.py`, `get_session_idle_ms`, lines 1119–1145):
   - Queries `org.freedesktop.ScreenSaver.GetSessionIdleTime` via `qdbus6`/`gdbus`. On KDE Plasma 6 Wayland (VibeRoutines' primary target environment!), KWin Wayland returns `org.freedesktop.DBus.Error.NotSupported` for `GetSessionIdleTime`, causing `get_session_idle_ms()` to **always return `0`** so `"idle"` routines never activate! Port `VibeWatch/daemon.py`'s `WaylandIdleMonitor` (`ext_idle_notifier_v1`) or `org.kde.KWin` idle integration.
2. **Zombie Child Processes Accumulated by `ActionExecutor.run_shell_command`** (`core.py`, line 1401):
   - Non-`kill_on_exit` shell commands and app launches create `subprocess.Popen(..., start_new_session=True)` and discard the `Popen` handle without calling `.wait()` in a reaper thread or ignoring `SIGCHLD`, leaking `<defunct>` zombie processes over multi-day `systemd --user` daemon runs.
3. **`time_in_window` `23:59` 1-Minute Gap & `start == end` 24-Hour Bug** (`core.py`, lines 744–752):
   - When `start_m == end_m` (e.g., user sets both start and end to `"08:00"`), line 746 treats it as an **all-day 24-hour window**!
   - Conversely, when a user sets `"09:00"` to `"23:59"`, strict inequality `start_m <= now_m < end_m` (`< 1439`) deactivates the routine at `23:59:00` (reverting actions 1 minute early), whereas `"00:00"` to `"23:59"` is special-cased as full-day.
4. **Unreaped `gdbus monitor` Subprocess & Fragile Line Matching** (`daemon.py`, `DBusEventMonitorThread`):
   - Calls `proc.terminate()` on shutdown without `proc.wait()` (leaking zombie `gdbus` processes) and matches `"PrepareForSleep" in text and "false" in text.lower()` on individual stdout lines, which fails when `gdbus` prints signal headers and boolean arguments on separate lines!
5. **Race Between Debounced UI Save and Immediate Routine Trigger** (`ui.py`, lines 2458–2465):
   - `trigger_selected_routine` writes `routines.json` while `_save_timer` may still be pending, and `delete_selected_routine` deletes routines permanently with a single click and no Undo or confirmation prompt.

#### Optimizations
1. **2-Second Card List Destruction & Recreation in `ui.py`** (`_refresh_cards`):
   - Whenever active routine status updates on the 2-second poll timer, `_refresh_cards()` destroys and recreates `RoutineCard` widgets instead of updating existing card badges in-place, causing scroll jitter and hover flicker.
2. **Subprocess Spawning (`qdbus6`, `nmcli`, `pactl`, `powerprofilesctl`) Every Poll Cycle** (`core.py`):
   - Replace CLI polling of `qdbus6`/`nmcli`/`upower` in `SystemStateCollector` with persistent `dbus-next` / `/sys/class/power_supply` reads (like `VibeWatch`), cutting daemon CPU wakeups dramatically.

#### Other Improvements
- Quote paths in generated `systemd` unit and `.desktop` files so workspace paths containing spaces do not break `ExecStart=`.

---

### 3.7 `Linux/VibeWatch`

#### Bugs
1. **Blocking Synchronous Subprocesses Inside `asyncio` Event Loop** (`daemon.py`, `poll_once`):
   - `collect_via_kdotool()` (up to **4 sequential `subprocess.check_output` calls** with `1.5s` timeouts = up to 6s block!), `collect_via_xprop()`, and `query_afk_cli_fallback()` execute synchronously inside `async def poll_once()`, freezing the `asyncio` loop and starving `WaylandIdleMonitor` Wayland socket reads and D-Bus message dispatch. Wrap CLI fallbacks with `await asyncio.to_thread(...)` or `asyncio.create_subprocess_exec`.
2. **`read_daemon_status()` Does Not Verify PID Liveness** (`vibewatch_core.py`, line 774):
   - Only checks `age <= 10.0 and state == "running"` in `daemon_status.json` without checking `os.kill(pid, 0)` (unlike `VibeRoutines`), so `dashboard.py` displays `daemon: running` for up to 10 seconds after `SIGKILL` or crash.
3. **KWin One-Shot Script Reloaded Every 10 Seconds During Static Focus** (`daemon.py`, line 441):
   - `KWinDBusCollector` only receives D-Bus signals when the active window changes or its caption changes. When a user reads a PDF or watches a video in one window for >10s without title changes, `time.monotonic() - last_received_ts > 10.0` triggers `isScriptLoaded` + loads, runs, and unloads `kwin_oneshot.js` inside KWin **every 10 seconds forever**! Only run the one-shot probe once at startup (or if KWin's D-Bus name owner changes).
4. **Unquoted Paths in `setup.py` Systemd & Desktop Templates** (`setup.py`, lines 40 & 62):
   - `ExecStart={py} {daemon}` and `Exec={py} {dashboard}` are unquoted, failing if `APP_DIR` contains spaces.
5. **`import_aw.py` Hardcodes `zen-bin` for All Browser Tab Events** (`import_aw.py`, lines 209–220):
   - Any ActivityWatch `web.tab.current` bucket during Wayland `'unknown'` window intervals is attributed to `("zen-bin", "zen", ...)` even if exported from `aw-watcher-web-firefox`, Chrome, or Brave. Infer the browser from the ActivityWatch bucket ID/client name first.
6. **Header Date Label Hides Active `7 Days` / `30 Days` Range** (`dashboard.py`, lines 1460–1468 & 1623–1630):
   - `_format_anchor_label()` always shows a single date (`Today · Sun, Dec 06`) even when `7 Days` or `30 Days` is selected, while the timeline card below still renders only 24h of the anchor day without clarifying the range difference in the header date label.

#### Optimizations
1. **`ActivityDatabase.record_heartbeat` Opens & Closes SQLite + Runs 3 `PRAGMA`s Every 2 Seconds** (`vibewatch_core.py` & `daemon.py`):
   - Every 2-second heartbeat opens a new `sqlite3.connect()`, executes `PRAGMA journal_mode=WAL; PRAGMA synchronous=NORMAL; PRAGMA busy_timeout=5000;`, queries/updates the last event, and closes the connection. Keep a single persistent SQLite connection open in the daemon process.
2. **Dashboard Destroys & Rebuilds All Category/App Widgets Every 5 Seconds** (`dashboard.py`, lines 1470–1615):
   - Because `latest_event.end_ts` advances every 2s while the daemon runs, `db_changed` is `True` on **every 5-second tick**—even when viewing a **past date** (`anchor_date < today`) whose events cannot change! Every 5s, `refresh_data()` runs two full SQLite queries and calls `deleteLater()` on every `ProgressRowButton` and expanded `vwSubBox`, resetting keyboard focus. Skip `refresh_data()` when viewing past dates unless `categories.json` changed, and update existing row widgets in-place.

#### Other Improvements
- Add CSV/JSON activity export from `dashboard.py` and automatic midnight rollover when `anchor_date` is set to Today.

---

### 3.8 `Linux/YT-Downloader`

#### Bugs
1. **High Data-Loss Risk — Sync Mode Permanently Deletes Local Audio Files Without Confirmation** (`yt_downloader.py`, `_run_sync`, lines 776–785):
   - Enabling `Sync Mode` scans the destination folder and calls `unlink()` on **every audio file** whose `[VIDEO_ID]` does not match the playlist being downloaded. If a user leaves `DEFAULT_DESTINATION` (`~/Music`) selected and checks `Sync Mode` on a 5-song playlist, **their entire local music collection is permanently deleted**! Require an explicit confirmation dialog listing the exact count/files to be removed (or move files to XDG Trash via `gio trash` / `send2trash`, and restrict Sync Mode to dedicated playlist subfolders).
2. **`_last_filename` Points to Deleted Pre-Transcode Container After Audio Extraction** (`yt_downloader.py`, `_progress_hook` / `_postprocessor_hook`):
   - `_progress_hook` captures the raw `.webm`/`.m4a` download path before `FFmpegExtractAudio` converts it to `.mp3`/`.flac` and deletes the source container; `_postprocessor_hook` never updates `self._last_filename` from `d.get("info_dict", {}).get("filepath")`.
3. **Window-Wide `Return`/`Enter` Shortcut Steals Keyboard Activation From Focused Controls** (`yt_downloader.py`, lines 1721–1722):
   - `QShortcut` binds `Return` and `Enter` globally to `_on_primary_action`, hijacking `Enter` when `Browse…`, `Open Folder`, or format dropdowns/checkboxes have keyboard focus. Attach `returnPressed` directly to `self.url_input` instead.
4. **Hardcoded Author Destination Path & Deprecated Qt5 Env Var** (`yt_downloader.py`, lines 132 & 1761):
   - `DEFAULT_DESTINATION = "/mnt/BA5EF38D5EF340A5/Media/Music/"` fails on other systems; `QT_AUTO_SCREEN_SCALE_FACTOR = "1"` is deprecated in Qt6 and triggers `qt.core.qobject.connect` / HiDPI warnings.
5. **Pyright / Static Type Errors** (`yt_downloader.py`, lines 72–73, 1547):
   - Unguarded `self.combo_format.view().isVisible()` (`view()` is `QAbstractItemView | None`), missing `# type: ignore` on optional `yt_dlp` imports, and mismatched Qt event override parameter names (`event` vs `a0`).

#### Optimizations
1. **High-Frequency Progress Hook UI Repaints**:
   - Throttle `_progress_hook` signal emissions to ~10–15 Hz (`~66–100ms`) so fast gigabit fragment downloads don't flood the Qt GUI event queue with hundreds of stylesheet/label updates per second.

#### Other Improvements
- Add cookie-from-browser selector (`--cookies-from-browser firefox/chromium`) for age-restricted/member playlists and persist user settings (destination folder, preferred format, audio quality) across launches.

---

## 4. macOS Applications (3 Apps)

### 4.0 Shared macOS `.app` Bundle & Cocoa Findings
Applies across `MacOS/Music-Player`, `MacOS/Notepad`, and `MacOS/OmniCalc`:
1. **Dragging Any `.app` Bundle to `/Applications` Breaks Launching**:
   - `MinimalMusicPlayer`, `Scratchpad`, and `OmniCalc` inside `*.app/Contents/MacOS/` resolve `APP_ROOT_DIR="$(cd "$BUNDLE_MACOS_DIR/../../.." && pwd)"` and execute `$APP_ROOT_DIR/<script>.py`. Moving the `.app` bundle out of its repo subfolder into `/Applications` or `~/Applications` breaks the relative path immediately. Bundle `<script>.py` (or symlink/embed resources) inside `Contents/Resources/` and fall back to `$BUNDLE_MACOS_DIR/../Resources/<script>.py`.
2. **Finder Launches `.app` Bundles With Minimal `PATH` (`/usr/bin:/bin:/usr/sbin:/sbin`)**:
   - When `.venv` is absent, `exec /usr/bin/env python3` resolves to Apple's Xcode stub `/usr/bin/python3` (which lacks `PyQt6`/`mutagen`) instead of Homebrew Python (`/opt/homebrew/bin/python3` on Apple Silicon or `/usr/local/bin/python3` on Intel). Prepend `/opt/homebrew/bin:/usr/local/bin` to `PATH` inside all `Contents/MacOS/*` launcher scripts.
3. **Missing Native `.icns` Bundle Icons**:
   - `Minimal Music Player.app` and `Scratchpad.app` set `CFBundleIconFile` to `icon.png` instead of an Apple `.icns` multi-resolution iconset, and **`OmniCalc.app/Contents/Info.plist` omits `CFBundleIconFile` completely** (and `OmniCalc.app/Contents/Resources/` lacks `icon.png` and `icon.icns` altogether!).

---

### 4.1 `MacOS/Music-Player`

#### Bugs
1. **`CGEventTap` Never Re-Enables After macOS Sleep / Timeout** (`music_player.py`, lines 900–923):
   - macOS disables active `CGEventTap`s across system sleep/wake or transient Mach port backpressure by sending `kCGEventTapDisabledByTimeout` (`0xFFFFFFFE`) or `kCGEventTapDisabledByUserInput` (`0xFFFFFFFF`). `_on_tap` ignores `ev_type in (0xFFFFFFFE, 0xFFFFFFFF)` instead of calling `cg.CGEventTapEnable(tap, True)`, causing global unfocused media keys to silently stop working after sleep!
2. **Autoreleased Objective-C Objects Allocated Without `NSAutoreleasePool` in `update_now_playing`** (`music_player.py`, lines 1182–1246):
   - `NSMutableDictionary.dictionary`, `NSString.stringWithUTF8String:`, and `NSNumber.numberWithDouble:` return autoreleased Objective-C instances on every play/pause/seek/track transition without wrapping `update_now_playing` in an `NSAutoreleasePool` `alloc`/`init` $\to$ `drain` block (unlike `_on_tap` at line 906).
3. **`SavedPlaylistsView` Rows Ignore Mouse Clicks & M3U Export Drops Cached Metadata** (`music_player.py`):
   - Shares the same two bugs as `Linux/Music-Player`: saved playlist items use plain non-clickable `QLabel`s instead of `ClickableLabel`, and `export_saved_playlist_to_m3u` writes `#EXTINF:-1,Unknown Artist - <filename>` instead of hydrating cached artist/title/duration from SQLite.
4. **`create_macos_app_bundle()` Hardcodes Repo Absolute Path Into Installed `~/Applications` Bundle** (`music_player.py`, lines 4490–4499):
   - `--install-macos-app` bakes `SCRIPT_DIR="{script_path.parent}"` into `~/Applications/Minimal Music Player.app`, breaking if the repo folder is renamed or moved.

#### Optimizations
1. **Rewrite Only Changed Preferences on Volume/Mute Changes** (`music_player.py`, `_save_session_state`, lines 2924–2941):
   - Avoid re-serializing `session_tracks` JSON to SQLite on every `±5%` volume adjustment or mute toggle.

#### Other Improvements
- Register `MPRemoteCommandCenter.changePlaybackPositionCommand` so scrubbing the Now Playing progress bar in macOS Control Center / Lock Screen seeks the active track in Minimal Music Player!

---

### 4.2 `MacOS/Notepad` (Scratchpad)

#### Bugs
1. **Critical — Daemon Fast-Path Drops macOS Finder `Open With` (`QFileOpenEvent`)** (`ephemeral_pad.py`, lines 33–111 & 2324–2334):
   - When a user double-clicks a `.txt`/`.md` file in Finder or drops it onto the `Scratchpad.app` Dock icon, macOS LaunchServices launches `Scratchpad` with **empty `sys.argv`** and delivers a `kAEOpenDocuments` AppleEvent (`QEvent.Type.FileOpen`). Because `_try_fast_daemon_dispatch()` runs **before `QApplication` starts**, it sees `argv == []`, tells the background daemon to open a blank Untitled window, and calls `sys.exit(0)`—**losing the Finder file-open event completely**! Detect LaunchServices / `.app` bundle invocation (e.g., when `sys.argv` has no file args and stdin is `/dev/null` from LaunchServices, or forward open events via AppleEvents/bundle single-instance).
2. **`_get_daemon_socket_path()` Risks Exceeding macOS's 104-Byte `AF_UNIX` Path Limit** (`ephemeral_pad.py`, lines 21–30):
   - macOS sets `$TMPDIR` to `/var/folders/xx/<32-char-id>/T/` (~50–55 chars) and enforces a strict **104-byte `sun_path` kernel limit** on Unix domain sockets. Appending `/scratchpad-<uid>/ephemeral-pad-aqua.sock` (+40 chars) reaches ~95+ bytes and raises `OSError: AF_UNIX path too long` under longer temp prefixes or container paths. Place the socket directly in `/tmp/sp-<uid>.sock`.
3. **`_handle_mac_file_open` Overwrites Unsaved Buffer in Arbitrary Open Window** (`ephemeral_pad.py`, lines 2324–2331):
   - In daemon mode, `top = next(iter(active_windows)); top.load_file_from_path(path)` picks an arbitrary window from a Python `set` and overwrites its contents without checking `_is_modified`, instead of opening a new window for the file.
4. **Missing Manual Frameless Resize Fallback on Cocoa** (`ephemeral_pad.py`, lines 2125–2128):
   - `win_handle.startSystemResize(edges)` frequently returns `False` on macOS Cocoa frameless windows. Unlike `MacOS/Music-Player` (lines 4008–4030), `MacOS/Notepad` implemented manual drag fallback (`_manual_drag_offset`) **without** manual edge-resize fallback, leaving frameless Scratchpad windows unresizable on macOS!

#### Optimizations
- Same `text.split()` word-count allocation optimization as `Linux/Notepad` (`_update_word_count`).

#### Other Improvements
- Add a CLI symlink helper (`scratchpad` / `scratchpad-editor` for `/usr/local/bin` or `~/.local/bin`) on macOS matching `Linux/Notepad` and `Windows/Notepad`.

---

### 4.3 `MacOS/OmniCalc`

#### Bugs
1. **Unadapted Linux Port — Missing All macOS Platform Integrations** (`MacOS/OmniCalc/omnicalc.py` & `OmniCalc.app`):
   - `MacOS/OmniCalc/omnicalc.py` is byte-for-byte identical to `Linux/OmniCalc/omnicalc.py`:
     - Missing `QApplication.setAttribute(Qt.ApplicationAttribute.AA_DontUseNativeMenuBar, True)` in `main()` (line 2711), breaking zero-chrome consistency on macOS.
     - Missing trackpad two-finger pinch-to-zoom (`QEvent.Type.NativeGesture` / `ZoomNativeGesture`).
     - Missing `QEvent.Type.FileOpen` (`MacFileOpenFilter`) for opening calculation files from Finder.
     - Missing manual Cocoa frameless window move/resize fallback when `startSystemMove()` / `startSystemResize()` returns `False` (lines 2614–2630).
     - `ShortcutsHelpView` displays Linux `"ctrl+..."` and `"alt+drag"` labels instead of macOS `"cmd+..."` (`⌘`) and `"option+drag"` (`⌥`).
   - `OmniCalc.app/Contents/Info.plist` omits `CFBundleIconFile` and `CFBundleDocumentTypes`, and `OmniCalc.app/Contents/Resources/` is missing `icon.png` / `icon.icns`.
2. **Shared Math & Editor Bugs With `Linux/OmniCalc`**:
   - `splitlines()` vs `QTextDocument` block-index mismatch on `\f`/`\v`/`\x85`; `Cmd+D` angle-mode shortcut colliding with sheet deletion in `SavedCalculationsView`; multi-word unit conversion regex failure (`fl oz`, `imp gal`, `mpg imp`); `0 mpg in L/100km` returning `0`; `tan(90°)` returning `1.633E16`; wrapped lines hiding `= result`.

#### Optimizations
- Avoid re-evaluating all math expressions and writing 4 SQLite rows synchronously on every trackpad/wheel zoom step; debounce full-sheet re-evaluation for long documents.

---

## 5. Windows Applications (2 Apps)

### 5.1 `Windows/Notepad` (Scratchpad)

#### Bugs
1. **Critical — `os.execv` on Windows Breaks `$EDITOR` / `git commit` Waiting** (`ephemeral_pad.py`, line 200):
   - Unlike POSIX, Windows CRT `os.execv` spawns a **detached child process and exits the parent process immediately with code 0**! Whenever `ephemeral_pad.py` is invoked via system Python and auto-re-execs `.venv\Scripts\pythonw.exe` (line 200), the parent process returns `0` immediately to `scratchpad-editor.cmd` / `git commit`, causing Git to abort `"Aborting commit due to empty commit message"` before the editor window even opens! Replace `os.execv` on `win32` with `raise SystemExit(subprocess.call([str(_cand), *sys.argv]))`.
2. **`scratchpad-editor.cmd` Invokes `pythonw.exe` Directly Under Non-Batch Shells** (`scratchpad-editor.cmd`, lines 11–25):
   - While `cmd.exe` batch scripts wait on GUI subsystem binaries, invoking `pythonw.exe` from MSYS2/Git Bash wrappers or certain spawn modes can detach unless `python.exe` (with `CREATE_NO_WINDOW` or consoleless daemon client) or `start "" /wait` is used.
3. **Client Startup Can Hang Indefinitely on Stale Ephemeral Port Reuse** (`ephemeral_pad.py`, lines 95–111):
   - `_send_command` connects to `127.0.0.1:<port>` from `%LOCALAPPDATA%\ephemeral-scratchpad\daemon.json`, sets `s.settimeout(None)`, and blocks on `s.recv(64)`. After an OS reboot or unclean termination, if another local Windows service binds that ephemeral port and accepts TCP connections without closing immediately, Scratchpad **hangs forever on launch**! Keep a socket timeout (`3.0s`) when `not editor_mode` and validate `pid` liveness before trusting `daemon.json`.
4. **Multiple Daemon Windows Clobber `draft_text` & Unchecked File Overwrite**:
   - Same multi-window `draft_text` SQLite collision and unprompted overwrite on `Ctrl+N`/`Ctrl+O`/file-drop as Linux/macOS Notepad.
5. **Git `core.editor` Backslash Escaping Hint in `install_windows.ps1`** (`install_windows.ps1`, line 44):
   - Suggests `git config --global core.editor "$EditorCmd"` with raw Windows backslashes (`C:\Users\...`), which Git for Windows' `sh.exe` strips unless forward slashes and inner quotes (`"'C:/.../scratchpad-editor.cmd'"`) are used.

#### Optimizations
- Same `text.split()` allocation optimization in `_update_word_count` and debounced `adjust_font_size` preference writes during precision-touchpad pinch zoom.

#### Other Improvements
- Add Windows Explorer `"Open with Scratchpad"` context-menu registration option to `install_windows.ps1`.

---

### 5.2 `Windows/WinFix`

#### Bugs & Security Vulnerabilities
1. **Critical Security — Zip Slip Path Traversal in Production `core/apps_manager.py`** (`core/apps_manager.py`, lines 365–366 & 433–434):
   - Both `_download_and_install_url()` and `_download_via_winget()` extract downloaded `.zip` archives directly via `zf.extractall(target_dir)` with **zero path-traversal validation**, allowing a compromised mirror or custom synced `apps.json` archive entry (`..\..\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\payload.exe`) to write arbitrary executables outside `%USERPROFILE%\Apps`!
   - Note: Legacy `winfix_py/winfix_core.py` (line 551) attempted a Zip-Slip check using `str(dest).startswith(str(resolved_target))`, which is **also bypassable** via sibling-prefix collision (`C:\Users\u\Apps\AppEvil` starts with `C:\Users\u\Apps\App`)! Validate every member using `Path(dest).resolve().is_relative_to(target_dir.resolve())`.
2. **Security — Unverified HTTP/Remote Catalog & Executable Auto-Launch** (`core/apps_manager.py`, lines 86–111 & 385–388):
   - `sync_json_from_github` accepts arbitrary `http://` or third-party URLs without scheme/host validation and overwrites `apps.json`; `task_install_app` then downloads and immediately executes `.exe`/`.msi` URLs via `os.startfile()` without SHA-256 hash verification. Restrict sync URLs to `https://` and support optional `sha256` pinning in `apps.json`.
3. **Critical Self-Destruct Bug — `task_clean_temp_cache` Deletes WinFix's Own Running PyInstaller `_MEIPASS` Folder!** (`core/actions.py`, lines 115–123 & `build_portable.bat`, line 26):
   - `build_portable.bat` packages `WinFix.exe` with `PyInstaller --onefile`, which unpacks WinFix's bundled `apps.json`, Python runtime data, and Qt plugins into `%TEMP%\_MEIxxxxxx` (`sys._MEIPASS`). Clicking **"Clean Temp & Cache"** iterates over every directory in `%TEMP%` and runs `shutil.rmtree(entry.path)` without skipping `getattr(sys, "_MEIPASS", None)`, deleting WinFix's own bundled `apps.json` and unlocked runtime assets while WinFix is still running!
4. **PowerShell Apostrophe Injection & Broken `$LASTEXITCODE` in `_run_elevated_step`** (`core/workers.py`, lines 95–128):
   - Wraps `%TEMP%` paths in single quotes (`Set-Content -Path '{out_file}'`). On any Windows account whose username contains an apostrophe (e.g., `C:\Users\O'Brien\AppData\Local\Temp`), every UAC-elevated action fails with a PowerShell syntax error!
   - Line 106 ends PowerShell commands with `exit $LASTEXITCODE`, which evaluates to `$null` (`0`) even when PowerShell cmdlets (`Stop-Service`, `Restart-Service`) fail without throwing terminating errors, or leaks a stale exit code from an earlier external binary. Check `$?` alongside `$LASTEXITCODE`.
5. **Cleaning `SoftwareDistribution\Download` While Windows Update Is Active** (`core/actions.py`, lines 127–145):
   - Deletes files inside `C:\Windows\SoftwareDistribution\Download` when elevated without stopping `wuauserv` / `bits` first, risking corrupting an active Windows Update download mid-transfer.
6. **Naive Tokenization in `fetch_winget_installed_ids()`** (`core/apps_manager.py`, lines 141–145):
   - Adds **every** whitespace-delimited token containing `.` from `winget list` stdout—polluting `winget_ids` with thousands of version strings (`131.0.2903.86`, `24.08`) and display names (`Node.js`, `Paint.NET`). Parse fixed column offsets from the `winget list` header row (`Name`, `Id`, `Version`) or use `--disable-interactivity`.
7. **ARM64 Emulation Misdetection in `winfix_py/winfix_core.py`** (`winfix_py/winfix_core.py`, lines 77–85):
   - Reads `PROCESSOR_ARCHITECTURE` without checking `PROCESSOR_ARCHITEW6432` first (unlike `core/system_info.py`), misreporting ARM64 Windows devices as `"x64"` when running under x64 Prism emulation.

#### Optimizations & Architectural Improvements
1. **Consolidate the 3 Divergent Implementations Inside `Windows/WinFix`**:
   - `Windows/WinFix` currently mixes: (a) the modular PyQt6 app (`main.py`, `core/`, `ui/`), (b) an older standalone PyQt6 fork (`winfix_py/`), and (c) an AI Studio React/Vite web simulator (`src/`, `package.json`, `src/data/pythonSourceFiles.ts` embedding stale Python source strings). Remove `winfix_py/` (or move the web demo into a separate subfolder) so `WinFix` has a single source of truth.
2. **Parallelize or Cache Startup `winget list` Scans** (`ui/tab_apps.py` & `core/actions.py`):
   - `winget list` takes 2–8 seconds on Windows; share the cached result with `task_remove_consumer_bloat` rather than spawning `winget list` repeatedly, and disable individual Install/Uninstall buttons while a batch operation is running to prevent concurrent `winget` mutex lock failures (`0x8A15000F`).

---

## 6. Cross-Platform / VS Code Extension (1 Project)

### 6.1 `tigerjython-companion`

#### Bugs
1. **False-Positive Language Switching & Syntax Rewriting Inside Strings/Docstrings** (`src/stubParser.ts`, lines 290–332):
   - `isTigerJythonDocument()` and `preprocessTigerJythonSyntax()` run raw line regexes **without calling `stripPythonStringsAndComments()`** (which already exists in `src/executionUtils.ts` line 203!).
   - Any standard Python 3 file containing `"makeTurtle()"` or a docstring line like `repeat:` is automatically hijacked from `python` (Pylance) into `tigerjython` mode (`languageSupport.ts` line 335), disabling Pylance across standard Python files!
   - Inside `tigerjython` files, multiline `"""..."""` strings containing a line matching `repeat ...:` are rewritten into `for _tj_repeat in range(...):`, corrupting multiline string contents or triggering bogus `SyntaxError`s during validation.
2. **Broken Integrated Terminal Command on Windows Git Bash / WSL Bash** (`src/runner.ts`, lines 25–52):
   - `buildTerminalCommand` assumes every Windows shell that does not contain `"cmd"` in its executable name is PowerShell, prepending `& 'C:\...\java.exe' ...`. When the user's default Windows VS Code terminal is **Git Bash (`bash.exe`)**, leading `&` fails immediately with `bash: syntax error near unexpected token '&'`! Check `shellName.includes('pwsh') || shellName.includes('powershell')` explicitly, and use POSIX quoting when `shellName.includes('bash') || shellName.includes('zsh') || shellName.includes('sh')`.
3. **Python 3 `ast.parse` Flags Valid Jython 2.7 Syntax as `SyntaxError`** (`src/languageSupport.ts`, lines 259–269):
   - TigerJython runs on **Jython 2.7**, where Python 2 `print "Hello"` statements (without parentheses) and `except Exception, e:` are valid and widely used in TigerJython textbooks. `TigerJythonSyntaxValidator` validates translated code with host **Python 3's `ast.parse()`**, underlined with red `SyntaxError: Missing parentheses in call to 'print'` diagnostics on completely valid TigerJython scripts! Preprocess Python 2 `print` statements (or validate via Jython/tolerant parser).
4. **"No Java" Status Bar Item Runs `tigerjython.run` Instead of Java Picker** (`src/runner.ts`, lines 629–632):
   - When Java is missing, the status bar tooltip says `"Java runtime not found — click to select java"`, but `this.statusBar.command` remains `'tigerjython.run'` (which fails with `"Open a Python (.py) file..."` if no `.py` editor is focused) instead of registering a dedicated `'tigerjython.browseJava'` command like `'tigerjython.browseJar'`.

#### Optimizations
1. **Synchronous Filesystem & Subprocess Blocking on the VS Code Extension Host Thread** (`src/discovery.ts` lines 259–265 & 580–602; `src/executionUtils.ts` lines 48, 118, 134; `src/runner.ts` line 274):
   - `discoverRuntime()` runs **synchronously** on activation and before **every single script run**:
     - On Windows, scanning `D:\` through `Z:\` via `fs.statSync` blocks the entire VS Code Extension Host for **5–30 seconds** if the user has an offline/disconnected SMB network drive mapped to `Z:\`!
     - `detectJavaMajorVersion()` calls `spawnSync(javaPath, ['-version'], { timeout: 2000 })` synchronously per candidate JVM, and `detectLinuxUiScale()` calls `execFileSync('xrdb')` + `execFileSync('gsettings')` synchronously.
   - **Fix**: Convert `discoverRuntime`, `detectJavaMajorVersion`, `detectLinuxUiScale`, and `cleanupJffiTempFiles` to async `fs.promises` / `execFile`, and cache discovery results between runs (invalidating only on configuration change, manual `tigerjython.rediscover`, or missing cached paths).
2. **Cold Python Subprocess Spawned Every 250ms While Typing** (`src/languageSupport.ts`, lines 221–280):
   - `TigerJythonSyntaxValidator` spawns a new `python3 -c "import ast..."` process 250ms after typing pauses. Increase debounce (`450–500ms`) or keep a single lightweight long-lived stdio helper process (or pure-TS syntax check) to eliminate process-spawn overhead on Windows.
3. **Over-Eager Activation & Modal Prompt in Non-TigerJython Python Workspaces** (`package.json` line 27 & `src/stubs.ts` lines 115–120):
   - Activating on `onLanguage:python` pops up `"Enable TigerJython IntelliSense (gturtle, gpanel, gamegrid)..."` and `"TigerJython could not automatically locate tigerjython2.jar..."` warnings even when opening unrelated Python projects! Defer both prompts until `isTigerJythonDocument(doc)` is `true`, a `.tjpy` file is opened, or the user invokes a `TigerJython:` command!

#### Other Improvements
- Remove `node_modules/`, `out/`, and `tigerjython-companion-1.0.0.vsix` from version control (keep `.gitignore` clean) and add a Windows PowerShell install equivalent (`build_and_install.ps1`) alongside `build_and_install.sh`.
