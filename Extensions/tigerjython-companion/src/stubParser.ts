import * as fs from 'fs';
import * as path from 'path';
import { stripPythonStringsAndComments } from './executionUtils';

export interface StubParameter {
  label: string;
  name: string;
}

export interface StubCallable {
  name: string;
  module: string;
  signatures: string[];
  params: StubParameter[][];
  documentation: string;
}

export interface StubConstant {
  name: string;
  module: string;
  typeAnnotation: string;
}

export interface StubClass {
  name: string;
  module: string;
  documentation: string;
  methods: Map<string, StubCallable>;
  fields: Map<string, string>;
}

export interface StubModule {
  name: string;
  functions: Map<string, StubCallable>;
  classes: Map<string, StubClass>;
  constants: Map<string, StubConstant>;
}

export interface StubIndex {
  modules: Map<string, StubModule>;
}

function splitTopLevelParams(paramsText: string): StubParameter[] {
  const result: StubParameter[] = [];
  let depth = 0;
  let current = '';

  const flush = () => {
    const trimmed = current.trim();
    current = '';
    if (!trimmed || trimmed === '*' || trimmed === '/' || trimmed === 'self') {
      return;
    }
    const nameMatch = trimmed.match(/^(\*{0,2}[A-Za-z_][A-Za-z0-9_]*)/);
    result.push({
      label: trimmed,
      name: nameMatch ? nameMatch[1] : trimmed,
    });
  };

  for (let i = 0; i < paramsText.length; i++) {
    const ch = paramsText[i];
    if (ch === '(' || ch === '[' || ch === '{') {
      depth++;
      current += ch;
    } else if (ch === ')' || ch === ']' || ch === '}') {
      depth = Math.max(0, depth - 1);
      current += ch;
    } else if (ch === ',' && depth === 0) {
      flush();
    } else {
      current += ch;
    }
  }
  flush();
  return result;
}

function parseDefBlock(
  lines: string[],
  startIdx: number
): {
  name: string;
  signature: string;
  params: StubParameter[];
  documentation: string;
  nextIdx: number;
} | null {
  let combined = lines[startIdx].trim();
  let idx = startIdx;

  // Join multi-line def headers until the signature's closing `):` or `-> ...:`
  while (idx + 1 < lines.length && !/:\s*(\.\.\.)?\s*$/.test(combined)) {
    idx++;
    combined += ' ' + lines[idx].trim();
  }

  const normalized = combined.replace(/\s+/g, ' ');
  const m = normalized.match(/^def\s+([A-Za-z_][A-Za-z0-9_]*)\s*\((.*)\)\s*(?:->\s*(.+?))?:\s*(?:\.\.\.)?$/);
  if (!m) {
    return null;
  }

  const name = m[1];
  const rawParams = m[2].trim();
  const returnType = m[3]?.trim() || 'None';
  const params = splitTopLevelParams(rawParams);
  const displayParams = params.map((p) => p.label).join(', ');
  const signature = `${name}(${displayParams}) -> ${returnType}`;

  // Look ahead for a docstring on the immediately following indented line(s)
  let documentation = '';
  const baseIndent = lines[startIdx].match(/^(\s*)/)?.[1].length ?? 0;
  let look = idx + 1;
  while (look < lines.length && lines[look].trim() === '') {
    look++;
  }
  if (look < lines.length) {
    const nextLine = lines[look];
    const nextIndent = nextLine.match(/^(\s*)/)?.[1].length ?? 0;
    const trimmed = nextLine.trim();
    if (nextIndent > baseIndent && (trimmed.startsWith('"""') || trimmed.startsWith("'''"))) {
      const quote = trimmed.slice(0, 3);
      if (trimmed.length >= 6 && trimmed.endsWith(quote)) {
        documentation = trimmed.slice(3, -3).trim();
        idx = look;
      } else {
        const docParts = [trimmed.slice(3)];
        let docIdx = look + 1;
        while (docIdx < lines.length) {
          const dl = lines[docIdx].trim();
          if (dl.endsWith(quote)) {
            docParts.push(dl.slice(0, -3));
            idx = docIdx;
            break;
          }
          docParts.push(dl);
          docIdx++;
        }
        documentation = docParts.join(' ').trim();
      }
    }
  }

  return { name, signature, params, documentation, nextIdx: idx };
}

/**
 * Parse a single `.pyi` stub file into functions, classes, methods, and constants.
 */
