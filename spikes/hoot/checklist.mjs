// checklist.mjs -- runs the spike checklist through dist/runner.wasm in Node.
//
//   docker run --rm -v "$PWD:/w" -w /w node:24 node checklist.mjs
//
// Every snippet runs in a worker_threads worker (node-worker.cjs) so that a
// run that never ends can be stopped with worker.terminate(), exactly like
// the browser demo does with a Web Worker.
import { Worker } from 'node:worker_threads';
import { readFileSync } from 'node:fs';

const workerUrl = new URL('./node-worker.cjs', import.meta.url);

class Host {
  constructor(workerData) { this.workerData = workerData; this.nextId = 0; }
  async start() {
    const t0 = performance.now();
    this.worker = new Worker(workerUrl, { workerData: this.workerData });
    const ready = await new Promise((resolve, reject) => {
      this.worker.once('message', resolve);
      this.worker.once('error', reject);
    });
    ready.spawnMs = performance.now() - t0;
    return ready;
  }
  run(src, timeoutMs = 20000) {
    const id = this.nextId++;
    return new Promise((resolve) => {
      const timer = setTimeout(async () => {
        this.worker.off('message', onMessage);
        const t0 = performance.now();
        await this.worker.terminate();
        const ready = await this.start();
        resolve({ timeout: true, items: [], ms: timeoutMs,
                  respawnMs: performance.now() - t0, ready });
      }, timeoutMs);
      const onMessage = (msg) => {
        if (msg.id !== id) return;
        clearTimeout(timer);
        this.worker.off('message', onMessage);
        resolve(msg);
      };
      this.worker.on('message', onMessage);
      this.worker.postMessage({ id, src });
    });
  }
  stop() { return this.worker.terminate(); }
}

const show = (r) => r.timeout
  ? `TIMEOUT after ${r.ms} ms (worker terminated, respawned in ${r.respawnMs.toFixed(0)} ms)`
  : r.items.map((i) => ({ value: '⇒ ', output: '» ', error: '✗ ' }[i.kind] + i.text.replace(/\n$/, '')))
      .join(' | ') || '(nothing)';
const values = (r) => r.items.filter((i) => i.kind === 'value').map((i) => i.text);
const errors = (r) => r.items.filter((i) => i.kind === 'error').map((i) => i.text);
const output = (r) => r.items.filter((i) => i.kind === 'output').map((i) => i.text).join('');
const lastValue = (r) => values(r).at(-1);

const prelude = readFileSync(new URL('./prelude.scm', import.meta.url), 'utf8');

