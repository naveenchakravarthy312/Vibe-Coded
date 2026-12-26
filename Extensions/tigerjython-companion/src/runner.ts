import { ChildProcess, spawn } from 'child_process';
import * as fs from 'fs';
import * as path from 'path';
import * as vscode from 'vscode';
import { discoverRuntime, DiscoveryResult } from './discovery';
import {
  buildJvmArgs,
  buildTerminalCommand,
  detectDisplay,
  detectJavaMajorVersion,
  isHeadlessError,
  ParsedDiagnostic,
  quoteForShell,
  scriptUsesStdinInput,
  TracebackParser,
} from './executionUtils';

export { buildTerminalCommand, quoteForShell };

export const DESKTOP_LITE_SNIPPET = `"features": {
  "ghcr.io/devcontainers/features/desktop-lite:1": {}
},
"forwardPorts": [6080],
"portsAttributes": {
  "6080": { "label": "Desktop (noVNC)", "onAutoForward": "openBrowser" }
},
"remoteEnv": { "DISPLAY": ":1" }`;

export class TigerJythonRunner implements vscode.Disposable {
  private activeProcess: ChildProcess | undefined;
  private activeTerminal: vscode.Terminal | undefined;
  private activeTerminalCwd: string | undefined;
  private extraEnv: Record<string, string> = {};
  private readonly stoppedProcesses = new WeakSet<ChildProcess>();
  private lastDiscovery: DiscoveryResult | undefined;
  private missingJarPromptedThisSession = false;
  private launchToken = 0;

  private readonly outputChannel: vscode.OutputChannel;
  private readonly diagnostics: vscode.DiagnosticCollection;
  private readonly statusBar: vscode.StatusBarItem;
  private readonly extensionPath: string;
  private readonly disposables: vscode.Disposable[] = [];

  constructor(
    extensionPath: string,
    outputChannel: vscode.OutputChannel,
    diagnostics: vscode.DiagnosticCollection
  ) {
    this.extensionPath = extensionPath;
    this.outputChannel = outputChannel;
    this.diagnostics = diagnostics;

    this.statusBar = vscode.window.createStatusBarItem(vscode.StatusBarAlignment.Left, 100);
    this.statusBar.command = 'tigerjython.run';
    this.disposables.push(this.statusBar);

    this.disposables.push(
      vscode.window.onDidCloseTerminal((closed) => {
        if (closed === this.activeTerminal) {
          this.activeTerminal = undefined;
          this.activeTerminalCwd = undefined;
        }
      })
    );
  }

  public getLastDiscovery(): DiscoveryResult | undefined {
    return this.lastDiscovery;
  }

  public async refreshDiscovery(options?: { notifyIfMissingJar?: boolean }): Promise<DiscoveryResult> {
    const config = vscode.workspace.getConfiguration('tigerjython');
    const workspaceFolders = vscode.workspace.workspaceFolders?.map((f) => f.uri.fsPath) ?? [];

    const result = discoverRuntime({
      extensionPath: this.extensionPath,
      workspaceFolders,
      userJarPath: config.get<string>('jarPath', ''),
      userJavaPath: config.get<string>('javaPath', ''),
    });

    this.lastDiscovery = result;
    this.updateStatusBar(result, false);

    if (result.invalidUserJarPath) {
      this.outputChannel.appendLine(
        `[TigerJython] Warning: configured tigerjython.jarPath does not exist: ${result.invalidUserJarPath}`
      );
    }
    if (result.invalidUserJavaPath) {
      this.outputChannel.appendLine(
        `[TigerJython] Warning: configured tigerjython.javaPath is missing or incompatible: ${result.invalidUserJavaPath}`
      );
    }

    if (!result.jarPath && options?.notifyIfMissingJar && !this.missingJarPromptedThisSession) {
      this.missingJarPromptedThisSession = true;
      void this.promptBrowseForJar(
        'TigerJython could not automatically locate tigerjython2.jar on this computer or any PORTABLE USB drive.'
      );
    }

    return result;
  }

