#!/bin/sh
# Builds the spike's two Hoot runners into dist/ (git-ignored), from the
# course's runner, hoot/runner.scm, which is read and never changed:
#
#   dist/preprocess/runner.wasm   mechanism B: Hoot unchanged, the runner
#                                 expands #prolog{ ... } before reading
#   dist/extension/runner.wasm    mechanism A: Hoot's reader gets
#                                 read-hash-extend (hoot/Dockerfile here)
#
# Needs the course's Hoot image, curso-de-scheme/hoot:<tag> (built by
# `make hoot`, or by `docker build -t curso-de-scheme/hoot:<tag> hoot` from
# the repository root, which does not touch docs/public/hoot/).  Each
# compilation takes about 1.5 min.
#
#   sh build-hoot.sh [preprocess|extension|compiled]...   (default: the first two)
#
# compiled: hoot/compilado.scm, compiled ahead of time with the parser
# registered in the compiling Guile (hoot/compile-with-extension.scm).
# compiled-benchmark: pruebas/medida.scm compiled ahead of time, to compare
# with the same code under the runner's eval.
# HOOT_IMAGE replaces the base image (see README.md: the course image
# cannot be rebuilt today; build/hoot-snapshot.Dockerfile can).
set -eu
cd "$(dirname "$0")"
TAG=$(sed -n 's/^ARG HOOT_TAG=//p' ../../hoot/Dockerfile)
BASE=${HOOT_IMAGE:-curso-de-scheme/hoot:$TAG}
PATCHED=curso-de-scheme/hoot-read-hash-extend:$TAG
ROOT=$(cd ../.. && (pwd -W 2>/dev/null || pwd))
mkdir -p build dist/preprocess dist/extension
RUNNER=../../hoot/runner.scm
LAST=$(tail -n 1 "$RUNNER")
compile() {                             # image, runner source, output dir
  MSYS_NO_PATHCONV=1 docker run --rm -e HOME=/tmp -v "$ROOT:/work" \
    -w /work/spikes/prolog "$1" \
    hoot compile -fruntime-modules --bundle -g0 -o "$3/runner.wasm" "$2"
}
[ $# -gt 0 ] || set -- preprocess extension
for v in "$@"; do
  start=$(date +%s)
  case $v in
    preprocess)
      { sed '$d' "$RUNNER" | sed 's/^(define (run source)$/(define (run-without-prolog source)/'
        cat prolog-sintaxis.scm hoot/glue-preprocess.scm
        echo "$LAST"; } > build/runner-preprocess.scm
      compile "$BASE" build/runner-preprocess.scm dist/preprocess ;;
    extension)
      docker build -q -t "$PATCHED" --build-arg HOOT_IMAGE="$BASE" hoot >/dev/null
      { sed '$d' "$RUNNER" | sed 's/^(use-modules (hoot eval)$/(use-modules (hoot eval) ((hoot read) #:select (read-hash-extend))/'
        cat prolog-sintaxis.scm hoot/glue-read-hash-extend.scm
        echo "$LAST"; } > build/runner-read-hash-extend.scm
      compile "$PATCHED" build/runner-read-hash-extend.scm dist/extension ;;
    compiled)
      { echo "(use-modules (scheme base) (scheme write) (scheme lazy) (scheme cxr))"
        cat prolog.scm hoot/compilado.scm; } > build/compilado.scm
      mkdir -p dist/compiled
      MSYS_NO_PATHCONV=1 docker run --rm -e HOME=/tmp -v "$ROOT:/work" \
        -w /work/spikes/prolog "$BASE" sh -c \
        "GUILE_AUTO_COMPILE=0 guile hoot/compile-with-extension.scm prolog-sintaxis.scm build/compilado.scm dist/compiled/control.wasm --no-extension; echo control exit \$?; GUILE_AUTO_COMPILE=0 guile hoot/compile-with-extension.scm prolog-sintaxis.scm build/compilado.scm dist/compiled/compilado.wasm" ;;
    compiled-benchmark)
      { echo "(use-modules (scheme base) (scheme write) (scheme lazy) (scheme cxr))"
        cat prolog.scm ejemplos/v1/concatenar.scm pruebas/medida.scm
        echo "(let ((p (open-output-string))) (write medida p) (get-output-string p))"
      } > build/medida-compilada.scm
      mkdir -p dist/compiled
      MSYS_NO_PATHCONV=1 docker run --rm -e HOME=/tmp -v "$ROOT:/work" \
        -w /work/spikes/prolog "$BASE" sh -c \
        "GUILE_AUTO_COMPILE=0 guile hoot/compile-with-extension.scm prolog-sintaxis.scm build/medida-compilada.scm dist/compiled/medida.wasm --no-extension" ;;
    *) echo "unknown variant $v" >&2; exit 2 ;;
  esac
  echo "$v: $(($(date +%s) - start)) s"
done