// Each check: [id, title, snippets, verdict(results) -> [status, note]]
const S = String.raw;
const checks = [
  ['a', 'bignum factorial', [S`(define (fact n) (if (= n 0) 1 (* n (fact (- n 1))))) (fact 30)`],
   ([r]) => [lastValue(r) === '265252859812191058636308480000000']],
  ['b', 'rationals and floats', [S`(/ 1 3) (sqrt 2) (exact->inexact 1/3) (inexact->exact 0.5) (exact (floor 2.5)) (/ 6 4) (expt 2 100)`],
   ([r]) => [values(r).slice(0, 3).join(' ') === '1/3 1.4142135623730951 0.3333333333333333']],
  ['c', 'tail recursion 10^6', [
     S`(let loop ((i 0)) (if (< i 1000000) (loop (+ i 1)) i))`,
     S`(define (cuenta i) (if (= i 0) 'listo (cuenta (- i 1)))) (cuenta 1000000)`,
     S`(define (par? n) (if (= n 0) #t (impar? (- n 1)))) (define (impar? n) (if (= n 0) #f (par? (- n 1)))) (par? 1000001)`],
   (rs) => [lastValue(rs[0]) === '1000000' && lastValue(rs[1]) === 'listo' && lastValue(rs[2]) === '#f']],
  ['d', 'deep non-tail recursion', [
     S`(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1))))) (suma 10000)`,
     S`(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1))))) (suma 100000)`,
     S`(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1))))) (suma 1000000)`,
     S`(+ 1 2)`],
   (rs) => [lastValue(rs[1]) === '5000050000' && lastValue(rs[2]) === '500000500000',
            rs.map((r) => `${show(r)} [${r.ms.toFixed(0)} ms]`).join(' ; ')]],
  ['e', 'errors + recovery', [
     S`(+ 1 2) indefinida (+ 3 4)`, S`(car '())`, S`(vector-ref (vector 1 2) 5)`,
     S`(define (f x) x) (f 1 2)`, S`(+ 1 2`, S`(+ 1 'a)`, S`(error "algo salió mal:" 42)`,
     S`(raise 'ups)`, S`(assert (= 1 2))`, S`(1 2 3)`, S`(+ 1 2) )`, S`(let ((x)) x)`, S`(+ 10 20)`],
   (rs) => [errors(rs[0]).length === 1 && values(rs[0]).join() === '3' && lastValue(rs.at(-1)) === '30',
            rs.map(show).join(' ; ')]],
  ['g', 'two editors independent', [
     S`(define secreto 42) secreto`, S`secreto`, S`(define secreto 1) (define secreto 2) secreto`,
     S`(define (list . xs) 'mia) (list 1 2)`, S`(list 1 2)`],
   (rs) => [lastValue(rs[0]) === '42' && errors(rs[1]).length === 1 && lastValue(rs[4]) === '(1 2)',
            rs.map(show).join(' ; ')]],
  ['h', 'macros and special forms', [
     S`(define-syntax swap! (syntax-rules () ((_ a b) (let ((tmp a)) (set! a b) (set! b tmp)))))
       (define p 1) (define q 2) (swap! p q) (list p q)
       (define tmp 5) (define otro 6) (swap! tmp otro) (list tmp otro)
       (define-syntax my-if (syntax-rules () ((_ c t e) (cond (c t) (else e)))))
       (my-if #t 'si (car '()))
       (let loop ((i 0) (acc '())) (if (= i 3) (reverse acc) (loop (+ i 1) (cons i acc))))
       (letrec ((par? (lambda (n) (if (= n 0) #t (impar? (- n 1))))) (impar? (lambda (n) (if (= n 0) #f (par? (- n 1)))))) (par? 10))
       (case (* 2 3) ((2 3 5 7) 'primo) ((1 4 6 8 9) 'compuesto) (else 'otro))
       (do ((i 0 (+ i 1)) (acc '() (cons i acc))) ((= i 5) acc))
       ${'`'}(1 ,(+ 1 1) ,@(list 3 4))
       ${'`'}#(1 ,(+ 1 1))
       (define-syntax mientras (syntax-rules () ((_ c cuerpo ...) (let lazo () (when c cuerpo ... (lazo))))))
       (define i 0) (mientras (< i 3) (set! i (+ i 1))) i`,
     S`(define-record-type punto (make-punto x y) punto? (x punto-x) (y punto-y)) (punto-x (make-punto 3 4))`],
   ([r, rec]) => [values(r).join(' ') === '(2 1) (6 5) si (0 1 2) #t compuesto (4 3 2 1 0) (1 2 3 4) #(1 2) 3',
                  show(r) + ' ; define-record-type (extra): ' + show(rec)]],
  ['i', 'mutation', [
     S`(define l (list 1 2 3)) (set-car! l 10) (set-cdr! (cddr l) '(4)) l
       (define v (make-vector 3 0)) (vector-set! v 0 'a) v
       (define s (make-string 3 #\a)) (string-set! s 1 #\b) s
       (define s2 (string-copy "hola")) (string-set! s2 0 #\H) s2
       (define n 0) (set! n (+ n 1)) n`,
     S`(define lit "hola") (string-set! lit 0 #\H) lit`,
     S`(define q '(1 2)) (set-car! q 9) q`],
   (rs) => [values(rs[0]).join(' ') === '(10 2 3 4) #(a 0 0) "aba" "Hola" 1',
            'literal string: ' + show(rs[1]) + ' ; literal list: ' + show(rs[2])]],
  ['j', 'call/cc', [
     S`(call/cc (lambda (salir) (for-each (lambda (x) (if (negative? x) (salir x))) '(1 2 -3 4)) 'ninguno))`,
     S`(define r #f) (+ 1 (call/cc (lambda (k) (set! r k) 1))) (r 5) (r 10)`,
     S`(define (lista-con-reentrada) (let ((k #f) (n 0)) (let ((v (call/cc (lambda (c) (set! k c) 0)))) (set! n (+ n 1)) (if (< v 3) (k (+ v 1)) (list v n)))))
       (lista-con-reentrada)`,
     S`(define pila-de-fallos '())
       (define (fallar) (if (null? pila-de-fallos) (error "no hay más alternativas")
                            (let ((k (car pila-de-fallos))) (set! pila-de-fallos (cdr pila-de-fallos)) (k #f))))
       (define (amb opciones)
         (call/cc (lambda (volver)
           (for-each (lambda (op) (call/cc (lambda (sig) (set! pila-de-fallos (cons sig pila-de-fallos)) (volver op)))) opciones)
           (fallar))))
       (define (exigir c) (if (not c) (fallar)))
       (define (rango a b) (if (> a b) '() (cons a (rango (+ a 1) b))))
       (let* ((x (amb (rango 1 10))) (y (amb (rango 1 10))))
         (exigir (= (+ x y) 10)) (exigir (= (* x y) 21)) (list x y))`],
   (rs) => [lastValue(rs[0]) === '-3' && values(rs[1]).join(' ') === '2 6 11'
            && lastValue(rs[2]) === '(3 4)' && lastValue(rs[3]) === '(3 7)',
            rs.map(show).join(' ; ')]],
  ['k', 'dynamic-wind, values, delay/force', [
     S`(define log '()) (define (anotar x) (set! log (cons x log)))
       (dynamic-wind (lambda () (anotar 'entra)) (lambda () (anotar 'cuerpo) 'ok) (lambda () (anotar 'sale))) (reverse log)`,
     S`(define log '()) (define (anotar x) (set! log (cons x log)))
       (call/cc (lambda (k) (dynamic-wind (lambda () (anotar 'entra)) (lambda () (k 'escape)) (lambda () (anotar 'sale))))) (reverse log)`,
     S`(define log '()) (define (anotar x) (set! log (cons x log)))
       (dynamic-wind (lambda () (anotar 'entra)) (lambda () (call/cc (lambda (k) (anotar 'cuerpo) 'ok))) (lambda () (anotar 'sale))) (reverse log)`,
     S`(call-with-values (lambda () (values 1 2)) +) (values 1 2) (values)
       (define p (delay (begin (display "calculando ") 42))) (force p) (force p)
       (define-values (a b) (values 1 2)) (list a b)`],
   (rs) => [values(rs[0]).join(' ') === 'ok (entra cuerpo sale)' && lastValue(rs[1]) === '(entra sale)'
            && values(rs[3]).join(' ') === '3 1 2 42 42 (1 2)' && output(rs[3]) === 'calculando ',
            rs.map(show).join(' ; '),
            // R7RS expects (entra cuerpo sale) for rs[2]; Hoot's call/cc
            // re-runs the winders when it captures a continuation.
            lastValue(rs[2]) === '(entra cuerpo sale)' ? 'PASS' : 'PARTIAL']],
  ['l', 'written forms', [
     S`(list 1 "a" #\b 'c 1.5 #t '()) ''a (cons 1 2) (vector 1 "x" #\y) car (lambda (x) x)
       (define (cuadrado x) (* x x)) cuadrado 'Hola (string #\a #\newline) #\space 1e21 (/ 1. 0.) (- (/ 0. 0.)) 100.0 (exact->inexact 2/3)
       (if #f #f) (display "hola") (write "hola") (newline)`],
   ([r]) => [values(r).slice(0, 4).join(' ') === '(1 "a" #\\b c 1.5 #t ()) (quote a) (1 . 2) #(1 "x" #\\y)', show(r)]],
  ['m', 'CPS / trampoline 10^6', [
     S`(define (cuenta-cps n k) (if (= n 0) (k 0) (cuenta-cps (- n 1) (lambda (v) (k (+ v 1)))))) (cuenta-cps 1000000 (lambda (v) v))`,
     S`(define (trampolin t) (if (procedure? t) (trampolin (t)) t))
       (define (par-t n) (if (= n 0) #t (lambda () (impar-t (- n 1)))))
       (define (impar-t n) (if (= n 0) #f (lambda () (par-t (- n 1)))))
       (trampolin (par-t 1000000))`],
   (rs) => [lastValue(rs[0]) === '1000000' && lastValue(rs[1]) === '#t',
            rs.map((r) => `${show(r)} [${r.ms.toFixed(0)} ms]`).join(' ; ')]],
];

const results = [];
const host = new Host();
const ready = await host.start();
console.log(`runner ready: worker spawn+load ${ready.spawnMs.toFixed(0)} ms (load_main ${ready.loadMs.toFixed(0)} ms)`);

for (const [id, title, snippets, verdict] of checks) {
  const rs = [];
  for (const src of snippets) rs.push(await host.run(src, id === 'd' ? 60000 : 20000));
  let [ok, note, status] = verdict(rs);
  note ??= rs.map(show).join(' ; ');
  const ms = rs.reduce((t, r) => t + r.ms, 0);
  results.push({ id, title, status: ok ? (status ?? 'PASS') : 'FAIL', ms, note });
}

// f. Infinite loop: stopped by terminating the worker, then the next run works.
{
  const r = await host.run(S`(let loop () (loop))`, 2000);
  const after = await host.run(S`(+ 1 2)`);
  results.push({ id: 'f', title: 'infinite loop + stop', status: r.timeout && lastValue(after) === '3' ? 'PASS' : 'FAIL',
                 ms: r.ms, note: `${show(r)}; next run: ${show(after)}` });
}

// n. Preloaded library.
{
  const h = new Host({ prelude });
  const rd = await h.start();
  const r1 = await h.run(S`(se 'hola '(mundo cruel)) (first 'hola) (bf 'hola) (last '(a b c)) (every first '(ab cd)) (keep number? '(1 a 2)) (accumulate + '(1 2 3)) (count 'casa) (item 2 '(a b c)) (appearances 'a '(a b a))
                         (verificar (+ 1 1) 2) (verificar (+ 1 1) 3) (define (first x) 'propia) (first '(1))`);
  const r2 = await h.run(S`(first '(1 2))`);
  results.push({ id: 'n', title: 'preloaded library', status: values(r1).slice(0, 10).join(' ') === '(hola mundo cruel) h ola c (a c) (1 2) 6 4 b 2' && lastValue(r2) === '1' ? 'PASS' : 'FAIL',
                 ms: r1.ms, note: `prelude load ${rd.preludeMs.toFixed(0)} ms (${rd.preludeItems.length} items${rd.preludeItems.filter(i => i.kind === 'error').map(i => ': ' + i.text).join('')}); ${show(r1)} ; after redefining first in a run, next run: ${show(r2)}` });
  await h.stop();
}

// Per-run overhead (fresh environment + read + eval of a trivial form).
{
  const times = [];
  for (let i = 0; i < 20; i++) times.push((await host.run('1')).ms);
  times.sort((a, b) => a - b);
  results.push({ id: '-', title: 'per-run overhead (median of 20)', status: 'INFO', ms: times[10], note: `min ${times[0].toFixed(1)} ms, max ${times.at(-1).toFixed(1)} ms` });
}
await host.stop();

results.sort((a, b) => a.id.localeCompare(b.id));
for (const r of results) {
  console.log(`${r.id}. [${r.status}] ${r.title} (${r.ms.toFixed(0)} ms)\n     ${r.note ?? ''}`);
}
