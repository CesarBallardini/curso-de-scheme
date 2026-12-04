import { describe, expect, it } from "vitest";
import { normalized, PRINTING_RULES } from "../../src/core/deviations/printing.ts";

describe("the printing that is not a deviation", () => {
  it("writes every procedure as #<procedure>", () => {
    expect(normalized("#<procedure:+>")).toBe("#<procedure>");
    expect(normalized("(#<procedure:...s-lib/r5rs/main.rkt:262:23> #<procedure>)")).toBe("(#<procedure> #<procedure>)");
  });

  it("takes the bars off a symbol of letters, digits and dashes", () => {
    expect(normalized("(|ABC| |a-1|)")).toBe("(ABC a-1)");
    expect(normalized("|hola mundo|")).toBe("|hola mundo|");
  });

  it("writes a character outside ASCII as itself, and leaves the others", () => {
    expect(normalized("(#\\xe1 #\\xF1)")).toBe("(#\\á #\\ñ)");
    expect(normalized("#\\x41")).toBe("#\\x41");
    expect(normalized("#\\x")).toBe("#\\x");
  });

  it("leaves every other text as it is", () => {
    expect(normalized('(5.0 "a" #t 1/2)')).toBe('(5.0 "a" #t 1/2)');
  });

  it("names its rules", () => {
    expect(PRINTING_RULES.map((r) => r.name)).toEqual(["procedure", "symbol-bars", "character-code"]);
  });
});
