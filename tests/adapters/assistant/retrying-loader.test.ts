import { describe, expect, it, vi } from "vitest";
import { RetryingLoader } from "../../../src/adapters/assistant/retrying-loader.ts";

describe("RetryingLoader", () => {
  it("loads once and keeps what it loaded", async () => {
    const load = vi.fn(() => Promise.resolve("asistente"));
    const loader = new RetryingLoader(load, vi.fn());
    expect(loader.value).toBeNull();
    expect(await loader.load()).toBe("asistente");
    expect(await loader.load()).toBe("asistente");
    expect(loader.value).toBe("asistente");
    expect(load).toHaveBeenCalledTimes(1);
  });

  it("joins a second call to the attempt under way", async () => {
    let finish: (value: string) => void = () => undefined;
    const load = vi.fn(
      () =>
        new Promise<string>((resolve) => {
          finish = resolve;
        }),
    );
    const loader = new RetryingLoader(load, vi.fn());
    const first = loader.load();
    const second = loader.load();
    expect(loader.loading).toBe(true);
    finish("asistente");
    expect(await Promise.all([first, second])).toEqual(["asistente", "asistente"]);
    expect(load).toHaveBeenCalledTimes(1);
    expect(loader.loading).toBe(false);
  });

  it("reports a rejected load, gives null and tries again on the next call", async () => {
    const error = new TypeError("Failed to fetch dynamically imported module");
    const load = vi.fn<() => Promise<string>>().mockRejectedValueOnce(error).mockResolvedValueOnce("asistente");
    const onFailure = vi.fn();
    const loader = new RetryingLoader(load, onFailure);
    expect(await loader.load()).toBeNull();
    expect(onFailure).toHaveBeenCalledWith(error);
    expect(loader.value).toBeNull();
    expect(loader.loading).toBe(false);
    expect(await loader.load()).toBe("asistente");
    expect(onFailure).toHaveBeenCalledTimes(1);
  });

  it("treats a load that throws before its first await as a failed attempt", async () => {
    const error = new Error("Worker is not defined");
    const load = vi
      .fn<() => Promise<string>>()
      .mockImplementationOnce(() => {
        throw error;
      })
      .mockResolvedValueOnce("asistente");
    const onFailure = vi.fn();
    const loader = new RetryingLoader(load, onFailure);
    expect(await loader.load()).toBeNull();
    expect(onFailure).toHaveBeenCalledWith(error);
    expect(loader.loading).toBe(false);
    expect(await loader.load()).toBe("asistente");
  });

  it("tells every caller joined to a failed attempt that it failed, once", async () => {
    const onFailure = vi.fn();
    const loader = new RetryingLoader(() => Promise.reject(new Error("404")), onFailure);
    expect(await Promise.all([loader.load(), loader.load()])).toEqual([null, null]);
    expect(onFailure).toHaveBeenCalledTimes(1);
  });
});
