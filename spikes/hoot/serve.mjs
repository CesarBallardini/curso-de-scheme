// serve.mjs -- minimal static server for the demo (no COOP/COEP headers, like
// GitHub Pages).  Usage: node serve.mjs [port] [wasm-content-type]
import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import { extname, join, normalize } from 'node:path';

const root = new URL('.', import.meta.url).pathname;
const port = Number(process.argv[2] || 8080);
const wasmType = process.argv[3] || 'application/wasm';
const types = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.mjs': 'text/javascript',
                '.wasm': wasmType, '.scm': 'text/plain; charset=utf-8' };

createServer(async (req, res) => {
  const path = normalize(decodeURIComponent(new URL(req.url, 'http://x').pathname));
  try {
    const body = await readFile(join(root, path));
    res.writeHead(200, { 'Content-Type': types[extname(path)] || 'application/octet-stream',
                         'Cache-Control': 'max-age=600' });
    res.end(body);
  } catch {
    res.writeHead(404).end('not found');
  }
}).listen(port, () => console.log(`serving ${root} on :${port}, .wasm as ${wasmType}`));