export function parseStubContent(moduleName: string, content: string): StubModule {
  const mod: StubModule = {
    name: moduleName,
    functions: new Map(),
    classes: new Map(),
    constants: new Map(),
  };

  const lines = content.split(/\r?\n/);
  let currentClass: StubClass | undefined;

  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith('#') || trimmed.startsWith('@')) {
      continue;
    }

    const indent = line.match(/^(\s*)/)?.[1].length ?? 0;
    if (indent === 0) {
      currentClass = undefined;
    }

    if (indent === 0 && trimmed.startsWith('class ')) {
      const classMatch = trimmed.match(/^class\s+([A-Za-z_][A-Za-z0-9_]*)/);
      if (classMatch) {
        const clsName = classMatch[1];
        let doc = '';
        if (i + 1 < lines.length) {
          const nextTrim = lines[i + 1].trim();
          if (nextTrim.startsWith('"""') && nextTrim.endsWith('"""') && nextTrim.length >= 6) {
            doc = nextTrim.slice(3, -3).trim();
          }
        }
        currentClass = {
          name: clsName,
          module: moduleName,
          documentation: doc,
          methods: new Map(),
          fields: new Map(),
        };
        mod.classes.set(clsName, currentClass);
      }
      continue;
    }

    if (indent === 0 && trimmed.startsWith('def ')) {
      const parsed = parseDefBlock(lines, i);
      if (parsed) {
        i = parsed.nextIdx;
        const existing = mod.functions.get(parsed.name);
        if (existing) {
          if (!existing.signatures.includes(parsed.signature)) {
            existing.signatures.push(parsed.signature);
            existing.params.push(parsed.params);
          }
          if (!existing.documentation && parsed.documentation) {
            existing.documentation = parsed.documentation;
          }
        } else {
          mod.functions.set(parsed.name, {
            name: parsed.name,
            module: moduleName,
            signatures: [parsed.signature],
            params: [parsed.params],
            documentation: parsed.documentation,
          });
        }
      }
      continue;
    }

    if (indent === 0) {
      const constMatch = trimmed.match(/^([A-Z][A-Z0-9_]*)\s*:\s*(.+)$/);
      if (constMatch) {
        mod.constants.set(constMatch[1], {
          name: constMatch[1],
          module: moduleName,
          typeAnnotation: constMatch[2].trim(),
        });
      }
      continue;
    }

    if (currentClass && indent > 0) {
      if (trimmed.startsWith('def ')) {
        const parsed = parseDefBlock(lines, i);
        if (parsed) {
          i = parsed.nextIdx;
          const existing = currentClass.methods.get(parsed.name);
          if (existing) {
            if (!existing.signatures.includes(parsed.signature)) {
              existing.signatures.push(parsed.signature);
              existing.params.push(parsed.params);
            }
            if (!existing.documentation && parsed.documentation) {
              existing.documentation = parsed.documentation;
            }
          } else {
            currentClass.methods.set(parsed.name, {
              name: parsed.name,
              module: `${moduleName}.${currentClass.name}`,
              signatures: [parsed.signature],
              params: [parsed.params],
              documentation: parsed.documentation,
            });
          }
        }
      } else {
        const fieldMatch = trimmed.match(/^([A-Za-z_][A-Za-z0-9_]*)\s*:\s*(.+)$/);
        if (fieldMatch) {
          currentClass.fields.set(fieldMatch[1], fieldMatch[2].trim());
        }
      }
    }
  }

  return mod;
}

/**
 * Load all `.pyi` stub files from the extension's `stubs/` directory.
 */
export function loadStubIndex(stubsDir: string): StubIndex {
  const modules = new Map<string, StubModule>();
  try {
    for (const entry of fs.readdirSync(stubsDir)) {
      if (!entry.endsWith('.pyi')) {
        continue;
      }
      const modName = path.basename(entry, '.pyi');
      const content = fs.readFileSync(path.join(stubsDir, entry), 'utf8');
      modules.set(modName, parseStubContent(modName, content));
    }
  } catch {
    // stubsDir unavailable
  }
  return { modules };
}

interface LineScanResult {
  startedInTriple: boolean;
  codePart: string;
  commentPart: string;
  nextTriple: '"""' | "'''" | null;
}

