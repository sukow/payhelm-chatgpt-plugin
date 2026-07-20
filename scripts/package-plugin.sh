#!/usr/bin/env bash
# Build a top-level zip for "Upload plugin" in the ChatGPT / Codex plugins UI.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/dist/payhelm-chatgpt-plugin.zip"
mkdir -p "$ROOT/dist"
rm -f "$OUT"
(
  cd "$ROOT"
  zip -r "$OUT" . \
    -x '.git/*' \
    -x 'dist/*' \
    -x 'scripts/*' \
    -x '*.zip' \
    -x '.DS_Store' \
    -x '.idea/*' \
    -x '.vscode/*'
)
echo "Wrote $OUT"
