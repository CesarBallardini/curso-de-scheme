// Writes a check report as one JSON document (for CI artifacts and tools).

import { isPassing, type CheckReport } from "../../core/report.ts";
import type { Reporter } from "../../ports/reporter.ts";

export class JsonReporter implements Reporter {
  private readonly write: (text: string) => void;

  constructor(write: (text: string) => void) {
    this.write = write;
  }

  report(report: CheckReport): void {
    this.write(JSON.stringify({ ...report, passing: isPassing(report) }, null, 2));
  }
}
