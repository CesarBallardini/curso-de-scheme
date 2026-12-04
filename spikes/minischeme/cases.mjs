// cases.mjs -- the checklist snippets, shared by checklist.mjs (browser) and tools/node-cases.mjs.
export function makeCases(LIB) {
  return [
  ['a', 'factorial bignum', `(define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))\n(fact 30)`],
  ['b', 'rationals / floats', `(/ 1 3)\n(sqrt 2)\n(exact->inexact 1/3)\n(+ 1/2 1/3)\n(sqrt -4)`],
  ['c', 'named-let tail loop 1e6', `(let loop ((i 0)) (if (= i 1000000) 'listo (loop (+ i 1))))`],
  ['d1', 'deep recursion 1e5', `(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1)))))\n(suma 100000)`],
  ['d2', 'deep recursion 1e6', `(define (suma n) (if (= n 0) 0 (+ n (suma (- n 1)))))\n(suma 1000000)`],
  ['e1', 'unbound variable', `(+ 1 x)`],
  ['e2', "car of '()", `(car '())`],
  ['e3', 'vector-ref out of range', `(vector-ref (vector 1 2) 5)`],
  ['e4', 'wrong arity', `(define (f x) x)\n(f 1 2)`],
  ['e5', 'unbalanced paren', `(define (f x) (+ x 1)\n(f 2)`],
  ['e6', 'recovers after error', `(+ 1 2)`],
  ['h1', 'define-syntax/syntax-rules', `(define-syntax swap! (syntax-rules () ((_ a b) (let ((tmp a)) (set! a b) (set! b tmp)))))\n(define p 1)\n(define q 2)\n(swap! p q)\n(list p q)`],
  ['h2', 'named let / letrec / case / do', `(let loop ((i 0) (acc '())) (if (= i 3) (reverse acc) (loop (+ i 1) (cons i acc))))\n(letrec ((ev? (lambda (n) (if (= n 0) #t (od? (- n 1))))) (od? (lambda (n) (if (= n 0) #f (ev? (- n 1)))))) (ev? 100))\n(case 3 ((1 2) 'chico) ((3 4) 'medio) (else 'grande))\n(do ((i 0 (+ i 1)) (s 0 (+ s i))) ((= i 5) s))`],
  ['h3', 'quasiquote', '(define x 5)\n`(a ,x ,@(list 1 2) b)'],
  ['i1', 'set!', `(define x 1)\n(set! x 2)\nx`],
  ['i2', 'set-car!/set-cdr!', `(define p (list 1 2))\n(set-car! p 10)\n(set-cdr! p '(20))\np`],
  ['i3', 'vector-set!', `(define v (vector 1 2 3))\n(vector-set! v 0 'x)\nv`],
  ['i4', 'string-set! (make-string)', `(define s (make-string 3 #\\a))\n(string-set! s 1 #\\b)\ns`],
  ['i5', 'string-set! (literal copy)', `(define s (string-copy "hola"))\n(string-set! s 0 #\\H)\ns`],
  ['j1', 'call/cc escape', `(call/cc (lambda (k) (+ 1 (k 42))))\n(define (find-first p l) (call/cc (lambda (ret) (for-each (lambda (x) (if (p x) (ret x))) l) #f)))\n(find-first even? '(1 3 4 5))`],
  ['j2', 'call/cc re-entry', `(define k #f)\n(define n 0)\n(define r (+ 100 (call/cc (lambda (c) (set! k c) 1))))\n(set! n (+ n 1))\n(if (< n 3) (k n) (list r n))`],
  ['j2b', 're-entry in one expression', `(let ((k #f) (n 0)) (let ((v (call/cc (lambda (c) (set! k c) 0)))) (set! n (+ n 1)) (if (< n 3) (k (+ v 10)) (list v n))))`],
  ['j3', 'amb via call/cc', `(define fail-stack '())
(define (fail) (if (null? fail-stack) (error "no more choices") (let ((k (car fail-stack))) (set! fail-stack (cdr fail-stack)) (k 'retry))))
(define (amb choices) (call/cc (lambda (k) (for-each (lambda (c) (call/cc (lambda (fk) (set! fail-stack (cons fk fail-stack)) (k c)))) choices) (fail))))
(define (range a b) (if (> a b) '() (cons a (range (+ a 1) b))))
(let* ((x (amb (range 1 10))) (y (amb (range 1 10)))) (if (and (= (+ x y) 10) (= (* x y) 21)) (list x y) (fail)))`],
  ['j3b', 'amb without error primitive', `(define fail-stack '())
(define (fail) (let ((k (car fail-stack))) (set! fail-stack (cdr fail-stack)) (k 'retry)))
(define (amb choices) (call/cc (lambda (k) (for-each (lambda (c) (call/cc (lambda (fk) (set! fail-stack (cons fk fail-stack)) (k c)))) choices) (fail))))
(define (range a b) (if (> a b) '() (cons a (range (+ a 1) b))))
(let* ((x (amb (range 1 10))) (y (amb (range 1 10)))) (if (and (= (+ x y) 10) (= (* x y) 21)) (list x y) (fail)))`],
  ['j3c', 'amb via call/cc, explicit recursion (no for-each)', `(define fail-stack '())
(define (fail) (let ((k (car fail-stack))) (set! fail-stack (cdr fail-stack)) (k 'retry)))
(define (amb choices) (call/cc (lambda (k) (let loop ((cs choices)) (if (null? cs) (fail) (begin (call/cc (lambda (fk) (set! fail-stack (cons fk fail-stack)) (k (car cs)))) (loop (cdr cs))))))))
(define (range a b) (if (> a b) '() (cons a (range (+ a 1) b))))
(let* ((x (amb (range 1 10))) (y (amb (range 1 10)))) (if (and (= (+ x y) 10) (= (* x y) 21)) (list x y) (fail)))`],
  ['j4', 're-entry into a for-each callback', `(define k #f)
(define n 0)
(let ((r (call/cc (lambda (ret) (for-each (lambda (x) (call/cc (lambda (c) (if (= x 2) (set! k c)))) (set! n (+ n x))) '(1 2 3)) (ret n))))) (if (< n 10) (k #f) (list r n)))`],
  ['k1', 'dynamic-wind', `(define log '())\n(define (note x) (set! log (cons x log)))\n(call/cc (lambda (k) (dynamic-wind (lambda () (note 'in)) (lambda () (k 'escaped)) (lambda () (note 'out)))))\n(reverse log)`],
  ['k2', 'values / call-with-values', `(call-with-values (lambda () (values 1 2 3)) list)\n(values 1 2)`],
  ['k3', 'delay / force', `(define p (delay (begin (display "calculando ") 42)))\n(force p)\n(force p)`],
  ['l', 'written forms', `(list 1 "a" #\\b 'c 1.5 #t '())\n''a\n(cons 1 2)\n(vector 1 "x" #\\y)\ncar\n(lambda (x) x)\n(define (f) 1)\nf\n(display "hola")\n(if #f #f)`],
  ['m1', 'trampoline / CPS 1e5 (1e6 = OOM in Node)', `(define (count-cps n k) (if (= n 0) (k 0) (lambda () (count-cps (- n 1) (lambda (v) (lambda () (k (+ v 1))))))))
(define (trampoline r) (if (procedure? r) (trampoline (r)) r))
(trampoline (count-cps 100000 (lambda (v) v)))`],
  ['m2', 'trampoline, constant space, 1e6', `(define (count n acc) (if (= n 0) acc (lambda () (count (- n 1) (+ acc 1)))))
(define (trampoline r) (if (procedure? r) (trampoline (r)) r))
(trampoline (count 1000000 0))`],
  ['n', 'preload library + user code', `(first '(hola mundo))\n(butfirst 'hola)\n(sentence 'a '(b c))\n(verificar (+ 1 2) 3)`, LIB],
  ['x1', 'error primitive', `(error "algo salio mal" 42)`],
  ['x2', 'string ops (accents)', `(string-append "año" " " "canción")\n(string-length "ñandú")\n(string-upcase "hola")`],
  ['x3', 'assoc / apply / map multi-list', `(assoc 2 '((1 . uno) (2 . dos)))\n(apply + 1 2 '(3 4))\n(map + '(1 2) '(10 20))`],
  ];
}
