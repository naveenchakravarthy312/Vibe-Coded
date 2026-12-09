import * as path from 'path';
import * as vscode from 'vscode';
import { computeUpdatedExtraPaths } from './stubUtils';

const STUBS_DISMISSED_KEY = 'tigerjython.stubsPromptDismissed';

function normalizeForCompare(targetPath: string, platform: NodeJS.Platform): string {
  const normalized = path.normalize(targetPath);
  return platform === 'win32' ? normalized.toLowerCase() : normalized;
}

async function injectIntoAnalysisConfig(
  section: string,
  stubsPath: string
): Promise<{ changed: boolean; error?: string }> {
  const config = vscode.workspace.getConfiguration(section);
  const inspected = config.inspect<string[]>('analysis.extraPaths');
  let anyChanged = false;

  try {
    // Update Global settings
    const globalUpdate = computeUpdatedExtraPaths(inspected?.globalValue, stubsPath);
    if (globalUpdate.changed) {
      await config.update(
        'analysis.extraPaths',
        globalUpdate.paths,
        vscode.ConfigurationTarget.Global
      );
      anyChanged = true;
    }

    // If the current workspace explicitly overrides analysis.extraPaths, update it too so stubs aren't shadowed
    if (inspected?.workspaceValue !== undefined) {
      const wsUpdate = computeUpdatedExtraPaths(inspected.workspaceValue, stubsPath);
      if (wsUpdate.changed) {
        await config.update(
          'analysis.extraPaths',
          wsUpdate.paths,
          vscode.ConfigurationTarget.Workspace
        );
        anyChanged = true;
      }
    }
  } catch (err) {
    return {
      changed: anyChanged,
      error: err instanceof Error ? err.message : String(err),
    };
  }

  return { changed: anyChanged };
}

export async function configureStubs(
  context: vscode.ExtensionContext,
  options?: { silent?: boolean }
): Promise<boolean> {
  const stubsPath = path.join(context.extensionPath, 'stubs');
  const pythonResult = await injectIntoAnalysisConfig('python', stubsPath);
  let changed = pythonResult.changed;

  // Support BasedPyright if installed or already configured
  const hasBasedPyright =
    Boolean(vscode.extensions.getExtension('detachhead.basedpyright')) ||
    vscode.workspace.getConfiguration('basedpyright').inspect<string[]>('analysis.extraPaths')
      ?.globalValue !== undefined;

  let basedPyrightResult: { changed: boolean; error?: string } = { changed: false };
  if (hasBasedPyright) {
    basedPyrightResult = await injectIntoAnalysisConfig('basedpyright', stubsPath);
    changed = changed || basedPyrightResult.changed;
  }

  if (!options?.silent) {
    if (pythonResult.error && !basedPyrightResult.changed) {
      vscode.window.showWarningMessage(
        `Could not update python.analysis.extraPaths (${pythonResult.error}). Ensure the Python/Pylance extension is installed, then re-run "TigerJython: Configure IntelliSense Stubs".`
      );
    } else if (changed) {
      vscode.window.showInformationMessage(
        `TigerJython IntelliSense stubs enabled in python.analysis.extraPaths (${stubsPath}).`
      );
    } else {
      vscode.window.showInformationMessage(
        `TigerJython IntelliSense stubs are already configured (${stubsPath}).`
      );
    }
  }

  return changed;
}

export async function promptStubsIfNeeded(context: vscode.ExtensionContext): Promise<void> {
  const config = vscode.workspace.getConfiguration('tigerjython');
  if (!config.get<boolean>('autoPromptStubs', true)) {
    return;
  }

  if (context.globalState.get<boolean>(STUBS_DISMISSED_KEY, false)) {
    return;
  }

  const stubsPath = path.join(context.extensionPath, 'stubs');
  const pythonExtraPaths =
    vscode.workspace.getConfiguration('python').get<string[]>('analysis.extraPaths', []) ?? [];
  const targetNorm = normalizeForCompare(stubsPath, process.platform);
  const alreadyConfigured = pythonExtraPaths.some(
    (entry) => normalizeForCompare(entry, process.platform) === targetNorm
  );

  if (alreadyConfigured) {
    return;
  }

  const choice = await vscode.window.showInformationMessage(
    'Enable TigerJython IntelliSense (gturtle, gpanel, gamegrid) by adding bundled stubs to python.analysis.extraPaths?',
    'Enable IntelliSense',
    'Not Now',
    "Don't Ask Again"
  );

  if (choice === 'Enable IntelliSense') {
    await configureStubs(context, { silent: false });
  } else if (choice === "Don't Ask Again") {
    await context.globalState.update(STUBS_DISMISSED_KEY, true);
  }
}