  public async promptBrowseForJar(message?: string): Promise<string | undefined> {
    const promptMsg =
      message ??
      'tigerjython2.jar was not found. Select tigerjython2.jar to save its path in VS Code global settings.';
    const choice = await vscode.window.showWarningMessage(
      promptMsg,
      'Browse for tigerjython2.jar...',
      'Retry Auto-Discovery'
    );

    if (choice === 'Retry Auto-Discovery') {
      const refreshed = await this.refreshDiscovery({ notifyIfMissingJar: false });
      if (refreshed.jarPath) {
        vscode.window.showInformationMessage(`Found tigerjython2.jar: ${refreshed.jarPath}`);
        return refreshed.jarPath;
      }
      return this.promptBrowseForJar('Still unable to find tigerjython2.jar automatically.');
    }

    if (choice !== 'Browse for tigerjython2.jar...') {
      return undefined;
    }

    return this.browseAndSaveJar();
  }

  public async browseAndSaveJar(): Promise<string | undefined> {
    const selected = await vscode.window.showOpenDialog({
      canSelectFiles: true,
      canSelectFolders: false,
      canSelectMany: false,
      title: 'Locate tigerjython2.jar',
      filters: {
        'Java Archive (JAR)': ['jar'],
        'All Files': ['*'],
      },
    });

    if (!selected || selected.length === 0) {
      return undefined;
    }

    const jarPath = selected[0].fsPath;
    await vscode.workspace
      .getConfiguration('tigerjython')
      .update('jarPath', jarPath, vscode.ConfigurationTarget.Global);
    await this.refreshDiscovery({ notifyIfMissingJar: false });
    vscode.window.showInformationMessage(`Saved tigerjython.jarPath: ${jarPath}`);
    return jarPath;
  }

  public async browseAndSaveJava(): Promise<string | undefined> {
    const selected = await vscode.window.showOpenDialog({
      canSelectFiles: true,
      canSelectFolders: false,
      canSelectMany: false,
      title: 'Locate java executable',
      filters:
        process.platform === 'win32'
          ? { 'Java Executable': ['exe'], 'All Files': ['*'] }
          : undefined,
    });

    if (!selected || selected.length === 0) {
      return undefined;
    }

    const javaPath = selected[0].fsPath;
    await vscode.workspace
      .getConfiguration('tigerjython')
      .update('javaPath', javaPath, vscode.ConfigurationTarget.Global);
    await this.refreshDiscovery({ notifyIfMissingJar: false });
    vscode.window.showInformationMessage(`Saved tigerjython.javaPath: ${javaPath}`);
    return javaPath;
  }

  private async promptBrowseForJava(): Promise<string | undefined> {
    const choice = await vscode.window.showErrorMessage(
      'Java runtime not found. TigerJython requires Java (JDK/JRE) to run scripts.',
      'Browse for java...'
    );
    if (choice !== 'Browse for java...') {
      return undefined;
    }
    return this.browseAndSaveJava();
  }

  private async promptJava21ForAppletRemoval(javaMajorVersion?: number): Promise<void> {
    const verLabel = javaMajorVersion ? `Java ${javaMajorVersion}` : 'This Java version';
    if (process.platform === 'darwin') {
      const choice = await vscode.window.showErrorMessage(
        `${verLabel} removed javax.swing.JApplet (JEP 504), which TigerJython needs. Install Java 21 LTS via Homebrew: brew install openjdk@21`,
        'Copy brew Command',
        'Browse for java...'
      );
      if (choice === 'Copy brew Command') {
        await vscode.env.clipboard.writeText('brew install openjdk@21');
        vscode.window.showInformationMessage(
          'Copied `brew install openjdk@21`. Run it in Terminal, then re-run your script in VS Code.'
        );
      } else if (choice === 'Browse for java...') {
        await this.promptBrowseForJava();
      }
      return;
    }

    const choice = await vscode.window.showErrorMessage(
      `${verLabel} removed javax.swing.JApplet (JEP 504), which TigerJython needs. Please install Java 21 (LTS) or Java 25.`,
      'Browse for java...'
    );
    if (choice === 'Browse for java...') {
      await this.promptBrowseForJava();
    }
  }

