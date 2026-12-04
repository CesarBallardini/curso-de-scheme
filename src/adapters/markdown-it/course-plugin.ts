// The plugin with the course's directives over files on disk, the formulas
// and the diagrams: the composition root the site configuration uses.

import type MarkdownIt from "markdown-it";
import { FileSystemRepository } from "../fs/repository.ts";
import { diagramFences, type DotRenderer } from "./diagrams.ts";
import { boxDirectives, exerciseDirectives, plainHighlight } from "./directives.ts";
import { installMath } from "./math.ts";
import { schemeMarkdown } from "./plugin.ts";

/** @param renderDot Graphviz, from src/adapters/graphviz/dot.ts (it loads asynchronously, the plugin does not) */
export function courseMarkdown(root: string, renderDot: DotRenderer): (md: MarkdownIt) => void {
  return (md) => {
    const files = new FileSystemRepository(root);
    const escape = (text: string): string => md.utils.escapeHtml(text);
    const plain = plainHighlight(escape);
    // The page's highlighter (Shiki, in VitePress), read when a page renders.
    const highlight = (code: string): string => {
      const html = md.options.highlight?.(code, "scheme", "") ?? "";
      return html === "" ? plain(code) : html;
    };
    installMath(md);
    schemeMarkdown(
      md,
      [...exerciseDirectives(files, files, escape, highlight), ...boxDirectives(escape)],
      diagramFences(renderDot),
    );
  };
}
