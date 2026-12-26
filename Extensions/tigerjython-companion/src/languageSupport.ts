import { spawn } from 'child_process';
import * as path from 'path';
import * as vscode from 'vscode';
import {
  isTigerJythonDocument,
  loadStubIndex,
  preprocessTigerJythonSyntax,
  StubCallable,
  StubClass,
  StubIndex,
} from './stubParser';

const PYTHON_KEYWORDS = [
  'and', 'as', 'assert', 'break', 'class', 'continue', 'def', 'del', 'elif', 'else',
  'except', 'False', 'finally', 'for', 'from', 'global', 'if', 'import', 'in', 'is',
  'lambda', 'None', 'not', 'or', 'pass', 'raise', 'return', 'True', 'try', 'while',
  'with', 'yield',
];

const PYTHON_BUILTINS: Array<{ name: string; sig: string; doc: string }> = [
  { name: 'print', sig: 'print(*values, sep=" ", end="\\n") -> None', doc: 'Print values to the output stream.' },
  { name: 'range', sig: 'range(stop) | range(start, stop[, step])', doc: 'Return a sequence of integers.' },
  { name: 'len', sig: 'len(obj) -> int', doc: 'Return the number of items in a container.' },
  { name: 'int', sig: 'int(x=0) -> int', doc: 'Convert a number or string to an integer.' },
  { name: 'float', sig: 'float(x=0.0) -> float', doc: 'Convert a number or string to a floating-point number.' },
  { name: 'str', sig: 'str(obj="") -> str', doc: 'Return a string version of an object.' },
  { name: 'bool', sig: 'bool(x=False) -> bool', doc: 'Convert a value to a Boolean.' },
  { name: 'list', sig: 'list(iterable=()) -> list', doc: 'Create a list.' },
  { name: 'dict', sig: 'dict(**kwargs) -> dict', doc: 'Create a dictionary.' },
  { name: 'abs', sig: 'abs(x) -> number', doc: 'Return the absolute value of a number.' },
  { name: 'round', sig: 'round(number[, ndigits]) -> number', doc: 'Round a number to a given precision.' },
  { name: 'min', sig: 'min(iterable) | min(a, b, ...)', doc: 'Return the smallest item.' },
  { name: 'max', sig: 'max(iterable) | max(a, b, ...)', doc: 'Return the largest item.' },
  { name: 'sum', sig: 'sum(iterable, start=0)', doc: 'Sum items of an iterable.' },
  { name: 'input', sig: 'input(prompt="") -> str', doc: 'Read a line from standard input.' },
];

const REPEAT_DOC = {
  signature: 'repeat [count]:',
  documentation:
    'TigerJython repeat loop. Use `repeat 4:` to execute the indented block 4 times, or `repeat:` for an infinite loop.',
};

function getImportedModules(text: string): { star: Set<string>; modules: Set<string>; aliases: Map<string, string> } {
  const star = new Set<string>(['builtins_tj']);
  const modules = new Set<string>();
  const aliases = new Map<string, string>();

  const fromRe = /^\s*from\s+([A-Za-z_][A-Za-z0-9_]*)\s+import\s+(.+)$/gm;
  let m: RegExpExecArray | null;
  while ((m = fromRe.exec(text)) !== null) {
    const mod = m[1];
    const items = m[2].trim();
    if (items.startsWith('*')) {
      star.add(mod);
    } else {
      star.add(mod); // Surface module completions for explicit imports as well
    }
  }

  const importRe = /^\s*import\s+([A-Za-z_][A-Za-z0-9_]*)(?:\s+as\s+([A-Za-z_][A-Za-z0-9_]*))?/gm;
  while ((m = importRe.exec(text)) !== null) {
    modules.add(m[1]);
    if (m[2]) {
      aliases.set(m[2], m[1]);
    }
  }

  return { star, modules, aliases };
}

