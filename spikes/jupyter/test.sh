#!/usr/bin/env bash
# Serve dist/ with the venv's http.server (no COOP/COEP, like GitHub Pages) and test both variants.
#   PW_IMAGE  Playwright image; default mcr.microsoft.com/playwright:v1.65.1-noble. When the mcr pull is
#             not possible, tests/docker/Dockerfile (node:24 + Playwright's Chromium) builds an equivalent.
set -euo pipefail
cd "$(dirname "$0")"
PORT=${PORT:-8765}
PW_IMAGE=${PW_IMAGE:-mcr.microsoft.com/playwright:v1.65.1-noble}
if [ -x .venv/Scripts/python.exe ]; then PY=.venv/Scripts/python.exe; else PY=.venv/bin/python; fi
HOSTDIR=$(pwd -W 2>/dev/null || pwd)
mkdir -p results
export MSYS_NO_PATHCONV=1

"$PY" -m http.server "$PORT" --bind 0.0.0.0 --directory dist >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER' EXIT

# npm deps (playwright) live in tests/node_modules, installed from a node:24 container.
[ -d tests/node_modules/playwright ] || \
  docker run --rm -v "$HOSTDIR/tests:/t" -w /t node:24 npm ci --no-audit --no-fund

browser() {
  docker run --rm --ipc=host --add-host=host.docker.internal:host-gateway \
    -v "$HOSTDIR:/work" -w /work/tests -e OUT=/work/results "$PW_IMAGE" \
    node "$1" "http://host.docker.internal:$PORT"
}

# Variant A: Chez Scheme kernel (JupyterLite 0.4.5): demo.html, demo-iframe.html, notebook.
browser run-demo.mjs
# Variant B: Calysto Scheme in the Pyodide kernel (JupyterLite 0.8.6): notebook, interrupt, restart.
browser run-calysto-lite.mjs

# Checklist without a browser:
#  - the Chez Wasm evaluator the kernel ships, in Node (NOGC=1: see README, "GC crash")
docker run --rm -v "$HOSTDIR:/work:ro" -w /work/tests -e NOGC=1 -e SKIP=j2 node:24 \
  node chez-node.mjs /work > results/chez-node.txt 2>&1 || true
#  - Calysto in CPython (m runs minutes there: m1/m2 from snippets-extra.json instead)
SKIP=m PYTHONIOENCODING=utf-8 "$PY" checklist/run_calysto.py > results/calysto-cpython.txt 2>&1 || true
SNIPPETS=snippets-extra.json ONLY=m1,m2 PYTHONIOENCODING=utf-8 "$PY" checklist/run_calysto.py \
  >> results/calysto-cpython.txt 2>&1 || true
#  - Calysto in Pyodide under Node (d2 and m skipped: minutes / stack)
docker run --rm -v "$HOSTDIR:/work:ro" -e SKIP=m,d2 -e RECLIMIT=1500 node:24 bash -c \
  'mkdir -p /tmp/p && cd /tmp/p && cp /work/tests/pyodide-calysto.mjs . &&
   npm i --silent pyodide@314.0.8 >/dev/null 2>&1 && node pyodide-calysto.mjs /work' \
  > results/calysto-pyodide.txt 2>&1 || true

# The `make test-lite`-style CI check for variant B notebooks.
docker run --rm -v "$HOSTDIR:/work:ro" node:24 bash -c \
  'mkdir -p /tmp/p && cd /tmp/p && cp /work/tests/run_scheme_notebooks_in_pyodide.mjs . &&
   npm i --silent pyodide@314.0.8 >/dev/null 2>&1 &&
   node run_scheme_notebooks_in_pyodide.mjs /work/pyodide-variant/content /work/pyodide-variant/lite/pypi' \
  | tee results/test-lite-calysto.txt
