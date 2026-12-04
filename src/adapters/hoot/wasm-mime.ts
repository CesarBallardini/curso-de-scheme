// reflect.js loads every .wasm with WebAssembly.instantiateStreaming, which
// rejects a response whose Content-Type is not application/wasm. GitHub
// Pages sends the right type, but a mirror or a local server may not: this
// wrapper falls back to reading the bytes, which works with any type.

type Instantiate = (
  source: Response | PromiseLike<Response>,
  imports?: WebAssembly.Imports,
) => Promise<WebAssembly.WebAssemblyInstantiatedSource>;

export interface WasmApi {
  instantiateStreaming?: Instantiate;
  instantiate(bytes: BufferSource, imports?: WebAssembly.Imports): Promise<WebAssembly.WebAssemblyInstantiatedSource>;
}

export function isWasmResponse(response: Response): boolean {
  const type = response.headers.get("content-type") ?? "";
  return type.split(";")[0]?.trim().toLowerCase() === "application/wasm";
}

export function installWasmMimeFallback(wasm: WasmApi): void {
  const streaming = wasm.instantiateStreaming?.bind(wasm);
  wasm.instantiateStreaming = async (source, imports) => {
    const response = await source;
    if (!response.ok) throw new Error(`${response.url}: HTTP ${String(response.status)}`);
    if (streaming !== undefined && isWasmResponse(response)) return streaming(response, imports);
    return wasm.instantiate(await response.arrayBuffer(), imports);
  };
}
