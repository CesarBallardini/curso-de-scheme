#!/bin/sh
# Builds docs/public/hoot/runner.wasm from hoot/runner.scm with Guile Hoot 0.9.0
# and the course's fixes, built from the author's copy of Hoot inside Docker
# (hoot/Dockerfile), then rewrites hoot/hoot.lock.json.  `--bundle` copies
# Hoot's reflect.js, reflect.wasm and wtf8.wasm next to the output.  Nothing is
# installed on the host.  `make hoot` runs this script.
set -eu
cd "$(dirname "$0")/.."
# One image per tag of the copy (ARG HOOT_TAG of hoot/Dockerfile).
IMAGE=curso-de-scheme/hoot:$(sed -n 's/^ARG HOOT_TAG=//p' hoot/Dockerfile)
# Git Bash on Windows: Docker needs the Windows form of the path (pwd -W), and
# MSYS_NO_PATHCONV stops it from rewriting /work.
ROOT=$(pwd -W 2>/dev/null || pwd)
case "$(uname -s)" in
  MINGW* | MSYS* | CYGWIN*) USER_FLAG= ;;
  *) USER_FLAG="--user $(id -u):$(id -g)" ;;
esac
docker build -q -t "$IMAGE" hoot >/dev/null
# shellcheck disable=SC2086
MSYS_NO_PATHCONV=1 docker run --rm $USER_FLAG -e HOME=/tmp -v "$ROOT:/work" -w /work "$IMAGE" \
  hoot compile -fruntime-modules --bundle -g0 -o docs/public/hoot/runner.wasm hoot/runner.scm
sh hoot/lock.sh write
