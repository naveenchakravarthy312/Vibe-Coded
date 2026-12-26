import test from 'node:test';
import assert from 'node:assert/strict';
import { execFileSync, spawnSync } from 'node:child_process';
import * as fs from 'node:fs';
import * as os from 'node:os';
import * as path from 'node:path';
import {
  DiscoveryFs,
  discoverRuntime,
  expandConfiguredPath,
  isCompatibleJavaBinary,
} from '../discovery';
import {
  buildJvmArgs,
  buildTerminalCommand,
  detectJavaMajorVersion,
  detectDisplay,
  detectLinuxUiScale,
  isHeadlessError,
  parseGsettingsScale,
  parseJavaMajorVersion,
  parseXrdbDpiScale,
  quoteForShell,
  scriptUsesStdinInput,
  TracebackParser,
} from '../executionUtils';
import {
  isTigerJythonDocument,
  loadStubIndex,
  preprocessTigerJythonSyntax,
} from '../stubParser';
import { computeUpdatedExtraPaths } from '../stubUtils';

const ELF_HEADER = Buffer.from([0x7f, 0x45, 0x4c, 0x46]);
const MACHO_HEADER = Buffer.from([0xcf, 0xfa, 0xed, 0xfe]);
const PE_HEADER = Buffer.from([0x4d, 0x5a, 0x90, 0x00]);
const JAR_HEADER = Buffer.from([0x50, 0x4b, 0x03, 0x04]);

