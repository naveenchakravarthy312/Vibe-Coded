import { execFileSync, spawnSync } from 'child_process';
import * as fs from 'fs';
import * as path from 'path';

export interface JvmArgsOptions {
  platform: NodeJS.Platform;
  uiScale: string;
  extraJvmArgs?: string[];
  env?: NodeJS.ProcessEnv;
  detectedLinuxScale?: string;
  javaMajorVersion?: number;
}

export interface ParsedDiagnostic {
  filePath: string;
  line: number; // 1-based
  column: number; // 1-based
  message: string;
}

let cachedLinuxScale: string | null | undefined;
const javaVersionCache = new Map<string, number | undefined>();

/**
 * Parse major Java version from `java -version` output (handles 1.8, 11, 17, 21, 24, 25, etc.).
 */
export function parseJavaMajorVersion(versionOutput: string): number | undefined {
  const match = versionOutput.match(/version\s+"(\d+)(?:\.(\d+))?/i);
  if (!match) {
    return undefined;
  }
  const first = Number(match[1]);
  const second = match[2] !== undefined ? Number(match[2]) : undefined;
  if (first === 1 && second !== undefined && Number.isInteger(second)) {
    return second;
  }
  return Number.isInteger(first) && first > 0 ? first : undefined;
}

/**
 * Detect and cache the major version of a `java` binary via `java -version`.
 */
export function detectJavaMajorVersion(javaPath: string): number | undefined {
  if (javaVersionCache.has(javaPath)) {
    return javaVersionCache.get(javaPath);
  }
  try {
    const res = spawnSync(javaPath, ['-version'], {
      encoding: 'utf8',
      timeout: 2000,
      windowsHide: true,
    });
    const combined = `${res.stderr || ''}\n${res.stdout || ''}`;
    const major = parseJavaMajorVersion(combined);
    javaVersionCache.set(javaPath, major);
    return major;
  } catch {
    javaVersionCache.set(javaPath, undefined);
    return undefined;
  }
}

/**
 * Parse `xrdb -query` output for `Xft.dpi` and convert to a quarter-step UI scale (> 1).
 */
export function parseXrdbDpiScale(xrdbOut: string): string | undefined {
  const dpiMatch = xrdbOut.match(/^\s*Xft\.dpi:\s*(\d+(?:\.\d+)?)\s*$/im);
  if (!dpiMatch) {
    return undefined;
  }
  const dpi = Number(dpiMatch[1]);
  if (!Number.isFinite(dpi) || dpi <= 96) {
    return undefined;
  }
  const scale = Math.round((dpi / 96) * 4) / 4; // quarter-step: 1.25, 1.5, 2, ...
  if (scale > 1 && scale <= 4) {
    return String(scale);
  }
  return undefined;
}

/**
 * Parse `gsettings get org.gnome.desktop.interface scaling-factor` output (e.g. `uint32 2`).
 * Explicitly ignores the `32` inside `uint32`.
 */
export function parseGsettingsScale(gsettingsOut: string): string | undefined {
  const match = gsettingsOut.trim().match(/^(?:uint32\s+)?(\d+)$/);
  if (!match) {
    return undefined;
  }
  const factor = Number(match[1]);
  if (Number.isInteger(factor) && factor > 1 && factor <= 4) {
    return String(factor);
  }
  return undefined;
}

/**
 * Best-effort HiDPI scale detection on Linux (X11/Wayland) without failing if tools are absent.
 */
export function detectLinuxUiScale(env: NodeJS.ProcessEnv = process.env): string | undefined {
  const gdkScale = env.GDK_SCALE?.trim();
  if (gdkScale && /^\d+(\.\d+)?$/.test(gdkScale) && Number(gdkScale) > 1 && Number(gdkScale) <= 4) {
    return gdkScale;
  }

  const qtScale = env.QT_SCALE_FACTOR?.trim();
  if (qtScale && /^\d+(\.\d+)?$/.test(qtScale) && Number(qtScale) > 1 && Number(qtScale) <= 4) {
    return qtScale;
  }

  if (cachedLinuxScale !== undefined) {
    return cachedLinuxScale ?? undefined;
  }

  // Try Xft.dpi via xrdb -query (works on X11 and XWayland)
  try {
    const xrdbOut = execFileSync('xrdb', ['-query'], {
      encoding: 'utf8',
      timeout: 500,
      stdio: ['ignore', 'pipe', 'ignore'],
    });
    const parsed = parseXrdbDpiScale(xrdbOut);
    if (parsed) {
      cachedLinuxScale = parsed;
      return cachedLinuxScale;
    }
  } catch {
    // xrdb not available or no X display
  }

  // Try GNOME scaling-factor (outputs `uint32 0`, `uint32 1`, `uint32 2`, ...)
  try {
    const gsettingsOut = execFileSync(
      'gsettings',
      ['get', 'org.gnome.desktop.interface', 'scaling-factor'],
      { encoding: 'utf8', timeout: 500, stdio: ['ignore', 'pipe', 'ignore'] }
    );
    const parsed = parseGsettingsScale(gsettingsOut);
    if (parsed) {
      cachedLinuxScale = parsed;
      return cachedLinuxScale;
    }
  } catch {
    // gsettings not available
  }

  cachedLinuxScale = null;
  return undefined;
}

/**
 * Build OS-specific JVM arguments so TigerJython Swing/AWT windows render crisply
 * on Apple Silicon Retina displays and HiDPI Linux/Windows monitors.
 */
export function buildJvmArgs(options: JvmArgsOptions): string[] {
  const args: string[] = [];
  const platform = options.platform;
  const uiScale = (options.uiScale || 'auto').trim();

  if (platform === 'darwin') {
    args.push('-Dapple.awt.application.name=TigerJython');
    args.push('-Dsun.java2d.metal=true');
  } else if (platform === 'linux' || platform === 'win32') {
    if (uiScale.toLowerCase() === 'auto') {
      if (platform === 'linux') {
        const detected = options.detectedLinuxScale ?? detectLinuxUiScale(options.env);
        if (detected) {
          args.push(`-Dsun.java2d.uiScale=${detected}`);
        }
      }
    } else if (/^\d+(\.\d+)?$/.test(uiScale) && Number(uiScale) > 0) {
      args.push(`-Dsun.java2d.uiScale=${uiScale}`);
    }
  }

  if (options.javaMajorVersion !== undefined && options.javaMajorVersion >= 24) {
    const extraSet = new Set((options.extraJvmArgs ?? []).map((a) => a.trim()));
    if (!extraSet.has('--enable-native-access=ALL-UNNAMED')) {
      args.push('--enable-native-access=ALL-UNNAMED');
    }
    if (!extraSet.has('--sun-misc-unsafe-memory-access=allow')) {
      args.push('--sun-misc-unsafe-memory-access=allow');
    }
  }

  if (options.extraJvmArgs) {
    for (const extra of options.extraJvmArgs) {
      const trimmed = extra.trim();
      if (trimmed.length > 0) {
        args.push(trimmed);
      }
    }
  }

  return args;
}

/**
 * Strip Python string literals and `#` comments while preserving newlines/spacing
 * so keyword/call checks do not trigger on strings or comments.
 */
export function stripPythonStringsAndComments(source: string): string {
  const out: string[] = [];
  let i = 0;
  const len = source.length;

  while (i < len) {
    const ch = source[i];

    // Comment until end of line
    if (ch === '#') {
      while (i < len && source[i] !== '\n') {
        i++;
      }
      continue;
    }

    // String literal (single, double, or triple-quoted)
    if (ch === "'" || ch === '"') {
      const isTriple = source[i + 1] === ch && source[i + 2] === ch;
      const quoteLen = isTriple ? 3 : 1;
      i += quoteLen;
      out.push(' ');
      while (i < len) {
        if (source[i] === '\\') {
          if (source[i + 1] === '\n') {
            out.push('\n');
          }
          i += 2;
          continue;
        }
        if (isTriple) {
          if (source[i] === ch && source[i + 1] === ch && source[i + 2] === ch) {
            i += 3;
            break;
          }
        } else {
          if (source[i] === ch || source[i] === '\n') {
            if (source[i] === '\n') {
              out.push('\n');
            }
            i++;
            break;
          }
        }
        if (source[i] === '\n') {
          out.push('\n');
        }
        i++;
      }
      continue;
    }

    out.push(ch);
    i++;
  }

  return out.join('');
}

/**
 * Detect whether a Python/TigerJython script uses console stdin (`input()` or `raw_input()`).
 * Ignores GUI helpers (`inputInt`, `inputFloat`, `inputString`), comments, string literals,
 * and function definitions (`def input(...):`).
 */
export function scriptUsesStdinInput(source: string): boolean {
  const stripped = stripPythonStringsAndComments(source);
  const re = /(?<![\w.])(?:raw_)?input\s*\(/g;
  let match: RegExpExecArray | null;
  while ((match = re.exec(stripped)) !== null) {
    const before = stripped.slice(Math.max(0, match.index - 16), match.index);
    if (/\bdef\s+$/.test(before)) {
      continue;
    }
    return true;
  }
  return false;
}

const TRACEBACK_FILE_RE = /^\s*File "([^"]+)", line (\d+)(?:, in .*)?$/;
const INLINE_SYNTAX_RE =
  /^([A-Za-z_][\w.]*(?:Error|Exception)):\s*\((?:'[^']*'|\"[^\"]*\"),\s*\((?:'([^']+)'|"([^"]+)"),\s*(\d+),\s*(\d+),/;
const EXCEPTION_LINE_RE = /^([A-Za-z_][\w.]*(?:Error|Exception|Warning))(?::\s*(.*))?$/;
const TIGERJYTHON_ERROR_LINE_RE =
  /^(?:[A-Za-z_]*Error|Exception)\s+(?:in\s+(?:'([^']+)'|"([^"]+)"|([^,:\n]+)),\s*)?(?:on\s+)?[Ll]ine\s+(\d+)\s*:\s*(.+)$/;
const CARET_LINE_RE = /^(\s*)\^\s*$/;

/**
 * Incremental parser for Jython tracebacks and TigerJython error output.
 */
export class TracebackParser {
  private readonly defaultFilePath: string;
  private pendingFrames: Array<{ filePath: string; line: number; column: number }> = [];
  private buffer = '';

  constructor(defaultFilePath: string) {
    this.defaultFilePath = defaultFilePath;
  }

  private resolveScriptPath(rawFile: string): string {
    if (!rawFile || rawFile === '<string>' || rawFile === '<stdin>') {
      return this.defaultFilePath;
    }
    if (path.isAbsolute(rawFile)) {
      return rawFile;
    }
    return path.resolve(path.dirname(this.defaultFilePath), rawFile);
  }

  public push(chunk: string): ParsedDiagnostic[] {
    this.buffer += chunk;
    const lines = this.buffer.split(/\r?\n/);
    this.buffer = lines.pop() ?? '';

    const diagnostics: ParsedDiagnostic[] = [];
    for (const line of lines) {
      const parsed = this.processLine(line);
      if (parsed.length > 0) {
        diagnostics.push(...parsed);
      }
    }
    return diagnostics;
  }

  public flush(): ParsedDiagnostic[] {
    const diagnostics: ParsedDiagnostic[] = [];
    if (this.buffer.trim().length > 0) {
      diagnostics.push(...this.processLine(this.buffer));
      this.buffer = '';
    }
    if (this.pendingFrames.length > 0) {
      const last = this.pendingFrames[this.pendingFrames.length - 1];
      diagnostics.push({
        filePath: last.filePath,
        line: last.line,
        column: last.column,
        message: 'TigerJython runtime error',
      });
      this.pendingFrames = [];
    }
    return diagnostics;
  }

  private processLine(line: string): ParsedDiagnostic[] {
    const fileMatch = line.match(TRACEBACK_FILE_RE);
    if (fileMatch) {
      const filePath = this.resolveScriptPath(fileMatch[1]);
      const lineNum = Math.max(1, parseInt(fileMatch[2], 10));
      this.pendingFrames.push({ filePath, line: lineNum, column: 1 });
      return [];
    }

    // SyntaxError caret line (indented by 4 spaces in Python/Jython output)
    if (this.pendingFrames.length > 0) {
      const caretMatch = line.match(CARET_LINE_RE);
      if (caretMatch) {
        const lastFrame = this.pendingFrames[this.pendingFrames.length - 1];
        // Jython prefixes source snippet lines with 4 spaces
        lastFrame.column = Math.max(1, caretMatch[1].length - 4 + 1);
        return [];
      }
    }

    const inlineSyntaxMatch = line.match(INLINE_SYNTAX_RE);
    if (inlineSyntaxMatch) {
      const errType = inlineSyntaxMatch[1];
      const rawFile = inlineSyntaxMatch[2] || inlineSyntaxMatch[3];
      const lineNum = Math.max(1, parseInt(inlineSyntaxMatch[4], 10));
      const colNum = Math.max(1, parseInt(inlineSyntaxMatch[5], 10));
      this.pendingFrames = [];
      return [
        {
          filePath: this.resolveScriptPath(rawFile),
          line: lineNum,
          column: colNum,
          message: `${errType}: ${line.slice(errType.length + 1).trim()}`,
        },
      ];
    }

    const tjErrorMatch = line.match(TIGERJYTHON_ERROR_LINE_RE);
    if (tjErrorMatch) {
      const rawFile = (tjErrorMatch[1] || tjErrorMatch[2] || tjErrorMatch[3] || '').trim();
      const lineNum = Math.max(1, parseInt(tjErrorMatch[4], 10));
      const msg = tjErrorMatch[5].trim();
      this.pendingFrames = [];
      return [
        {
          filePath: this.resolveScriptPath(rawFile),
          line: lineNum,
          column: 1,
          message: msg,
        },
      ];
    }

    const excMatch = line.match(EXCEPTION_LINE_RE);
    if (excMatch && this.pendingFrames.length > 0) {
      const detail = excMatch[2]?.trim();
      const message = detail ? `${excMatch[1]}: ${detail}` : excMatch[1];
      // Prefer the innermost frame inside the executed script if available.
      const frame =
        [...this.pendingFrames]
          .reverse()
          .find((f) => path.normalize(f.filePath) === path.normalize(this.defaultFilePath)) ??
        this.pendingFrames[this.pendingFrames.length - 1];
      this.pendingFrames = [];
      return [
        {
          filePath: frame.filePath,
          line: frame.line,
          column: frame.column,
          message,
        },
      ];
    }

    return [];
  }
}

export interface DisplayInfo {
  /** True if a GUI display is available (or the OS always has one). */
  available: boolean;
  /** DISPLAY value discovered by scanning X11 sockets, if the env had none. */
  discoveredDisplay?: string;
  /** True when running inside GitHub Codespaces. */
  isCodespaces: boolean;
}

/**
 * Detect whether a graphical display is reachable. Windows and macOS always have one.
 * On Linux, check DISPLAY / WAYLAND_DISPLAY and then scan /tmp/.X11-unix for X servers
 * (e.g. the Codespaces `desktop-lite` feature exposes :1 even if the extension host
 * did not inherit DISPLAY).
 */
export function detectDisplay(
  platform: NodeJS.Platform = process.platform,
  env: NodeJS.ProcessEnv = process.env,
  socketDir = '/tmp/.X11-unix'
): DisplayInfo {
  const isCodespaces = env.CODESPACES === 'true' || Boolean(env.CODESPACE_NAME);
  if (platform !== 'linux') {
    return { available: true, isCodespaces };
  }
  if ((env.DISPLAY && env.DISPLAY.trim()) || (env.WAYLAND_DISPLAY && env.WAYLAND_DISPLAY.trim())) {
    return { available: true, isCodespaces };
  }
  try {
    const sockets = fs
      .readdirSync(socketDir)
      .filter((n) => /^X\d+$/.test(n))
      .sort((a, b) => Number(a.slice(1)) - Number(b.slice(1)));
    if (sockets.length > 0) {
      return { available: true, discoveredDisplay: `:${sockets[0].slice(1)}`, isCodespaces };
    }
  } catch {
    // no X11 socket directory
  }
  return { available: false, isCodespaces };
}

/** Recognize AWT headless crashes in TigerJython output. */
export function isHeadlessError(text: string): boolean {
  return /HeadlessException|No X11 DISPLAY variable|headful library support/i.test(text);
}

function isWindowsPosixShell(shellPath?: string): boolean {
  const shellName = path.win32.basename(shellPath || '').toLowerCase();
  return (
    shellName === 'sh' ||
    shellName === 'sh.exe' ||
    shellName.includes('bash') ||
    shellName.includes('zsh') ||
    shellName.includes('fish') ||
    shellName === 'dash' ||
    shellName === 'dash.exe' ||
    shellName === 'ash' ||
    shellName === 'ash.exe'
  );
}

export function quoteForShell(arg: string, platform: NodeJS.Platform, shellPath?: string): string {
  if (platform === 'win32') {
    const shellName = path.win32.basename(shellPath || '').toLowerCase();
    if (shellName.includes('cmd')) {
      return `"${arg.replace(/"/g, '\\"')}"`;
    }
    if (isWindowsPosixShell(shellPath)) {
      return `'${arg.replace(/'/g, "'\\''")}'`;
    }
    // Default Windows VS Code shell is PowerShell / pwsh
    return `'${arg.replace(/'/g, "''")}'`;
  }
  // POSIX shells (bash, zsh, sh, fish)
  return `'${arg.replace(/'/g, "'\\''")}'`;
}

export function buildTerminalCommand(
  javaPath: string,
  args: string[],
  platform: NodeJS.Platform,
  shellPath?: string
): string {
  const allParts = [javaPath, ...args].map((part) => quoteForShell(part, platform, shellPath));
  if (platform === 'win32') {
    const shellName = path.win32.basename(shellPath || '').toLowerCase();
    if (!shellName.includes('cmd') && !isWindowsPosixShell(shellPath)) {
      return `& ${allParts.join(' ')}`;
    }
  }
  return allParts.join(' ');
}
