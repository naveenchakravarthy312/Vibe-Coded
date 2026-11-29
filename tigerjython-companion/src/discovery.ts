import * as fs from 'fs';
import * as os from 'os';
import * as path from 'path';
import { detectJavaMajorVersion } from './executionUtils';

export type DiscoverySource =
  | 'user-setting'
  | 'workspace'
  | 'extension-bundled'
  | 'portable-drive'
  | 'homebrew'
  | 'system-jvm'
  | 'java-home'
  | 'system-path'
  | 'missing';

export interface DiscoveryResult {
  jarPath?: string;
  jarSource: DiscoverySource;
  javaPath?: string;
  javaSource: DiscoverySource;
  portableRoots: string[];
  searchedJarPaths: string[];
  searchedJavaPaths: string[];
  invalidUserJarPath?: string;
  invalidUserJavaPath?: string;
}

export interface DiscoveryFs {
  existsSync(targetPath: string): boolean;
  statSync(targetPath: string): { isFile(): boolean; isDirectory(): boolean };
  readdirSync(targetPath: string): string[];
  readHeaderBytes(targetPath: string, length: number): Buffer | undefined;
  isExecutableSync?(targetPath: string): boolean;
}

export interface DiscoveryOptions {
  platform?: NodeJS.Platform;
  env?: NodeJS.ProcessEnv;
  homeDir?: string;
  username?: string;
  extensionPath: string;
  workspaceFolders?: string[];
  userJarPath?: string;
  userJavaPath?: string;
  fsImpl?: DiscoveryFs;
  getJavaMajorVersion?: (javaPath: string) => number | undefined;
}

const defaultFsImpl: DiscoveryFs = {
  existsSync: (p) => fs.existsSync(p),
  statSync: (p) => fs.statSync(p),
  readdirSync: (p) => fs.readdirSync(p),
  readHeaderBytes: (p, length) => {
    let fd: number | undefined;
    try {
      fd = fs.openSync(p, 'r');
      const buf = Buffer.alloc(length);
      const bytesRead = fs.readSync(fd, buf, 0, length, 0);
      return buf.subarray(0, bytesRead);
    } catch {
      return undefined;
    } finally {
      if (fd !== undefined) {
        try {
          fs.closeSync(fd);
        } catch {
          // ignore close errors
        }
      }
    }
  },
  isExecutableSync: (p) => {
    try {
      fs.accessSync(p, fs.constants.X_OK);
      return true;
    } catch {
      return false;
    }
  },
};

function getPathModule(platform: NodeJS.Platform): typeof path.posix | typeof path.win32 {
  return platform === 'win32' ? path.win32 : path.posix;
}

function isRegularFile(filePath: string, fsImpl: DiscoveryFs): boolean {
  try {
    return fsImpl.existsSync(filePath) && fsImpl.statSync(filePath).isFile();
  } catch {
    return false;
  }
}

function isDirectory(dirPath: string, fsImpl: DiscoveryFs): boolean {
  try {
    return fsImpl.existsSync(dirPath) && fsImpl.statSync(dirPath).isDirectory();
  } catch {
    return false;
  }
}

function safeReadDir(dirPath: string, fsImpl: DiscoveryFs): string[] {
  try {
    return fsImpl.readdirSync(dirPath);
  } catch {
    return [];
  }
}

/**
 * Expand `~` and `${workspaceFolder}` tokens in user-configured paths,
 * and strip surrounding quotes if pasted via "Copy as path".
 */
export function expandConfiguredPath(
  rawPath: string,
  options: Pick<DiscoveryOptions, 'platform' | 'homeDir' | 'workspaceFolders'>
): string {
  const platform = options.platform ?? process.platform;
  const p = getPathModule(platform);
  const homeDir = options.homeDir ?? os.homedir();
  const firstWorkspace = options.workspaceFolders?.[0];

  let expanded = rawPath.trim();
  if (
    (expanded.startsWith('"') && expanded.endsWith('"')) ||
    (expanded.startsWith("'") && expanded.endsWith("'"))
  ) {
    expanded = expanded.slice(1, -1).trim();
  }

  if (expanded === '~') {
    expanded = homeDir;
  } else if (expanded.startsWith('~/') || expanded.startsWith('~\\')) {
    expanded = p.join(homeDir, expanded.slice(2));
  }

  if (firstWorkspace && expanded.includes('${workspaceFolder}')) {
    expanded = expanded.replaceAll('${workspaceFolder}', firstWorkspace);
  }

  return p.resolve(expanded);
}