function inferVariableClass(text: string, varName: string, index: StubIndex): StubClass | undefined {
  const escaped = varName.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  const assignRe = new RegExp(`^\\s*${escaped}\\s*=\\s*([A-Za-z_][A-Za-z0-9_]*)\\s*\\(`, 'gm');
  let lastCtor: string | undefined;
  let m: RegExpExecArray | null;
  while ((m = assignRe.exec(text)) !== null) {
    lastCtor = m[1];
  }
  if (!lastCtor) {
    return undefined;
  }

  const factoryToClass: Record<string, [string, string]> = {
    makeTurtle: ['gturtle', 'Turtle'],
    Turtle: ['gturtle', 'Turtle'],
    TurtleFrame: ['gturtle', 'TurtleFrame'],
    makeGPanel: ['gpanel', 'GPanel'],
    GPanel: ['gpanel', 'GPanel'],
    makeGameGrid: ['gamegrid', 'GameGrid'],
    GameGrid: ['gamegrid', 'GameGrid'],
    Actor: ['gamegrid', 'Actor'],
    Location: ['gamegrid', 'Location'],
    GGVector: ['gamegrid', 'GGVector'],
  };

  const mapped = factoryToClass[lastCtor];
  if (mapped) {
    return index.modules.get(mapped[0])?.classes.get(mapped[1]);
  }
  return undefined;
}

function findCallableForSymbol(
  name: string,
  text: string,
  index: StubIndex,
  receiver?: string
): StubCallable | undefined {
  if (receiver) {
    const imported = getImportedModules(text);
    const resolvedMod = imported.aliases.get(receiver) ?? receiver;
    const mod = index.modules.get(resolvedMod);
    if (mod?.functions.has(name)) {
      return mod.functions.get(name);
    }
    const cls = inferVariableClass(text, receiver, index);
    if (cls?.methods.has(name)) {
      return cls.methods.get(name);
    }
    return undefined;
  }

  const imported = getImportedModules(text);
  for (const modName of imported.star) {
    const mod = index.modules.get(modName);
    if (mod?.functions.has(name)) {
      return mod.functions.get(name);
    }
    const cls = mod?.classes.get(name);
    if (cls?.methods.has('__init__')) {
      const initMethod = cls.methods.get('__init__')!;
      return {
        ...initMethod,
        name: cls.name,
        signatures: initMethod.signatures.map((s) => s.replace(/^__init__/, cls.name)),
        documentation: cls.documentation || initMethod.documentation,
      };
    }
  }

  // Fallback across all TigerJython modules
  for (const mod of index.modules.values()) {
    if (mod.functions.has(name)) {
      return mod.functions.get(name);
    }
  }
  return undefined;
}

function getCallContextBeforeCursor(linePrefix: string): { receiver?: string; funcName: string; activeParam: number } | undefined {
  let depth = 0;
  let commaCount = 0;
  let openParenIdx = -1;

  for (let i = linePrefix.length - 1; i >= 0; i--) {
    const ch = linePrefix[i];
    if (ch === ')' || ch === ']' || ch === '}') {
      depth++;
    } else if (ch === '(' || ch === '[' || ch === '{') {
      if (depth === 0) {
        if (ch === '(') {
          openParenIdx = i;
        }
        break;
      }
      depth--;
    } else if (ch === ',' && depth === 0) {
      commaCount++;
    }
  }

  if (openParenIdx < 0) {
    return undefined;
  }

  const beforeParen = linePrefix.slice(0, openParenIdx).trimEnd();
  const match = beforeParen.match(/(?:([A-Za-z_][A-Za-z0-9_]*)\s*\.\s*)?([A-Za-z_][A-Za-z0-9_]*)$/);
  if (!match) {
    return undefined;
  }

  return {
    receiver: match[1],
    funcName: match[2],
    activeParam: commaCount,
  };
}

class TigerJythonSyntaxValidator implements vscode.Disposable {
  private readonly diagnostics: vscode.DiagnosticCollection;
  private readonly timers = new Map<string, NodeJS.Timeout>();
  private pythonBin: string | null | undefined;

  constructor() {
    this.diagnostics = vscode.languages.createDiagnosticCollection('tigerjython-syntax');
  }

  public clear(uri: vscode.Uri): void {
    this.diagnostics.delete(uri);
  }

  public scheduleValidate(doc: vscode.TextDocument, immediate = false): void {
    if (doc.languageId !== 'tigerjython') {
      this.diagnostics.delete(doc.uri);
      return;
    }

    const key = doc.uri.toString();
    const existing = this.timers.get(key);
    if (existing) {
      clearTimeout(existing);
    }

    if (immediate) {
      this.timers.delete(key);
      void this.validateNow(doc);
      return;
    }

    const timer = setTimeout(() => {
      this.timers.delete(key);
      void this.validateNow(doc);
    }, 250);
    this.timers.set(key, timer);
  }

