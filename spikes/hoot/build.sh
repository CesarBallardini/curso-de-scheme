#!/bin/sh
# Builds dist/runner.wasm (+ Hoot's reflect.js, reflect.wasm, wtf8.wasm) with
# Guile Hoot 0.9.0 inside Docker.  Nothing is installed on the host.
set -eu
cd "$(dirname "$0")"
IMAGE=curso-scheme/hoot:0.9.0
docker build -q -t "$IMAGE" . >/dev/null
mkdir -p dist
# MSYS_NO_PATHCONV stops Git Bash on Windows from rewriting /work.
MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd):/work" -w /work "$IMAGE" \
  bash -c 'time hoot compile -fruntime-modules --bundle -g0 -o dist/runner.wasm runner.scm'
ls -l dist
