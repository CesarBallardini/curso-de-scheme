// A Scheme reader that keeps source positions, for the static checks and for
// splitting files into top-level forms. It reads R5RS/R7RS external syntax
// well enough to find forms, symbols and comments; it does not build numbers
// or characters (they stay as text).

export interface Position {
  readonly start: number;
  readonly end: number;
  readonly line: number;
}

export interface ListDatum extends Position {
  readonly kind: "list";
  readonly items: readonly Datum[];
  /** The datum after the dot in an improper list, or null. */
  readonly tail: Datum | null;
}

export interface VectorDatum extends Position {
  readonly kind: "vector";
  readonly items: readonly Datum[];
}

export interface SymbolDatum extends Position {
  readonly kind: "symbol";
  readonly name: string;
}

export interface StringDatum extends Position {
  readonly kind: "string";
  readonly value: string;
}

/** Numbers, booleans, characters and other self-evaluating atoms. */
export interface AtomDatum extends Position {
  readonly kind: "atom";
  readonly text: string;
}

export type Datum = ListDatum | VectorDatum | SymbolDatum | StringDatum | AtomDatum;

export interface Comment extends Position {
  /** The comment text without its leading semicolons and spaces. */
  readonly text: string;
}

export interface ReadResult {
  readonly data: readonly Datum[];
  readonly comments: readonly Comment[];
}

export class SchemeReadError extends Error {
  readonly line: number;

  constructor(message: string, line: number) {
    super(`line ${String(line)}: ${message}`);
    this.name = "SchemeReadError";
    this.line = line;
  }
}

const DELIMITERS = new Set([" ", "\t", "\n", "\r", "\f", "(", ")", "[", "]", '"', ";"]);
const CLOSERS: Readonly<Record<string, string>> = { "(": ")", "[": "]" };
const ABBREVIATIONS: Readonly<Record<string, string>> = {
  "'": "quote",
  "`": "quasiquote",
  ",": "unquote",
  ",@": "unquote-splicing",
};
// An unsigned real, a real, and the R5RS number syntax built from them: a real, a rectangular
// complex (2+3i, -i, 1.5-0.5i) or a polar one (1@2).
const UREAL = String.raw`(?:\d+\/\d+|\d+\.?\d*(?:e[+-]?\d+)?|\.\d+(?:e[+-]?\d+)?|(?:inf|nan)\.0)`;
const REAL = `[+-]?${UREAL}`;
const NUMBER = new RegExp(`^(?:${REAL}|(?:${REAL})?[+-](?:${UREAL})?i|${REAL}@${REAL})$`, "i");

/** Reads every datum of `source`; throws SchemeReadError on malformed text. */
export function readScheme(source: string): ReadResult {
  const reader = new Reader(source);
  const data: Datum[] = [];
  for (;;) {
    const datum = reader.next();
    if (datum === null) break;
    data.push(datum);
  }
  return { data, comments: reader.comments };
}

class Reader {
  readonly comments: Comment[] = [];
  private readonly text: string;
  private pos = 0;
  private line = 1;

  constructor(text: string) {
    this.text = text;
  }

  /** The next datum, or null at the end of the text. */
  next(): Datum | null {
    this.skipAtmosphere();
    if (this.pos >= this.text.length) return null;
    const ch = this.text[this.pos] ?? "";
    if (ch === ")" || ch === "]") throw new SchemeReadError(`unexpected '${ch}'`, this.line);
    return this.datum();
  }

  private datum(): Datum {
    this.skipAtmosphere();
    if (this.pos >= this.text.length) throw new SchemeReadError("unexpected end of input", this.line);
    const start = this.pos;
    const line = this.line;
    const ch = this.text[this.pos] ?? "";
    if (ch === "(" || ch === "[") return this.list(start, line);
    if (ch === '"') return this.string(start, line);
    if (ch === "'" || ch === "`" || ch === ",") return this.abbreviation(start, line);
    if (ch === "#") return this.hash(start, line);
    return this.atom(start, line);
  }

  private list(start: number, line: number): ListDatum {
    const close = CLOSERS[this.text[this.pos] ?? ""] ?? ")";
    this.pos++;
    const items: Datum[] = [];
    let tail: Datum | null = null;
    for (;;) {
      this.skipAtmosphere();
      if (this.pos >= this.text.length) throw new SchemeReadError("unterminated list", line);
      const ch = this.text[this.pos];
      if (ch === ")" || ch === "]") {
        if (ch !== close) throw new SchemeReadError(`'${ch}' closes a list opened with the other bracket`, this.line);
        this.pos++;
        return { kind: "list", items, tail, start, end: this.pos, line };
      }
      if (ch === "." && this.isDelimiter(this.pos + 1)) {
        if (items.length === 0 || tail !== null) throw new SchemeReadError("misplaced dot", this.line);
        this.pos++;
        tail = this.datum();
        continue;
      }
      if (tail !== null) throw new SchemeReadError("more than one datum after a dot", this.line);
      items.push(this.datum());
    }
  }

