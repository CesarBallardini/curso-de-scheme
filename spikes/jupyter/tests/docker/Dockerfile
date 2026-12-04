# Fallback when mcr.microsoft.com/playwright cannot be pulled: node:24 + Playwright's Chromium.
FROM node:24
RUN npx -y playwright@1.65.1 install --with-deps chromium
