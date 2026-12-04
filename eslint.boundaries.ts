// The dependency rule of the hexagonal layout, as ESLint rules:
//   src/core         depends on nothing outward: no ports, application or
//                    adapters, no node:*, no framework or library;
//   src/ports        depends only on core;
//   src/application  depends only on core and ports.
// Adapters may import anything inward. tests/architecture.test.ts proves
// that a violation fails `make lint`.

import type { Linter } from "eslint";

const FRAMEWORKS = {
  regex: "^(vue|vitepress|vite|markdown-it|markdown-it-container|@codemirror/.*|playwright|vitest)$",
  message: "Only adapters may use a framework or library.",
};
const NODE = { regex: "^node:", message: "Only adapters may use Node's modules." };

function layer(files: string, forbidden: string, why: string): Linter.Config {
  return {
    name: `boundaries/${files}`,
    files: [files],
    rules: {
      "no-restricted-imports": [
        "error",
        { patterns: [{ regex: `(^|/)(${forbidden})/`, message: why }, NODE, FRAMEWORKS] },
      ],
    },
  };
}

export const boundaries: Linter.Config[] = [
  layer("src/core/**/*.ts", "ports|application|adapters", "The core depends on nothing outward."),
  layer("src/ports/**/*.ts", "application|adapters", "Ports depend only on the core."),
  layer("src/application/**/*.ts", "adapters", "Application services depend only on the core and the ports."),
];
