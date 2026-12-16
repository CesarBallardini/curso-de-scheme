#!/bin/sh
# Builds /tmp/programa-v2.scm inside the node-racket container: a
# `#lang reader` line naming lector.rkt, then the example programs of both
# versions and the version 2 tests.  run-racket.sh runs it:
#   RACKET_CMD="sh racket/programa-v2.sh && racket /tmp/programa-v2.scm" sh run-racket.sh
set -eu
{ echo '#lang reader (file "/w/racket/lector.rkt")'
  cat ejemplos/v1/*.scm ejemplos/v2/*.scm pruebas/informe.scm pruebas/v2.scm
} > /tmp/programa-v2.scm