  public async runActiveFile(forceTerminal = false): Promise<void> {
    const editor = vscode.window.activeTextEditor;
    if (!editor) {
      vscode.window.showWarningMessage('Open a Python (.py) file to run it in TigerJython.');
      return;
    }

    const doc = editor.document;
    const isSupported =
      doc.languageId === 'python' ||
      doc.languageId === 'tigerjython' ||
      doc.fileName.toLowerCase().endsWith('.py') ||
      doc.fileName.toLowerCase().endsWith('.tjpy');
    if (!isSupported) {
      vscode.window.showWarningMessage('Active file is not a Python / TigerJython (.py) script.');
      return;
    }

    if (doc.isUntitled) {
      const saved = await doc.save();
      if (!saved || doc.isUntitled) {
        vscode.window.showWarningMessage('Please save the script before running in TigerJython.');
        return;
      }
    } else if (doc.isDirty) {
      const saved = await doc.save();
      if (!saved) {
        vscode.window.showWarningMessage('Could not save unsaved changes before running.');
        return;
      }
    }

    let discovery = this.lastDiscovery;
    const cacheValid =
      discovery !== undefined &&
      Boolean(discovery.jarPath && fs.existsSync(discovery.jarPath)) &&
      Boolean(discovery.javaPath && fs.existsSync(discovery.javaPath));
    if (!cacheValid) {
      discovery = await this.refreshDiscovery({ notifyIfMissingJar: false });
    }
    if (!discovery) {
      discovery = await this.refreshDiscovery({ notifyIfMissingJar: false });
    }

    let jarPath = discovery.jarPath;
    if (!jarPath) {
      jarPath = await this.promptBrowseForJar(
        'Cannot run script: tigerjython2.jar was not found automatically.'
      );
      if (!jarPath) {
        return;
      }
      discovery = this.lastDiscovery ?? discovery;
    }

    let javaPath = discovery.javaPath;
    if (!javaPath) {
      javaPath = await this.promptBrowseForJava();
      if (!javaPath) {
        return;
      }
    }

    const effectiveDiscovery = this.lastDiscovery ?? discovery;

    const filePath = doc.uri.fsPath;
    const config = vscode.workspace.getConfiguration('tigerjython');
    const uiScale = config.get<string>('uiScale', 'auto');
    const extraJvmArgs = config.get<string[]>('extraJvmArgs', []);
    const runMode = config.get<string>('runMode', 'auto');
    const launchMode = config.get<string>('launchMode', 'direct');

    const javaMajorVersion = detectJavaMajorVersion(javaPath);
    const jvmArgs = buildJvmArgs({
      platform: process.platform,
      uiScale,
      extraJvmArgs,
      javaMajorVersion,
    });
    const tjArgs =
      launchMode === 'ide'
        ? ['--autorun', filePath]
        : ['--hideeditor', '--autorun', filePath];
    const launchArgs = [...jvmArgs, '-jar', jarPath, ...tjArgs];

    const display = detectDisplay();
    this.extraEnv = display.discoveredDisplay ? { DISPLAY: display.discoveredDisplay } : {};
    if (!display.available) {
      this.outputChannel.show(true);
      this.outputChannel.appendLine(
        '[TigerJython] No graphical display found (DISPLAY/WAYLAND_DISPLAY unset). TigerJython is a Swing GUI app and cannot start headless.'
      );
      await this.promptNoDisplay(display.isCodespaces);
      return;
    }

    const useTerminal =
      forceTerminal ||
      runMode === 'terminal' ||
      (runMode === 'auto' && scriptUsesStdinInput(doc.getText()));

    if (useTerminal) {
      this.runInIntegratedTerminal(javaPath, launchArgs, filePath);
      return;
    }

    await this.runInOutputChannel(
      javaPath,
      launchArgs,
      filePath,
      effectiveDiscovery,
      javaMajorVersion
    );
  }

