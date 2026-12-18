// Type guards for data the code did not build itself: what a store, a JSON
// file, a Web Worker or a child process hands back. Each boundary checks the
// shape once with these, instead of casting, and the code past it can trust
// its types.

/** A plain object whose fields are still to be checked. */
export type Fields = Readonly<Record<string, unknown>>;

/** An object that is not null nor an array: its fields can be read and checked. */
export function isFields(value: unknown): value is Fields {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

/** An array whose every item passes `item`. */
export function isArrayOf<T>(value: unknown, item: (element: unknown) => element is T): value is readonly T[] {
  return Array.isArray(value) && value.every((element) => item(element));
}

export function isString(value: unknown): value is string {
  return typeof value === "string";
}

export function isNumber(value: unknown): value is number {
  return typeof value === "number";
}

export function isBoolean(value: unknown): value is boolean {
  return typeof value === "boolean";
}

/** An object whose every field passes `item`, such as a map from names to strings. */
export function isRecordOf<T>(
  value: unknown,
  item: (element: unknown) => element is T,
): value is Readonly<Record<string, T>> {
  return isFields(value) && Object.values(value).every((element) => item(element));
}

/** Absent, or passing `item`: an optional field. */
export function isOptional<T>(value: unknown, item: (element: unknown) => element is T): value is T | undefined {
  return value === undefined || item(value);
}