function createMockFs(
  files: Record<string, Buffer>,
  platform: NodeJS.Platform = 'linux'
): DiscoveryFs {
  const norm = (p: string) => (platform === 'win32' ? p.replace(/\//g, '\\').toLowerCase() : p);
  const fileMap = new Map<string, Buffer>();
  const dirSet = new Set<string>();

  const pathMod = platform === 'win32' ? path.win32 : path.posix;

  for (const [rawPath, content] of Object.entries(files)) {
    const key = norm(rawPath);
    fileMap.set(key, content);
    let cur = pathMod.dirname(rawPath);
    while (cur && cur !== norm(cur) + 'impossible' && !dirSet.has(norm(cur))) {
      dirSet.add(norm(cur));
      const parent = pathMod.dirname(cur);
      if (parent === cur) {
        break;
      }
      cur = parent;
    }
  }

  return {
    existsSync(targetPath: string): boolean {
      const k = norm(targetPath);
      return fileMap.has(k) || dirSet.has(k);
    },
    statSync(targetPath: string) {
      const k = norm(targetPath);
      return {
        isFile: () => fileMap.has(k),
        isDirectory: () => dirSet.has(k),
      };
    },
    readdirSync(targetPath: string): string[] {
      const prefixNorm = norm(targetPath);
      const children = new Set<string>();
      const sep = platform === 'win32' ? '\\' : '/';
      const baseWithSep = prefixNorm.endsWith(sep) ? prefixNorm : prefixNorm + sep;

      for (const orig of Object.keys(files)) {
        const origNorm = norm(orig);
        if (origNorm.startsWith(baseWithSep)) {
          const rest = orig.slice(baseWithSep.length);
          const firstSeg = rest.split(/[/\\]/)[0];
          if (firstSeg) {
            children.add(firstSeg);
          }
        }
      }
      return Array.from(children);
    },
    readHeaderBytes(targetPath: string, length: number): Buffer | undefined {
      const buf = fileMap.get(norm(targetPath));
      return buf ? buf.subarray(0, length) : undefined;
    },
  };
}

test('Linux PORTABLE USB drive auto-discovery finds jar and portable JRE', () => {
  const mockFs = createMockFs({
    '/run/media/naveen/PORTABLE/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar':
      JAR_HEADER,
    '/run/media/naveen/PORTABLE/Portable/Apps/TigerJython-Linux/jdk/bin/java': ELF_HEADER,
    '/usr/bin/java': ELF_HEADER,
  });

  const res = discoverRuntime({
    platform: 'linux',
    username: 'naveen',
    env: { PATH: '/usr/bin' },
    extensionPath: '/home/naveen/.vscode/extensions/tigerjython-companion',
    workspaceFolders: ['/home/naveen/projects/turtle'],
    fsImpl: mockFs,
  });

  assert.equal(
    res.jarPath,
    '/run/media/naveen/PORTABLE/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar'
  );
  assert.equal(res.jarSource, 'portable-drive');
  assert.equal(
    res.javaPath,
    '/run/media/naveen/PORTABLE/Portable/Apps/TigerJython-Linux/jdk/bin/java'
  );
  assert.equal(res.javaSource, 'portable-drive');
});

test('ARM64 macOS discovers PORTABLE jar on /Volumes and skips Linux ELF java for Homebrew', () => {
  const mockFs = createMockFs({
    '/Volumes/PORTABLE/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar':
      JAR_HEADER,
    '/Volumes/PORTABLE/Portable/Apps/TigerJython-Linux/jdk/bin/java': ELF_HEADER,
    '/opt/homebrew/opt/openjdk/bin/java': MACHO_HEADER,
    '/usr/bin/java': MACHO_HEADER,
  });

  const res = discoverRuntime({
    platform: 'darwin',
    username: 'student',
    env: { PATH: '/opt/homebrew/bin:/usr/bin' },
    extensionPath: '/Users/student/.vscode/extensions/tigerjython-companion',
    fsImpl: mockFs,
  });

  assert.equal(
    res.jarPath,
    '/Volumes/PORTABLE/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar'
  );
  assert.equal(res.jarSource, 'portable-drive');
  assert.equal(res.javaPath, '/opt/homebrew/opt/openjdk/bin/java');
  assert.equal(res.javaSource, 'homebrew');
});

test('Windows drive scan D:-Z: discovers PORTABLE jar and java.exe', () => {
  const mockFs = createMockFs(
    {
      'E:\\Portable\\Apps\\TigerJython-Linux\\TigerJython\\bin\\tigerjython2.jar': JAR_HEADER,
      'E:\\Portable\\Apps\\TigerJython-Linux\\jdk\\bin\\java.exe': PE_HEADER,
    },
    'win32'
  );

  const res = discoverRuntime({
    platform: 'win32',
    username: 'student',
    env: { PATH: 'C:\\Windows\\System32' },
    extensionPath: 'C:\\Users\\student\\.vscode\\extensions\\tigerjython-companion',
    fsImpl: mockFs,
  });

  assert.equal(
    res.jarPath,
    'E:\\Portable\\Apps\\TigerJython-Linux\\TigerJython\\bin\\tigerjython2.jar'
  );
  assert.equal(res.jarSource, 'portable-drive');
  assert.equal(res.javaPath, 'E:\\Portable\\Apps\\TigerJython-Linux\\jdk\\bin\\java.exe');
  assert.equal(res.javaSource, 'portable-drive');
});

test('User override takes priority over workspace, bundled, and PORTABLE', () => {
  const mockFs = createMockFs({
    '/custom/tigerjython2.jar': JAR_HEADER,
    '/ws/.tigerjython/tigerjython2.jar': JAR_HEADER,
    '/ext/bin/tigerjython2.jar': JAR_HEADER,
    '/custom/java': ELF_HEADER,
    '/usr/bin/java': ELF_HEADER,
  });

  const res = discoverRuntime({
    platform: 'linux',
    userJarPath: '/custom/tigerjython2.jar',
    userJavaPath: '/custom/java',
    extensionPath: '/ext',
    workspaceFolders: ['/ws'],
    env: { PATH: '/usr/bin' },
    fsImpl: mockFs,
  });

  assert.equal(res.jarPath, '/custom/tigerjython2.jar');
  assert.equal(res.jarSource, 'user-setting');
  assert.equal(res.javaPath, '/custom/java');
  assert.equal(res.javaSource, 'user-setting');
});

test('Workspace .tigerjython fallback takes priority over bundled bin/', () => {
  const mockFs = createMockFs({
    '/ws/.tigerjython/tigerjython2.jar': JAR_HEADER,
    '/ext/bin/tigerjython2.jar': JAR_HEADER,
    '/usr/bin/java': ELF_HEADER,
  });

  const res = discoverRuntime({
    platform: 'linux',
    extensionPath: '/ext',
    workspaceFolders: ['/ws'],
    env: { PATH: '/usr/bin' },
    fsImpl: mockFs,
  });

  assert.equal(res.jarPath, '/ws/.tigerjython/tigerjython2.jar');
  assert.equal(res.jarSource, 'workspace');
});

test('Bundled extension bin/tigerjython2.jar fallback works when workspace & USB absent', () => {
  const mockFs = createMockFs({
    '/ext/bin/tigerjython2.jar': JAR_HEADER,
    '/usr/bin/java': ELF_HEADER,
  });

  const res = discoverRuntime({
    platform: 'linux',
    extensionPath: '/ext',
    workspaceFolders: ['/ws'],
    env: { PATH: '/usr/bin' },
    fsImpl: mockFs,
  });

  assert.equal(res.jarPath, '/ext/bin/tigerjython2.jar');
  assert.equal(res.jarSource, 'extension-bundled');
});

test('isCompatibleJavaBinary validates ELF vs Mach-O vs PE properly', () => {
  const mockFs = createMockFs({
    '/lin/java': ELF_HEADER,
    '/mac/java': MACHO_HEADER,
    '/win/java.exe': PE_HEADER,
  });

  assert.equal(isCompatibleJavaBinary('/lin/java', 'linux', mockFs), true);
  assert.equal(isCompatibleJavaBinary('/lin/java', 'darwin', mockFs), false);
  assert.equal(isCompatibleJavaBinary('/mac/java', 'darwin', mockFs), true);
  assert.equal(isCompatibleJavaBinary('/mac/java', 'linux', mockFs), false);
  assert.equal(isCompatibleJavaBinary('/win/java.exe', 'win32', mockFs), true);
});

test('expandConfiguredPath expands ~ and ${workspaceFolder}', () => {
  assert.equal(
    expandConfiguredPath('~/jars/tigerjython2.jar', {
      platform: 'linux',
      homeDir: '/home/alice',
    }),
    '/home/alice/jars/tigerjython2.jar'
  );
  assert.equal(
    expandConfiguredPath('${workspaceFolder}/bin/tigerjython2.jar', {
      platform: 'linux',
      homeDir: '/home/alice',
      workspaceFolders: ['/work/project'],
    }),
    '/work/project/bin/tigerjython2.jar'
  );
});

test('buildJvmArgs applies Retina Metal flags on macOS and uiScale on Linux/Windows', () => {
  assert.deepEqual(buildJvmArgs({ platform: 'darwin', uiScale: 'auto' }), [
    '-Dapple.awt.application.name=TigerJython',
    '-Dsun.java2d.metal=true',
  ]);

  assert.deepEqual(
    buildJvmArgs({ platform: 'linux', uiScale: '1.5', extraJvmArgs: ['-Xmx512m'] }),
    ['-Dsun.java2d.uiScale=1.5', '-Xmx512m']
  );

  assert.deepEqual(
    buildJvmArgs({ platform: 'linux', uiScale: 'auto', detectedLinuxScale: '2' }),
    ['-Dsun.java2d.uiScale=2']
  );

  assert.deepEqual(buildJvmArgs({ platform: 'win32', uiScale: '2' }), ['-Dsun.java2d.uiScale=2']);
});

test('scriptUsesStdinInput distinguishes input() from inputInt()/comments', () => {
  assert.equal(scriptUsesStdinInput('n = inputInt("Sides:")\nfd(100)'), false);
  assert.equal(scriptUsesStdinInput('# input("commented out")\nmsgDlg("hi")'), false);
  assert.equal(scriptUsesStdinInput('name = input("Your name: ")'), true);
  assert.equal(scriptUsesStdinInput('name = raw_input("Your name: ")'), true);
});

test('TracebackParser extracts Jython stack traces and syntax errors', () => {
  const parser = new TracebackParser('/work/spiral.py');
  const d1 = parser.push(
    'Traceback (most recent call last):\n' +
      '  File "/work/spiral.py", line 7, in <module>\n' +
      "NameError: name 'forwrd' is not defined\n"
  );
  assert.equal(d1.length, 1);
  assert.equal(d1[0].filePath, '/work/spiral.py');
  assert.equal(d1[0].line, 7);
  assert.equal(d1[0].message, "NameError: name 'forwrd' is not defined");

  const d2 = parser.push(
    "SyntaxError: ('no viable alternative at input', ('/work/spiral.py', 4, 5, 'repeat'))\n"
  );
  assert.equal(d2.length, 1);
  assert.equal(d2[0].line, 4);
  assert.equal(d2[0].column, 5);
});

test('computeUpdatedExtraPaths appends stubs cleanly and replaces stale extension paths', () => {
  const res1 = computeUpdatedExtraPaths(['/other/lib'], '/ext/v2/tigerjython-companion/stubs');
  assert.equal(res1.changed, true);
  assert.deepEqual(res1.paths, ['/other/lib', '/ext/v2/tigerjython-companion/stubs']);

  const res2 = computeUpdatedExtraPaths(
    ['/other/lib', '/old/tigerjython-companion-0.9.0/stubs'],
    '/ext/v2/tigerjython-companion/stubs'
  );
  assert.equal(res2.changed, true);
  assert.deepEqual(res2.paths, ['/other/lib', '/ext/v2/tigerjython-companion/stubs']);

  const res3 = computeUpdatedExtraPaths(
    ['/ext/v2/tigerjython-companion/stubs'],
    '/ext/v2/tigerjython-companion/stubs'
  );
  assert.equal(res3.changed, false);
});

test('parseGsettingsScale ignores uint32 prefix and handles 0/1/2/3 correctly', () => {
  assert.equal(parseGsettingsScale('uint32 0\n'), undefined);
  assert.equal(parseGsettingsScale('uint32 1\n'), undefined);
  assert.equal(parseGsettingsScale('uint32 2\n'), '2');
  assert.equal(parseGsettingsScale('uint32 3'), '3');
  assert.equal(parseGsettingsScale('2'), '2');
});

test('parseXrdbDpiScale converts HiDPI values accurately', () => {
  assert.equal(parseXrdbDpiScale('Xft.dpi:\t96\n'), undefined);
  assert.equal(parseXrdbDpiScale('Xft.dpi:\t144\n'), '1.5');
  assert.equal(parseXrdbDpiScale('Xft.dpi:\t192\n'), '2');
  assert.equal(parseXrdbDpiScale('Xft.dpi:\t120\n'), '1.25');
});

test('detectLinuxUiScale never returns bogus 32 on GNOME uint32 output', () => {
  const detected = detectLinuxUiScale({});
  if (detected !== undefined) {
    assert.ok(Number(detected) > 1 && Number(detected) <= 4, `Unexpected scale: ${detected}`);
  }
});

test('Non-executable noexec USB java falls back to system /usr/bin/java', () => {
  const baseFs = createMockFs({
    '/run/media/naveen/PORTABLE/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar':
      JAR_HEADER,
    '/run/media/naveen/PORTABLE/Portable/Apps/TigerJython-Linux/jdk/bin/java': ELF_HEADER,
    '/usr/bin/java': ELF_HEADER,
  });
  const mockFs: DiscoveryFs = {
    ...baseFs,
    isExecutableSync: (p) => !p.startsWith('/run/media/'),
  };

  const res = discoverRuntime({
    platform: 'linux',
    username: 'naveen',
    env: { PATH: '/usr/bin' },
    extensionPath: '/ext',
    fsImpl: mockFs,
  });

  assert.equal(res.jarSource, 'portable-drive');
  assert.equal(res.javaPath, '/usr/bin/java');
  assert.equal(res.javaSource, 'system-jvm');
});

test('macOS skips /usr/bin/java stub when no JVM bundles or Homebrew exist', () => {
  const mockFs = createMockFs({
    '/Volumes/PORTABLE/Portable/Apps/TigerJython-Linux/TigerJython/bin/tigerjython2.jar':
      JAR_HEADER,
    '/usr/bin/java': MACHO_HEADER,
  });

  const res = discoverRuntime({
    platform: 'darwin',
    username: 'student',
    env: { PATH: '/usr/bin:/bin' },
    extensionPath: '/ext',
    fsImpl: mockFs,
  });

  assert.equal(res.jarSource, 'portable-drive');
  assert.equal(res.javaPath, undefined);
  assert.equal(res.javaSource, 'missing');
});

test('expandConfiguredPath strips pasted surrounding quotes', () => {
  assert.equal(
    expandConfiguredPath('"/custom/tigerjython2.jar"', {
      platform: 'linux',
      homeDir: '/home/alice',
    }),
    '/custom/tigerjython2.jar'
  );
});

test('scriptUsesStdinInput ignores string literals and def input(), catches input() after hex color', () => {
  assert.equal(scriptUsesStdinInput('label("Please input(x) here")'), false);
  assert.equal(scriptUsesStdinInput('"""\nExample: input("name")\n"""\nfd(50)'), false);
  assert.equal(scriptUsesStdinInput('def input(x):\n    return x'), false);
  assert.equal(scriptUsesStdinInput('setPenColor("#ff0000"); x = input("Value: ")'), true);
});

test('TracebackParser ignores normal stdout Line N: and handles Java exceptions & carets', () => {
  const parser = new TracebackParser('/work/demo.py');
  assert.deepEqual(parser.push('Line 1: Hello World\nLine 2: Done\n'), []);

  const caretDiags = parser.push(
    '  File "/work/demo.py", line 4\n' +
      '    repeat 4\n' +
      '           ^\n' +
      "SyntaxError: mismatched input '\\n' expecting COLON\n"
  );
  assert.equal(caretDiags.length, 1);
  assert.equal(caretDiags[0].line, 4);
  assert.equal(caretDiags[0].column, 8);

  const javaExc = parser.push(
    'Traceback (most recent call last):\n' +
      '  File "/work/demo.py", line 12, in <module>\n' +
      'java.lang.NullPointerException\n'
  );
  assert.equal(javaExc.length, 1);
  assert.equal(javaExc[0].line, 12);
  assert.equal(javaExc[0].message, 'java.lang.NullPointerException');
});

test('TextMate repeat grammar highlights repeat blocks without false positives', () => {
  const grammarPath = path.resolve(__dirname, '../../syntaxes/tigerjython.tmLanguage.json');
  const grammar = JSON.parse(fs.readFileSync(grammarPath, 'utf8'));
  const re = new RegExp(grammar.repository['repeat-keyword'].match);

  assert.ok(re.test('repeat:'));
  assert.ok(re.test('    repeat 4:'));
  assert.ok(re.test('repeat n + 1: # draw polygon'));
  assert.ok(!re.test('repeat = {"a": 1}'));
  assert.ok(!re.test('repeat: int = 4'));
  assert.ok(!re.test('repeat_count = 5'));
  assert.ok(!re.test('def repeat():'));
});

test('End-to-end real java -jar execution with JVM flags and traceback parsing', (t) => {
  const hasJava = spawnSync('java', ['-version']).status === 0;
  const hasJavac = spawnSync('javac', ['-version']).status === 0;
  const hasJar = spawnSync('jar', ['--version']).status === 0;
  if (!hasJava || !hasJavac || !hasJar) {
    t.skip('JDK tools (java/javac/jar) not available');
    return;
  }

  const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'tj-companion-e2e-'));
  try {
    const javaSrc = path.join(tmpDir, 'MockTJ.java');
    fs.writeFileSync(
      javaSrc,
      [
        'import java.nio.file.*;',
        'public class MockTJ {',
        '  public static void main(String[] args) throws Exception {',
        '    String scale = System.getProperty("sun.java2d.uiScale", "unset");',
        '    System.out.println("Line 1: uiScale=" + scale);',
        '    boolean hideEditor = false;',
        '    boolean autorun = false;',
        '    String scriptPath = null;',
        '    for (String a : args) {',
        '      if ("--hideeditor".equals(a)) hideEditor = true;',
        '      else if ("--autorun".equals(a)) autorun = true;',
        '      else scriptPath = a;',
        '    }',
        '    if (hideEditor && autorun && scriptPath != null) {',
        '      String script = Files.readString(Path.of(scriptPath));',
        '      if (script.contains("RAISE_ERR")) {',
        '        System.err.println("Traceback (most recent call last):");',
        '        System.err.println("  File \\"" + scriptPath + "\\", line 3, in <module>");',
        '        System.err.println("NameError: name \'RAISE_ERR\' is not defined");',
        '        System.exit(1);',
        '      }',
        '      System.out.println("DIRECT_OK:" + scriptPath);',
        '    }',
        '  }',
        '}',
      ].join('\n')
    );

    execFileSync('javac', [javaSrc], { cwd: tmpDir });
    const mockJar = path.join(tmpDir, 'tigerjython2.jar');
    execFileSync('jar', ['cfe', mockJar, 'MockTJ', 'MockTJ.class'], { cwd: tmpDir });

    const okScript = path.join(tmpDir, 'ok.py');
    fs.writeFileSync(okScript, 'from gturtle import *\nmakeTurtle()\nfd(50)\n');

    const jvmArgs = buildJvmArgs({ platform: process.platform, uiScale: '1.5' });
    const okRun = spawnSync(
      'java',
      [...jvmArgs, '-jar', mockJar, '--hideeditor', '--autorun', okScript],
      { encoding: 'utf8' }
    );
    assert.equal(okRun.status, 0);
    assert.match(okRun.stdout, /DIRECT_OK:/);
    if (process.platform === 'linux' || process.platform === 'win32') {
      assert.match(okRun.stdout, /uiScale=1\.5/);
    }
    const okParser = new TracebackParser(okScript);
    assert.deepEqual([...okParser.push(okRun.stdout), ...okParser.flush()], []);

    const errScript = path.join(tmpDir, 'bad.py');
    fs.writeFileSync(errScript, 'from gturtle import *\nmakeTurtle()\nRAISE_ERR\n');
    const errRun = spawnSync(
      'java',
      [...jvmArgs, '-jar', mockJar, '--hideeditor', '--autorun', errScript],
      { encoding: 'utf8' }
    );
    assert.equal(errRun.status, 1);
    const errParser = new TracebackParser(errScript);
    const diags = [...errParser.push(errRun.stderr), ...errParser.flush()];
    assert.equal(diags.length, 1);
    assert.equal(diags[0].filePath, errScript);
    assert.equal(diags[0].line, 3);
    assert.equal(diags[0].message, "NameError: name 'RAISE_ERR' is not defined");
  } finally {
    fs.rmSync(tmpDir, { recursive: true, force: true });
  }
});

