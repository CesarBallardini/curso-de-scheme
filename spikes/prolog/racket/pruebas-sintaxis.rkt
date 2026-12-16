#lang racket/base
;;; The parser tests (../pruebas/sintaxis.scm) and the readtable alone,
;;; under racket/base: run with `racket racket/pruebas-sintaxis.rkt`.
(require racket/include racket/promise (only-in "lector.rkt" tabla-prolog))

(include "../prolog.scm")
(include "../prolog-sintaxis.scm")
(include "../ejemplos/v1/familia.scm")
(include "../ejemplos/v1/concatenar.scm")
(include "../pruebas/informe.scm")

(define (error-de-sintaxis? texto)
  (with-handlers ([exn:fail? (lambda (e) #t)])
    (programa-de-texto texto)
    #f))

(include "../pruebas/sintaxis.scm")

;; The readtable alone: #prolog{ ... } nested in a list, then a plain datum.
(define puerto
  (open-input-string "(define f #prolog{ p(X) :- q(X, _). ?- p(A). }) (fin)"))
(informe
 (parameterize ([current-readtable tabla-prolog])
   (list (list "tabla de lectura: #prolog anidado"
               (read puerto)
               '(define f (quote (((p ?x) (q ?x ?_)) (?- (p ?a))))))
         (list "tabla de lectura: lo que sigue" (read puerto) '(fin)))))
