#!/bin/sh
# Runs the browser features (tests/bdd/*.feature) against the built site:
# serves docs/.vitepress/dist with `vitepress preview` and runs Vitest with
# vitest.bdd.config.ts. `make bdd` calls it inside the Playwright image, after
# `make docs`. Arguments go to Vitest (a feature file, -t "<scenario>").
set -eu
PORT=${BDD_PORT:-4173}
export BDD_PORT=$PORT
npx vitepress preview docs --port "$PORT" >/tmp/vitepress-preview.log 2>&1 &
preview=$!
trap 'kill "$preview" 2>/dev/null || true' EXIT INT TERM
i=0
until curl -sf "http://localhost:$PORT/curso-de-scheme/" >/dev/null; do
  i=$((i + 1))
  if [ "$i" -gt 120 ]; then
    echo "vitepress preview did not start:" >&2
    cat /tmp/vitepress-preview.log >&2
    exit 1
  fi
  sleep 0.5
done
npx vitest run -c vitest.bdd.config.ts "$@"