  private async promptNoDisplay(isCodespaces: boolean): Promise<void> {
    const msg = isCodespaces
      ? 'TigerJython needs a graphical display, but this Codespace has none. Add the "desktop-lite" dev container feature and open the desktop on forwarded port 6080 (noVNC).'
      : 'TigerJython needs a graphical display, but none was found (DISPLAY is unset). Start an X server (or run VS Code locally).';
    const actions = isCodespaces
      ? ['Set Up Codespace Desktop', 'Copy Feature Snippet']
      : ['Copy Xvfb Command'];
    const choice = await vscode.window.showErrorMessage(msg, ...actions);
    if (choice === 'Set Up Codespace Desktop') {
      await vscode.commands.executeCommand('tigerjython.setupCodespaceDesktop');
    } else if (choice === 'Copy Feature Snippet') {
      await vscode.env.clipboard.writeText(DESKTOP_LITE_SNIPPET);
      vscode.window.showInformationMessage('Copied dev container snippet to the clipboard.');
    } else if (choice === 'Copy Xvfb Command') {
      await vscode.env.clipboard.writeText('Xvfb :99 -screen 0 1280x800x24 & export DISPLAY=:99');
    }
  }

  private runInIntegratedTerminal(javaPath: string, launchArgs: string[], filePath: string): void {
    const cwd = path.dirname(filePath);
    if (!this.activeTerminal) {
      this.activeTerminal = vscode.window.createTerminal({
        name: 'TigerJython',
        cwd,
        env: this.extraEnv,
      });
      this.activeTerminalCwd = cwd;
    } else if (this.activeTerminalCwd !== cwd) {
      const shellName = path.basename(vscode.env.shell || '').toLowerCase();
      const cdCmd =
        process.platform === 'win32' && shellName.includes('cmd')
          ? `cd /d ${quoteForShell(cwd, process.platform, vscode.env.shell)}`
          : `cd ${quoteForShell(cwd, process.platform, vscode.env.shell)}`;
      this.activeTerminal.sendText(cdCmd, true);
      this.activeTerminalCwd = cwd;
    }
    this.activeTerminal.show(false);
    const cmd = buildTerminalCommand(javaPath, launchArgs, process.platform, vscode.env.shell);
    this.activeTerminal.sendText(cmd, true);
  }

