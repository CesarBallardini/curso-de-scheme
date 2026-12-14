// The sections of a page, as the assistant indexes them: plain text from the
// HTML the course's Markdown renders to. A page is split at its h1, h2 and h3
// headings; each section keeps its paragraphs, list items, table rows and
// code blocks (the code of a runnable block too), in order. Solutions pages
// are never indexed: the assistant must neither quote nor link a solution.

import type { Chunk, Location } from "./model.ts";

export interface Section {
  readonly location: Location;
  readonly title: string;
  /** Paragraphs separated by a blank line, code between ``` fences. */
  readonly blocks: readonly string[];
}

const ENTITIES: Readonly<Record<string, string>> = {
  amp: "&",
  lt: "<",
  gt: ">",
  quot: '"',
  apos: "'",
  nbsp: String.fromCharCode(0xa0),
};

export function unescapeHtml(text: string): string {
  return text.replace(/&(#x[\da-f]+|#\d+|[a-z]+);/gi, (whole, name: string) => {
    if (name.startsWith("#x") || name.startsWith("#X")) return String.fromCodePoint(parseInt(name.slice(2), 16));
    if (name.startsWith("#")) return String.fromCodePoint(Number(name.slice(1)));
    return ENTITIES[name] ?? whole;
  });
}

function escapeHtml(text: string): string {
  return text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

/** The text of an HTML fragment: no tags, entities or zero-width spaces, single-spaced. */
export function htmlToText(fragment: string): string {
  return unescapeHtml(fragment.replace(/<[^>]*>/g, " "))
    .replace(/\u200b/g, "")
    .replace(/\s+/g, " ")
    .trim();
}

/** The HTML without the element that starts at each match of `open`, nested `tag`s included. */
export function withoutElements(html: string, open: RegExp, tag: string): string {
  const tags = new RegExp(`<${tag}\\b|</${tag}>`, "g");
  let out = "";
  let position = 0;
  for (;;) {
    open.lastIndex = position;
    const start = open.exec(html);
    if (start === null) return out + html.slice(position);
    out += html.slice(position, start.index);
    let depth = 0;
    tags.lastIndex = start.index;
    let end = html.length;
    for (let m = tags.exec(html); m !== null; m = tags.exec(html)) {
      depth += m[0].startsWith("</") ? -1 : 1;
      if (depth === 0) {
        end = m.index + m[0].length;
        break;
      }
    }
    position = end;
  }
}

/**
 * The page's HTML with what is not text made into text or dropped: a KaTeX
 * formula becomes its TeX source, a runnable block its code, and diagrams go.
 */
export function readableHtml(html: string): string {
  const noKatexHtml = withoutElements(html, /<span class="katex-html"/g, "span");
  return noKatexHtml
    .replace(/<math\b[\s\S]*?<\/math>/g, (math) => {
      const tex = /<annotation encoding="application\/x-tex">([\s\S]*?)<\/annotation>/.exec(math)?.[1];
      return tex === undefined ? "" : ` ${tex} `;
    })
    .replace(/<svg\b[\s\S]*?<\/svg>/g, "")
    .replace(/<DiagramaMermaid\b[^>]*\/>/g, "")
    .replace(
      /<Ejecutor(?:Scheme|Terminos)\s+codigo="([^"]*)"[^>]*\/>/g,
      (_, code: string) => `<pre><code>${escapeHtml(decodeURIComponent(code))}</code></pre>`,
    );
}

const BLOCK = /<pre\b[^>]*>([\s\S]*?)<\/pre>|<(p|li|tr|h[4-6])\b[^>]*>([\s\S]*?)<\/\2>/g;

/** Paragraphs, list items, table rows, minor headings and code blocks of a section's HTML, in order. */
export function blocksOf(fragment: string): string[] {
  const out: string[] = [];
  let position = 0;
  for (const match of fragment.matchAll(BLOCK)) {
    if (match.index < position) continue;
    const [whole, code, tag, inner = ""] = match;
    if (code !== undefined) {
      out.push("```\n" + unescapeHtml(code.replace(/<[^>]*>/g, "")).trimEnd() + "\n```");
    } else if (inner.includes("<pre")) {
      out.push(...blocksOf(inner));
    } else {
      // A table row is its cells, separated by « | ».
      const text =
        tag === "tr" ? htmlToText(inner.replace(/<\/t[dh]>/g, " | ")).replace(/\s*\|$/, "") : htmlToText(inner);
      if (text !== "") out.push(text);
    }
    position = match.index + whole.length;
  }
  const whole = htmlToText(fragment);
  return out.length === 0 && whole !== "" ? [whole] : out;
}

const HEADING = /<h([1-3])\b[^>]*?\bid="([^"]*)"[^>]*>([\s\S]*?)<\/h\1>/g;

/** The sections of a page: what precedes the first heading, then one per h1, h2 or h3. */
export function pageSections(page: string, html: string): Section[] {
  const readable = readableHtml(html);
  const sections: Section[] = [];
  let location = page;
  let title = "";
  let start = 0;
  const close = (end: number): void => {
    const blocks = blocksOf(readable.slice(start, end));
    if (title !== "" || blocks.length > 0) sections.push({ location, title, blocks });
  };
  for (const match of readable.matchAll(HEADING)) {
    close(match.index);
    const [whole, level = "", id = "", inner = ""] = match;
    location = level === "1" ? page : `${page}#${id}`;
    title = htmlToText(inner.replace(/<a class="header-anchor"[\s\S]*?<\/a>/g, ""));
    start = match.index + whole.length;
  }
  close(readable.length);
  return sections;
}

/** A solutions page (`soluciones.md`, `soluciones-1-1.md`): never searched, never indexed. */
export function isSolutionsPage(relativePath: string): boolean {
  return /(^|\/)soluciones[^/]*\.md$/.test(relativePath);
}

/** The text of a section, as its chunks and its hash see it. */
export function sectionText(section: Section): string {
  return section.blocks.join("\n\n");
}

/** Consecutive groups of items, each of total size about `limit`; an item larger than it goes alone. */
export function pack<T>(items: readonly T[], size: (item: T) => number, limit: number): T[][] {
  const groups: T[][] = [];
  let current: T[] = [];
  let total = 0;
  for (const item of items) {
    if (current.length > 0 && total + size(item) > limit) {
      groups.push(current);
      current = [];
      total = 0;
    }
    current.push(item);
    total += size(item);
  }
  if (current.length > 0) groups.push(current);
  return groups;
}

export const MAX_CHUNK_CHARS = 2000;

/** The chunks of a section: its blocks in pieces of about MAX_CHUNK_CHARS, each with the section's keywords. */
export function sectionChunks(section: Section, keywords?: string): Chunk[] {
  const pieces = pack(section.blocks, (b) => b.length, MAX_CHUNK_CHARS);
  // A section without text still gets one empty chunk, so that its title can be found.
  return (pieces.length > 0 ? pieces : [[]]).map((piece) => ({
    location: section.location,
    title: section.title,
    text: piece.join("\n\n"),
    ...(keywords === undefined ? {} : { keywords }),
  }));
}
