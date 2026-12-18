import { describe, expect, it } from "vitest";
import {
  BOX_AND_POINTER_STYLE,
  boxAndPointerSource,
  dotStyle,
  fatalMessages,
  LAYOUT_FONT,
  PLAIN_STYLE,
} from "../../../src/core/diagrams/dot-style.ts";
import { DIAGRAM_FONT_FAMILY, pageSvg } from "../../../src/core/diagrams/svg.ts";

describe("diagrams", () => {
  it("draw plain or box-and-pointer, in Courier metrics", () => {
    expect(dotStyle([])).toBe(PLAIN_STYLE);
    expect(dotStyle(["cajas"])).toBe(BOX_AND_POINTER_STYLE);
    expect(PLAIN_STYLE.nodeAttributes.fontname).toBe(LAYOUT_FONT);
    expect(BOX_AND_POINTER_STYLE.nodeAttributes).toMatchObject({ shape: "plain", fontname: "Courier" });
    expect(BOX_AND_POINTER_STYLE.edgeAttributes).toMatchObject({ tailclip: false, arrowtail: "dot", dir: "both" });
    expect(() => dotStyle(["cajas", "otra", "mas"])).toThrow(
      "```dot cajas otra mas: unknown flag otra, mas (only cajas)",
    );
  });

  const table = (car: string, cdr: string): string =>
    'label=<<table border="0" cellborder="1" cellspacing="0" cellpadding="0"><tr>' +
    `<td port="car" width="28" height="28" fixedsize="true">${car}</td>` +
    `<td port="cdr" width="28" height="28" fixedsize="true">${cdr}</td></tr></table>>`;
  const ground = (n: number, tail: string): string =>
    `  __tierra${String(n)} [shape=plaintext, width=0, height=0, margin=0, label="⏚"]\n` +
    `  ${tail} -> __tierra${String(n)} [arrowhead=none, weight=10]\n`;

  it("turn a pair's short label into a table of two half-boxes, its text escaped", () => {
    expect(boxAndPointerSource('digraph {\n  p [shape=plain, label = "<car> 1|<cdr> 2", color=red]\n}')).toBe(
      `digraph {\n  p [shape=plain, ${table("1", "2")}, color=red]\n}`,
    );
    expect(boxAndPointerSource('digraph { p [label="<car> \\"a<b\\" & c|<cdr> d>"] }')).toBe(
      `digraph { p [${table('"a&lt;b" &amp; c', "d&gt;")}] }`,
    );
    const others = 'digraph { p [label="uno"]; q [label="<a> 1|<b> 2"]; p -> q [label="<car> 1|<cdr> 2"] }';
    expect(boxAndPointerSource(others)).toBe(others);
  });

  it("draw the empty list as a pointer from an empty half-box to a ground symbol", () => {
    expect(
      boxAndPointerSource(
        'digraph {\n  { rank=same; p "q 2" }\n  p [label="<car>|<cdr> "]\n  "q 2" [label="<car> ⏚|<cdr> ⏚"]\n}',
      ),
    ).toBe(
      `digraph {\n  { rank=same; p "q 2" }\n  p [${table("", "")}]\n  "q 2" [${table("", "")}]\n` +
        `${ground(0, '"q 2":car:c')}${ground(1, '"q 2":cdr:c')}}`,
    );
    expect(boxAndPointerSource('p [label="<car> 1|<cdr> ⏚"]')).toBe(`p [${table("1", "")}]`);
  });

  it("fail on Graphviz's errors and on its warnings, but the harmless one", () => {
    expect(
      fatalMessages([
        { level: "warning", message: "Warning: no value for width of non-ASCII character 226. Falling back" },
        { level: "warning", message: "flat edge between adjacent nodes one of which has a record shape\n" },
        { level: "error", message: "lost p1 p2 edge" },
        { message: "  Edge p1 -> p2" },
        { level: "error", message: "no value for width of non-ASCII character, as an error" },
      ]),
    ).toEqual([
      "flat edge between adjacent nodes one of which has a record shape",
      "lost p1 p2 edge",
      "Edge p1 -> p2",
      "no value for width of non-ASCII character, as an error",
    ]);
    expect(fatalMessages([])).toEqual([]);
  });

  it("fit Graphviz's SVG for the page", () => {
    const svg =
      '<?xml version="1.0"?>\n<!DOCTYPE svg>\n<!-- Generated -->\n<svg width="8pt">\n<!-- p -->\n' +
      '<g><text font-family="Courier,monospace" fill="black">⏚</text><path stroke="black" fill="none"/></g>\n</svg>\n';
    expect(pageSvg(svg)).toBe(
      `<svg width="8pt">\n<g><text font-family="${DIAGRAM_FONT_FAMILY}" fill="currentColor">⏚</text>` +
        '<path stroke="currentColor" fill="none"/></g>\n</svg>',
    );
    expect(() => pageSvg("nada")).toThrow("Graphviz wrote no <svg> element");
  });
});
