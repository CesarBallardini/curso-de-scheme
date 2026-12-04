// Run the checklist cases synchronously in Node (no browser, no stepping) as a quick preview.
import fs from 'node:fs';
import { makeCases } from '../cases.mjs';
const realFetch = globalThis.fetch;
globalThis.fetch = async (u) => {
  const url = new URL(String(u));
  if (url.protocol !== 'file:') return realFetch(u);
  return new Response(fs.readFileSync(url), { status: 200 });
};
await import(new URL('../dist/minischeme-host.mjs', import.meta.url).href);
const MS = globalThis.MiniScheme;
const LIB = fs.readFileSync(new URL('../preload-sample.scm', import.meta.url), 'utf8');
const only = process.argv.slice(2);
for (const [id, title, src, preload] of makeCases(LIB)) {
  if (only.length && !only.includes(id)) continue;
  const startMs = performance.now();
  let out;
  try {
    MS.reset();
    if (preload) for (const f of MS.split(preload)[1]) MS.evalForm(f);
    const [ok, forms] = MS.split(src);
    out = ok ? forms.map((f) => MS.evalForm(f)) : ['read error: ' + forms];
  } catch (e) { out = ['JS exception: ' + String(e.message).replace(/\s+/g, ' ').slice(0, 300)]; }
  console.log(`--- ${id} ${title} (${(performance.now() - startMs).toFixed(0)} ms)`);
  for (const o of out) console.log('   ' + o.replace(/\n/g, ' | ').slice(0, 300));
}
