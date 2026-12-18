import { describe, expect, it } from "vitest";
import { parseArgs, reporterFor } from "../../../src/adapters/cli/main.ts";
import { ConsoleReporter } from "../../../src/adapters/reporters/console.ts";
import { JsonReporter } from "../../../src/adapters/reporters/json.ts";
import { report, section } from "../../../src/core/report.ts";

const failing = report(
  "pureza",
  [section("a.scm", ["line 1: mal"], ["nota"]), section("b.scm", [], ["1 test"])],
  "2 files",
);
const passing = report("pureza", [section("b.scm", [])], "1 file");

describe("report", () => {
  it("counts problems in the summary", () => {
    expect(failing.summary).toBe("pureza: 2 files, 1 problem");
    expect(passing.summary).toBe("pureza: 1 file, 0 problems");
  });
});

describe("ConsoleReporter", () => {
  it("prints the failing sections and the summary", () => {
    const lines: string[] = [];
    new ConsoleReporter({ verbose: false, write: (l) => lines.push(l) }).report(failing);
    expect(lines).toEqual(["✗ a.scm (nota)", "    line 1: mal", "✗ pureza: 2 files, 1 problem"]);
  });

  it("prints every section when verbose", () => {
    const lines: string[] = [];
    new ConsoleReporter({ verbose: true, write: (l) => lines.push(l) }).report(passing);
    expect(lines).toEqual(["✓ b.scm", "✓ pureza: 1 file, 0 problems"]);
  });

  it("puts the passing sections in a log group, and the failures after it", () => {
    const lines: string[] = [];
    new ConsoleReporter({ verbose: true, groups: true, write: (l) => lines.push(l) }).report(failing);
    expect(lines).toEqual([
      "::group::pureza: 1 without problems",
      "✓ b.scm (1 test)",
      "::endgroup::",
      "✗ a.scm (nota)",
      "    line 1: mal",
      "✗ pureza: 2 files, 1 problem",
    ]);
  });

  it("opens no group when nothing passed", () => {
    const lines: string[] = [];
    const none = report("pureza", [section("a.scm", ["mal"])], "1 file");
    new ConsoleReporter({ verbose: true, groups: true, write: (l) => lines.push(l) }).report(none);
    expect(lines).toEqual(["✗ a.scm", "    mal", "✗ pureza: 1 file, 1 problem"]);
  });
});

describe("JsonReporter", () => {
  it("writes the report with its verdict", () => {
    let text = "";
    new JsonReporter((t) => (text = t)).report(failing);
    expect(JSON.parse(text)).toMatchObject({ check: "pureza", passing: false, summary: failing.summary });
  });
});

describe("parseArgs", () => {
  it("reads the filter, with or without e=, and the flags", () => {
    expect(parseArgs(["e=capitulo-01", "--json"])).toEqual({ filter: "capitulo-01", json: true, verbose: false });
    expect(parseArgs(["capitulo-02", "--verbose"])).toEqual({ filter: "capitulo-02", json: false, verbose: true });
    expect(parseArgs(["e="])).toEqual({ filter: undefined, json: false, verbose: false });
    expect(parseArgs([])).toEqual({ filter: undefined, json: false, verbose: false });
  });

  it("picks the reporter", () => {
    expect(reporterFor(parseArgs(["--json"]))).toBeInstanceOf(JsonReporter);
    expect(reporterFor(parseArgs([]))).toBeInstanceOf(ConsoleReporter);
    expect(reporterFor(parseArgs(["--json"]), true)).toBeInstanceOf(JsonReporter);
  });
});