function scanPythonLine(line: string, openTriple: '"""' | "'''" | null): LineScanResult {
  let triple = openTriple;
  const startedInTriple = triple !== null;
  let i = 0;
  const len = line.length;

  if (triple !== null) {
    while (i < len) {
      if (line[i] === '\\') {
        i += 2;
        continue;
      }
      if (line.startsWith(triple, i)) {
        i += 3;
        triple = null;
        break;
      }
      i++;
    }
    if (triple !== null) {
      return { startedInTriple: true, codePart: '', commentPart: '', nextTriple: triple };
    }
  }

  let commentStart = -1;
  while (i < len) {
    const ch = line[i];
    if (ch === '#') {
      commentStart = i;
      break;
    }
    if (ch === "'" || ch === '"') {
      const candidate = line.startsWith('"""', i)
        ? '"""'
        : line.startsWith("'''", i)
        ? "'''"
        : null;
      if (candidate !== null) {
        i += 3;
        let closed = false;
        while (i < len) {
          if (line[i] === '\\') {
            i += 2;
            continue;
          }
          if (line.startsWith(candidate, i)) {
            i += 3;
            closed = true;
            break;
          }
          i++;
        }
        if (!closed) {
          return { startedInTriple, codePart: '', commentPart: '', nextTriple: candidate };
        }
        continue;
      }
      i++;
      while (i < len) {
        if (line[i] === '\\') {
          i += 2;
          continue;
        }
        if (line[i] === ch) {
          i++;
          break;
        }
        i++;
      }
      continue;
    }
    i++;
  }

  const codePart = commentStart >= 0 ? line.slice(0, commentStart) : line;
  const commentPart = commentStart >= 0 ? line.slice(commentStart) : '';
  return { startedInTriple, codePart, commentPart, nextTriple: null };
}

function isWrappedInSingleParens(expr: string): boolean {
  if (!expr.startsWith('(')) {
    return false;
  }
  let depth = 0;
  let i = 0;
  const len = expr.length;
  while (i < len) {
    const ch = expr[i];
    if (ch === "'" || ch === '"') {
      const triple = expr.startsWith('"""', i)
        ? '"""'
        : expr.startsWith("'''", i)
        ? "'''"
        : null;
      const delim = triple ?? ch;
      i += delim.length;
      while (i < len) {
        if (expr[i] === '\\') {
          i += 2;
          continue;
        }
        if (expr.startsWith(delim, i)) {
          i += delim.length;
          break;
        }
        i++;
      }
      continue;
    }
    if (ch === '(' || ch === '[' || ch === '{') {
      depth++;
    } else if (ch === ')' || ch === ']' || ch === '}') {
      depth--;
      if (depth === 0) {
        return i === len - 1;
      }
      if (depth < 0) {
        return false;
      }
    }
    i++;
  }
  return false;
}

function findTopLevelChar(text: string, target: string): number {
  let depth = 0;
  let i = 0;
  const len = text.length;
  while (i < len) {
    const ch = text[i];
    if (ch === "'" || ch === '"') {
      const triple = text.startsWith('"""', i)
        ? '"""'
        : text.startsWith("'''", i)
        ? "'''"
        : null;
      const delim = triple ?? ch;
      i += delim.length;
      while (i < len) {
        if (text[i] === '\\') {
          i += 2;
          continue;
        }
        if (text.startsWith(delim, i)) {
          i += delim.length;
          break;
        }
        i++;
      }
      continue;
    }
    if (ch === '(' || ch === '[' || ch === '{') {
      depth++;
    } else if (ch === ')' || ch === ']' || ch === '}') {
      depth = Math.max(0, depth - 1);
    } else if (depth === 0 && ch === target) {
      return i;
    }
    i++;
  }
  return -1;
}

function hasUnclosedParens(expr: string): boolean {
  let depth = 0;
  let i = 0;
  const len = expr.length;
  while (i < len) {
    const ch = expr[i];
    if (ch === "'" || ch === '"') {
      const triple = expr.startsWith('"""', i)
        ? '"""'
        : expr.startsWith("'''", i)
        ? "'''"
        : null;
      const delim = triple ?? ch;
      i += delim.length;
      while (i < len) {
        if (expr[i] === '\\') {
          i += 2;
          continue;
        }
        if (expr.startsWith(delim, i)) {
          i += delim.length;
          break;
        }
        i++;
      }
      continue;
    }
    if (ch === '(' || ch === '[' || ch === '{') {
      depth++;
    } else if (ch === ')' || ch === ']' || ch === '}') {
      depth = Math.max(0, depth - 1);
    }
    i++;
  }
  return depth > 0;
}

