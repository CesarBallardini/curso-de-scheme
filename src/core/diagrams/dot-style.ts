// The styles a ```dot fence is drawn with: Graphviz's default attributes for
// the graph, its nodes and its edges (what `dot -G -N -E` sets), and what
// Graphviz may say about a drawing without failing the build.
//
// Graphviz lays text out with the metrics of the fonts it knows, and the
// course's code font, JuliaMono, is not one of them: diagrams are laid out in
// Courier, whose characters are 0.6 em wide like JuliaMono's, and the SVG
// then names JuliaMono (svg.ts).

export type Attributes = Readonly<Record<string, string | number | boolean>>;

export interface DotStyle {
  readonly graphAttributes: Attributes;
  readonly nodeAttributes: Attributes;
  readonly edgeAttributes: Attributes;
}

export const LAYOUT_FONT = "Courier";

/** Every diagram: Courier metrics, a transparent background, the site's text size. */
export const PLAIN_STYLE: DotStyle = {
  graphAttributes: { fontname: LAYOUT_FONT, bgcolor: "transparent" },
  nodeAttributes: { fontname: LAYOUT_FONT, fontsize: 14 },
  edgeAttributes: { fontname: LAYOUT_FONT, fontsize: 12 },
};

/**
 * Box-and-pointer diagrams of pairs and lists (```dot cajas): each pair is a
 * table of two half-boxes, the ports `car` and `cdr`; an arrow leaves from
 * the centre of its half-box, with a dot there; `'()` is drawn as a pointer
 * too, like an electrical ground: a short line from the empty half-box to
 * the symbol ⏚ below it. A pair is written with the short label
 * `"<car> 1|<cdr> ⏚"`, which boxAndPointerSource turns into the table and
 * the ground.
 *
 * Tables (HTML-like labels) and not `shape=record`: Graphviz drops an edge
 * between two record nodes side by side in the same rank, the cdr arrow of a
 * list drawn in a row. README.md, «Diagramas de cajas y punteros», shows how
 * to write one.
 */
export const BOX_AND_POINTER_STYLE: DotStyle = {
  graphAttributes: { ...PLAIN_STYLE.graphAttributes, nodesep: 0.5, ranksep: 0.35 },
  nodeAttributes: { ...PLAIN_STYLE.nodeAttributes, shape: "plain" },
  edgeAttributes: { ...PLAIN_STYLE.edgeAttributes, tailclip: false, dir: "both", arrowtail: "dot", arrowsize: 0.7 },
};

/** The style a fence's flags ask for: none, or `cajas`. */
export function dotStyle(flags: readonly string[]): DotStyle {
  const unknown = flags.filter((flag) => flag !== "cajas");
  if (unknown.length > 0)
    throw new Error(`\`\`\`dot ${flags.join(" ")}: unknown flag ${unknown.join(", ")} (only cajas)`);
  return flags.includes("cajas") ? BOX_AND_POINTER_STYLE : PLAIN_STYLE;
}

// A node statement of the source: its id (a name or a quoted string) and its attributes.
const NODE_STATEMENT = /(^|[;{])(\s*)([A-Za-z_]\w*|"(?:[^"\\]|\\.)*")(\s*\[)([^\]]*)\]/gm;
// A pair's short label: `label="<car> 1|<cdr> ⏚"`, either half maybe empty.
const PAIR_LABEL = /label\s*=\s*"<car>((?:[^"\\|]|\\.)*)\|<cdr>((?:[^"\\|]|\\.)*)"/;
// The empty list, written in a half-box: drawn as a pointer to a ground symbol.
const EMPTY_LIST = "⏚";
// Points: every half-box is the same square, whatever it holds (a short atom).
const CELL_SIDE = 28;

/** The text of a DOT string, as an HTML-like label must write it. */
function cellText(text: string): string {
  return text.replace(/\\(.)/g, "$1").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

function cell(port: string, text: string): string {
  const size = String(CELL_SIDE);
  return `<td port="${port}" width="${size}" height="${size}" fixedsize="true">${cellText(text)}</td>`;
}

/**
 * The source of a ```dot cajas fence as Graphviz draws it: each pair's short
 * label made a table of two half-boxes, and each ⏚ in a half-box made an
 * empty half-box with a pointer to a ground symbol of its own, below it.
 */
export function boxAndPointerSource(source: string): string {
  const grounds: string[] = [];
  const pairs = source.replace(
    NODE_STATEMENT,
    (whole, before: string, space: string, id: string, open: string, attributes: string) => {
      const label = PAIR_LABEL.exec(attributes);
      if (label === null) return whole;
      const halves = [
        ["car", (label[1] ?? "").trim()],
        ["cdr", (label[2] ?? "").trim()],
      ] as const;
      const cells = halves.map(([port, text]) => {
        if (text !== EMPTY_LIST) return cell(port, text);
        const ground = `__tierra${String(grounds.length)}`;
        grounds.push(
          `  ${ground} [shape=plaintext, width=0, height=0, margin=0, label="${EMPTY_LIST}"]\n` +
            `  ${id}:${port}:c -> ${ground} [arrowhead=none, weight=10]\n`,
        );
        return cell(port, "");
      });
      const table = `label=<<table border="0" cellborder="1" cellspacing="0" cellpadding="0"><tr>${cells.join("")}</tr></table>>`;
      return `${before}${space}${id}${open}${attributes.replace(PAIR_LABEL, table)}]`;
    },
  );
  const end = pairs.lastIndexOf("}");
  return grounds.length === 0 || end < 0 ? pairs : `${pairs.slice(0, end)}${grounds.join("")}${pairs.slice(end)}`;
}

/** A message Graphviz gives with a drawing; `level` is absent on some of its messages. */
export interface DotMessage {
  readonly level?: "error" | "warning";
  readonly message: string;
}

// Harmless: Graphviz has no width for ⏚ or λ in its Courier table; the
// browser draws them in JuliaMono, as wide as any other character.
const HARMLESS = [/no value for width of non-ASCII character/];

/**
 * The messages that fail the build: every error, and every warning but the
 * harmless ones, since a warning may mean a lost edge (`lost p q edge`,
 * `flat edge between adjacent nodes`) in a drawing Graphviz still returns.
 */
export function fatalMessages(messages: readonly DotMessage[]): string[] {
  return messages
    .filter((m) => m.level === "error" || !HARMLESS.some((pattern) => pattern.test(m.message)))
    .map((m) => m.message.trim());
}