test('parseJavaMajorVersion handles Java 8, 11, 17, 21, 24, and 25 formats', () => {
  assert.equal(parseJavaMajorVersion('java version "1.8.0_412"\n'), 8);
  assert.equal(parseJavaMajorVersion('openjdk version "11.0.22" 2024-01-16\n'), 11);
  assert.equal(parseJavaMajorVersion('openjdk version "17.0.10"\n'), 17);
  assert.equal(parseJavaMajorVersion('openjdk version "21.0.3"\n'), 21);
  assert.equal(parseJavaMajorVersion('openjdk version "24"\n'), 24);
  assert.equal(parseJavaMajorVersion('openjdk version "25.0.5.1" 2026-11-17\n'), 25);
});

test('buildJvmArgs adds Java 24+ native-access and Unsafe suppression flags only on Java >= 24', () => {
  assert.deepEqual(
    buildJvmArgs({ platform: 'linux', uiScale: '1', javaMajorVersion: 21 }),
    ['-Dsun.java2d.uiScale=1']
  );

  assert.deepEqual(
    buildJvmArgs({ platform: 'linux', uiScale: '1', javaMajorVersion: 25 }),
    [
      '-Dsun.java2d.uiScale=1',
      '--enable-native-access=ALL-UNNAMED',
      '--sun-misc-unsafe-memory-access=allow',
    ]
  );

  // Does not duplicate if user already configured them in extraJvmArgs
  assert.deepEqual(
    buildJvmArgs({
      platform: 'darwin',
      uiScale: 'auto',
      javaMajorVersion: 25,
      extraJvmArgs: ['--enable-native-access=ALL-UNNAMED'],
    }),
    [
      '-Dapple.awt.application.name=TigerJython',
      '-Dsun.java2d.metal=true',
      '--sun-misc-unsafe-memory-access=allow',
      '--enable-native-access=ALL-UNNAMED',
    ]
  );

  if (spawnSync('java', ['-version']).status === 0) {
    const hostMajor = detectJavaMajorVersion('java');
    assert.ok(hostMajor !== undefined && hostMajor >= 8, `Unexpected Java version: ${hostMajor}`);
  }
});

