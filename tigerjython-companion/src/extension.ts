import * as vscode from 'vscode';
import { registerTigerJythonLanguageSupport } from './languageSupport';
import { TigerJythonRunner } from './runner';
import { configureStubs, promptStubsIfNeeded } from './stubs';

export async function activate(context: vscode.ExtensionContext): Promise<void> {
  await vscode.commands.executeCommand('setContext', 'tigerjython.isRunning', false);

  const outputChannel = vscode.window.createOutputChannel('TigerJython');
  const diagnostics = vscode.languages.createDiagnosticCollection('tigerjython');
  const runner = new TigerJythonRunner(context.extensionPath, outputChannel, diagnostics);

  context.subscriptions.push(outputChannel, diagnostics, runner);

  context.subscriptions.push(
    vscode.commands.registerCommand('tigerjython.run', () => runner.runActiveFile(false)),
    vscode.commands.registerCommand('tigerjython.runInTerminal', () => runner.runActiveFile(true)),
    vscode.commands.registerCommand('tigerjython.stop', () => runner.stop()),
    vscode.commands.registerCommand('tigerjython.configureStubs', () => configureStubs(context)),
    vscode.commands.registerCommand('tigerjython.browseJar', () => runner.browseAndSaveJar()),
    vscode.commands.registerCommand('tigerjython.rediscover', async () => {
      const result = await runner.refreshDiscovery({ notifyIfMissingJar: true });
      if (result.jarPath && result.javaPath) {
        vscode.window.showInformationMessage(
          `TigerJython ready — JAR (${result.jarSource}): ${result.jarPath} | Java (${result.javaSource}): ${result.javaPath}`
        );
      } else if (!result.javaPath && result.jarPath) {
        vscode.window.showWarningMessage(
          `Found tigerjython2.jar (${result.jarPath}), but no compatible Java executable was detected.`
        );
      }
    })
  );

  context.subscriptions.push(
    vscode.window.onDidChangeActiveTextEditor(() => {
      runner.onActiveEditorChanged();
    }),
    vscode.workspace.onDidChangeConfiguration((event) => {
      if (
        event.affectsConfiguration('tigerjython.jarPath') ||
        event.affectsConfiguration('tigerjython.javaPath')
      ) {
        void runner.refreshDiscovery({ notifyIfMissingJar: false });
      }
    }),
    vscode.workspace.onDidChangeTextDocument((event) => {
      if (diagnostics.has(event.document.uri)) {
        diagnostics.delete(event.document.uri);
      }
    })
  );

  registerTigerJythonLanguageSupport(context);

  await runner.refreshDiscovery({ notifyIfMissingJar: true });
  void promptStubsIfNeeded(context);
}

export function deactivate(): void {
  // Cleanup handled by context.subscriptions disposables
}
