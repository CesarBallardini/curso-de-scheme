// Unit tests (make unit, make coverage, make mutation): fast, Node only, no
// runner.wasm, no Racket and no browser. The tests that need runner.wasm are
// named *.hoot.test.ts and run with vitest.hoot.config.ts; those that start
// Racket are named *.racket.test.ts and run with vitest.racket.config.ts.

import { defineConfig } from "vitest/config";

export default defineConfig({
  test: {
    name: "unit",
    environment: "node",
    include: ["tests/**/*.test.ts"],
    exclude: ["tests/**/*.hoot.test.ts", "tests/**/*.racket.test.ts", "node_modules/**"],
    coverage: {
      provider: "v8",
      include: ["src/**/*.ts"],
      exclude: [
        "src/**/*.d.ts",
        // Interfaces only: no code to cover.
        "src/ports/**",
        // Entry points and worker scripts: thin wiring, exercised by the
        // make targets, the hoot tests and the BDD features.
        "src/adapters/cli/**",
        "src/adapters/hoot-node/**",
        "src/adapters/hoot-worker/**",
        "src/adapters/racket-node/**",
        // The assistant's worker and page roots, and the build's VitePress
        // hooks (they need a resolved site): exercised by make docs, the CLI
        // and the BDD features.
        "src/adapters/assistant/browser.ts",
        "src/adapters/assistant/worker.ts",
        "src/adapters/vitepress/assistant-index.ts",
        "src/adapters/vitepress/course-sections.ts",
        // The site's theme (Vue components and the editor): exercised by the
        // BDD features in a browser.
        "src/adapters/vitepress/theme/**",
      ],
      reporter: ["text", "html", "lcov"],
      reportsDirectory: "coverage",
      // Measured 2026-12-18: 99.42 % statements, 93.96 % branches, 99.86 %
      // functions, 99.87 % lines. Set slightly below, so a drop is noticed.
      thresholds: { statements: 99, branches: 93, functions: 99, lines: 99.5 },
    },
  },
});