  private async resolvePythonBinary(): Promise<string | null> {
    if (this.pythonBin !== undefined) {
      return this.pythonBin;
    }
    const candidates = process.platform === 'win32' ? ['python', 'py', 'python3'] : ['python3', 'python'];
    for (const bin of candidates) {
      const ok = await new Promise<boolean>((resolve) => {
        const proc = spawn(bin, ['--version'], { windowsHide: true });
        proc.on('error', () => resolve(false));
        proc.on('close', (code) => resolve(code === 0));
      });
      if (ok) {
        this.pythonBin = bin;
        return bin;
      }
    }
    this.pythonBin = null;
    return null;
  }

  private async validateNow(doc: vscode.TextDocument): Promise<void> {
    if (doc.isClosed || doc.languageId !== 'tigerjython') {
      return;
    }

    const py = await this.resolvePythonBinary();
    if (!py) {
      return;
    }

    const version = doc.version;
    const translated = preprocessTigerJythonSyntax(doc.getText());
    const checkerScript = [
      'import ast, json, sys',
      'src = sys.stdin.buffer.read().decode("utf-8")',
      'try:',
      '    ast.parse(src)',
      '    print("OK")',
      'except SyntaxError as e:',
      '    print(json.dumps({"line": e.lineno or 1, "col": e.offset or 1, "msg": e.msg or str(e)}))',
    ].join('\n');

    const output = await new Promise<string>((resolve) => {
      const proc = spawn(py, ['-c', checkerScript], {
        windowsHide: true,
        env: { ...process.env, PYTHONUTF8: '1' },
      });
      let out = '';
      proc.stdout.setEncoding('utf8');
      proc.stdout.on('data', (d: string) => {
        out += d;
      });
      proc.on('error', () => resolve('OK'));
      proc.on('close', () => resolve(out.trim()));
      proc.stdin.on('error', () => {});
      proc.stdin.end(translated, 'utf8');
    });

    if (doc.isClosed || doc.version !== version || doc.languageId !== 'tigerjython') {
      return;
    }

    if (!output || output === 'OK') {
      this.diagnostics.delete(doc.uri);
      return;
    }

    try {
      const err = JSON.parse(output) as { line: number; col: number; msg: string };
      const lineIdx = Math.max(0, Math.min(doc.lineCount - 1, (err.line || 1) - 1));
      const lineText = doc.lineAt(lineIdx).text;
      const colIdx = Math.max(0, Math.min(lineText.length, (err.col || 1) - 1));
      const range = new vscode.Range(lineIdx, colIdx, lineIdx, Math.max(colIdx + 1, lineText.length));
      const diag = new vscode.Diagnostic(
        range,
        `SyntaxError: ${err.msg}`,
        vscode.DiagnosticSeverity.Error
      );
      diag.source = 'TigerJython';
      this.diagnostics.set(doc.uri, [diag]);
    } catch {
      this.diagnostics.delete(doc.uri);
    }
  }

  public dispose(): void {
    for (const timer of this.timers.values()) {
      clearTimeout(timer);
    }
    this.timers.clear();
    this.diagnostics.dispose();
  }
}

