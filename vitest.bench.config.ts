// Benchmarks (make bench, make bench-baseline): tests/bench/*.bench.ts, run one
// file at a time so that the measurements do not compete for the CPU.

import { defineConfig } from "vitest/config";

export default defineConfig({
  test: {
    name: "bench",
    environment: "node",
    include: [],
    benchmark: { enabled: true, include: ["tests/bench/**/*.bench.ts"] },
    fileParallelism: false,
    testTimeout: 600_000,
    hookTimeout: 120_000,
  },
});
