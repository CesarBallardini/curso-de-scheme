# Build environment for WebRacket (Racket 9.0 + nanopass + wasm-tools + Node 24).
FROM node:24-bookworm-slim AS node

FROM racket/racket:9.0-full
ARG WASM_TOOLS_VERSION=1.243.0
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl ca-certificates libstdc++6 python3 gzip \
 && rm -rf /var/lib/apt/lists/*
COPY --from=node /usr/local/bin/node /usr/local/bin/node
RUN curl -fsSL -o /tmp/wt.tgz \
      "https://github.com/bytecodealliance/wasm-tools/releases/download/v${WASM_TOOLS_VERSION}/wasm-tools-${WASM_TOOLS_VERSION}-x86_64-linux.tar.gz" \
 && tar -xzf /tmp/wt.tgz -C /tmp \
 && install -m 0755 "/tmp/wasm-tools-${WASM_TOOLS_VERSION}-x86_64-linux/wasm-tools" /usr/local/bin/wasm-tools \
 && rm -rf /tmp/wt.tgz /tmp/wasm-tools-*
RUN raco pkg install --auto --skip-installed --no-docs nanopass
RUN racket --version && node --version && wasm-tools --version
WORKDIR /work