  private async runInOutputChannel(
    javaPath: string,
    launchArgs: string[],
    filePath: string,
    discovery: DiscoveryResult,
    javaMajorVersion?: number
  ): Promise<void> {
    const token = ++this.launchToken;

    if (this.activeProcess) {
      this.outputChannel.appendLine('[TigerJython] Stopping previous running script...');
      await this.stop({ silent: true });
      if (token !== this.launchToken) {
        return;
      }
    }

    this.diagnostics.clear();
    this.outputChannel.clear();
    this.outputChannel.show(true);

    const cwd = path.dirname(filePath);
    this.outputChannel.appendLine(`[TigerJython] Running: ${path.basename(filePath)}`);
    this.outputChannel.appendLine(`[TigerJython] Java (${discovery.javaSource}): ${javaPath}`);
    this.outputChannel.appendLine(
      `[TigerJython] JAR  (${discovery.jarSource}): ${launchArgs[launchArgs.indexOf('-jar') + 1]}`
    );
    const jvmOnly = launchArgs.slice(0, launchArgs.indexOf('-jar'));
    if (jvmOnly.length > 0) {
      this.outputChannel.appendLine(`[TigerJython] JVM Flags: ${jvmOnly.join(' ')}`);
    }
    if (javaMajorVersion !== undefined && javaMajorVersion >= 26) {
      this.outputChannel.appendLine(
        `[TigerJython] Note: Java ${javaMajorVersion} removed javax.swing.JApplet (JEP 504). TigerJython requires Java 25 or earlier (e.g. Java 21 LTS).`
      );
    }
    this.outputChannel.appendLine('─'.repeat(60));

    await this.setRunningState(true, discovery);
    if (token !== this.launchToken) {
      return;
    }

    const stdoutParser = new TracebackParser(filePath);
    const stderrParser = new TracebackParser(filePath);
    const collectedByFile = new Map<string, vscode.Diagnostic[]>();
    let appletErrorShown = false;

    let headlessErrorShown = false;

    const checkAppletRemovalError = (text: string) => {
      if (
        !appletErrorShown &&
        (text.includes('javax/swing/JApplet') || text.includes('java/applet/Applet'))
      ) {
        appletErrorShown = true;
        void this.promptJava21ForAppletRemoval(javaMajorVersion);
      }
      if (!headlessErrorShown && isHeadlessError(text)) {
        headlessErrorShown = true;
        void this.promptNoDisplay(detectDisplay().isCodespaces);
      }
    };

    const recordDiagnostics = (items: ParsedDiagnostic[]) => {
      for (const item of items) {
        const lineIdx = Math.max(0, item.line - 1);
        const colIdx = Math.max(0, item.column - 1);
        const range = new vscode.Range(lineIdx, colIdx, lineIdx, Number.MAX_SAFE_INTEGER);
        const diag = new vscode.Diagnostic(range, item.message, vscode.DiagnosticSeverity.Error);
        diag.source = 'TigerJython';

        const key = path.normalize(item.filePath);
        const existing = collectedByFile.get(key) ?? [];
        existing.push(diag);
        collectedByFile.set(key, existing);
        this.diagnostics.set(vscode.Uri.file(item.filePath), existing);
      }
    };

    const child = spawn(javaPath, launchArgs, {
      cwd,
      env: { ...process.env, ...this.extraEnv },
      windowsHide: false, // Allow Swing/AWT turtle/gpanel window to display cleanly on Windows
    });
    this.activeProcess = child;

    child.stdout.setEncoding('utf8');
    child.stdout.on('data', (chunk: string) => {
      if (this.activeProcess !== child) {
        return;
      }
      this.outputChannel.append(chunk);
      checkAppletRemovalError(chunk);
      const diags = stdoutParser.push(chunk);
      if (diags.length > 0) {
        recordDiagnostics(diags);
      }
    });

    child.stderr.setEncoding('utf8');
    child.stderr.on('data', (chunk: string) => {
      if (this.activeProcess !== child) {
        return;
      }
      this.outputChannel.append(chunk);
      checkAppletRemovalError(chunk);
      const diags = stderrParser.push(chunk);
      if (diags.length > 0) {
        recordDiagnostics(diags);
      }
    });

    child.on('error', async (err) => {
      if (this.activeProcess !== child) {
        return;
      }
      this.outputChannel.appendLine(`\n[TigerJython] Failed to start Java process: ${err.message}`);
      this.activeProcess = undefined;
      await this.setRunningState(false, this.lastDiscovery);
      vscode.window.showErrorMessage(`TigerJython failed to launch: ${err.message}`);
    });

    child.on('close', async (code, signal) => {
      const wasActive = this.activeProcess === child;
      if (wasActive) {
        this.activeProcess = undefined;
        await this.setRunningState(false, this.lastDiscovery);
      } else {
        // Superseded by a newer launch; avoid corrupting the new run's output/diagnostics.
        return;
      }

      void this.cleanupJffiTempFiles(cwd);

      const remaining = [...stdoutParser.flush(), ...stderrParser.flush()];
      if (remaining.length > 0) {
        recordDiagnostics(remaining);
      }

      this.outputChannel.appendLine('');
      if (this.stoppedProcesses.has(child)) {
        this.outputChannel.appendLine('[TigerJython] Stopped by user.');
      } else if (signal) {
        this.outputChannel.appendLine(`[TigerJython] Process terminated by signal ${signal}.`);
      } else {
        this.outputChannel.appendLine(`[TigerJython] Finished with exit code ${code ?? 0}.`);
      }

      if (collectedByFile.size > 0) {
        for (const [diagFile, diags] of collectedByFile.entries()) {
          for (const d of diags) {
            this.outputChannel.appendLine(
              `[Error Location] ${diagFile}:${d.range.start.line + 1}:${d.range.start.character + 1} - ${d.message}`
            );
          }
        }
      }
    });
  }