/**
 * Verify that a discovered `java` binary matches the host OS executable format
 * and has execute permissions on POSIX (skipping `noexec` USB mounts or non-executable files).
 * Prevents selecting a Linux ELF `jdk/bin/java` from a USB stick when running on macOS ARM64.
 */
export function isCompatibleJavaBinary(
  filePath: string,
  platform: NodeJS.Platform,
  fsImpl: DiscoveryFs = defaultFsImpl
): boolean {
  if (!isRegularFile(filePath, fsImpl)) {
    return false;
  }

  if (platform !== 'win32' && fsImpl.isExecutableSync && !fsImpl.isExecutableSync(filePath)) {
    return false;
  }

  const header = fsImpl.readHeaderBytes(filePath, 4);
  if (!header || header.length < 2) {
    // If file is empty or unreadable, reject it.
    return false;
  }

  const isPe = header[0] === 0x4d && header[1] === 0x5a; // 'MZ'
  const isElf =
    header.length >= 4 &&
    header[0] === 0x7f &&
    header[1] === 0x45 &&
    header[2] === 0x4c &&
    header[3] === 0x46;
  const isShebang = header[0] === 0x23 && header[1] === 0x21; // '#!'
  const isMachO =
    header.length >= 4 &&
    ((header[0] === 0xfe && header[1] === 0xed && header[2] === 0xfa && (header[3] === 0xce || header[3] === 0xcf)) ||
      ((header[0] === 0xce || header[0] === 0xcf) && header[1] === 0xfa && header[2] === 0xed && header[3] === 0xfe) ||
      (header[0] === 0xca && header[1] === 0xfe && header[2] === 0xba && (header[3] === 0xbe || header[3] === 0xbf)) ||
      ((header[0] === 0xbe || header[0] === 0xbf) && header[1] === 0xba && header[2] === 0xfe && header[3] === 0xca));

  if (platform === 'win32') {
    return filePath.toLowerCase().endsWith('.exe') && isPe;
  }
  if (platform === 'darwin') {
    return (isMachO || isShebang) && !isElf && !isPe;
  }
  if (platform === 'linux') {
    return (isElf || isShebang) && !isMachO && !isPe;
  }
  return !isPe;
}

function sortVolumeEntries(entries: string[]): string[] {
  return [...entries].sort((a, b) => {
    const aPortable = a.toLowerCase() === 'portable' ? 0 : 1;
    const bPortable = b.toLowerCase() === 'portable' ? 0 : 1;
    if (aPortable !== bPortable) {
      return aPortable - bPortable;
    }
    return a.localeCompare(b);
  });
}

/**
 * Enumerate candidate mount/drive roots for PORTABLE USB drives on the current OS
 * without spawning any external shell or PowerShell processes.
 */
export function getCandidateVolumeRoots(
  platform: NodeJS.Platform,
  env: NodeJS.ProcessEnv,
  username: string,
  fsImpl: DiscoveryFs = defaultFsImpl
): string[] {
  const p = getPathModule(platform);
  const roots: string[] = [];
  const seen = new Set<string>();

  const addRoot = (candidate: string) => {
    if (!seen.has(candidate)) {
      seen.add(candidate);
      roots.push(candidate);
    }
  };

  if (platform === 'linux') {
    const mountParents = [
      username ? p.join('/run/media', username) : '',
      username ? p.join('/media', username) : '',
      '/media',
      '/mnt',
    ].filter(Boolean);

    for (const parent of mountParents) {
      if (!isDirectory(parent, fsImpl)) {
        continue;
      }
      const children = sortVolumeEntries(safeReadDir(parent, fsImpl));
      for (const child of children) {
        const full = p.join(parent, child);
        if (isDirectory(full, fsImpl)) {
          addRoot(full);
        }
      }
    }
  } else if (platform === 'darwin') {
    if (isDirectory('/Volumes', fsImpl)) {
      const children = sortVolumeEntries(safeReadDir('/Volumes', fsImpl));
      for (const child of children) {
        const full = p.join('/Volumes', child);
        if (isDirectory(full, fsImpl)) {
          addRoot(full);
        }
      }
    }
  } else if (platform === 'win32') {
    // Scan D:\ through Z:\ directly via Node fs to avoid flashing any PowerShell console window.
    for (let code = 'D'.charCodeAt(0); code <= 'Z'.charCodeAt(0); code++) {
      const driveRoot = `${String.fromCharCode(code)}:\\`;
      if (isDirectory(driveRoot, fsImpl)) {
        addRoot(driveRoot);
      }
    }
  }

  return roots;
}