test('loadStubIndex parses all bundled TigerJython stubs with signatures, classes, and constants', () => {
  const stubsDir = path.resolve(__dirname, '../../stubs');
  const index = loadStubIndex(stubsDir);
  assert.ok(index.modules.has('gturtle'));
  assert.ok(index.modules.has('gpanel'));
  assert.ok(index.modules.has('gamegrid'));
  assert.ok(index.modules.has('builtins_tj'));

  const gturtle = index.modules.get('gturtle')!;
  assert.ok(gturtle.functions.has('forward'));
  assert.ok(gturtle.functions.has('setPenColor'));
  assert.ok(gturtle.functions.get('forward')!.documentation.includes('forward'));
  assert.ok(gturtle.classes.get('Turtle')!.methods.has('fd'));
  assert.ok(gturtle.constants.has('RED'));
  assert.ok(gturtle.constants.has('BLAU'));
});

test('isTigerJythonDocument detects TigerJython scripts and leaves standard Python alone', () => {
  assert.equal(
    isTigerJythonDocument(
      'from gturtle import *\n\nmakeTurtle()\nsetPenColor("blue")\nrepeat 4:\n    forward(100)\n    right(90)\n'
    ),
    true
  );
  assert.equal(isTigerJythonDocument('repeat:\n    pass\n'), true);
  assert.equal(isTigerJythonDocument('x = inputInt("Number:")\n'), true);
  assert.equal(isTigerJythonDocument('import json\ndef main():\n    print(json.dumps({}))\n'), false);
});