  public async stop(options?: { silent?: boolean }): Promise<void> {
    if (!options?.silent) {
      this.launchToken++;
    }
    const proc = this.activeProcess;
    if (!proc) {
      if (this.activeTerminal && !options?.silent) {
        // Send Ctrl+C to interrupt a script running in the TigerJython integrated terminal
        this.activeTerminal.sendText('\x03', false);
        return;
      }
      if (!options?.silent) {
        vscode.window.showInformationMessage('No TigerJython script is currently running.');
      }
      return;
    }

    this.stoppedProcesses.add(proc);
    await new Promise<void>((resolve) => {
      let settled = false;
      const finish = () => {
        if (!settled) {
          settled = true;
          resolve();
        }
      };

      proc.once('close', finish);

      try {
        if (process.platform === 'win32' && proc.pid) {
          const killer = spawn('taskkill', ['/pid', String(proc.pid), '/T', '/F'], {
            windowsHide: true,
          });
          killer.on('error', () => {
            try {
              proc.kill();
            } catch {
              // ignore
            }
          });
        } else {
          proc.kill('SIGTERM');
          setTimeout(() => {
            if (!settled && this.activeProcess === proc) {
              try {
                proc.kill('SIGKILL');
              } catch {
                // already exited
              }
            }
          }, 1200);
        }
      } catch {
        finish();
      }

      setTimeout(finish, 1800);
    });
  }

  private async setRunningState(running: boolean, discovery?: DiscoveryResult): Promise<void> {
    await vscode.commands.executeCommand('setContext', 'tigerjython.isRunning', running);
    this.updateStatusBar(discovery, running);
  }

  private updateStatusBar(discovery: DiscoveryResult | undefined, running: boolean): void {
    const activeEditor = vscode.window.activeTextEditor;
    const isPy =
      activeEditor &&
      (activeEditor.document.languageId === 'python' ||
        activeEditor.document.languageId === 'tigerjython' ||
        activeEditor.document.fileName.toLowerCase().endsWith('.py') ||
        activeEditor.document.fileName.toLowerCase().endsWith('.tjpy'));

    if (!isPy && !running) {
      this.statusBar.hide();
      return;
    }

    if (running) {
      this.statusBar.text = '$(debug-stop) Stop TigerJython';
      this.statusBar.tooltip = 'Click to stop the running TigerJython script';
      this.statusBar.command = 'tigerjython.stop';
      this.statusBar.show();
      return;
    }

    this.statusBar.command = 'tigerjython.run';
    if (!discovery?.jarPath) {
      this.statusBar.text = '$(warning) TigerJython: Locate JAR';
      this.statusBar.tooltip = 'tigerjython2.jar not found — click to configure or run';
      this.statusBar.command = 'tigerjython.browseJar';
    } else if (!discovery?.javaPath) {
      this.statusBar.text = '$(warning) TigerJython: No Java';
      this.statusBar.tooltip = 'Java runtime not found — click to select java';
      this.statusBar.command = 'tigerjython.browseJava';
    } else {
      const label =
        discovery.jarSource === 'portable-drive' ? 'TigerJython (PORTABLE)' : 'TigerJython';
      this.statusBar.text = `$(play) ${label}`;
      this.statusBar.tooltip = `Run in TigerJython\nJAR: ${discovery.jarPath}\nJava: ${discovery.javaPath}`;
    }
    this.statusBar.show();
  }

  public onActiveEditorChanged(): void {
    this.updateStatusBar(this.lastDiscovery, Boolean(this.activeProcess));
  }

  private async cleanupJffiTempFiles(cwd: string): Promise<void> {
    try {
      const entries = await fs.promises.readdir(cwd);
      await Promise.all(
        entries
          .filter((entry) => /^jffi\d+\.(?:dylib|so|dll|jnilib)$/i.test(entry))
          .map(async (entry) => {
            try {
              await fs.promises.unlink(path.join(cwd, entry));
            } catch {
              // ignore locked or already removed temp files
            }
          })
      );
    } catch {
      // ignore directory read errors
    }
  }

  public dispose(): void {
    this.launchToken++;
    if (this.activeProcess) {
      try {
        this.activeProcess.kill();
      } catch {
        // ignore
      }
      this.activeProcess = undefined;
    }
    for (const d of this.disposables) {
      d.dispose();
    }
  }
}
