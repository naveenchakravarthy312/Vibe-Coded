import * as vscode from 'vscode';
import { registerTigerJythonLanguageSupport } from './languageSupport';
import { DESKTOP_LITE_SNIPPET, TigerJythonRunner } from './runner';
import { isTigerJythonDocument } from './stubParser';
import { configureStubs, promptStubsIfNeeded } from './stubs';

function isDocRelevantToTigerJython(doc: vscode.TextDocument | undefined): boolean {
  if (!doc) {
    return false;
  }
  if (doc.languageId === 'tigerjython' || doc.fileName.toLowerCase().endsWith('.tjpy')) {
    return true;
  }
  if (doc.languageId === 'python' || doc.fileName.toLowerCase().endsWith('.py')) {
    return isTigerJythonDocument(doc.getText());
  }
  return false;
}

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
    vscode.commands.registerCommand('tigerjython.browseJava', () => runner.browseAndSaveJava()),
    vscode.commands.registerCommand('tigerjython.setupCodespaceDesktop', async () => {
      const folder = vscode.workspace.workspaceFolders?.[0];
      if (!folder) {
        vscode.window.showWarningMessage('Open a folder first.');
        return;
      }
      const dcUri = vscode.Uri.joinPath(folder.uri, '.devcontainer', 'devcontainer.json');
      let exists = true;
      try {
        await vscode.workspace.fs.stat(dcUri);
      } catch {
        exists = false;
      }
      if (!exists) {
        const content =
          '{\n  "name": "TigerJython",\n  "image": "mcr.microsoft.com/devcontainers/java:21",\n  ' +
          DESKTOP_LITE_SNIPPET.replace(/\n/g, '\n  ') +
          '\n}\n';
        await vscode.workspace.fs.writeFile(dcUri, Buffer.from(content, 'utf8'));
        await vscode.window.showTextDocument(dcUri);
        vscode.window.showInformationMessage(
          'Created .devcontainer/devcontainer.json. Run "Codespaces: Rebuild Container", then open the forwarded port 6080 (Desktop) and run your script again.'
        );
        return;
      }
      await vscode.env.clipboard.writeText(DESKTOP_LITE_SNIPPET);
      await vscode.window.showTextDocument(dcUri);
      vscode.window.showInformationMessage(
        'Existing devcontainer.json found. The desktop-lite snippet was copied to your clipboard: paste it inside the top-level { }, then run "Codespaces: Rebuild Container".'
      );
    }),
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

  let promptedForTjDoc = false;
  const maybePromptForEditor = async (editor: vscode.TextEditor | undefined) => {
    if (promptedForTjDoc || !isDocRelevantToTigerJython(editor?.document)) {
      return;
    }
    promptedForTjDoc = true;
    await runner.refreshDiscovery({ notifyIfMissingJar: true });
    await promptStubsIfNeeded(context);
  };

  context.subscriptions.push(
    vscode.window.onDidChangeActiveTextEditor((editor) => {
      runner.onActiveEditorChanged();
      void maybePromptForEditor(editor);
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

  const hasVisibleTjDoc =
    isDocRelevantToTigerJython(vscode.window.activeTextEditor?.document) ||
    vscode.window.visibleTextEditors.some((ed) => isDocRelevantToTigerJython(ed.document));

  await runner.refreshDiscovery({ notifyIfMissingJar: hasVisibleTjDoc });
  if (hasVisibleTjDoc) {
    promptedForTjDoc = true;
    void promptStubsIfNeeded(context);
  }
}

export function deactivate(): void {
  // Cleanup handled by context.subscriptions disposables
}
