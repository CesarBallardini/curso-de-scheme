// The SVG Graphviz writes, made fit for a page of the site: no XML prologue
// or comments, the course's code font, and the lines and the text in the
// page's colour (currentColor), so the diagram follows light and dark mode.

export const DIAGRAM_FONT_FAMILY = "JuliaMono, monospace";

export function pageSvg(svg: string): string {
  const start = svg.indexOf("<svg");
  if (start < 0) throw new Error("Graphviz wrote no <svg> element");
  return svg
    .slice(start)
    .replace(/<!--[\s\S]*?-->\n?/g, "")
    .replace(/font-family="[^"]*"/g, `font-family="${DIAGRAM_FONT_FAMILY}"`)
    .replace(/(stroke|fill)="black"/g, '$1="currentColor"')
    .trim();
}
