// The records the course library's probar forms write to the output port
// (see hoot/prelude.scm):  U+001C status U+001F desc U+001F obtained U+001F expected U+001D

export interface TestRecord {
  readonly passed: boolean;
  readonly description: string;
  readonly obtained: string;
  readonly expected: string;
}

export interface ParsedOutput {
  readonly records: readonly TestRecord[];
  /** The output with the records taken out. */
  readonly text: string;
}

// The record delimiters are control characters on purpose: they never occur in
// a description or a written value.
// eslint-disable-next-line no-control-regex
const RECORD = /\u001c([+-])\u001f([^\u001f]*)\u001f([^\u001f]*)\u001f([^\u001d]*)\u001d/g;

export function parseTestRecords(output: string): ParsedOutput {
  const records: TestRecord[] = [];
  const text = output.replace(
    RECORD,
    (_match, status: string, description: string, obtained: string, expected: string) => {
      records.push({ passed: status === "+", description, obtained, expected });
      return "";
    },
  );
  return { records, text };
}
