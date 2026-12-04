#!/bin/sh
# hoot/lock.sh write  -- records the toolchain and the sha256 of every input and
#                        artefact of the Hoot build in hoot/hoot.lock.json.
# hoot/lock.sh check  -- fails if any of them differs from the lock: an artefact
#                        edited by hand, or runner.scm/Dockerfile changed without
#                        `make hoot`.
set -eu
cd "$(dirname "$0")/.."
LOCK=hoot/hoot.lock.json
FILES="hoot/Dockerfile hoot/runner.scm docs/public/hoot/runner.wasm docs/public/hoot/reflect.js docs/public/hoot/reflect.wasm docs/public/hoot/wtf8.wasm"
HOOT_VERSION=0.9.0
arg() { sed -n "s/^ARG $1=//p" hoot/Dockerfile; }
REPOSITORY=$(arg HOOT_REPOSITORY)
TAG=$(arg HOOT_TAG)
COMMIT=$(arg HOOT_COMMIT)
TARBALL_SHA256=$(arg HOOT_SHA256)
BASE_IMAGE=$(sed -n 's/^FROM //p' hoot/Dockerfile)

render() {
  printf '{\n'
  printf '  "hoot": "%s",\n' "$HOOT_VERSION"
  printf '  "repository": "%s",\n' "$REPOSITORY"
  printf '  "tag": "%s",\n' "$TAG"
  printf '  "commit": "%s",\n' "$COMMIT"
  printf '  "tarball": "%s/archive/%s.tar.gz",\n' "$REPOSITORY" "$COMMIT"
  printf '  "tarballSha256": "%s",\n' "$TARBALL_SHA256"
  printf '  "baseImage": "%s",\n' "$BASE_IMAGE"
  printf '  "compile": "hoot compile -fruntime-modules --bundle -g0 -o docs/public/hoot/runner.wasm hoot/runner.scm",\n'
  printf '  "files": {\n'
  n=$(echo $FILES | wc -w)
  i=0
  for f in $FILES; do
    i=$((i + 1))
    # Text files are hashed with LF line endings, whatever the checkout wrote
    # (.gitattributes stores them as LF; a Windows editor may write CRLF).
    case "$f" in
      *.wasm) sum=$(sha256sum < "$f" | cut -d' ' -f1); size=$(wc -c < "$f" | tr -d ' ') ;;
      *) sum=$(tr -d '\r' < "$f" | sha256sum | cut -d' ' -f1); size=$(tr -d '\r' < "$f" | wc -c | tr -d ' ') ;;
    esac
    sep=,
    [ "$i" -eq "$n" ] && sep=
    printf '    "%s": { "sha256": "%s", "bytes": %s }%s\n' "$f" "$sum" "$size" "$sep"
  done
  printf '  }\n'
  printf '}\n'
}

case "${1:-check}" in
  write)
    render > "$LOCK"
    echo "wrote $LOCK"
    ;;
  check)
    if render | diff -u "$LOCK" - ; then
      echo "hoot: every artefact matches $LOCK"
    else
      echo "hoot: the files above differ from $LOCK (run make hoot, or restore them)" >&2
      exit 1
    fi
    ;;
  *)
    echo "usage: $0 write|check" >&2
    exit 2
    ;;
esac