function getJarCandidatesForVolume(
  volumeRoot: string,
  platform: NodeJS.Platform,
  fsImpl: DiscoveryFs
): string[] {
  const p = getPathModule(platform);
  const candidates = [
    p.join(volumeRoot, 'Portable', 'Apps', 'TigerJython-Linux', 'TigerJython', 'bin', 'tigerjython2.jar'),
    p.join(volumeRoot, 'Portable', 'Apps', 'TigerJython', 'bin', 'tigerjython2.jar'),
    p.join(volumeRoot, 'TigerJython-Linux', 'TigerJython', 'bin', 'tigerjython2.jar'),
    p.join(volumeRoot, 'TigerJython', 'bin', 'tigerjython2.jar'),
  ];

  // Also check any Portable/Apps/TigerJython* folder variants (e.g. TigerJython-Win, TigerJython-Mac).
  const appsDir = p.join(volumeRoot, 'Portable', 'Apps');
  if (isDirectory(appsDir, fsImpl)) {
    for (const entry of safeReadDir(appsDir, fsImpl)) {
      if (entry.toLowerCase().startsWith('tigerjython')) {
        candidates.push(p.join(appsDir, entry, 'TigerJython', 'bin', 'tigerjython2.jar'));
        candidates.push(p.join(appsDir, entry, 'bin', 'tigerjython2.jar'));
      }
    }
  }

  return Array.from(new Set(candidates));
}

function getPortableJavaCandidates(
  portableRoots: string[],
  jarPath: string | undefined,
  platform: NodeJS.Platform,
  fsImpl: DiscoveryFs
): string[] {
  const p = getPathModule(platform);
  const javaExe = platform === 'win32' ? 'java.exe' : 'java';
  const candidates: string[] = [];

  if (jarPath) {
    const binDir = p.dirname(jarPath); // .../TigerJython/bin
    const tjDir = p.dirname(binDir); // .../TigerJython
    const bundleDir = p.dirname(tjDir); // .../TigerJython-Linux
    const appsDir = p.dirname(bundleDir); // .../Apps

    candidates.push(
      p.join(tjDir, 'jdk', 'bin', javaExe),
      p.join(tjDir, 'jre', 'bin', javaExe),
      p.join(bundleDir, 'jdk', 'bin', javaExe),
      p.join(bundleDir, 'jre', 'bin', javaExe),
      p.join(appsDir, 'CommonFiles', 'JDK', 'bin', javaExe),
      p.join(appsDir, 'CommonFiles', 'Java', 'bin', javaExe)
    );
  }

  for (const root of portableRoots) {
    candidates.push(
      p.join(root, 'Portable', 'Apps', 'TigerJython-Linux', 'jdk', 'bin', javaExe),
      p.join(root, 'Portable', 'Apps', 'TigerJython-Linux', 'jre', 'bin', javaExe),
      p.join(root, 'Portable', 'Apps', 'TigerJython-Linux', 'TigerJython', 'jdk', 'bin', javaExe),
      p.join(root, 'Portable', 'Apps', 'TigerJython-Linux', 'TigerJython', 'jre', 'bin', javaExe),
      p.join(root, 'Portable', 'Apps', 'CommonFiles', 'JDK', 'bin', javaExe),
      p.join(root, 'Portable', 'Apps', 'CommonFiles', 'Java', 'bin', javaExe),
      p.join(root, 'jdk', 'bin', javaExe),
      p.join(root, 'jre', 'bin', javaExe)
    );

    const appsDir = p.join(root, 'Portable', 'Apps');
    if (isDirectory(appsDir, fsImpl)) {
      for (const entry of safeReadDir(appsDir, fsImpl)) {
        if (entry.toLowerCase().startsWith('tigerjython')) {
          candidates.push(p.join(appsDir, entry, 'jdk', 'bin', javaExe));
          candidates.push(p.join(appsDir, entry, 'jre', 'bin', javaExe));
        }
      }
    }
  }

  return Array.from(new Set(candidates));
}

