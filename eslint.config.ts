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
      // Turned on 2026-12-20 with no finding in src/, or one fix.
      "@typescript-eslint/strict-void-return": "error",
      "@typescript-eslint/consistent-type-exports": "error",
      "@typescript-eslint/no-import-type-side-effects": "error",
      "@typescript-eslint/no-useless-default-assignment": "error",
      // Turned on 2026-12-21 with no finding, or one fix in the tests.
      "@typescript-eslint/consistent-type-imports": "error",
      "@typescript-eslint/default-param-last": "error",
      "@typescript-eslint/no-loop-func": "error",
      eqeqeq: "error",
      "no-implicit-coercion": "error",
      "no-param-reassign": "error",
    },
  },
  {
    files: ["**/*.vue"],
    languageOptions: { parserOptions: { parser: tseslint.parser } },
    rules: {
      // The theme's components are typed Composition API: <script setup lang="ts">,
      // props and emits declared by type, typed refs, template refs by useTemplateRef.
      "vue/block-lang": ["error", { script: { lang: "ts" } }],
      "vue/component-api-style": ["error", ["script-setup"]],
      "vue/define-props-declaration": ["error", "type-based"],
      "vue/define-emits-declaration": ["error", "type-based"],
      "vue/require-typed-ref": "error",
      "vue/require-typed-object-prop": "error",
      "vue/require-explicit-emits": "error",
      "vue/require-explicit-slots": "error",
      "vue/no-required-prop-with-default": "error",
      "vue/no-ref-object-reactivity-loss": "error",
      "vue/no-unused-properties": "error",
      "vue/no-unused-refs": "error",
      "vue/prefer-use-template-ref": "error",
      "vue/no-undef-properties": "error",
      "vue/no-unused-emit-declarations": "error",
    },
  },
  {
    files: ["tests/**/*.ts"],
    rules: {
      // Test doubles and step definitions build values loosely on purpose.
      "@typescript-eslint/no-non-null-assertion": "off",
      "@typescript-eslint/consistent-type-assertions": ["error", { assertionStyle: "as" }],
      // Expression-bodied callbacks such as `() => log.push(x)` are the doubles' idiom.
      "@typescript-eslint/strict-void-return": "off",
    },
  },
  boundaries,
  prettier,
);
