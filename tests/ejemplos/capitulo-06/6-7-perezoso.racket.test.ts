// The box «Esto no es R5RS: Racket con #lang lazy» of section 6.7 shows
// ejemplos/capitulo-06/6-7-perezoso.rkt. That file is not R5RS, so the
// course's checks (make ejemplos, make racket) never read it: this test runs it
// as a whole program with Racket 9.0 (`racket <file>`, not racket/runner.rkt,
// which is R5RS only) and checks what it prints.

import { execFile } from "node:child_process";
import { join } from "node:path";
import { promisify } from "node:util";
import { describe, expect, it } from "vitest";

const run = promisify(execFile);
const racket = process.env.RACKET ?? "racket";
const example = join(import.meta.dirname, "..", "..", "..", "ejemplos", "capitulo-06", "6-7-perezoso.rkt");

describe("ejemplos/capitulo-06/6-7-perezoso.rkt under #lang lazy", () => {
  it("runs Y and Θ as written in the lambda calculus, and K ignores Ω", async () => {
    const { stdout, stderr } = await run(racket, [example]);
    expect(stderr).toBe("");
    expect(stdout.replace(/\r/g, "")).toBe("'(3 4 a)\n");
  });
});
