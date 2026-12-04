// Graphviz compiled to WebAssembly (@viz-js/viz), which draws the ```dot
// fences into SVG while the site is built: the browser needs no Graphviz.
// Graphviz returns a drawing even when it had to drop an edge, with only a
// warning: such a warning fails the build (fatalMessages).

import { instance } from "@viz-js/viz";
import { fatalMessages } from "../../core/diagrams/dot-style.ts";
import type { DotRenderer } from "../markdown-it/diagrams.ts";

export async function createDotRenderer(): Promise<DotRenderer> {
  const viz = await instance();
  return (source, style) => {
    const result = viz.render(source, { format: "svg", ...style });
    const fatal = fatalMessages(result.errors);
    if (result.status !== "success" || fatal.length > 0) {
      throw new Error(`Graphviz: ${fatal.join("; ")}\n${source}`);
    }
    return result.output;
  };
}
