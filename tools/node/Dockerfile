# The Node image every npm, npx and node command of the Makefile runs in.
#
# node:24 bundles npm 11; this image adds the npm the project pins. The
# Makefile passes both build arguments and names the image after them and
# after a checksum of this file, so any change builds a new image.
ARG NODE_BASE
FROM ${NODE_BASE}
ARG NPM_VERSION
RUN npm install --global --no-audit --no-fund "npm@${NPM_VERSION}" \
 && npm cache clean --force
# npm 12 logs every npx call as a notice; warnings and errors still show.
ENV NPM_CONFIG_LOGLEVEL=warn
