// Regression test for the pinned Hoot build: the checklist the runtime spike
// ran (spikes/hoot/checklist.mjs), against docs/public/hoot/runner.wasm.
// Rerun it on any Hoot upgrade (make unit-hoot). Check "n" of the spike
// exercised the spike's own prelude; course-library.hoot.test.ts replaces it.

import { afterAll, describe, expect, it } from "vitest";
import { createHootNodeEvaluator } from "../../src/adapters/hoot-node/evaluator.ts";
import type { Evaluation } from "../../src/core/results/evaluation.ts";

const scheme = createHootNodeEvaluator({ defaultTimeoutMs: 60_000 });
afterAll(() => scheme.close());

interface Run {
  readonly values: readonly string[];
  readonly output: string;
  readonly error: string | null;
  readonly status: Evaluation["status"];
}

async function run(source: string, timeoutMs?: number): Promise<Run> {
  const evaluation = await scheme.evaluate(source, timeoutMs === undefined ? {} : { timeoutMs });
  if (evaluation.status === "interrupted") return { values: [], output: "", error: null, status: evaluation.status };
  return {
    values: evaluation.forms.flatMap((f) => f.values),
    output: evaluation.forms.map((f) => f.output).join("") + (evaluation.status === "error" ? evaluation.output : ""),
    error: evaluation.status === "error" ? evaluation.message : null,
    status: evaluation.status,
  };
}

const last = async (source: string): Promise<string | undefined> => (await run(source)).values.at(-1);
const S = String.raw;

