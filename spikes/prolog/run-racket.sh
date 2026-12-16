#!/bin/sh
# Runs a list of Scheme files, concatenated in order, as one program under
# Racket 9.0's R5RS (racket -l- r5rs/run is what the plt-r5rs launcher runs),
# inside the course's node-racket image (tools/node-racket/Dockerfile, built
# by `make unit-racket` or `make racket`).  Paths are relative to this
# directory.
#
#   sh run-racket.sh prolog.scm ejemplos/v1/*.scm pruebas/v1.scm
#
# RACKET_CMD replaces the command, e.g. for the Racket reader tests:
#   RACKET_CMD="racket racket/pruebas-lector.rkt" sh run-racket.sh
set -eu
cd "$(dirname "$0")"
SUM=$(cksum < ../../tools/node-racket/Dockerfile | cut -d" " -f1)
IMAGE=${IMAGE:-$(docker images --format '{{.Repository}}:{{.Tag}}' \
  | grep "^curso-de-scheme/node-racket:.*-racket9.0-$SUM\$" | head -n 1)}
[ -n "$IMAGE" ] || { echo "no node-racket image: run make unit-racket first" >&2; exit 1; }
ROOT=$(pwd -W 2>/dev/null || pwd)
if [ -n "${RACKET_CMD:-}" ]; then
  CMD=$RACKET_CMD
else
  CMD="cat $* > /tmp/programa.scm && racket -l- r5rs/run /tmp/programa.scm"
fi
MSYS_NO_PATHCONV=1 docker run --rm -e HOME=/tmp -v "$ROOT:/w" -w /w "$IMAGE" sh -c "$CMD"