test('preprocessTigerJythonSyntax translates repeat loops 1-to-1 so Python AST accepts valid TigerJython code', () => {
  const validTj = [
    'from gturtle import *',
    '',
    'makeTurtle()',
    'setPenColor("blue")',
    'repeat 4:',
    '    forward(100)',
    '    right(90)',
    'repeat:',
    '    break',
  ].join('\n');

  const translated = preprocessTigerJythonSyntax(validTj);
  assert.equal(translated.split('\n').length, validTj.split('\n').length);

  const pyRes = spawnSync('python3', ['-c', 'import ast, sys; ast.parse(sys.stdin.read())'], {
    input: translated,
    encoding: 'utf8',
  });
  if (pyRes.error === undefined) {
    assert.equal(pyRes.status, 0, `Unexpected syntax error: ${pyRes.stderr}`);
  }
});

test('discoverRuntime prefers Java <= 25 (openjdk@21) over Java 27 (openjdk) on macOS', () => {
  const mockFs = createMockFs({
    '/opt/homebrew/opt/openjdk/bin/java': MACHO_HEADER,
    '/opt/homebrew/opt/openjdk@21/bin/java': MACHO_HEADER,
  });

  const res = discoverRuntime({
    platform: 'darwin',
    extensionPath: '/ext',
    fsImpl: mockFs,
    getJavaMajorVersion: (p) => (p.includes('@21') ? 21 : 27),
  });

  assert.equal(res.javaPath, '/opt/homebrew/opt/openjdk@21/bin/java');
  assert.equal(res.javaSource, 'homebrew');

  // Falls back to Java 27 if no <= 25 JDK is installed
  const only27Fs = createMockFs({
    '/opt/homebrew/opt/openjdk/bin/java': MACHO_HEADER,
  });
  const res27 = discoverRuntime({
    platform: 'darwin',
    extensionPath: '/ext',
    fsImpl: only27Fs,
    getJavaMajorVersion: () => 27,
  });
  assert.equal(res27.javaPath, '/opt/homebrew/opt/openjdk/bin/java');
});





