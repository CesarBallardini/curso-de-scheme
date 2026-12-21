// Browser features (make bdd): the Spanish Gherkin of tests/bdd/ run by
// QuickPickle and @quickpickle/playwright against the built site, which
// `vitepress preview` serves at http://localhost:4173/curso-de-scheme/.
// Kept apart from vitest.config.ts so that make unit stays fast.

import { quickpickle } from "quickpickle";
import { defineConfig } from "vitest/config";

const port = Number(process.env.BDD_PORT ?? "4173");

export default defineConfig({
  plugins: [
    quickpickle({
      // QuickPickle's default of 3 s per step is shorter than the 5 s
      // limit the site puts on a run, and than a cold start of Hoot.
      stepTimeout: 30_000,
      worldConfig: {
        host: "http://localhost",
        port,
        screenshotDir: "tests/bdd/capturas",
        defaultTimeout: 30_000,
        // Navigation has a limit of its own, 3 s by default, which a page
        // with a large payload (a solutions page is over 300 KB, Mermaid and
        // the full font load after it) can pass: page.goto and
        // waitForLoadState in every step use this one.
        navigationTimeout: 30_000,
      },
    }),
  ],
  test: {
    name: "bdd",
    environment: "node",
    include: ["tests/bdd/**/*.feature"],
    setupFiles: [
      "tests/bdd/pasos/registro.ts",
      "tests/bdd/pasos/bloques.ts",
      "tests/bdd/pasos/sitio.ts",
      "tests/bdd/pasos/predecir.ts",
    ],
    // One browser page per scenario, one feature file at a time: the site's
    // workers each start their own runner.wasm.
    fileParallelism: false,
    // expect.poll gives up after 1 s by default; the assistant loads its whole
    // index on the first question, which takes longer on CI's runners.
    expect: { poll: { timeout: 30_000 } },
    testTimeout: 60_000,
    hookTimeout: 60_000,
  },
});
