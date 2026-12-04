// What the course uses of Hoot 0.9.0's reflect.js (docs/public/hoot/), the
// generated JS glue that loads a Hoot program. The file itself is vendored
// as generated and never edited.

/** A Scheme procedure; `call` returns the procedure's values as an array. */
export interface SchemeProcedure {
  call(...args: unknown[]): unknown[];
}

export interface LoadOptions {
  /** Directory or URL holding reflect.wasm and wtf8.wasm. */
  readonly reflect_wasm_dir: string;
}

export interface SchemeClass {
  /** Loads a Hoot program; resolves to the values of its last expression. */
  load_main(source: string | ArrayBuffer, options: LoadOptions): Promise<unknown[]>;
}

/** The names reflect.js assigns to `exports` when that variable exists. */
export interface ReflectModule {
  Scheme: SchemeClass;
}
