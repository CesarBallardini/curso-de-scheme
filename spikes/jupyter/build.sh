#!/usr/bin/env bash
# Build the static JupyterLite site (Chez Scheme kernel) into dist/.
# Needs only uv; everything Python lives in .venv (pyproject.toml + uv.lock).
set -euo pipefail
cd "$(dirname "$0")"

uv sync --frozen 2>/dev/null || uv sync

if [ -x .venv/Scripts/jupyter.exe ]; then JUPYTER=.venv/Scripts/jupyter.exe; else JUPYTER=.venv/bin/jupyter; fi

ROOT=$(pwd -W 2>/dev/null || pwd)
rm -rf dist lite/.jupyterlite.doit.db
# Its own --lite-dir: the default (the cwd) would also pick up pyodide-variant/lite/jupyter-lite.json.
# --ignore-sys-prefix + the one extension: keep other labextensions in the venv out of the site.
KERNEL=$(dirname "$JUPYTER")/../share/jupyter/labextensions/jupyterlite-scheme-kernel
PYTHONIOENCODING=utf-8 "$JUPYTER" lite build \
  --lite-dir "$ROOT/lite" --contents "$ROOT/content" \
  --output-dir "$ROOT/dist" \
  --ignore-sys-prefix "--LiteBuildConfig.federated_extensions=$(cd "$KERNEL" && pwd -W 2>/dev/null || pwd)" \
  --apps repl --apps lab --apps notebooks --apps tree \
  --no-sourcemaps --no-unused-shared-packages

# Course-side files: the inline-block demo, the iframe demo, the preloaded library.
cp demo.html demo-iframe.html formas.js dist/
cp checklist/simply.scm dist/simply.scm
cp checklist/snippets.json dist/snippets.json

# Variant B (Calysto Scheme in the Pyodide kernel, JupyterLite 0.8.6) into dist/calysto/
bash pyodide-variant/build.sh

du -sh dist
