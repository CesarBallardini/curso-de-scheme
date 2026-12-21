import { describe, expect, it, vi } from "vitest";
import { installWasmMimeFallback, isWasmResponse, type WasmApi } from "../../../src/adapters/hoot/wasm-mime.ts";

const instance = {} as WebAssembly.WebAssemblyInstantiatedSource;

function response(type: string, status = 200): Response {
  return new Response(new Uint8Array([0, 97, 115, 109]), { status, headers: { "content-type": type } });
}

function api(withStreaming = true): WasmApi & { streaming: ReturnType<typeof vi.fn>; bytes: ReturnType<typeof vi.fn> } {
  const streaming = vi.fn(() => Promise.resolve(instance));
  const bytes = vi.fn(() => Promise.resolve(instance));
  return {
    streaming,
    bytes,
    instantiate: bytes,
    ...(withStreaming ? { instantiateStreaming: streaming } : {}),
  };
}

describe("isWasmResponse", () => {
  it.each([
    ["application/wasm", true],
    ["Application/WASM; charset=binary", true],
    ["application/octet-stream", false],
    ["", false],
  ])("%j -> %j", (type, expected) => {
    expect(isWasmResponse(response(type))).toBe(expected);
  });

  it("refuses a response with no content-type at all", () => {
    expect(isWasmResponse(new Response(new Uint8Array([0, 97, 115, 109])))).toBe(false);
  });
});

describe("installWasmMimeFallback", () => {
  it("streams a response served as application/wasm", async () => {
    const wasm = api();
    installWasmMimeFallback(wasm);
    await wasm.instantiateStreaming?.(Promise.resolve(response("application/wasm")), {});
    expect(wasm.streaming).toHaveBeenCalledOnce();
    expect(wasm.bytes).not.toHaveBeenCalled();
  });

  it("falls back to the bytes for any other type", async () => {
    const wasm = api();
    installWasmMimeFallback(wasm);
    await wasm.instantiateStreaming?.(response("application/octet-stream"), {});
    expect(wasm.streaming).not.toHaveBeenCalled();
    expect(wasm.bytes).toHaveBeenCalledWith(expect.any(ArrayBuffer), {});
  });

  it("falls back when there is no streaming at all", async () => {
    const wasm = api(false);
    installWasmMimeFallback(wasm);
    await wasm.instantiateStreaming?.(response("application/wasm"));
    expect(wasm.bytes).toHaveBeenCalledOnce();
  });

  it("rejects a failed download", async () => {
    const wasm = api();
    installWasmMimeFallback(wasm);
    await expect(wasm.instantiateStreaming?.(response("text/html", 404))).rejects.toThrow("HTTP 404");
  });
});
