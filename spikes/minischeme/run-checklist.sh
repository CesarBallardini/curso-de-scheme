#!/usr/bin/env bash
# Run checklist.mjs in headless Chromium (official Playwright image).
#   ./run-checklist.sh                    .wasm served as application/wasm
#   WASM_TYPE=application/octet-stream ./run-checklist.sh
# Writes results*.json into ./results/.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PW_IMAGE="${PW_IMAGE:-minischeme-spike-pw}"   # docker build -f Dockerfile.playwright -t minischeme-spike-pw .
mkdir -p "$HERE/results"
MSYS_NO_PATHCONV=1 docker run --rm --ipc=host \
  -e WASM_TYPE="${WASM_TYPE:-application/wasm}" \
  -v "$HERE:/spike:ro" -v "$HERE/results:/out" \
  "$PW_IMAGE" bash -c '
    set -e
    if [ -d /pw/node_modules/playwright ]; then cd /pw; else mkdir -p /tmp/pw && cd /tmp/pw && npm init -y >/dev/null && npm i --silent playwright@1.56.1 >/dev/null; fi
    cp /spike/checklist.mjs /spike/cases.mjs .
    node checklist.mjs
  ' 2>&1 | tee "$HERE/results/checklist${WASM_TYPE:+-$(echo "${WASM_TYPE}" | tr / _)}.log"
