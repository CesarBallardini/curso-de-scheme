// Tests that start Racket 9.0 (racket/runner.rkt) as a child process (make
// unit-racket, in the image of tools/node-racket/Dockerfile): the evaluator
// contract against the real adapter and the course library under Racket.
// They are named *.racket.test.ts and kept out of make unit.

import { defineConfig } from "vitest/config";

export default defineConfig({
  test: {
    name: "racket",
    environment: "node",
    include: ["tests/**/*.racket.test.ts"],
    testTimeout: 60_000,
    hookTimeout: 60_000,
  },
});
