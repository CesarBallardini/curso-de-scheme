// One benchmark, compared with its baseline when there is one.
//
// Vitest 5 runs benchmarks inside tests (the `bench` fixture) and keeps a
// result per benchmark: `make bench-baseline` (BENCH_BASELINE=1) writes each
// one to reports/bench/baseline/<name>.json, and `make bench` puts that
// baseline next to the new measurement in the comparison table.

import { existsSync } from "node:fs";
import type { TestContext } from "vitest";

type Bench = TestContext["bench"];
type RunOptions = NonNullable<Parameters<ReturnType<Bench>["run"]>[0]>;

const RECORD = process.env.BENCH_BASELINE === "1";

export function baselineFile(name: string): string {
  const slug = name
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
  return `reports/bench/baseline/${slug}.json`;
}

export async function measure(bench: Bench, name: string, fn: () => unknown, options: RunOptions = {}): Promise<void> {
  const file = baselineFile(name);
  const current = bench(name, RECORD ? { writeResult: file } : {}, fn);
  if (!RECORD && existsSync(file)) {
    await bench.compare(bench.from(`${name} (baseline)`, file), current, options);
  } else {
    await current.run(options);
  }
}
