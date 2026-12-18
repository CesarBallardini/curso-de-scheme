import { runInNewContext } from "node:vm";
import { describe, expect, it } from "vitest";
import {
  buttonLabel,
  columnOn,
  COLUMNS,
  earlyColumnsScript,
  isHidden,
  stored,
  type Column,
  type ColumnSide,
} from "../../../src/core/site/columns.ts";

describe("the column buttons", () => {
  const [left, right] = COLUMNS as [Column, Column];

  it("store a choice and read only «oculta» as hidden", () => {
    expect(stored(true)).toBe("oculta");
    expect(stored(false)).toBe("visible");
    expect(isHidden("oculta")).toBe(true);
    expect(isHidden("visible")).toBe(false);
    expect(isHidden(null)).toBe(false);
  });

  it("say what they do", () => {
    expect(buttonLabel(left, false)).toBe("Ocultar el índice del curso");
    expect(buttonLabel(left, true)).toBe("Mostrar el índice del curso");
    expect(buttonLabel(right, false)).toBe("Ocultar el índice de la página");
    expect(buttonLabel(right, true)).toBe("Mostrar el índice de la página");
  });

  it("find the column on each side", () => {
    expect(columnOn("izquierda")).toBe(left);
    expect(columnOn("derecha")).toBe(right);
    expect(() => columnOn("arriba" as ColumnSide)).toThrow("No column on the side arriba");
  });

  it("set the classes before the first paint, and survive a storage that throws", () => {
    const run = (getItem: (key: string) => string | null): string[] => {
      const classes: string[] = [];
      const document = { documentElement: { classList: { add: (c: string) => classes.push(c) } } };
      runInNewContext(earlyColumnsScript(), { localStorage: { getItem }, document });
      return classes;
    };
    expect(run((key) => (key === "curso-columna-derecha" ? "oculta" : null))).toEqual(["columna-derecha-oculta"]);
    expect(run((key) => (key === "curso-columna-izquierda" ? "oculta" : null))).toEqual(["columna-izquierda-oculta"]);
    expect(run(() => "oculta")).toEqual(["columna-izquierda-oculta", "columna-derecha-oculta"]);
    expect(run(() => "visible")).toEqual([]);
    expect(
      run(() => {
        throw new Error("blocked");
      }),
    ).toEqual([]);
  });
});
