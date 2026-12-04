# Headless browser for browser-test.cjs: Debian's chromium package driven by
# playwright-core.  Used instead of mcr.microsoft.com/playwright when that
# 2 GB image cannot be pulled; apt retries per package on a flaky network.
FROM node:24
RUN apt-get -o Acquire::Retries=10 update \
 && apt-get -o Acquire::Retries=10 install -y --no-install-recommends chromium \
 && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /opt/pw && cd /opt/pw && npm init -y >/dev/null && npm i -s playwright-core@1.65.0
ENV NODE_PATH=/opt/pw/node_modules CHROMIUM_PATH=/usr/bin/chromium