function translateLegacyPrintCode(code: string): string | null {
  const m = code.match(/^(\s*)print(?:\s+(.*)|\s*)$/);
  if (!m) {
    return null;
  }
  const indent = m[1];
  const rest = (m[2] ?? '').trim();
  if (!rest) {
    return `${indent}print()`;
  }
  // Skip line-continued print statements, assignments (=), valid Python 3 parenthesized print(...),
  // or multi-line `print (` calls with unmatched opening parens on this line.
  if (
    rest.endsWith('\\') ||
    rest.startsWith('=') ||
    isWrappedInSingleParens(rest) ||
    (rest.startsWith('(') && hasUnclosedParens(rest))
  ) {
    return null;
  }
  // Skip statements containing top-level semicolons so multi-statement lines aren't mangled
  if (findTopLevelChar(rest, ';') >= 0) {
    return null;
  }

  let body = rest;
  let fileArg = '';
  if (body.startsWith('>>')) {
    const afterChevron = body.slice(2).trimStart();
    const commaIdx = findTopLevelChar(afterChevron, ',');
    if (commaIdx < 0) {
      const targetStream = afterChevron.trim();
      return targetStream ? `${indent}print(file=${targetStream})` : null;
    }
    const targetStream = afterChevron.slice(0, commaIdx).trim();
    body = afterChevron.slice(commaIdx + 1).trim();
    fileArg = targetStream ? `file=${targetStream}` : '';
  }

  const trailingComma = body.endsWith(',');
  if (trailingComma) {
    body = body.slice(0, -1).trimEnd();
  }

  const extras: string[] = [];
  if (trailingComma) {
    extras.push('end=" "');
  }
  if (fileArg) {
    extras.push(fileArg);
  }
  const argList = [body, ...extras].filter(Boolean).join(', ');
  return `${indent}print(${argList})`;
}

/**
 * Determine whether a Python document uses TigerJython libraries, built-ins, or `repeat` loops.
 */
export function isTigerJythonDocument(source: string): boolean {
  const stripped = stripPythonStringsAndComments(source);
  if (/^\s*(?:from\s+(?:gturtle|gpanel|gamegrid|builtins_tj)\s+import|import\s+(?:gturtle|gpanel|gamegrid|builtins_tj)\b)/m.test(stripped)) {
    return true;
  }
  if (/^\s*repeat(?:\s*:\s*$|\s*\([^\n]*?\)\s*:|\s+(?!=)[^\n=]*:)/m.test(stripped)) {
    return true;
  }
  if (/(?<![\w.])(?:makeTurtle|makeGPanel|makeGameGrid|inputInt|inputFloat|inputString|msgDlg|askYesNo|clrscr)\s*\(/.test(stripped)) {
    return true;
  }
  return false;
}

function translateRepeatCode(code: string): string | null {
  const m = code.match(/^(\s*)repeat(?=$|[\s:(])(.*)$/);
  if (!m) {
    return null;
  }
  const indent = m[1];
  const afterKeyword = m[2];
  const trimmedAfter = afterKeyword.trimStart();
  if (!trimmedAfter || /^[+\-*/%&|^!<>=]*=/.test(trimmedAfter)) {
    return null;
  }
  const colonIdx = findTopLevelChar(afterKeyword, ':');
  if (colonIdx < 0) {
    return null;
  }
  const headerExpr = afterKeyword.slice(0, colonIdx).trim();
  const suite = afterKeyword.slice(colonIdx + 1);
  const trimmedSuite = suite.trim();

  if (!headerExpr) {
    if (trimmedSuite) {
      // Ignore Python type annotations such as `repeat: int = 4`
      const isStatementKeyword = /^(?:pass|break|continue|return|raise)\b/.test(trimmedSuite);
      if (!isStatementKeyword && !trimmedSuite.includes('(')) {
        return null;
      }
    }
    return `${indent}while True:${suite}`;
  }

  return `${indent}for _tj_repeat in range(${headerExpr}):${suite}`;
}

/**
 * Translate TigerJython `repeat` loop headers and legacy Jython 2 `print` statements into valid
 * Python 3 syntax on a strict 1-to-1 line basis so Python's `ast.parse` validates accurately.
 */
export function preprocessTigerJythonSyntax(source: string): string {
  let openTriple: '"""' | "'''" | null = null;

  return source
    .split('\n')
    .map((rawLine) => {
      const hasCr = rawLine.endsWith('\r');
      const line = hasCr ? rawLine.slice(0, -1) : rawLine;
      const scan = scanPythonLine(line, openTriple);
      openTriple = scan.nextTriple;

      if (scan.startedInTriple || scan.nextTriple !== null) {
        return rawLine;
      }

      const trailingWsMatch = scan.codePart.match(/^(.*?)(\s*)$/);
      const codeBody = trailingWsMatch ? trailingWsMatch[1] : scan.codePart;
      const wsBeforeComment = trailingWsMatch ? trailingWsMatch[2] : '';

      const repeatTranslated = translateRepeatCode(codeBody);
      if (repeatTranslated !== null) {
        const out = `${repeatTranslated}${wsBeforeComment}${scan.commentPart}`;
        return hasCr ? `${out}\r` : out;
      }

      const printTranslated = translateLegacyPrintCode(codeBody);
      if (printTranslated !== null) {
        const out = `${printTranslated}${wsBeforeComment}${scan.commentPart}`;
        return hasCr ? `${out}\r` : out;
      }

      return rawLine;
    })
    .join('\n');
}
