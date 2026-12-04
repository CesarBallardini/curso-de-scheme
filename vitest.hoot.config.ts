// Tests that load runner.wasm under Node (make unit-hoot): the evaluator
// contract against the real adapter, the course library, and the checkers
// over fixture files. A few seconds each, so they are kept out of make unit.

import { defineConfig } from "vitest/config";

export default defineConfig({
  test: {
    name: "hoot",
    environment: "node",
    include: ["tests/**/*.hoot.test.ts"],
    testTimeout: 60_000,
    hookTimeout: 60_000,
  },
});
