// The shared shape of every command-line check: parse the arguments, run the
// check, print the report, and set the exit code. Each entry point only
// wires its adapters (it is a composition root).
//
//   node src/adapters/cli/<check>.ts [filter] [--json] [--verbose]
//
// `filter` keeps the files whose path contains it (make ... e=capitulo-01).

import { isPassing, type CheckReport } from "../../core/report.ts";
import type { Reporter } from "../../ports/reporter.ts";
import { ConsoleReporter } from "../reporters/console.ts";
import { JsonReporter } from "../reporters/json.ts";

export interface CliArgs {
  readonly filter: string | undefined;
  readonly json: boolean;
  readonly verbose: boolean;
}

export function parseArgs(argv: readonly string[]): CliArgs {
  const positional = argv.filter((a) => !a.startsWith("--"));
  const filter = positional[0]?.replace(/^e=/, "");
  return {
    filter: filter === "" ? undefined : filter,
    json: argv.includes("--json"),
    verbose: argv.includes("--verbose"),
  };
}

/**
 * On CI the report lists every file it checked, inside a collapsible log
 * group, so that a passing run still shows what it covered.
 */
export function reporterFor(args: CliArgs, ci = false): Reporter {
  const write = (line: string): void => {
    process.stdout.write(`${line}\n`);
  };
  return args.json ? new JsonReporter(write) : new ConsoleReporter({ verbose: args.verbose || ci, groups: ci, write });
}

export async function main(check: (args: CliArgs) => CheckReport | Promise<CheckReport>): Promise<void> {
  const args = parseArgs(process.argv.slice(2));
  const result = await check(args);
  // GitHub Actions sets CI=true; the Makefile passes it into the containers.
  reporterFor(args, process.env.CI === "true").report(result);
  process.exitCode = isPassing(result) ? 0 : 1;
}
