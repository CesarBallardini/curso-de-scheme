import type { CheckReport } from "../core/report.ts";

export interface Reporter {
  report(report: CheckReport): void;
}
