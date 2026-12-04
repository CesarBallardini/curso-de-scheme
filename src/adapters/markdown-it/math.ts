// Formulas with KaTeX, typeset while the site is built: `$…$` in a line and
// `$$…$$` on lines of their own. The page loads only KaTeX's stylesheet and
// fonts, bundled with the site (no CDN). A formula KaTeX cannot read fails
// the build, like a dead link, instead of showing up in red.

import markdownItKatex from "@vscode/markdown-it-katex";
import katex from "katex";
import type MarkdownIt from "markdown-it";

type Install = typeof markdownItKatex.default;

// The package is CommonJS with a `default` export: Node's import gives the
// module object, a bundler may give the function itself.
const loaded = markdownItKatex as unknown as Install | { default: Install };
const install: Install = typeof loaded === "function" ? loaded : loaded.default;

/** The formula's error, from the `title` KaTeX's error element carries. */
function failure(html: string): string | null {
  if (!html.includes("katex-error")) return null;
  return /title="([^"]*)"/.exec(html)?.[1] ?? "unreadable formula";
}

export function installMath(md: MarkdownIt): void {
  const before = new Set(Object.keys(md.renderer.rules));
  // The plugin is typed against the CommonJS flavour of @types/markdown-it.
  install(md as unknown as Parameters<Install>[0], { katex, throwOnError: false });
  // Every renderer the plugin adds, whichever token types its version emits
  // (`$$…$$` inside a line is a math_block token too).
  for (const name of Object.keys(md.renderer.rules).filter((key) => !before.has(key))) {
    const rule = md.renderer.rules[name];
    if (rule === undefined) continue;
    md.renderer.rules[name] = (tokens, index, options, env: unknown, self) => {
      const html = rule(tokens, index, options, env, self);
      const error = failure(html);
      if (error !== null) throw new Error(`KaTeX: ${error} in $${tokens[index]?.content ?? ""}$`);
      // v-pre: Vue must not read the formula's TeX (in its MathML) as template syntax.
      return name === "math_inline" ? `<span v-pre>${html}</span>` : html.replace(/^<p /, "<p v-pre ");
    };
  }
}
