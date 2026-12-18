// The reply lines of racket/runner.rkt, read without starting Racket.

import { describe, expect, it } from "vitest";
import { parseReply } from "../../../src/adapters/racket-node/evaluator.ts";

describe("parseReply", () => {
  it("reads the replies the runner's header describes", () => {
    const forms = [{ values: ["3"], output: "" }];
    expect(parseReply(JSON.stringify({ status: "ok", forms }), 1000)).toEqual({ status: "ok", forms });
    expect(parseReply(JSON.stringify({ status: "error", forms, output: "x", message: "malo" }), 1000)).toEqual({
      status: "error",
      forms,
      output: "x",
      message: "malo",
    });
  });

  it("fills in the detail of a timeout from the request's limit", () => {
    expect(parseReply('{"status":"interrupted","reason":"timeout"}', 2500)).toEqual({
      status: "interrupted",
      reason: "timeout",
      detail: "2.5 s",
    });
  });

  it.each([
    ["text that is not JSON", "welcome to Racket"],
    ["JSON that is not an object", "[1]"],
    ["an unknown status", '{"status":"maybe","forms":[]}'],
    ["forms without their fields", '{"status":"ok","forms":[{"values":["3"]}]}'],
    ["a value that is not a string", '{"status":"ok","forms":[{"values":[3],"output":""}]}'],
    ["an error without its message", '{"status":"error","forms":[],"output":""}'],
  ])("refuses %s", (_, line) => {
    expect(parseReply(line, 1000)).toBeNull();
  });
});
