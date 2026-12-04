# Guile Hoot 0.9.0 toolchain (Debian sid package 0.9.0-4, fetched from
# snapshot.debian.org because sid itself has already moved to 0.10.0).
FROM debian:sid@sha256:06889db0e48042b40d026b4505858812e4cb29f5cf7822189bb5be6522b4bee0
ARG HOOT_DEB_SHA1=f83a979e922921956496af3c2ed028fad14f3d19
RUN apt-get update \
 && apt-get install -y --no-install-recommends guile-3.0 guile-fibers guile-websocket curl ca-certificates \
 && curl -fsSL -o /tmp/guile-hoot.deb https://snapshot.debian.org/file/${HOOT_DEB_SHA1} \
 && echo "${HOOT_DEB_SHA1}  /tmp/guile-hoot.deb" | sha1sum -c - \
 && dpkg -i /tmp/guile-hoot.deb \
 && rm -rf /tmp/guile-hoot.deb /var/lib/apt/lists/*
# Bug in Hoot 0.9.0 (still present in 0.10.0): compile-module-set is
# defined as (mod name val public? cenv) but both of its callers pass
# (mod name public? val cenv), so any `set!` of a top-level variable inside
# `eval` fails with "value failed to match #f".  The standard library is
# compiled from these sources on every `hoot compile`, so fixing the
# definition here fixes the generated .wasm.
RUN f=/usr/share/guile-hoot/0.9.0/lib/hoot/primitive-eval.scm \
 && grep -q "(define (compile-module-set mod name val public? cenv)" "$f" \
 && sed -i "s/(define (compile-module-set mod name val public? cenv)/(define (compile-module-set mod name public? val cenv)/" "$f"
WORKDIR /work
