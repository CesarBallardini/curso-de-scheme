// Loads something the first time it is needed, and tries again on the next
// call when an attempt failed. The assistant's panel loads its code this way
// (src/adapters/vitepress/theme/PreguntarAlCurso.vue): a chunk that could not be
// fetched, because the network dropped or a new deploy replaced it, is
// fetched again on the next click instead of leaving the button dead.

export class RetryingLoader<T> {
  readonly #load: () => Promise<T>;
  readonly #onFailure: (error: unknown) => void;
  #value: T | null = null;
  #pending: Promise<T | null> | null = null;

  /**
   * @param load what to load; it may throw or reject
   * @param onFailure told of each failed attempt, with what was thrown
   */
  constructor(load: () => Promise<T>, onFailure: (error: unknown) => void) {
    this.#load = load;
    this.#onFailure = onFailure;
  }

  /** What was loaded, or null before a successful attempt. */
  get value(): T | null {
    return this.#value;
  }

  /** Whether an attempt is under way. */
  get loading(): boolean {
    return this.#pending !== null;
  }

  /**
   * The loaded value: loaded now unless it already was, or joined to the
   * attempt under way. Never rejects: a failed attempt gives null, and the
   * next call tries again.
   */
  load(): Promise<T | null> {
    if (this.#value !== null) return Promise.resolve(this.#value);
    // `finally` runs its callback asynchronously, after #pending is set,
    // even when the load throws before its first await.
    this.#pending ??= this.#attempt().finally(() => {
      this.#pending = null;
    });
    return this.#pending;
  }

  async #attempt(): Promise<T | null> {
    try {
      this.#value = await this.#load();
      return this.#value;
    } catch (error) {
      this.#onFailure(error);
      return null;
    }
  }
}
