// The markdown-it plugin of the course pages:
// - every scheme fence becomes a runnable block (EjecutorScheme), except a
//   fence marked `scheme sin-ejecutar` and fences inside `::: contraejemplo`,
//   which stay static, highlighted code; other languages are left alone;
// - a fence of a registered language (diagrams.ts: mermaid, dot) is rendered
//   by its own renderer, with the words after the language as flags;
// - every directive (directives.ts) is registered as a `:::` container.

import type MarkdownIt from "markdown-it";
import type { PluginWithParams } from "markdown-it";
import markdownItContainer from "markdown-it-container";
import type { Directive } from "./directives.ts";
import { editorTag } from "./editor-tag.ts";

type Token = ReturnType<MarkdownIt["parse"]>[number];

// @types/markdown-it-container is written against the CommonJS flavour of
// @types/markdown-it; the plugin is the same function either way.
const container = markdownItContainer as unknown as PluginWithParams;

/** The unmatched `container_<name>_open` token before `index`, or null. */
function enclosingOpen(tokens: readonly Token[], index: number, name: string): Token | null {
  let depth = 0;
  for (let i = index - 1; i >= 0; i--) {
    const type = tokens[i]?.type;
    if (type === `container_${name}_close`) depth++;
    if (type === `container_${name}_open`) {
      if (depth === 0) return tokens[i] ?? null;
      depth--;
    }
  }
  return null;
}

function argumentOf(token: Token | null, name: string): string {
  return token?.info.trim().slice(name.length) ?? "";
}

function registerDirective(md: MarkdownIt, directive: Directive): void {
  md.use(container, directive.name, {
    render(tokens: Token[], index: number): string {
      const token = tokens[index] ?? null;
      if (token?.nesting === 1) return directive.open(argumentOf(token, directive.name));
      return directive.close(argumentOf(enclosingOpen(tokens, index, directive.name), directive.name));
    },
  });
}

/** A fence language with its own rendering: a fence `<lang> <flags…>`. */
export interface Fence {
  readonly lang: string;
  render(content: string, flags: readonly string[]): string;
}

function installFence(md: MarkdownIt, fences: readonly Fence[]): void {
  const fallback = md.renderer.rules.fence;
  md.renderer.rules.fence = (tokens, index, options, env: unknown, self) => {
    const render = (): string =>
      fallback === undefined ? self.renderToken(tokens, index, options) : fallback(tokens, index, options, env, self);
    const token = tokens[index];
    if (token === undefined) return "";
    const [lang = "", ...flags] = token.info.trim().split(/\s+/);
    const fence = fences.find((f) => f.lang === lang);
    if (fence !== undefined) return fence.render(token.content, flags);
    if (lang !== "scheme") return render();
    if (flags.includes("sin-ejecutar") || enclosingOpen(tokens, index, "contraejemplo") !== null) {
      token.info = "scheme";
      return render();
    }
    return editorTag({ codigo: token.content });
  };
}

export function schemeMarkdown(md: MarkdownIt, directives: readonly Directive[], fences: readonly Fence[] = []): void {
  for (const directive of directives) registerDirective(md, directive);
  installFence(md, fences);
}
