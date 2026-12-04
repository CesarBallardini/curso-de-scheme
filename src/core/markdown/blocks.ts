// What the checks need from a Markdown page without rendering it: its fenced
// code blocks, with the `:::` containers around each one, and its `:::`
// directives.

export interface CodeBlock {
  /** The language word of the fence (`scheme`, `haskell`, ...). */
  readonly lang: string;
  /** The words after the language (`sin-ejecutar`, ...). */
  readonly flags: readonly string[];
  readonly code: string;
  /** 1-based line of the fence's opening line. */
  readonly line: number;
  /** Names of the enclosing `:::` containers, outermost first. */
  readonly containers: readonly string[];
}

export interface DirectiveUse {
  readonly name: string;
  readonly argument: string;
  readonly line: number;
}

const FENCE_OPEN = /^\s*(`{3,}|~{3,})\s*([^`\s]*)\s*(.*)$/;
const CONTAINER_OPEN = /^\s*:{3,}\s*([\w-]+)\s*(.*?)\s*$/;
const CONTAINER_CLOSE = /^\s*:{3,}\s*$/;

interface Scan {
  readonly blocks: CodeBlock[];
  readonly directives: DirectiveUse[];
}

function scan(markdown: string): Scan {
  const blocks: CodeBlock[] = [];
  const directives: DirectiveUse[] = [];
  const containers: string[] = [];
  let fence: { marker: string; lang: string; flags: string[]; line: number; code: string[] } | null = null;
  markdown.split(/\r?\n/).forEach((text, index) => {
    const line = index + 1;
    if (fence !== null) {
      const trimmed = text.trim();
      if (trimmed.startsWith(fence.marker) && /^[`~]+$/.test(trimmed)) {
        blocks.push({
          lang: fence.lang,
          flags: fence.flags,
          code: fence.code.join("\n"),
          line: fence.line,
          containers: [...containers],
        });
        fence = null;
      } else {
        fence.code.push(text);
      }
      return;
    }
    const open = FENCE_OPEN.exec(text);
    if (open !== null) {
      const flags = (open[3] ?? "").split(/\s+/).filter((f) => f !== "");
      fence = { marker: open[1] ?? "```", lang: (open[2] ?? "").replace(/\{.*$/, ""), flags, line, code: [] };
      return;
    }
    if (CONTAINER_CLOSE.test(text)) {
      containers.pop();
      return;
    }
    const container = CONTAINER_OPEN.exec(text);
    if (container !== null) {
      const name = container[1] ?? "";
      containers.push(name);
      directives.push({ name, argument: container[2] ?? "", line });
    }
  });
  return { blocks, directives };
}

export function codeBlocks(markdown: string): CodeBlock[] {
  return scan(markdown).blocks;
}

export function directiveUses(markdown: string): DirectiveUse[] {
  return scan(markdown).directives;
}
