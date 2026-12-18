import { describe, expect, it } from "vitest";
import { isArrayOf, isFields, isOptional, isRecordOf, isString } from "../../src/core/guards.ts";

describe("guards", () => {
  it("isFields takes objects, not null nor arrays", () => {
    expect(isFields({})).toBe(true);
    expect(isFields(null)).toBe(false);
    expect(isFields([])).toBe(false);
    expect(isFields("a")).toBe(false);
  });

  it("isArrayOf checks every item", () => {
    expect(isArrayOf([], isString)).toBe(true);
    expect(isArrayOf(["a", "b"], isString)).toBe(true);
    expect(isArrayOf(["a", 1], isString)).toBe(false);
    expect(isArrayOf({ 0: "a" }, isString)).toBe(false);
  });

  it("isRecordOf checks every field", () => {
    expect(isRecordOf({ a: "x", b: "y" }, isString)).toBe(true);
    expect(isRecordOf({}, isString)).toBe(true);
    expect(isRecordOf({ a: "x", b: 2 }, isString)).toBe(false);
    expect(isRecordOf(["x"], isString)).toBe(false);
  });

  it("isOptional takes undefined or a passing value", () => {
    expect(isOptional(undefined, isString)).toBe(true);
    expect(isOptional("a", isString)).toBe(true);
    expect(isOptional(null, isString)).toBe(false);
  });
});
