// ESLint flat configuration: typescript-eslint (strict, type-aware) for all
// our TypeScript, eslint-plugin-vue for the theme's components, the
// hexagonal dependency rule (eslint.boundaries.ts), and eslint-config-prettier
// last, so that no rule fights the formatter.

import js from "@eslint/js";
import { defineConfig } from "eslint/config";
import prettier from "eslint-config-prettier";
import vue from "eslint-plugin-vue";
import globals from "globals";
import tseslint from "typescript-eslint";
import { boundaries } from "./eslint.boundaries.ts";

export default defineConfig(
  {
    ignores: [
      "docs/public/hoot/**",
      "docs/.vitepress/cache/**",
      "docs/.vitepress/dist/**",
      "node_modules/**",
      "spikes/**",
      "libros/**",
      "coverage/**",
      "reports/**",
      ".stryker-tmp/**",
      "tests/fixtures/**",
      // Git-ignored progress notes, where agents may leave scratch scripts.
      ".progreso/**",
    ],
  },
  js.configs.recommended,
  tseslint.configs.strictTypeChecked,
  tseslint.configs.stylisticTypeChecked,
  vue.configs["flat/recommended"],
  {
    languageOptions: {
      globals: { ...globals.node, ...globals.browser },
      parserOptions: {
        projectService: true,
        tsconfigRootDir: import.meta.dirname,
        extraFileExtensions: [".vue"],
      },
    },
    rules: {
      "@typescript-eslint/restrict-template-expressions": ["error", { allowNumber: false }],
      // Beyond strictTypeChecked: each one cost at most two fixes when it was turned on.
      "@typescript-eslint/switch-exhaustiveness-check": ["error", { considerDefaultExhaustiveForUnions: true }],
      "@typescript-eslint/strict-boolean-expressions": "error",
      "@typescript-eslint/prefer-readonly": "error",
      "@typescript-eslint/require-array-sort-compare": ["error", { ignoreStringArrays: true }],
      "@typescript-eslint/explicit-module-boundary-types": "error",
      // An object literal cast to a type skips the checks of its fields: declare it with the type.
      "@typescript-eslint/consistent-type-assertions": [
        "error",
        { assertionStyle: "as", objectLiteralTypeAssertions: "never" },
      ],
    },
  },
  {
    files: ["**/*.vue"],
    languageOptions: { parserOptions: { parser: tseslint.parser } },
  },
  {
    files: ["tests/**/*.ts", "features/**/*.ts", "bench/**/*.ts"],
    rules: {
      // Test doubles and step definitions build values loosely on purpose.
      "@typescript-eslint/no-non-null-assertion": "off",
      "@typescript-eslint/consistent-type-assertions": ["error", { assertionStyle: "as" }],
    },
  },
  boundaries,
  prettier,
);