function getSystemJavaCandidates(
  platform: NodeJS.Platform,
  env: NodeJS.ProcessEnv,
  fsImpl: DiscoveryFs
): Array<{ path: string; source: DiscoverySource }> {
  const p = getPathModule(platform);
  const javaExe = platform === 'win32' ? 'java.exe' : 'java';
  const results: Array<{ path: string; source: DiscoverySource }> = [];

  let hasMacOsJvmBundle = false;
  if (platform === 'darwin') {
    // Apple Silicon Homebrew OpenJDK
    results.push({ path: '/opt/homebrew/opt/openjdk/bin/java', source: 'homebrew' });
    for (const prefix of ['/opt/homebrew/opt', '/usr/local/opt']) {
      if (isDirectory(prefix, fsImpl)) {
        const entries = safeReadDir(prefix, fsImpl)
          .filter((name) => name === 'openjdk' || name.startsWith('openjdk@'))
          .sort()
          .reverse();
        for (const entry of entries) {
          results.push({ path: p.join(prefix, entry, 'bin', 'java'), source: 'homebrew' });
        }
      }
    }

    // Standard macOS JVM bundles
    for (const jvmBase of [
      '/Library/Java/JavaVirtualMachines',
      '/System/Library/Java/JavaVirtualMachines',
    ]) {
      if (isDirectory(jvmBase, fsImpl)) {
        const bundles = safeReadDir(jvmBase, fsImpl).sort().reverse();
        if (bundles.length > 0) {
          hasMacOsJvmBundle = true;
        }
        for (const entry of bundles) {
          results.push({
            path: p.join(jvmBase, entry, 'Contents', 'Home', 'bin', 'java'),
            source: 'system-jvm',
          });
        }
      }
    }
  }

  if (platform === 'win32') {
    const programFilesDirs = [
      env.ProgramFiles || 'C:\\Program Files',
      env['ProgramFiles(x86)'] || '',
      env.LOCALAPPDATA ? p.join(env.LOCALAPPDATA, 'Programs') : '',
    ].filter(Boolean);

    for (const base of programFilesDirs) {
      for (const vendor of ['Eclipse Adoptium', 'Java', 'Microsoft', 'Zulu', 'AdoptOpenJDK', 'Amazon Corretto']) {
        const vendorDir = p.join(base, vendor);
        if (isDirectory(vendorDir, fsImpl)) {
          for (const sub of safeReadDir(vendorDir, fsImpl).sort().reverse()) {
            results.push({ path: p.join(vendorDir, sub, 'bin', 'java.exe'), source: 'system-jvm' });
          }
        }
      }
    }
  }

  if (env.JAVA_HOME) {
    results.push({
      path: p.join(env.JAVA_HOME, 'bin', javaExe),
      source: 'java-home',
    });
  }

  if (platform === 'linux') {
    results.push({ path: '/usr/bin/java', source: 'system-jvm' });
  }

  const pathEnv = env.PATH || env.Path || '';
  const pathDelimiter = platform === 'win32' ? ';' : ':';
  for (const dir of pathEnv.split(pathDelimiter)) {
    const trimmed = dir.trim();
    if (trimmed) {
      const candidatePath = p.join(trimmed, javaExe);
      // On macOS, /usr/bin/java is an OS stub that fails with a modal dialog if no JVM bundle exists
      if (platform === 'darwin' && candidatePath === '/usr/bin/java' && !hasMacOsJvmBundle && !env.JAVA_HOME) {
        continue;
      }
      results.push({ path: candidatePath, source: 'system-path' });
    }
  }

  if (platform === 'darwin' && (hasMacOsJvmBundle || Boolean(env.JAVA_HOME))) {
    results.push({ path: '/usr/bin/java', source: 'system-jvm' });
  }

  return results;
}

/**
 * Discover both `tigerjython2.jar` and a compatible `java` executable across
 * user settings, workspace, bundled extension directory, PORTABLE USB drives,
 * Homebrew / system JDKs, JAVA_HOME, and PATH.
 */
