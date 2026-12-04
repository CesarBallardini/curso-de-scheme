// Prints a check report for a terminal: every problem with its file, the
// notes when verbose, and the summary line last.

import { isPassing, type CheckReport } from "../../core/report.ts";
import type { Reporter } from "../../ports/reporter.ts";

export interface ConsoleReporterOptions {
  readonly verbose: boolean;
  readonly write: (line: string) => void;
}

export class ConsoleReporter implements Reporter {
  private readonly options: ConsoleReporterOptions;

  constructor(options: ConsoleReporterOptions) {
    this.options = options;
  }

  report(report: CheckReport): void {
    for (const section of report.sections) {
      const failed = section.problems.length > 0;
      if (!failed && !this.options.verbose) continue;
      const notes = section.notes.length > 0 ? ` (${section.notes.join("; ")})` : "";
      this.options.write(`${failed ? "✗" : "✓"} ${section.label}${notes}`);
      for (const problem of section.problems) this.options.write(`    ${problem}`);
    }
    this.options.write(`${isPassing(report) ? "✓" : "✗"} ${report.summary}`);
  }
}
