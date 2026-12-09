#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXT_DIR="${HOME}/.vscode/extensions"
EXT_TARGET="${EXT_DIR}/tigerjython-companion"
INSTALL_MODE="symlink"

for arg in "$@"; do
  case "$arg" in
    --copy)
      INSTALL_MODE="copy"
      ;;
    --symlink)
      INSTALL_MODE="symlink"
      ;;
    *)
      echo "Unknown option: $arg" >&2
      echo "Usage: $0 [--symlink|--copy]" >&2
      exit 1
      ;;
  esac
done

# Ensure corepack shims are available if npm is not directly on PATH
if ! command -v npm >/dev/null 2>&1; then
  if [[ -x /usr/share/nodejs/corepack/shims/npm ]]; then
    export PATH="/usr/share/nodejs/corepack/shims:${PATH}"
  else
    echo "Error: npm was not found on PATH." >&2
    exit 1
  fi
fi

cd "$SCRIPT_DIR"

echo "==> Installing dependencies..."
if [[ -d node_modules ]]; then
  npm install --prefer-offline --no-audit --no-fund
else
  npm install --no-audit --no-fund
fi

echo "==> Compiling TypeScript..."
npm run compile

echo "==> Running unit tests..."
npm test

echo "==> Installing extension to ${EXT_TARGET} (${INSTALL_MODE})..."
mkdir -p "$EXT_DIR"
rm -rf "$EXT_TARGET"

if [[ "$INSTALL_MODE" == "copy" ]]; then
  mkdir -p "$EXT_TARGET"
  cp -R package.json language-configuration.json out stubs syntaxes snippets README.md LICENSE "$EXT_TARGET/"
else
  ln -sfn "$SCRIPT_DIR" "$EXT_TARGET"
fi

# Register in ~/.vscode/extensions/extensions.json so VS Code 1.85+ detects the local install immediately
EXTENSIONS_JSON="${EXT_DIR}/extensions.json"
if [[ -f "$EXTENSIONS_JSON" ]]; then
  node -e '
    const fs = require("fs");
    const path = require("path");
    const { pathToFileURL } = require("url");
    const pkg = JSON.parse(fs.readFileSync(path.join(process.argv[1], "package.json"), "utf8"));
    const extJsonPath = process.argv[2];
    const extTarget = process.argv[3];
    const id = `${pkg.publisher}.${pkg.name}`.toLowerCase();
    const list = JSON.parse(fs.readFileSync(extJsonPath, "utf8"));
    const filtered = list.filter((e) => (e?.identifier?.id || "").toLowerCase() !== id);
    filtered.push({
      identifier: { id },
      version: pkg.version,
      location: {
        $mid: 1,
        fsPath: extTarget,
        external: pathToFileURL(extTarget).href,
        path: extTarget,
        scheme: "file",
      },
      relativeLocation: path.basename(extTarget),
    });
    fs.writeFileSync(extJsonPath, JSON.stringify(filtered));
  ' "$SCRIPT_DIR" "$EXTENSIONS_JSON" "$EXT_TARGET"
fi

echo "==> Packaging .vsix for offline installation..."
VERSION="$(node -e "console.log(require('./package.json').version)")"
VSIX_PATH="${SCRIPT_DIR}/tigerjython-companion-${VERSION}.vsix"
npx vsce package --no-dependencies --allow-missing-repository -o "$VSIX_PATH"

echo ""
echo "Done!"
echo "  Installed extension : ${EXT_TARGET}"
echo "  Offline VSIX bundle : ${VSIX_PATH}"
echo "  Install VSIX via    : code --install-extension \"${VSIX_PATH}\""
