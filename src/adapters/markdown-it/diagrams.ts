// The diagram fences of the course pages:
//   ```mermaid      a Mermaid diagram, drawn in the browser by the DiagramaMermaid
//                   component of the theme (KaTeX in its labels);
//   ```dot          a Graphviz diagram, drawn into SVG while the site is built,
//   ```dot cajas    so the browser needs no Graphviz; `cajas` draws it in the
//                   box-and-pointer style of pairs and lists.

import { boxAndPointerSource, dotStyle, type DotStyle } from "../../core/diagrams/dot-style.ts";
import { pageSvg } from "../../core/diagrams/svg.ts";
import type { Fence } from "./plugin.ts";

/** Draws DOT source into SVG, or throws with Graphviz's message. */
export type DotRenderer = (source: string, style: DotStyle) => string;

export function diagramFences(renderDot: DotRenderer): Fence[] {
  return [
    {
      lang: "mermaid",
      render: (content) => `<DiagramaMermaid codigo="${encodeURIComponent(content)}" />\n`,
    },
    {
      lang: "dot",
      render: (content, flags) => {
        const style = dotStyle(flags);
        const source = flags.includes("cajas") ? boxAndPointerSource(content) : content;
        // v-pre: Vue must not read the SVG's text as template syntax.
        return `<div class="diagrama-dot" v-pre>${pageSvg(renderDot(source, style))}</div>\n`;
      },
    },
  ];
}
