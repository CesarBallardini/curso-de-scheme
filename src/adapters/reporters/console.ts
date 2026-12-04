// Prints a check report for a terminal: when verbose, every section that
// passed, with its notes; then every problem with its file; and the summary
// line last. On GitHub Actions (`groups`), the passing sections go inside a
// collapsible log group, so that the failures and the summary stay in view.

import { isPassing, type CheckReport, type ReportSection } from "../../core/report.ts";
import type { Reporter } from "../../ports/reporter.ts";

export interface ConsoleReporterOptions {
  readonly verbose: boolean;
  readonly write: (line: string) => void;
  /** Wrap the passing sections in a GitHub Actions log group. */
  readonly groups?: boolean;
}

export class ConsoleReporter implements Reporter {
  private readonly options: ConsoleReporterOptions;

  constructor(options: ConsoleReporterOptions) {
    this.options = options;
  }

  report(report: CheckReport): void {
    const { verbose, write, groups = false } = this.options;
    const passing = report.sections.filter((section) => section.problems.length === 0);
    if (verbose && passing.length > 0) {
      if (groups) write(`::group::${report.check}: ${String(passing.length)} without problems`);
      for (const section of passing) write(`✓ ${label(section)}`);
      if (groups) write("::endgroup::");
    }
    for (const section of report.sections) {
      if (section.problems.length === 0) continue;
      write(`✗ ${label(section)}`);
      for (const problem of section.problems) write(`    ${problem}`);
    }
    write(`${isPassing(report) ? "✓" : "✗"} ${report.summary}`);
  }
}

function label(section: ReportSection): string {
  return section.notes.length > 0 ? `${section.label} (${section.notes.join("; ")})` : section.label;
}