describe("the pinned runner.wasm", () => {
  it("a. computes with bignums", async () => {
    expect(await last(S`(define (fact n) (if (= n 0) 1 (* n (fact (- n 1))))) (fact 30)`)).toBe(
      "265252859812191058636308480000000",
    );
  });

  it("b. has rationals and floats", async () => {
    const { values } = await run(S`(/ 1 3) (sqrt 2) (exact->inexact 1/3) (/ 6 4) (expt 2 100)`);
    expect(values).toEqual([
      "1/3",
      "1.4142135623730951",
      "0.3333333333333333",
      "3/2",
      "1267650600228229401496703205376",
    ]);
  });

  it("c. runs tail calls in constant space (10^6 steps)", async () => {
    expect(await last(S`(let loop ((i 0)) (if (< i 1000000) (loop (+ i 1)) i))`)).toBe("1000000");
    expect(await last(S`(define (cuenta i) (if (= i 0) 'listo (cuenta (- i 1)))) (cuenta 1000000)`)).toBe("listo");
    expect(
      await last(
        S`(define (par? n) (if (= n 0) #t (impar? (- n 1)))) (define (impar? n) (if (= n 0) #f (par? (- n 1)))) (par? 1000001)`,
      ),
    ).toBe("#f");
  });

  it("d. runs deep non-tail recursion", async () => {
    const suma = S`(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1))))) `;
    expect(await last(`${suma}(suma 100000)`)).toBe("5000050000");
    expect(await last(`${suma}(suma 1000000)`)).toBe("500000500000");
  });

  it("e. reports errors in Spanish and recovers", async () => {
    const first = await run(S`(+ 1 2) indefinida (+ 3 4)`);
    expect(first.values).toEqual(["3"]);
    expect(first.error).toBe("variable no definida: indefinida");
    for (const source of [
      S`(car '())`,
      S`(vector-ref (vector 1 2) 5)`,
      S`(define (f x) x) (f 1 2)`,
      S`(+ 1 2`,
      S`(+ 1 'a)`,
      S`(error "algo salió mal:" 42)`,
      S`(raise 'ups)`,
      S`(1 2 3)`,
      S`(+ 1 2) )`,
      S`(let ((x)) x)`,
    ]) {
      expect((await run(source)).error, source).not.toBeNull();
    }
    expect(await last(S`(+ 10 20)`)).toBe("30");
  });

  it("f. stops an infinite loop and works again", async () => {
    expect((await run(S`(let loop () (loop))`, 2000)).status).toBe("interrupted");
    expect(await last(S`(+ 1 2)`)).toBe("3");
  });

  it("g. gives every run a fresh environment", async () => {
    expect(await last(S`(define secreto 42) secreto`)).toBe("42");
    expect((await run(S`secreto`)).error).toBe("variable no definida: secreto");
    expect(await last(S`(define secreto 1) (define secreto 2) secreto`)).toBe("2");
    expect(await last(S`(define (list . xs) 'mia) (list 1 2)`)).toBe("mia");
    expect(await last(S`(list 1 2)`)).toBe("(1 2)");
  });

  it("h. has hygienic macros and the special forms", async () => {
    const { values } = await run(S`
      (define-syntax swap! (syntax-rules () ((_ a b) (let ((tmp a)) (set! a b) (set! b tmp)))))
      (define p 1) (define q 2) (swap! p q) (list p q)
      (define tmp 5) (define otro 6) (swap! tmp otro) (list tmp otro)
      (define-syntax my-if (syntax-rules () ((_ c t e) (cond (c t) (else e)))))
      (my-if #t 'si (car '()))
      (let loop ((i 0) (acc '())) (if (= i 3) (reverse acc) (loop (+ i 1) (cons i acc))))
      (letrec ((par? (lambda (n) (if (= n 0) #t (impar? (- n 1))))) (impar? (lambda (n) (if (= n 0) #f (par? (- n 1)))))) (par? 10))
      (case (* 2 3) ((2 3 5 7) 'primo) ((1 4 6 8 9) 'compuesto) (else 'otro))
      (do ((i 0 (+ i 1)) (acc '() (cons i acc))) ((= i 5) acc))
      ${"`"}(1 ,(+ 1 1) ,@(list 3 4))
      ${"`"}#(1 ,(+ 1 1))
      (define-syntax mientras (syntax-rules () ((_ c cuerpo ...) (let lazo () (when c cuerpo ... (lazo))))))
      (define i 0) (mientras (< i 3) (set! i (+ i 1))) i`);
    expect(values.join(" ")).toBe("(2 1) (6 5) si (0 1 2) #t compuesto (4 3 2 1 0) (1 2 3 4) #(1 2) 3");
  });

  it("i. mutates pairs, vectors, strings and variables (set! under eval is patched)", async () => {
    const { values } = await run(S`
      (define l (list 1 2 3)) (set-car! l 10) (set-cdr! (cddr l) '(4)) l
      (define v (make-vector 3 0)) (vector-set! v 0 'a) v
      (define s (make-string 3 #\a)) (string-set! s 1 #\b) s
      (define s2 (string-copy "hola")) (string-set! s2 0 #\H) s2
      (define n 0) (set! n (+ n 1)) n`);
    expect(values.join(" ")).toBe('(10 2 3 4) #(a 0 0) "aba" "Hola" 1');
  });

  it("j. has first-class, re-entrant continuations", async () => {
    expect(
      await last(
        S`(call/cc (lambda (salir) (for-each (lambda (x) (if (negative? x) (salir x))) '(1 2 -3 4)) 'ninguno))`,
      ),
    ).toBe("-3");
    expect((await run(S`(define r #f) (+ 1 (call/cc (lambda (k) (set! r k) 1))) (r 5) (r 10)`)).values).toEqual([
      "2",
      "6",
      "11",
    ]);
    expect(
      await last(S`
        (define pila '())
        (define (fallar) (if (null? pila) (error "no hay más alternativas")
                             (let ((k (car pila))) (set! pila (cdr pila)) (k #f))))
        (define (amb opciones)
          (call/cc (lambda (volver)
            (for-each (lambda (op) (call/cc (lambda (sig) (set! pila (cons sig pila)) (volver op)))) opciones)
            (fallar))))
        (define (exigir c) (if (not c) (fallar)))
        (define (rango a b) (if (> a b) '() (cons a (rango (+ a 1) b))))
        (let* ((x (amb (rango 1 10))) (y (amb (rango 1 10))))
          (exigir (= (+ x y) 10)) (exigir (= (* x y) 21)) (list x y))`),
    ).toBe("(3 7)");
  });

  it("k. has dynamic-wind, multiple values and delay/force", async () => {
    const log = S`(define log '()) (define (anotar x) (set! log (cons x log))) `;
    expect(
      (
        await run(
          `${log}(dynamic-wind (lambda () (anotar 'entra)) (lambda () (anotar 'cuerpo) 'ok) (lambda () (anotar 'sale))) (reverse log)`,
        )
      ).values,
    ).toEqual(["ok", "(entra cuerpo sale)"]);
    expect(
      await last(
        `${log}(call/cc (lambda (k) (dynamic-wind (lambda () (anotar 'entra)) (lambda () (k 'escape)) (lambda () (anotar 'sale))))) (reverse log)`,
      ),
    ).toBe("(entra sale)");
    const result = await run(S`(call-with-values (lambda () (values 1 2)) +) (values 1 2) (values)
      (define p (delay (begin (display "calculando ") 42))) (force p) (force p)`);
    expect(result.values).toEqual(["3", "1", "2", "42", "42"]);
    expect(result.output).toBe("calculando ");
  });

  it("l. writes values the way the REPL prints them", async () => {
    const { values } = await run(S`(list 1 "a" #\b 'c 1.5 #t '()) ''a (cons 1 2) (vector 1 "x" #\y)`);
    expect(values).toEqual(['(1 "a" #\\b c 1.5 #t ())', "(quote a)", "(1 . 2)", '#(1 "x" #\\y)']);
  });

  it("n. writes flonums of any magnitude (hoot/write.scm is patched)", async () => {
    const floats = ["12.5", "-12.5", "100.25", "-0.75", "99.99", "1234.5678", "12.566370614359172", "1e21", "1.5e-7"];
    const { values, error } = await run(`${floats.join(" ")} (number->string 31.25) (* 2 6.25)`);
    expect(error).toBeNull();
    expect(values).toEqual([...floats.slice(0, 7), "1.0e21", "1.5e-7", '"31.25"', "12.5"]);
  });

  it("o. rounds ties to even and keeps exact numbers exact (hoot/numbers.scm is patched)", async () => {
    const cases =
      "(round 0.5) (round 1.5) (round 2.5) (round -2.5) (round 2.6) (round -0.4) (round 5/2) (round 7/2) (round -7/2) (round 7/3) (round 4)";
    const { values, error } = await run(cases);
    expect(error).toBeNull();
    expect(values).toEqual(["0.0", "2.0", "2.0", "-2.0", "3.0", "-0.0", "2", "4", "-4", "2", "4"]);
  });

  it("p. writes non-real numbers with a sign between the parts (hoot/write.scm is patched)", async () => {
    const { values, error } = await run(
      "(make-rectangular 1 2) (make-rectangular 2 -1) (* 2+3i 1-i) (number->string (make-rectangular 0.5 -0.25))",
    );
    expect(error).toBeNull();
    expect(values).toEqual(["1.0+2.0i", "2.0-1.0i", "5.0+1.0i", '"0.5-0.25i"']);
  });

  it("q. answers rational? #f for a non-real number (hoot/numbers.scm is patched)", async () => {
    const { values, error } = await run(
      "(rational? (make-rectangular 2 3)) (rational? 1.5) (rational? 1/2) (rational? +inf.0)",
    );
    expect(error).toBeNull();
    expect(values).toEqual(["#f", "#t", "#t", "#f"]);
  });

  it("r. rejects a single non-number argument of + and * (hoot/numbers.scm is patched)", async () => {
    for (const op of ["+", "*"]) {
      for (const arg of ["'(7 9)", "'a", '"x"', "#t"]) {
        expect((await run(`(${op} ${arg})`)).error, `(${op} ${arg})`).toBe(
          `${op}: argumento de tipo incorrecto (se esperaba number): ${arg.replace(/^'/, "")}`,
        );
      }
    }
    expect((await run(S`(apply + (list 'a))`)).error).toBe("+: argumento de tipo incorrecto (se esperaba number): a");
    expect((await run(S`(let ((f *)) (f 'b))`)).error).toBe("*: argumento de tipo incorrecto (se esperaba number): b");
  });

  it("s. keeps + and * of no argument or one number unchanged", async () => {
    const { values, error } = await run("(+ 5) (* 2.5) (+) (*) (+ 1/2) (* 1+2i) (apply + (list 7))");
    expect(error).toBeNull();
    expect(values).toEqual(["5", "2.5", "0", "1", "1/2", "1.0+2.0i", "7"]);
  });

  it("t. rejects a variable read before its definition ran (hoot/primitive-eval.scm is patched)", async () => {
    for (const [source, error] of [
      [S`(define lista (cons 1 lista))`, "variable no definida: lista"],
      [S`(define x x)`, "variable no definida: x"],
      [S`(define a b) (define b 2)`, "variable no definida: b"],
      [S`(define (f) (define y (+ y 1)) y) (f)`, "variable no inicializada: y"],
      [S`(let () (define y (cons 1 y)) y)`, "variable no inicializada: y"],
      [S`(letrec ((x (cons 1 x))) x)`, "variable no inicializada: x"],
      [S`(letrec ((a b) (b 1)) a)`, "variable no inicializada: b"],
      [S`(letrec* ((a b) (b 1)) a)`, "variable no inicializada: b"],
      [S`(letrec ((f (lambda () x)) (x (f))) x)`, "variable no inicializada: x"],
    ] as const) {
      expect((await run(source)).error, source).toBe(error);
    }
  });

  it("u. keeps forward references that run after the definitions", async () => {
    const { values, error } = await run(S`
      (define (par? n) (if (= n 0) #t (impar? (- n 1))))
      (define (impar? n) (if (= n 0) #f (par? (- n 1))))
      (par? 10)
      (define k (lambda () z)) (define z 5) (k)
      (define (f) (define (p) (q)) (define (q) 'ok) (p)) (f)
      (define (cuadruple n) (define doble (* 2 n)) (define c (* 2 doble)) c) (cuadruple 5)
      (letrec ((g (lambda () y)) (y 7)) (g))
      (define n 1) (define n (+ n 1)) n
      (define v #f) v
      (define s (cons 1 (delay s))) (car (force (cdr s)))`);
    expect(error).toBeNull();
    expect(values).toEqual(["#t", "5", "ok", "20", "7", "2", "#f", "1"]);
  });

  it("v. reads back every flonum it writes (hoot/numbers.scm and hoot/read.scm are patched)", async () => {
    // [literal, how it is written]: the reader and string->number must give the same flonum.
    const literals = [
      ["1.9999999999999998", "1.9999999999999998"],
      ["-1.9999999999999998", "-1.9999999999999998"],
      ["0.1", "0.1"],
      ["0.30000000000000004", "0.30000000000000004"],
      ["1e23", "1.0e23"],
      ["2.2250738585072014e-308", "2.2250738585072014e-308"],
      ["5e-324", "5.0e-324"],
      ["1.7976931348623157e308", "1.7976931348623157e308"],
      ["123456789012345678.9", "123456789012345680.0"],
      ["-0.0", "-0.0"],
      ["1e-7", "1.0e-7"],
      ["6.02214076e23", "6.02214076e23"],
      ["1.4142135623730951", "1.4142135623730951"],
      ["0.3333333333333333", "0.3333333333333333"],
      ["1.2100000000000002", "1.2100000000000002"],
      ["1e400", "+inf.0"],
      ["-1e400", "-inf.0"],
    ] as const;
    for (const [literal, written] of literals) {
      const { values, error } = await run(
        `(define x ${literal}) x (string->number "${literal}") (eqv? x (string->number (number->string x)))`,
      );
      expect(error, literal).toBeNull();
      expect(values, literal).toEqual([written, written, "#t"]);
    }
    const { values, error } = await run(S`
      (define (distancia p q)
        (sqrt (+ (square (- (car q) (car p))) (square (- (cdr q) (cdr p))))))
      (define calculados (list (sqrt 2) (/ 1. 3) (* 1.1 1.1) (distancia '(0 . 0) (cons 1 (sqrt 3)))))
      calculados
      (map (lambda (x) (eqv? x (string->number (number->string x)))) calculados)
      (equal? calculados (list 1.4142135623730951 0.3333333333333333 1.2100000000000002 1.9999999999999998))`);
    expect(error).toBeNull();
    expect(values).toEqual([
      "(1.4142135623730951 0.3333333333333333 1.2100000000000002 1.9999999999999998)",
      "(#t #t #t #t)",
      "#t",
    ]);
  });

  it("w. converts an exact rational to the closest flonum (hoot/numbers.scm is patched)", async () => {
    const { values, error } = await run(S`
      (exact->inexact (* 1000 (expt 101/100 69)))
      (exact->inexact 19999999999999998/10000000000000000)
      (exact->inexact (/ 5 (expt 10 324)))
      (exact->inexact (- (/ 22250738585072014 (expt 10 324))))
      (exact->inexact (/ (+ (expt 10 400) 1) (expt 10 399)))
      (exact->inexact (/ (expt 2 1024) 3))
      (exact->inexact (/ (expt 10 400) 3))
      (exact->inexact (/ -1 (expt 10 400)))
      (exact->inexact 9007199254740993/2)
      (exact->inexact 9007199254740995/2)
      (inexact 1/3)
      (exact->inexact -7/2)`);
    expect(error).toBeNull();
    expect(values).toEqual([
      "1986.8944241538452",
      "1.9999999999999998",
      "5.0e-324",
      "-2.2250738585072014e-308",
      "10.0",
      "5.992310449541053e307",
      "+inf.0",
      "-0.0",
      "4503599627370496.0",
      "4503599627370498.0",
      "0.3333333333333333",
      "-3.5",
    ]);
  });

  it("x. writes powers of two at their value (hoot/write.scm is patched)", async () => {
    const { values, error } = await run(S`
      (exact->inexact (expt 2 52)) (exact->inexact (expt 2 53)) (* 1.0 (expt 2 60))
      (exact->inexact (expt 2 100)) (* 1.0 (expt 2 70)) (* -1.0 (expt 2 53))
      (let lp ((k 0) (x 1.0))
        (cond ((> k 1023) #t) ((eqv? x (string->number (number->string x))) (lp (+ k 1) (* 2 x))) (else k)))
      (let lp ((k 0) (x 1.0))
        (cond ((= x 0) k) ((eqv? x (string->number (number->string x))) (lp (+ k 1) (/ x 2))) (else (- k))))`);
    expect(error).toBeNull();
    expect(values).toEqual([
      "4503599627370496.0",
      "9007199254740992.0",
      "1152921504606847000.0",
      "1.2676506002282294e30",
      "1.1805916207174113e21",
      "-9007199254740992.0",
      "#t",
      "1075",
    ]);
  });

  it("y. gives gcd with a zero argument the magnitude of the other (hoot/numbers.scm is patched)", async () => {
    const { values, error } = await run(
      "(gcd 9 0) (gcd 0 9) (gcd 12 0) (gcd -9 0) (gcd 0 0) (gcd) (gcd -7) (gcd 0 4.0) (gcd 9.0 0) (gcd 12 18 0) (gcd 12 18)",
    );
    expect(error).toBeNull();
    expect(values).toEqual(["9", "9", "12", "9", "0", "0", "7", "4.0", "9.0", "6", "6"]);
    expect((await run("(gcd 0 'a)")).error).toBe("gcd: argumento de tipo incorrecto (se esperaba integer?): a");
  });

  it("z. gives lcm with a zero argument 0 (hoot/numbers.scm is patched)", async () => {
    const { values, error } = await run(
      "(lcm 0 5) (lcm 5 0) (lcm 0 0) (lcm) (lcm -7) (lcm 0 5.0) (lcm -4 6) (lcm 4 6 0)",
    );
    expect(error).toBeNull();
    expect(values).toEqual(["0", "0", "0", "1", "7", "0.0", "12", "0"]);
  });

  it("m. runs CPS and a trampoline for 10^6 steps", async () => {
    expect(
      await last(
        S`(define (cuenta-cps n k) (if (= n 0) (k 0) (cuenta-cps (- n 1) (lambda (v) (k (+ v 1)))))) (cuenta-cps 1000000 (lambda (v) v))`,
      ),
    ).toBe("1000000");
    expect(
      await last(S`(define (trampolin t) (if (procedure? t) (trampolin (t)) t))
        (define (par-t n) (if (= n 0) #t (lambda () (impar-t (- n 1)))))
        (define (impar-t n) (if (= n 0) #f (lambda () (par-t (- n 1)))))
        (trampolin (par-t 1000000))`),
    ).toBe("#t");
  });
});