export function registerTigerJythonLanguageSupport(context: vscode.ExtensionContext): void {
  const stubsDir = path.join(context.extensionPath, 'stubs');
  const stubIndex = loadStubIndex(stubsDir);
  const validator = new TigerJythonSyntaxValidator();
  const manuallyOverriddenUris = new Set<string>();
  context.subscriptions.push(validator);

  const maybeSwitchToTigerJython = async (doc: vscode.TextDocument) => {
    const autoDetect = vscode.workspace
      .getConfiguration('tigerjython')
      .get<boolean>('autoDetectLanguage', true);
    if (!autoDetect) {
      return;
    }
    if (manuallyOverriddenUris.has(doc.uri.toString())) {
      return;
    }
    if (doc.languageId === 'python' && isTigerJythonDocument(doc.getText())) {
      try {
        const updated = await vscode.languages.setTextDocumentLanguage(doc, 'tigerjython');
        validator.scheduleValidate(updated, true);
      } catch {
        // Ignore if document closed concurrently
      }
    } else if (doc.languageId === 'tigerjython') {
      validator.scheduleValidate(doc, true);
    }
  };

  // Switch already-open TigerJython .py files on activation
  for (const doc of vscode.workspace.textDocuments) {
    void maybeSwitchToTigerJython(doc);
  }

  context.subscriptions.push(
    vscode.workspace.onDidOpenTextDocument((doc) => {
      void maybeSwitchToTigerJython(doc);
    }),
    vscode.workspace.onDidChangeTextDocument((event) => {
      if (event.document.languageId === 'tigerjython') {
        validator.scheduleValidate(event.document, false);
      } else if (event.document.languageId === 'python') {
        void maybeSwitchToTigerJython(event.document);
      }
    }),
    vscode.workspace.onDidSaveTextDocument((doc) => {
      if (doc.languageId === 'tigerjython') {
        validator.scheduleValidate(doc, true);
      }
    }),
    vscode.workspace.onDidCloseTextDocument((doc) => {
      validator.clear(doc.uri);
      manuallyOverriddenUris.delete(doc.uri.toString());
    })
  );

  // Command to manually toggle between TigerJython and standard Python language modes
  context.subscriptions.push(
    vscode.commands.registerCommand('tigerjython.toggleLanguageMode', async () => {
      const editor = vscode.window.activeTextEditor;
      if (!editor) {
        return;
      }
      const doc = editor.document;
      const targetLang = doc.languageId === 'tigerjython' ? 'python' : 'tigerjython';
      if (targetLang === 'python') {
        manuallyOverriddenUris.add(doc.uri.toString());
        validator.clear(doc.uri);
      } else {
        manuallyOverriddenUris.delete(doc.uri.toString());
      }
      const updated = await vscode.languages.setTextDocumentLanguage(doc, targetLang);
      if (targetLang === 'tigerjython') {
        validator.scheduleValidate(updated, true);
      }
      vscode.window.showInformationMessage(
        `Switched ${path.basename(doc.fileName)} to ${targetLang === 'tigerjython' ? 'TigerJython' : 'Python'} language mode.`
      );
    })
  );

  // Completions for TigerJython mode (full stubs + Python builtins) and Python mode (TigerJython built-ins)
  const tjCompletionProvider = vscode.languages.registerCompletionItemProvider(
    { language: 'tigerjython' },
    {
      provideCompletionItems(document, position) {
        const linePrefix = document.lineAt(position).text.slice(0, position.character);
        const text = document.getText();
        const items: vscode.CompletionItem[] = [];

        // Module name completions after `from ` or `import `
        if (/^\s*(?:from|import)\s+[A-Za-z0-9_]*$/.test(linePrefix)) {
          for (const modName of ['gturtle', 'gpanel', 'gamegrid', 'builtins_tj', 'math', 'random', 'time', 'sys', 'os']) {
            const item = new vscode.CompletionItem(modName, vscode.CompletionItemKind.Module);
            item.detail = stubIndex.modules.has(modName) ? 'TigerJython library' : 'Python standard library';
            items.push(item);
          }
          return items;
        }

        // Member access completions after `receiver.`
        const memberMatch = linePrefix.match(/([A-Za-z_][A-Za-z0-9_]*)\.[A-Za-z0-9_]*$/);
        if (memberMatch) {
          const receiver = memberMatch[1];
          const imported = getImportedModules(text);
          const resolvedMod = imported.aliases.get(receiver) ?? receiver;
          const mod = stubIndex.modules.get(resolvedMod);
          if (mod) {
            for (const fn of mod.functions.values()) {
              const item = new vscode.CompletionItem(fn.name, vscode.CompletionItemKind.Function);
              item.detail = fn.signatures[0];
              if (fn.documentation) {
                item.documentation = new vscode.MarkdownString(fn.documentation);
              }
              items.push(item);
            }
            for (const cls of mod.classes.values()) {
              const item = new vscode.CompletionItem(cls.name, vscode.CompletionItemKind.Class);
              item.detail = `class ${cls.name}`;
              if (cls.documentation) {
                item.documentation = new vscode.MarkdownString(cls.documentation);
              }
              items.push(item);
            }
            for (const c of mod.constants.values()) {
              const item = new vscode.CompletionItem(c.name, vscode.CompletionItemKind.Constant);
              item.detail = `${c.name}: ${c.typeAnnotation}`;
              items.push(item);
            }
            return items;
          }

          const cls = inferVariableClass(text, receiver, stubIndex);
          if (cls) {
            for (const method of cls.methods.values()) {
              if (method.name.startsWith('__')) {
                continue;
              }
              const item = new vscode.CompletionItem(method.name, vscode.CompletionItemKind.Method);
              item.detail = method.signatures[0];
              if (method.documentation) {
                item.documentation = new vscode.MarkdownString(method.documentation);
              }
              items.push(item);
            }
            for (const [field, typeAnn] of cls.fields.entries()) {
              const item = new vscode.CompletionItem(field, vscode.CompletionItemKind.Field);
              item.detail = `${field}: ${typeAnn}`;
              items.push(item);
            }
            return items;
          }
          return items;
        }

        // Global completions from imported TigerJython modules (or all TigerJython stubs if none imported yet)
        const imported = getImportedModules(text);
        const activeModules =
          imported.star.size > 1
            ? Array.from(imported.star)
            : ['gturtle', 'gpanel', 'gamegrid', 'builtins_tj'];

        const seen = new Set<string>();
        for (const modName of activeModules) {
          const mod = stubIndex.modules.get(modName);
          if (!mod) {
            continue;
          }
          for (const fn of mod.functions.values()) {
            if (seen.has(fn.name)) {
              continue;
            }
            seen.add(fn.name);
            const item = new vscode.CompletionItem(fn.name, vscode.CompletionItemKind.Function);
            item.detail = `(${modName}) ${fn.signatures[0]}`;
            if (fn.documentation) {
              item.documentation = new vscode.MarkdownString(fn.documentation);
            }
            items.push(item);
          }
          for (const cls of mod.classes.values()) {
            if (seen.has(cls.name)) {
              continue;
            }
            seen.add(cls.name);
            const item = new vscode.CompletionItem(cls.name, vscode.CompletionItemKind.Class);
            item.detail = `(${modName}) class ${cls.name}`;
            if (cls.documentation) {
              item.documentation = new vscode.MarkdownString(cls.documentation);
            }
            items.push(item);
          }
          for (const c of mod.constants.values()) {
            if (seen.has(c.name)) {
              continue;
            }
            seen.add(c.name);
            const item = new vscode.CompletionItem(c.name, vscode.CompletionItemKind.Constant);
            item.detail = `(${modName}) ${c.name}: ${c.typeAnnotation}`;
            items.push(item);
          }
        }

        // TigerJython repeat keyword
        const repeatItem = new vscode.CompletionItem('repeat', vscode.CompletionItemKind.Keyword);
        repeatItem.detail = `TigerJython loop: ${REPEAT_DOC.signature}`;
        repeatItem.documentation = new vscode.MarkdownString(REPEAT_DOC.documentation);
        repeatItem.insertText = new vscode.SnippetString('repeat ${1:4}:\n\t$0');
        items.push(repeatItem);

        // Standard Python built-ins & keywords
        for (const b of PYTHON_BUILTINS) {
          if (!seen.has(b.name)) {
            seen.add(b.name);
            const item = new vscode.CompletionItem(b.name, vscode.CompletionItemKind.Function);
            item.detail = b.sig;
            item.documentation = new vscode.MarkdownString(b.doc);
            items.push(item);
          }
        }
        for (const kw of PYTHON_KEYWORDS) {
          if (!seen.has(kw)) {
            seen.add(kw);
            items.push(new vscode.CompletionItem(kw, vscode.CompletionItemKind.Keyword));
          }
        }

        return items;
      },
    },
    '.'
  );

  // Built-in completions in standard Python mode too
  const pyBuiltinCompletionProvider = vscode.languages.registerCompletionItemProvider(
    { language: 'python' },
    {
      provideCompletionItems() {
        const items: vscode.CompletionItem[] = [];
        const builtinsMod = stubIndex.modules.get('builtins_tj');
        if (builtinsMod) {
          for (const fn of builtinsMod.functions.values()) {
            const item = new vscode.CompletionItem(fn.name, vscode.CompletionItemKind.Function);
            item.detail = `TigerJython built-in: ${fn.signatures[0]}`;
            if (fn.documentation) {
              item.documentation = new vscode.MarkdownString(fn.documentation);
            }
            items.push(item);
          }
        }
        const repeatItem = new vscode.CompletionItem('repeat', vscode.CompletionItemKind.Keyword);
        repeatItem.detail = `TigerJython loop: ${REPEAT_DOC.signature}`;
        repeatItem.documentation = new vscode.MarkdownString(REPEAT_DOC.documentation);
        repeatItem.insertText = new vscode.SnippetString('repeat ${1:4}:\n\t$0');
        items.push(repeatItem);
        return items;
      },
    }
  );

  // Hover provider for both TigerJython and Python modes
  const hoverProvider = vscode.languages.registerHoverProvider(
    [{ language: 'tigerjython' }, { language: 'python' }],
    {
      provideHover(document, position) {
        const range = document.getWordRangeAtPosition(position, /[A-Za-z_][A-Za-z0-9_]*/);
        if (!range) {
          return undefined;
        }
        const word = document.getText(range);
        if (word === 'repeat') {
          const md = new vscode.MarkdownString();
          md.appendCodeblock(REPEAT_DOC.signature, 'python');
          md.appendMarkdown(`\n\n${REPEAT_DOC.documentation}`);
          return new vscode.Hover(md, range);
        }

        // In Python mode, only provide hover for builtins_tj (Pylance handles imported stubs)
        if (document.languageId === 'python') {
          const fn = stubIndex.modules.get('builtins_tj')?.functions.get(word);
          if (!fn) {
            return undefined;
          }
          const md = new vscode.MarkdownString();
          md.appendCodeblock(fn.signatures.join('\n'), 'python');
          if (fn.documentation) {
            md.appendMarkdown(`\n\n${fn.documentation}`);
          }
          return new vscode.Hover(md, range);
        }

        const lineText = document.lineAt(position.line).text;
        const beforeWord = lineText.slice(0, range.start.character);
        const receiverMatch = beforeWord.match(/([A-Za-z_][A-Za-z0-9_]*)\s*\.\s*$/);
        const receiver = receiverMatch?.[1];
        const text = document.getText();

        const callable = findCallableForSymbol(word, text, stubIndex, receiver);
        if (callable) {
          const md = new vscode.MarkdownString();
          md.appendCodeblock(callable.signatures.join('\n'), 'python');
          if (callable.documentation) {
            md.appendMarkdown(`\n\n${callable.documentation}`);
          }
          return new vscode.Hover(md, range);
        }

        // Check constants & classes
        for (const mod of stubIndex.modules.values()) {
          const cls = mod.classes.get(word);
          if (cls) {
            const md = new vscode.MarkdownString();
            md.appendCodeblock(`class ${cls.name}`, 'python');
            if (cls.documentation) {
              md.appendMarkdown(`\n\n${cls.documentation}`);
            }
            return new vscode.Hover(md, range);
          }
          const constant = mod.constants.get(word);
          if (constant) {
            const md = new vscode.MarkdownString();
            md.appendCodeblock(`${constant.name}: ${constant.typeAnnotation}`, 'python');
            md.appendMarkdown(`\n\nTigerJython constant from \`${mod.name}\`.`);
            return new vscode.Hover(md, range);
          }
        }

        return undefined;
      },
    }
  );

  // Signature Help (parameter hints) for TigerJython mode
  const signatureHelpProvider = vscode.languages.registerSignatureHelpProvider(
    { language: 'tigerjython' },
    {
      provideSignatureHelp(document, position) {
        const linePrefix = document.lineAt(position).text.slice(0, position.character);
        const ctx = getCallContextBeforeCursor(linePrefix);
        if (!ctx) {
          return undefined;
        }

        const callable = findCallableForSymbol(
          ctx.funcName,
          document.getText(),
          stubIndex,
          ctx.receiver
        );
        if (!callable) {
          return undefined;
        }

        const help = new vscode.SignatureHelp();
        help.signatures = callable.signatures.map((sig, i) => {
          const info = new vscode.SignatureInformation(
            sig,
            callable.documentation ? new vscode.MarkdownString(callable.documentation) : undefined
          );
          info.parameters = (callable.params[i] ?? []).map(
            (p) => new vscode.ParameterInformation(p.label)
          );
          return info;
        });

        // Pick the overload with enough parameters if possible
        const bestSigIdx = callable.params.findIndex((p) => p.length > ctx.activeParam);
        help.activeSignature = bestSigIdx >= 0 ? bestSigIdx : 0;
        help.activeParameter = ctx.activeParam;
        return help;
      },
    },
    '(',
    ','
  );

  context.subscriptions.push(
    tjCompletionProvider,
    pyBuiltinCompletionProvider,
    hoverProvider,
    signatureHelpProvider
  );
}