export function discoverRuntime(options: DiscoveryOptions): DiscoveryResult {
  const platform = options.platform ?? process.platform;
  const env = options.env ?? process.env;
  const fsImpl = options.fsImpl ?? defaultFsImpl;
  const p = getPathModule(platform);
  const homeDir = options.homeDir ?? os.homedir();
  const username = options.username ?? env.USER ?? env.USERNAME ?? (() => {
    try {
      return os.userInfo().username;
    } catch {
      return '';
    }
  })();

  const searchedJarPaths: string[] = [];
  const searchedJavaPaths: string[] = [];
  const portableRoots: string[] = [];

  let jarPath: string | undefined;
  let jarSource: DiscoverySource = 'missing';
  let invalidUserJarPath: string | undefined;

  // 1. User setting override for tigerjython2.jar
  if (options.userJarPath && options.userJarPath.trim().length > 0) {
    const resolved = expandConfiguredPath(options.userJarPath, {
      platform,
      homeDir,
      workspaceFolders: options.workspaceFolders,
    });
    searchedJarPaths.push(resolved);
    if (isRegularFile(resolved, fsImpl)) {
      jarPath = resolved;
      jarSource = 'user-setting';
    } else {
      invalidUserJarPath = resolved;
    }
  }

  // 2. Workspace fallback: ${workspaceFolder}/.tigerjython/tigerjython2.jar
  if (!jarPath && options.workspaceFolders) {
    for (const folder of options.workspaceFolders) {
      const candidate = p.join(folder, '.tigerjython', 'tigerjython2.jar');
      searchedJarPaths.push(candidate);
      if (isRegularFile(candidate, fsImpl)) {
        jarPath = candidate;
        jarSource = 'workspace';
        break;
      }
    }
  }

  // 3. Extension bundled fallback: <extensionPath>/bin/tigerjython2.jar
  if (!jarPath) {
    const bundled = p.join(options.extensionPath, 'bin', 'tigerjython2.jar');
    searchedJarPaths.push(bundled);
    if (isRegularFile(bundled, fsImpl)) {
      jarPath = bundled;
      jarSource = 'extension-bundled';
    }
  }

  // 4. PORTABLE volume discovery (always enumerate portableRoots so portable JRE can also be discovered)
  const volumeRoots = getCandidateVolumeRoots(platform, env, username, fsImpl);
  for (const root of volumeRoots) {
    if (
      p.basename(root).toLowerCase() === 'portable' ||
      isDirectory(p.join(root, 'Portable'), fsImpl)
    ) {
      portableRoots.push(root);
    }
    if (!jarPath) {
      for (const candidate of getJarCandidatesForVolume(root, platform, fsImpl)) {
        searchedJarPaths.push(candidate);
        if (isRegularFile(candidate, fsImpl)) {
          jarPath = candidate;
          jarSource = 'portable-drive';
          if (!portableRoots.includes(root)) {
            portableRoots.push(root);
          }
          break;
        }
      }
    }
  }

  // Java Binary Discovery
  let javaPath: string | undefined;
  let javaSource: DiscoverySource = 'missing';
  let invalidUserJavaPath: string | undefined;

  // 1. User setting override for java
  if (options.userJavaPath && options.userJavaPath.trim().length > 0) {
    const resolved = expandConfiguredPath(options.userJavaPath, {
      platform,
      homeDir,
      workspaceFolders: options.workspaceFolders,
    });
    searchedJavaPaths.push(resolved);
    if (isCompatibleJavaBinary(resolved, platform, fsImpl)) {
      javaPath = resolved;
      javaSource = 'user-setting';
    } else {
      invalidUserJavaPath = resolved;
    }
  }

  // 2. Portable JRE/JDK on PORTABLE drive (or alongside discovered jar)
  if (!javaPath) {
    for (const candidate of getPortableJavaCandidates(portableRoots, jarPath, platform, fsImpl)) {
      searchedJavaPaths.push(candidate);
      if (isCompatibleJavaBinary(candidate, platform, fsImpl)) {
        javaPath = candidate;
        javaSource = 'portable-drive';
        break;
      }
    }
  }

  // 3. Homebrew, System JVMs, JAVA_HOME, and PATH
  // Prefer Java <= 25 because Java 26+ removed javax.swing.JApplet (JEP 504),
  // which TigerJython's gturtle/gpanel/gamegrid libraries require.
  if (!javaPath) {
    const getMajor =
      options.getJavaMajorVersion ??
      (options.fsImpl ? undefined : detectJavaMajorVersion);
    const seenJava = new Set<string>(searchedJavaPaths);
    let fallbackJavaPath: string | undefined;
    let fallbackJavaSource: DiscoverySource = 'missing';

    for (const candidate of getSystemJavaCandidates(platform, env, fsImpl)) {
      if (seenJava.has(candidate.path)) {
        continue;
      }
      seenJava.add(candidate.path);
      searchedJavaPaths.push(candidate.path);
      if (!isCompatibleJavaBinary(candidate.path, platform, fsImpl)) {
        continue;
      }

      const major = getMajor ? getMajor(candidate.path) : undefined;
      if (major !== undefined && major >= 26) {
        if (!fallbackJavaPath) {
          fallbackJavaPath = candidate.path;
          fallbackJavaSource = candidate.source;
        }
        continue;
      }

      javaPath = candidate.path;
      javaSource = candidate.source;
      break;
    }

    if (!javaPath && fallbackJavaPath) {
      javaPath = fallbackJavaPath;
      javaSource = fallbackJavaSource;
    }
  }

  return {
    jarPath,
    jarSource,
    javaPath,
    javaSource,
    portableRoots,
    searchedJarPaths,
    searchedJavaPaths,
    invalidUserJarPath,
    invalidUserJavaPath,
  };
}
