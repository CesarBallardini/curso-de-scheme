#!/bin/sh
# Runs run-hoot.mjs in the course's Node image (tools/node/Dockerfile, built
# by any make target that uses Node, e.g. make unit).  Arguments go to
# run-hoot.mjs:
#   sh run-hoot.sh prolog.scm ejemplos/v1/*.scm pruebas/informe.scm pruebas/v1.scm
set -eu
cd "$(dirname "$0")"
SUM=$(cksum < ../../tools/node/Dockerfile | cut -d" " -f1)
IMAGE=${IMAGE:-$(docker images --format '{{.Repository}}:{{.Tag}}' \
  | grep "^curso-de-scheme/node:24-.*-$SUM\$" | head -n 1)}
[ -n "$IMAGE" ] || { echo "no Node image: run make unit first" >&2; exit 1; }
ROOT=$(cd ../.. && (pwd -W 2>/dev/null || pwd))
MSYS_NO_PATHCONV=1 docker run --rm -e HOME=/tmp -v "$ROOT:/work" -w /work/spikes/prolog "$IMAGE" \
  node run-hoot.mjs "$@"
