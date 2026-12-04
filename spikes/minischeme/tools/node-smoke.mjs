// Quick Node smoke of dist/minischeme-host.mjs (no browser). fetch() is patched for file: URLs.
import fs from 'node:fs';
const realFetch = globalThis.fetch;
globalThis.fetch = async (u) => {
  const url = new URL(String(u));
  if (url.protocol !== 'file:') return realFetch(u);
  const buf = fs.readFileSync(url);
  return new Response(buf, { status: 200, headers: { 'Content-Type': 'application/wasm' } });
};
const dist = new URL('../dist/', import.meta.url);
const startMs = performance.now();
await import(new URL('minischeme-host.mjs', dist).href);
console.log('load ms', (performance.now() - startMs).toFixed(0));
const MS = globalThis.MiniScheme;
for (const src of process.argv.slice(2)) {
  const startMs = performance.now();
  let out;
  try { out = MS.run(src); } catch (e) { out = 'JS exception: ' + e.message.slice(0, 300); }
  console.log(JSON.stringify(src).slice(0, 80), '->', JSON.stringify(out), `(${(performance.now() - startMs).toFixed(0)} ms)`);
}
