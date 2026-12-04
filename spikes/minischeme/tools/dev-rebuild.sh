#!/usr/bin/env bash
# Fast iteration: recompile src/ inside an already running `ms-spike` container
# (started by hand with the same mounts as build.sh) and refresh dist/.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
docker cp "$HERE/src/runner.rkt" ms-spike:/work/legacy/runner.rkt
docker cp "$HERE/src/reader.rkt" ms-spike:/work/legacy/reader.rkt
docker exec ms-spike bash -c '
  set -euo pipefail
  cd /work/legacy
  cp /work/webracket/web-site/src/examples/minischeme/minischeme.rkt .
  sed -i "s|(define datum (read in))|(define datum (ms-read in))|" minischeme.rkt
  rm -rf generated
  PLTCOLLECTS=/work/webracket/pkgs: racket /work/webracket/webracket.rkt --browser --ffi standard --dest generated runner.rkt
  cd generated
  perl -0777 -ne "print \$1 if m{<script type=\"module\">(.*)</script>}s" runner.html \
    | perl -pe "s{(const (?:wasm|coreWasm|ffiWasm)Url = )\"([^\"]+\.wasm)\";}{\$1new URL(\"\$2\", import.meta.url).href;}" > minischeme-host.mjs
  rm -f /out/*; cp *.wasm minischeme-host.mjs runner.html /out/'
