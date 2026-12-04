#!/usr/bin/env bash
# Reproduce the MiniScheme runner build inside Docker.
#   ./build.sh                 build image (if needed) + compile src/runner.rkt -> dist/
#   MODULE_MODE=1 ./build.sh   also try the `#lang webracket/base` example (fails at 495de33)
# Requires: Docker. Clones webracket into ./webracket if missing.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
IMAGE="${IMAGE:-minischeme-spike-build}"
WEBRACKET_COMMIT="${WEBRACKET_COMMIT:-495de33}"

cd "$HERE"
if [ ! -d webracket ]; then
  git clone --depth 50 https://github.com/soegaard/webracket.git webracket
  git -C webracket checkout "$WEBRACKET_COMMIT"
fi

docker build -t "$IMAGE" "$HERE"

# The build runs on a private copy inside the container (sources are mounted
# read-only); only dist/ is written back.
rm -rf "$HERE/dist" && mkdir -p "$HERE/dist"
MSYS_NO_PATHCONV=1 docker run --rm \
  -e MODULE_MODE="${MODULE_MODE:-0}" \
  -v "$HERE/webracket:/src/webracket:ro" \
  -v "$HERE/src:/src/runner:ro" \
  -v "$HERE/dist:/out" \
  "$IMAGE" bash -c '
    set -euo pipefail
    cp -r /src/webracket /work/webracket
    export PLTCOLLECTS="/work/webracket/pkgs:"

    # Legacy top-level mode (the mode web-site/src/web-site.rkt is built with):
    # no #lang, (include "minischeme.rkt"), FFI bindings via --ffi standard.
    B=/work/build && mkdir -p "$B" && cd "$B"
    cp /work/webracket/web-site/src/examples/minischeme/minischeme.rkt \
       /work/webracket/web-site/src/examples/minischeme/build-id.rkt .
    cp /src/runner/runner.rkt /src/runner/reader.rkt .
    # Legacy-mode `read` is a stub in the WebRacket runtime: route MiniScheme to ms-read.
    sed -i "s|(define datum (read in))|(define datum (ms-read in))|" minischeme.rkt
    grep -q "(ms-read in)" minischeme.rkt
    start=$(date +%s)
    racket /work/webracket/webracket.rkt --browser --ffi standard --dest generated runner.rkt
    echo "compile seconds: $(( $(date +%s) - start ))"

    # Split the generated page: its inline <script type=module> becomes an ES
    # module whose .wasm URLs resolve against import.meta.url (VitePress-friendly).
    cp generated/*.wasm /out/
    perl -0777 -ne "print \$1 if m{<script type=\"module\">(.*)</script>}s" generated/runner.html \
      | perl -pe "s{(const (?:wasm|coreWasm|ffiWasm)Url = )\"([^\"]+\\.wasm)\";}{\$1new URL(\"\$2\", import.meta.url).href;}" \
      > /out/minischeme-host.mjs
    grep -c "import.meta.url" /out/minischeme-host.mjs
    cp generated/runner.html /out/runner.html

    if [ "$MODULE_MODE" = 1 ]; then
      M=/work/webracket/examples/minischeme-runner && mkdir -p "$M" && cd "$M"
      cp /work/webracket/examples/minischeme/minischeme.rkt /work/webracket/examples/minischeme/build-id.rkt .
      cp /src/runner/runner-module.rkt runner.rkt
      racket /work/webracket/webracket.rkt --browser --expander-read-provider \
        --provider-cache-dir "$M/generated/.provider-cache" --dest generated runner.rkt \
        || echo "MODULE_MODE build failed (expected at 495de33, see README)"
    fi
    ls -la /out
  '
