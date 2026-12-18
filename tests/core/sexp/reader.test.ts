import { describe, expect, it } from "vitest";
import { readScheme, SchemeReadError, type Datum } from "../../../src/core/sexp/reader.ts";

function shape(datum: Datum): unknown {
  switch (datum.kind) {
    case "list":
      return datum.tail === null ? datum.items.map(shape) : { items: datum.items.map(shape), tail: shape(datum.tail) };
    case "vector":
      return { vector: datum.items.map(shape) };
    case "symbol":
      return datum.name;
    case "string":
      return { string: datum.value };
    case "atom":
      return { atom: datum.text };
  }
}

const read = (source: string): unknown[] => readScheme(source).data.map(shape);

describe("readScheme", () => {
  it("reads lists, symbols and atoms", () => {
    expect(read("(define (f x) (+ x 1)) 42 #t")).toEqual([
      ["define", ["f", "x"], ["+", "x", { atom: "1" }]],
      { atom: "42" },
      { atom: "#t" },
    ]);
  });

  it("reads square brackets as parentheses", () => {
    expect(read("[a (b)]")).toEqual([["a", ["b"]]]);
  });

  it("expands quote abbreviations", () => {
    expect(read("'a `(b ,c ,@d)")).toEqual([
      ["quote", "a"],
      ["quasiquote", ["b", ["unquote", "c"], ["unquote-splicing", "d"]]],
    ]);
  });

  it("reads strings with escapes", () => {
    expect(read('"a\\"b\\nc\\td\\\\"')).toEqual([{ string: 'a"b\nc\td\\' }]);
  });

  it("reads characters, including delimiters after #\\", () => {
    expect(read("#\\a #\\space #\\( #\\)")).toEqual([
      { atom: "#\\a" },
      { atom: "#\\space" },
      { atom: "#\\(" },
      { atom: "#\\)" },
    ]);
  });

  it("reads vectors and bytevectors", () => {
    expect(read("#(1 a) #u8(1 2)")).toEqual([
      { vector: [{ atom: "1" }, "a"] },
      { vector: [{ atom: "1" }, { atom: "2" }] },
    ]);
  });

  it("reads dotted pairs", () => {
    expect(read("(a . b) (define (f . xs) xs)")).toEqual([
      { items: ["a"], tail: "b" },
      ["define", { items: ["f"], tail: "xs" }, "xs"],
    ]);
  });

  it("tells numbers from symbols", () => {
    expect(read("1/2 -3.5 .5 1e10 +inf.0 + - ... -> a1")).toEqual([
      { atom: "1/2" },
      { atom: "-3.5" },
      { atom: ".5" },
      { atom: "1e10" },
      { atom: "+inf.0" },
      "+",
      "-",
      "...",
      "->",
      "a1",
    ]);
  });

  it("reads complex numbers as numbers, and look-alike names as names", () => {
    expect(read("2+3i 1.5-0.5i -i +i 3/4+1/2i 1@2 +inf.0i i 2+ 2+3 a+i")).toEqual([
      { atom: "2+3i" },
      { atom: "1.5-0.5i" },
      { atom: "-i" },
      { atom: "+i" },
      { atom: "3/4+1/2i" },
      { atom: "1@2" },
      { atom: "+inf.0i" },
      "i",
      "2+",
      "2+3",
      "a+i",
    ]);
  });

  it("reads |symbols|", () => {
    expect(read("|hola mundo|")).toEqual(["hola mundo"]);
  });

  it("skips block and datum comments and records line comments", () => {
    const result = readScheme("; uno\n#| dos #| anidado |# |#\n#;(ignorado) a ;; tres\n");
    expect(result.data.map(shape)).toEqual(["a"]);
    expect(result.comments.map((c) => [c.text, c.line])).toEqual([
      ["uno", 1],
      ["tres", 3],
    ]);
  });

  it("keeps positions and line numbers", () => {
    const source = "(a)\n\n  (b\n c)";
    const [first, second] = readScheme(source).data;
    expect(first).toMatchObject({ start: 0, end: 3, line: 1 });
    expect(second).toMatchObject({ line: 3 });
    expect(source.slice(second?.start, second?.end)).toBe("(b\n c)");
  });

  it("counts lines inside strings and block comments", () => {
    const [, datum] = readScheme('"a\nb" #|\n|# x').data;
    expect(datum).toMatchObject({ kind: "symbol", line: 3 });
  });

  it.each([
    ["(a", "unterminated list"],
    [")", "unexpected ')'"],
    ['"abc', "unterminated string"],
    ["(a ]", "closes a list opened with the other bracket"],
    ["( . a)", "misplaced dot"],
    ["(a . b c)", "more than one datum after a dot"],
    ["#| abc", "unterminated #| comment"],
    ["|abc", "unterminated |symbol|"],
    ["'", "unexpected end of input"],
  ])("rejects %j", (source, message) => {
    expect(() => readScheme(source)).toThrow(message);
  });

  it("reports the line of a read error", () => {
    try {
      readScheme("(a)\n(b");
      expect.unreachable();
    } catch (error) {
      expect(error).toBeInstanceOf(SchemeReadError);
      expect((error as SchemeReadError).line).toBe(2);
    }
  });
});