test('detectDisplay handles Codespaces without DISPLAY, env DISPLAY, and X11 socket scan', () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'tj-x11-'));
  try {
    const none = detectDisplay('linux', { CODESPACES: 'true' }, dir);
    assert.equal(none.available, false);
    assert.equal(none.isCodespaces, true);

    fs.writeFileSync(path.join(dir, 'X1'), '');
    const scanned = detectDisplay('linux', {}, dir);
    assert.equal(scanned.available, true);
    assert.equal(scanned.discoveredDisplay, ':1');

    assert.equal(detectDisplay('linux', { DISPLAY: ':0' }, dir).available, true);
    assert.equal(detectDisplay('darwin', {}, dir).available, true);
    assert.equal(detectDisplay('win32', {}, dir).available, true);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test('isHeadlessError recognizes the Codespaces HeadlessException output', () => {
  assert.equal(isHeadlessError('java.awt.HeadlessException: \nNo X11 DISPLAY variable was set'), true);
  assert.equal(isHeadlessError('TigerJython 2.43 ready'), false);
});

test('isTigerJythonDocument ignores keywords inside string literals and comments', () => {
  const stdPy = [
    'def explain():',
    '    """repeat 4:\n    from gturtle import *\n    makeTurtle()"""',
    '    msg = "inputInt(123) and repeat:"',
    '    # repeat 10:',
    '    print(msg)',
  ].join('\n');
  assert.equal(isTigerJythonDocument(stdPy), false);
});

test('preprocessTigerJythonSyntax skips triple-quoted strings and translates Jython 2 print statements 1-to-1', () => {
  const script = [
    'from gturtle import *',
    'doc = """',
    'repeat 4:',
    '    print "inside docstring"',
    '"""',
    'print "Hello # world"  # trailing comment',
    'print "a =", 42,',
    'print (1 + 2) * 3',
    'print("already valid py3")',
    'repeat 4:',
    '    forward(50)',
  ].join('\n');

  const translated = preprocessTigerJythonSyntax(script);
  const lines = translated.split('\n');
  assert.equal(lines.length, script.split('\n').length);
  // Inside triple-quoted string remains completely untouched
  assert.equal(lines[2], 'repeat 4:');
  assert.equal(lines[3], '    print "inside docstring"');
  // Legacy Jython 2 print statements converted cleanly
  assert.equal(lines[5], 'print("Hello # world")  # trailing comment');
  assert.equal(lines[6], 'print("a =", 42, end=" ")');
  assert.equal(lines[7], 'print((1 + 2) * 3)');
  assert.equal(lines[8], 'print("already valid py3")');
  assert.equal(lines[9], 'for _tj_repeat in range(4):');

  const pyRes = spawnSync('python3', ['-c', 'import ast, sys; ast.parse(sys.stdin.read())'], {
    input: translated,
    encoding: 'utf8',
  });
  if (pyRes.error === undefined) {
    assert.equal(pyRes.status, 0, `Unexpected syntax error: ${pyRes.stderr}`);
  }
});

test('quoteForShell and buildTerminalCommand handle Windows Git Bash, PowerShell, and cmd cleanly', () => {
  const gitBash = 'C:\\Program Files\\Git\\bin\\bash.exe';
  assert.equal(
    quoteForShell("it's/path", 'win32', gitBash),
    `'it'\\''s/path'`
  );
  assert.equal(
    buildTerminalCommand('C:\\Java\\java.exe', ['-jar', 'tj.jar'], 'win32', gitBash),
    `'C:\\Java\\java.exe' '-jar' 'tj.jar'`
  );

  const pwsh = 'C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe';
  assert.equal(
    buildTerminalCommand('C:\\Java\\java.exe', ["O'Brien.py"], 'win32', pwsh),
    `& 'C:\\Java\\java.exe' 'O''Brien.py'`
  );

  const cmd = 'C:\\Windows\\System32\\cmd.exe';
  assert.equal(
    buildTerminalCommand('C:\\Java\\java.exe', ['foo bar.py'], 'win32', cmd),
    `"C:\\Java\\java.exe" "foo bar.py"`
  );
});

test('preprocessTigerJythonSyntax preserves multi-line print( and line-continued print statements', () => {
  const script = [
    'print (',
    '    "hello",',
    '    "world"',
    ')',
    'print ("inline",',
    '    123)',
    'print "continued" \\',
    '    + " string"',
  ].join('\n');

  const translated = preprocessTigerJythonSyntax(script);
  const lines = translated.split('\n');
  assert.equal(lines.length, script.split('\n').length);
  assert.equal(lines[0], 'print (');
  assert.equal(lines[4], 'print ("inline",');
  assert.equal(lines[6], 'print "continued" \\');

  // Verify the multi-line Python 3 print(...) portion parses cleanly in Python 3
  const py3Part = lines.slice(0, 6).join('\n');
  const pyRes = spawnSync('python3', ['-c', 'import ast, sys; ast.parse(sys.stdin.read())'], {
    input: py3Part,
    encoding: 'utf8',
  });
  if (pyRes.error === undefined) {
    assert.equal(pyRes.status, 0, `Unexpected syntax error: ${pyRes.stderr}`);
  }
});

test('isTigerJythonDocument, preprocessTigerJythonSyntax, and grammars support single-line repeat suites and repeat(4):', () => {
  assert.equal(isTigerJythonDocument('repeat 4: fd(100)\n'), true);
  assert.equal(isTigerJythonDocument('repeat(4):\n    fd(100)\n'), true);
  assert.equal(isTigerJythonDocument('repeat(4): fd(100)\n'), true);
  assert.equal(isTigerJythonDocument('repeat: int = 4\n'), false);

  const script = [
    'repeat 4: fd(100)',
    'repeat(4):',
    '    rt(90)',
    'repeat(4): fd(50); rt(90)',
    'repeat: int = 4',
  ].join('\n');

  const translated = preprocessTigerJythonSyntax(script);
  const lines = translated.split('\n');
  assert.equal(lines.length, script.split('\n').length);
  assert.equal(lines[0], 'for _tj_repeat in range(4): fd(100)');
  assert.equal(lines[1], 'for _tj_repeat in range((4)):');
  assert.equal(lines[3], 'for _tj_repeat in range((4)): fd(50); rt(90)');
  assert.equal(lines[4], 'repeat: int = 4');

  const pyRes = spawnSync('python3', ['-c', 'import ast, sys; ast.parse(sys.stdin.read())'], {
    input: translated,
    encoding: 'utf8',
  });
  if (pyRes.error === undefined) {
    assert.equal(pyRes.status, 0, `Unexpected syntax error: ${pyRes.stderr}`);
  }

  // Verify both TextMate grammars highlight single-line repeat suites and repeat(4):
  const injectionGrammar = JSON.parse(
    fs.readFileSync(path.resolve(__dirname, '../../syntaxes/tigerjython.tmLanguage.json'), 'utf8')
  );
  const langGrammar = JSON.parse(
    fs.readFileSync(path.resolve(__dirname, '../../syntaxes/tigerjython-lang.tmLanguage.json'), 'utf8')
  );
  for (const re of [
    new RegExp(injectionGrammar.repository['repeat-keyword'].match),
    new RegExp(langGrammar.patterns[0].match),
  ]) {
    assert.ok(re.test('repeat 4: fd(100)'));
    assert.ok(re.test('repeat(4):'));
    assert.ok(re.test('repeat(4): fd(100)'));
    assert.ok(!re.test('repeat: int = 4'));
    assert.ok(!re.test('repeat = {"a": 1}'));
    assert.ok(!re.test('repeat(4)'));
  }
});
