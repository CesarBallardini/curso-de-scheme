# Guile Hoot 0.9.0 with the course's fixes, built from source. The sources
# are the commit of tag HOOT_TAG in the author's copy of Hoot
# (hoot/github-copy.md): tag v0.9.0 plus one commit per bug on branch
# fix/course-patches. GitHub's archive of that commit is checked by its
# sha256, so the image needs no git. Checklist tests n to z of
# tests/hoot/runner-checklist.hoot.test.ts guard the fixes.
#
# The thirteen commits, in order (`git log v0.9.0..course-0.9.0-1` in the
# copy has each bug with an example and the fix in full):
#  1. eval: compile-module-set took (val public?) in the wrong order, so a
#     `set!` of a top-level variable inside eval failed.
#  2. write: flonum->utf8 passed a length as the end of bytevector-copy!, so
#     a flonum of 10 or more with a fraction lost digits ("12.\0") and a
#     negative one raised inside the printer.
#  3. numbers: round was (floor (+ x 0.5)): halves went up and exact
#     rationals became inexact ((round 5/2) was 3.0). Ties now go to even,
#     with exactness kept; flonums use f64.nearest.
#  4. write: a non-real number joined its parts with "/" ("1.0/2.0i"); now
#     a sign goes in between, unless the imaginary part brings its own.
#  5. numbers: rational? answered #t for a non-real complex number.
#  6. numbers: (+ x) and (* x) returned x unchecked ((+ '(7 9)) was (7 9));
#     they now raise the type error of the two-argument case.
#  7. eval: a variable read before its definition ran read as #f
#     ((define lista (cons 1 lista)) gave (1 . #f)). A top-level define
#     now evaluates its value first, and a letrec frame holds a marker
#     that raises "uninitialized variable" (runner.scm translates it).
#  8. numbers: inexact rounded the numerator and the denominator of an
#     exact fraction apart, so 1.9999999999999998 read as 2.0 and 5e-324
#     as 0.0. It now rounds once, ties to even, with exact integer
#     arithmetic.
#  9. read: -0.0 read as 0.0 (negated with (- x)); now (* -1 x).
# 10. read: a decimal too large for a flonum, such as 1e400, read as a
#     symbol; it now reads as +inf.0, as in Racket.
# 11. write: Burger and Dybvig's algorithm started powers of two from 2^52
#     up with the wrong r, so they were written at half their value.
# 12. numbers: (gcd n 0) and (gcd 0 n) were 0, and so (lcm 0 5) divided by
#     zero; R5RS gives |n| and 0.
# 13. numbers: gcd and lcm of one argument returned it as is ((gcd -7) was
#     -7); R5RS asks for a non-negative result.
#
# Debian sid's Guile 3.0.11 is the one Debian built its own Hoot 0.9.0
# package with. The hoot command loads (hoot web-server), which Hoot builds
# only when Guile Fibers and guile-websocket are installed. --libdir puts
# the compiled modules where that Guile looks for them, and INFO_DEPS=
# skips the Texinfo manual.
#
# The digest pins the base image, but not what apt installs: by 2026-12-16
# sid had moved to Guile 3.0.12, and Hoot 0.9.0 failed to build with it
# ("hoot/backend.scm: unexpected primcall neg #f"). So apt reads the
# Debian snapshot the base image was made from (its debian.sources names
# it in a comment), which has Guile 3.0.11 and rebuilds
# docs/public/hoot/ byte for byte. The snapshot's Release files are past
# their Valid-Until date, hence Check-Valid-Until=false.
FROM debian:sid@sha256:06889db0e48042b40d026b4505858812e4cb29f5cf7822189bb5be6522b4bee0
ARG DEBIAN_SNAPSHOT=20261123T000000Z
ARG HOOT_REPOSITORY=https://github.com/CesarBallardini/hoot
ARG HOOT_TAG=course-0.9.0-1
ARG HOOT_COMMIT=15649b4abf9c8976240a1052ae9e38a9230c9527
ARG HOOT_SHA256=9e87bf7f8028f95588c6fc22fa9017449666b2d0e839ebf09ad03a9ca36fc330
RUN sed -i "s|^URIs: http://deb.debian.org/debian$|URIs: http://snapshot.debian.org/archive/debian/${DEBIAN_SNAPSHOT}|" \
      /etc/apt/sources.list.d/debian.sources \
 && grep -q "snapshot.debian.org/archive/debian/${DEBIAN_SNAPSHOT}" /etc/apt/sources.list.d/debian.sources \
 && apt-get -o Acquire::Check-Valid-Until=false update \
 && apt-get install -y --no-install-recommends guile-3.0 guile-fibers guile-websocket \
      guile-3.0-dev autoconf automake make pkg-config curl ca-certificates \
 && curl -fsSL -o /tmp/hoot.tar.gz "${HOOT_REPOSITORY}/archive/${HOOT_COMMIT}.tar.gz" \
 && echo "${HOOT_SHA256}  /tmp/hoot.tar.gz" | sha256sum -c - \
 && mkdir /tmp/hoot \
 && tar -xzf /tmp/hoot.tar.gz -C /tmp/hoot --strip-components=1 \
 && cd /tmp/hoot \
 && ./bootstrap.sh \
 && ./configure --prefix=/usr --libdir="$(pkg-config --variable=libdir guile-3.0)" \
 && make -j"$(nproc)" INFO_DEPS= \
 && make install INFO_DEPS= \
 && cd / \
 && rm -rf /tmp/hoot /tmp/hoot.tar.gz \
 && apt-get purge -y --auto-remove guile-3.0-dev autoconf automake make pkg-config curl \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /work