  private string(start: number, line: number): StringDatum {
    this.pos++;
    let value = "";
    for (;;) {
      if (this.pos >= this.text.length) throw new SchemeReadError("unterminated string", line);
      const ch = this.text[this.pos] ?? "";
      this.pos++;
      if (ch === '"') return { kind: "string", value, start, end: this.pos, line };
      if (ch === "\n") this.line++;
      if (ch === "\\") {
        const escaped = this.text[this.pos] ?? "";
        this.pos++;
        if (escaped === "\n") this.line++;
        value += escaped === "n" ? "\n" : escaped === "t" ? "\t" : escaped;
      } else {
        value += ch;
      }
    }
  }

  private abbreviation(start: number, line: number): ListDatum {
    const two = this.text.slice(this.pos, this.pos + 2);
    const prefix = two === ",@" ? two : (this.text[this.pos] ?? "");
    this.pos += prefix.length;
    const symbolEnd = this.pos;
    const quoted = this.datum();
    const head: SymbolDatum = { kind: "symbol", name: ABBREVIATIONS[prefix] ?? "quote", start, end: symbolEnd, line };
    return { kind: "list", items: [head, quoted], tail: null, start, end: quoted.end, line };
  }

  private hash(start: number, line: number): Datum {
    const next = this.text[this.pos + 1] ?? "";
    if (next === "(") {
      this.pos++;
      const inner = this.list(this.pos, line);
      return { kind: "vector", items: inner.items, start, end: inner.end, line };
    }
    if (this.text.startsWith("#u8(", this.pos)) {
      this.pos += 3;
      const inner = this.list(this.pos, line);
      return { kind: "vector", items: inner.items, start, end: inner.end, line };
    }
    if (next === "\\") {
      // A character: the first character after #\ is always part of it.
      this.pos += 3;
      while (!this.isDelimiter(this.pos)) this.pos++;
      return { kind: "atom", text: this.text.slice(start, this.pos), start, end: this.pos, line };
    }
    return this.atom(start, line);
  }

  private atom(start: number, line: number): Datum {
    if (this.text[this.pos] === "|") {
      const close = this.text.indexOf("|", this.pos + 1);
      if (close < 0) throw new SchemeReadError("unterminated |symbol|", line);
      this.pos = close + 1;
      return { kind: "symbol", name: this.text.slice(start + 1, close), start, end: this.pos, line };
    }
    while (!this.isDelimiter(this.pos)) this.pos++;
    const text = this.text.slice(start, this.pos);
    if (text.startsWith("#") || NUMBER.test(text)) return { kind: "atom", text, start, end: this.pos, line };
    return { kind: "symbol", name: text, start, end: this.pos, line };
  }

  private isDelimiter(index: number): boolean {
    return index >= this.text.length || DELIMITERS.has(this.text[index] ?? "");
  }

  /** Skips whitespace and comments, recording line comments. */
  private skipAtmosphere(): void {
    while (this.pos < this.text.length) {
      const ch = this.text[this.pos];
      if (ch === "\n") {
        this.line++;
        this.pos++;
      } else if (ch === " " || ch === "\t" || ch === "\r" || ch === "\f") {
        this.pos++;
      } else if (ch === ";") {
        this.lineComment();
      } else if (this.text.startsWith("#|", this.pos)) {
        this.blockComment();
      } else if (this.text.startsWith("#;", this.pos)) {
        this.pos += 2;
        this.datum();
      } else {
        return;
      }
    }
  }

  private lineComment(): void {
    const start = this.pos;
    let end = this.text.indexOf("\n", start);
    if (end < 0) end = this.text.length;
    const text = this.text
      .slice(start, end)
      .replace(/^;+\s?/, "")
      .trimEnd();
    this.comments.push({ text, start, end, line: this.line });
    this.pos = end;
  }

  private blockComment(): void {
    const line = this.line;
    let depth = 0;
    while (this.pos < this.text.length) {
      if (this.text.startsWith("#|", this.pos)) {
        depth++;
        this.pos += 2;
      } else if (this.text.startsWith("|#", this.pos)) {
        depth--;
        this.pos += 2;
        if (depth === 0) return;
      } else {
        if (this.text[this.pos] === "\n") this.line++;
        this.pos++;
      }
    }
    throw new SchemeReadError("unterminated #| comment", line);
  }
}
