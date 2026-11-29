# TigerJython Companion

Run TigerJython scripts seamlessly inside Visual Studio Code on **ARM64 macOS**, **Linux**, and **Windows**, with zero-setup `PORTABLE` USB drive discovery, Retina/HiDPI Swing tuning, `repeat` syntax highlighting, and full IntelliSense stubs for `gturtle`, `gpanel`, `gamegrid`, and built-in TigerJython dialogs.

## Features

### 1. Zero-Setup Runtime & `PORTABLE` USB Auto-Discovery
On activation and run, TigerJython Companion locates both `tigerjython2.jar` and a compatible `java` executable in priority order:
1. User overrides (`tigerjython.jarPath` / `tigerjython.javaPath`)
2. Workspace `.tigerjython/tigerjython2.jar` or bundled `bin/tigerjython2.jar` inside the extension
3. Automatic `PORTABLE` USB drive discovery:
   - **Linux:** `/run/media/$USER/*/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar` and `/media/$USER/*/...`
   - **macOS (ARM64 & Intel):** `/Volumes/*/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar`
   - **Windows:** `D:\` through `Z:\` (`\Portable\Apps\TigerJython-Linux\TigerJython\bin\tigerjython2.jar`) without spawning PowerShell console windows
4. Java discovery checks portable JRE folders on the `PORTABLE` drive (verifying host OS binary compatibility so Linux ELF binaries on USB are skipped on macOS), Apple Silicon Homebrew (`/opt/homebrew/opt/openjdk/bin/java`), system JVMs, `JAVA_HOME`, and `PATH`.

If `tigerjython2.jar` is not found, a notification offers **Browse for tigerjython2.jar...** and saves the selection globally.

### 2. Smart Execution Engine & HiDPI/Retina Tuning
- **Editor Toolbar:** `▶ Run in TigerJython` (`Ctrl+Shift+R` / `Cmd+Shift+R`) and `■ Stop TigerJython` (`Ctrl+Shift+Q` / `Cmd+Shift+Q`).
- **Auto-Save:** Automatically saves modified `.py` buffers before running `tigerjython2.jar -r "<filePath>"`.
- **macOS (ARM64):** Passes `-Dapple.awt.application.name=TigerJython` and `-Dsun.java2d.metal=true` for crisp Retina graphics and Dock naming.
- **Linux & Windows:** Passes `-Dsun.java2d.uiScale=<scale>` via `tigerjython.uiScale` (`"auto"`, `"1.5"`, `"2"`, etc.).
- **Output & Diagnostics:** Streams output into the `TigerJython` Output panel (or automatically switches to an Integrated Terminal for scripts calling `input()`), and parses Jython tracebacks into clickable editor diagnostics.

### 3. IntelliSense Stubs & `repeat` Syntax
- Bundled `.pyi` stubs in `stubs/` for `gturtle`, `gpanel`, `gamegrid`, and `builtins_tj`.
- Command **TigerJython: Configure IntelliSense Stubs** (plus an opt-in activation prompt) appends `stubs/` to `python.analysis.extraPaths`.
- TextMate grammar injection highlights TigerJython `repeat 4:` and `repeat:` loops in `.py` files, paired with `turtle`, `repeat`, `gpanel`, and `gamegrid` snippets.

## Build & Install

```bash
chmod +x build_and_install.sh
./build_and_install.sh
```

This compiles TypeScript, runs the unit tests, symlinks the extension to `~/.vscode/extensions/tigerjython-companion`, and generates `tigerjython-companion-1.0.0.vsix` for offline installation (`code --install-extension tigerjython-companion-1.0.0.vsix`).
