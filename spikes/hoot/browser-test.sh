#!/bin/sh
# Serves the spike directory (no COOP/COEP headers, like GitHub Pages) and
# drives demo.html in headless Chromium, once with .wasm served as
# application/wasm and once as application/octet-stream.
#
#   ./browser-test.sh              Debian chromium + playwright-core
#                                  (browser.Dockerfile, image built here)
#   PW_IMAGE=mcr ./browser-test.sh mcr.microsoft.com/playwright image
set -eu
cd "$(dirname "$0")"
PW_VERSION=1.65.0
TESTS='
    node serve.mjs 8080 application/wasm & node serve.mjs 8081 application/octet-stream &
    sleep 1
    node browser-test.cjs http://127.0.0.1:8080 "wasm=application/wasm"
    node browser-test.cjs http://127.0.0.1:8081 "wasm=application/octet-stream" || true'
if [ "${PW_IMAGE:-}" = mcr ]; then
  MSYS_NO_PATHCONV=1 docker run --rm --ipc=host -v "$(pwd):/w:ro" -w /w \
    "mcr.microsoft.com/playwright:v$PW_VERSION-noble" sh -c "
      mkdir -p /tmp/pw && cd /tmp/pw && npm init -y >/dev/null && npm i -s playwright@$PW_VERSION >/dev/null
      cd /w; export NODE_PATH=/tmp/pw/node_modules; $TESTS"
else
  docker build -q -f browser.Dockerfile -t curso-scheme/browser:chromium . >/dev/null
  MSYS_NO_PATHCONV=1 docker run --rm --ipc=host -v "$(pwd):/w:ro" -w /w \
    curso-scheme/browser:chromium sh -c "$TESTS"
fi
