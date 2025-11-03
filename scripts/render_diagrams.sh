#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)

if command -v mmdc >/dev/null 2>&1; then
  CMD=(mmdc)
else
  CMD=(npx --yes @mermaid-js/mermaid-cli)
fi

"${CMD[@]}" -i "$ROOT_DIR/docs/assets/mlops-architecture.mmd" -o "$ROOT_DIR/docs/assets/mlops-architecture.svg"
echo "Rendered mlops-architecture.svg"
