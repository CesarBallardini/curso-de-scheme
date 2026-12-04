"""Fallback checklist driver: a locally installed Chrome/Edge in headless mode via CDP.

Used when the Playwright Docker image is unavailable. Same in-page checklist
(checklist-browser.mjs) as checklist.mjs.

    uv venv .venv && uv pip install --python .venv websockets
    .venv/Scripts/python -I tools/checklist_cdp.py [--browser PATH] [--wasm-type TYPE] [--only a,b]
"""

import argparse
import asyncio
import http.server
import json
import pathlib
import shutil
import subprocess
import tempfile
import threading
import time
import urllib.request

import websockets

ROOT = pathlib.Path(__file__).resolve().parent.parent
EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"


def serve(port: int, wasm_type: str) -> http.server.ThreadingHTTPServer:
    class Handler(http.server.SimpleHTTPRequestHandler):
        extensions_map = {
            ".html": "text/html; charset=utf-8",
            ".js": "text/javascript",
            ".mjs": "text/javascript",
            ".wasm": wasm_type,
            ".scm": "text/plain; charset=utf-8",
            "": "application/octet-stream",
        }

        def __init__(self, *a, **kw):
            super().__init__(*a, directory=str(ROOT), **kw)

        def end_headers(self):
            # GitHub Pages: max-age=600, no COOP/COEP.
            self.send_header("Cache-Control", "max-age=600")
            super().end_headers()

        def log_message(self, *a):
            pass

    srv = http.server.ThreadingHTTPServer(("127.0.0.1", port), Handler)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    return srv


async def run(args) -> dict:
    profile = tempfile.mkdtemp(prefix="ms-cdp-")
    proc = subprocess.Popen([
        args.browser, "--headless=new", f"--remote-debugging-port={args.cdp_port}",
        f"--user-data-dir={profile}", "--no-first-run", "--no-default-browser-check", "about:blank",
    ])
    try:
        for _ in range(100):
            try:
                with urllib.request.urlopen(f"http://127.0.0.1:{args.cdp_port}/json/list") as r:
                    pages = [p for p in json.load(r) if p["type"] == "page"]
                if pages:
                    break
            except OSError:
                pass
            time.sleep(0.2)
        ws_url = pages[0]["webSocketDebuggerUrl"]
        print("browser up:", ws_url, flush=True)
        async with websockets.connect(ws_url, max_size=None) as ws:
            next_id = 0
            pending = {}
            loaded = asyncio.Event()
            console = []

            async def reader():
                async for raw in ws:
                    msg = json.loads(raw)
                    if "id" in msg and msg["id"] in pending:
                        pending.pop(msg["id"]).set_result(msg)
                    elif msg.get("method") == "Page.loadEventFired":
                        loaded.set()
                    elif msg.get("method") == "Runtime.consoleAPICalled":
                        text = " ".join(str(a.get("value", a.get("description", ""))) for a in msg["params"]["args"])
                        if text.startswith("--- "):
                            print(text, flush=True)
                        else:
                            console.append(f'{msg["params"]["type"]}: {text[:300]}')

            async def call(method, **params):
                nonlocal next_id
                next_id += 1
                fut = asyncio.get_running_loop().create_future()
                pending[next_id] = fut
                await ws.send(json.dumps({"id": next_id, "method": method, "params": params}))
                return await fut

            task = asyncio.create_task(reader())
            await call("Page.enable")
            await call("Runtime.enable")
            await call("Page.navigate", url=f"http://127.0.0.1:{args.port}/demo.html")
            await asyncio.wait_for(loaded.wait(), 60)
            version = (await call("Browser.getVersion"))["result"]["product"]
            only = json.dumps(args.only.split(",") if args.only else None)
            expr = (
                "import('./checklist-browser.mjs').then(m => m.runChecklist("
                f"{{only: {only}, log: s => console.log(s)}})).then(r => JSON.stringify(r))"
            )
            print("navigated; running checklist", flush=True)
            res = await asyncio.wait_for(
                call("Runtime.evaluate", expression=expr, awaitPromise=True, returnByValue=True), args.timeout)
            task.cancel()
            if "exceptionDetails" in res.get("result", {}):
                raise RuntimeError(json.dumps(res["result"]["exceptionDetails"])[:2000])
            report = json.loads(res["result"]["result"]["value"])
            report["browserVersion"] = version
            report["console"] = console[:40]
            return report
    finally:
        proc.terminate()
        try:
            proc.wait(10)
        except subprocess.TimeoutExpired:
            proc.kill()
        shutil.rmtree(profile, ignore_errors=True)


def main():
    import sys
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("--browser", default=EDGE)
    ap.add_argument("--wasm-type", default="application/wasm")
    ap.add_argument("--only", default="")
    ap.add_argument("--port", type=int, default=8765)
    ap.add_argument("--cdp-port", type=int, default=9333)
    ap.add_argument("--timeout", type=float, default=1800)
    ap.add_argument("--out", default=str(ROOT / "results" / "results-cdp.json"))
    args = ap.parse_args()
    srv = serve(args.port, args.wasm_type)
    try:
        report = asyncio.run(run(args))
    finally:
        srv.shutdown()
    report["wasmContentType"] = args.wasm_type
    pathlib.Path(args.out).write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    summary = {k: v for k, v in report.items() if k not in ("cases", "console")}
    print(json.dumps(summary, indent=1, ensure_ascii=False))


if __name__ == "__main__":
    main()
