# The image `make bdd` runs in: the project's Node image (tools/node/Dockerfile)
# with Playwright's headless Chromium and the system libraries it needs.
#
# The browser features launch Chromium headless only (QuickPickle's default),
# so the headless shell is enough: no full Chromium, Firefox or WebKit. The
# official mcr.microsoft.com/playwright image carries all three and weighs
# about 3.6 GB; this one adds about half a gigabyte to the Node image, whose
# layers make already has.
#
# PLAYWRIGHT_VERSION must be the version of the playwright package in
# package.json: each release expects its own browser revision. The browsers go
# to a fixed path, since the containers run with HOME=/tmp.
#
# The Makefile passes both build arguments and tags the image after the Node
# image, the Playwright version and a checksum of this file, so any change
# builds a new image.
ARG NODE_IMAGE
FROM ${NODE_IMAGE}
ARG PLAYWRIGHT_VERSION
ENV PLAYWRIGHT_BROWSERS_PATH=/ms-playwright
RUN npx -y playwright@${PLAYWRIGHT_VERSION} install --with-deps --only-shell chromium \
 && rm -rf /var/lib/apt/lists/* /root/.npm \
 && chmod -R a+rX /ms-playwright
