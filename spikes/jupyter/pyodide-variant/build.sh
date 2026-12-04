#!/usr/bin/env bash
# Variant B: Calysto Scheme in the JupyterLite Pyodide kernel (JupyterLite 0.8.6),
# the same recipe as the power-grid course's build_lite(). Output: ../dist/calysto/
set -euo pipefail
cd "$(dirname "$0")"
uv sync --frozen 2>/dev/null || uv sync
if [ -x .venv/Scripts/python.exe ]; then PY=.venv/Scripts/python.exe; else PY=.venv/bin/python; fi
KERNEL=$("$PY" -c 'import sys,pathlib;print(pathlib.Path(sys.prefix)/"share"/"jupyter"/"labextensions"/"@jupyterlite"/"pyodide-kernel-extension")')
rm -rf ../dist/calysto lite/.jupyterlite.doit.db
cd lite
PYTHONIOENCODING=utf-8 "../$PY" -m jupyterlite_core build \
  --lite-dir . --contents ../content --output-dir ../../dist/calysto \
  --apps notebooks --apps tree --apps repl --no-sourcemaps --no-unused-shared-packages \
  --ignore-sys-prefix "--LiteBuildConfig.federated_extensions=$KERNEL"
du -sh ../../dist/calysto
