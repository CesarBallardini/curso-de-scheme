# The image `make racket` and `make unit-racket` run in: the project's Node
# image (tools/node/Dockerfile) with Racket 9.0 and its R5RS added, so the
# TypeScript checks can drive racket/runner.rkt as a child process.
#
# The official minimal image lacks the r5rs collection and the -full one
# weighs 1.2 GB, so r5rs-lib is installed from the 9.0 release catalog, which
# pins it and its dependencies to that release. Racket built on Debian trixie
# runs on the bookworm-based Node image; the other way round, node would need
# a libstdc++ the Racket image does not have.
#
# The lazy package (#lang lazy) is installed too, for the one example that is
# not R5RS, ejemplos/capitulo-06/6-7-perezoso.rkt, which make unit-racket runs
# whole. It depends on htdp-lib, which brings the GUI libraries: about 600 MB
# more; installed with --deps force it runs, but raco setup exits with errors.
#
# The Makefile passes both build arguments and tags the image after the Node
# image and a checksum of this file, so any change builds a new image.
ARG NODE_IMAGE
ARG RACKET_BASE
FROM ${RACKET_BASE} AS racket
RUN raco pkg install --auto --batch --scope installation \
      --catalog https://download.racket-lang.org/releases/9.0/catalog/ r5rs-lib lazy

FROM ${NODE_IMAGE}
COPY --from=racket /usr/bin/racket /usr/bin/raco /usr/bin/
COPY --from=racket /usr/share/racket /usr/share/racket
COPY --from=racket /usr/lib/racket /usr/lib/racket
COPY --from=racket /usr/etc/racket /usr/etc/racket
