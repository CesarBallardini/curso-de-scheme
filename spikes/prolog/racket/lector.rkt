#lang racket/base
;;; lector.rkt -- #prolog{ ... } for Racket 9.0, two ways.
;;;
;;; 1. A readtable: `tabla-prolog` extends the current readtable with a
;;;    dispatch macro on #p, which calls the shared parser
;;;    (../prolog-sintaxis.scm) and gives (quote items).
;;;
;;;      (parameterize ([current-readtable tabla-prolog]) (read port))
;;;
;;; 2. A #lang reader: a file that starts with
;;;
;;;      #lang reader "lector.rkt"     (a path relative to that file)
;;;
;;;    is read as R5RS (case folded, as plt-r5rs reads) with the readtable
;;;    above, and becomes a module in Racket's r5rs language whose body is
;;;    version 1 (../prolog.scm, read the same way) followed by the file's
;;;    forms.  Version 1 runs unchanged; only the reading is Racket's.
;;;
;;; The dispatch procedure takes Guile's read-hash-extend arguments (the
;;; character and the port) plus Racket's source location, so the parser's
;;; entry point, lectura-de-prolog, is the same one Hoot calls.

(require racket/include racket/runtime-path)
(provide tabla-prolog (rename-out [leido read] [leido-como-sintaxis read-syntax]))

(include "../prolog-sintaxis.scm")

(define-runtime-path prolog-path "../prolog.scm")

(define macro-prolog
  (case-lambda
    [(caracter puerto) (lectura-de-prolog caracter puerto)]
    [(caracter puerto fuente linea columna posicion)
     (datum->syntax #f (lectura-de-prolog caracter puerto)
                    (list fuente linea columna posicion #f))]))

(define tabla-prolog
  (make-readtable (current-readtable) #\p 'dispatch-macro macro-prolog))

;; Every form of puerto, read as plt-r5rs reads (case folded), with #prolog.
(define (formas-leidas puerto)
  (parameterize ([current-readtable tabla-prolog]
                 [read-case-sensitive #f]
                 [read-accept-reader #f]
                 [read-accept-lang #f])
    (let leer ([formas '()])
      (define forma (read puerto))
      (if (eof-object? forma) (reverse formas) (leer (cons forma formas))))))

(define (modulo-r5rs puerto)
  `(module programa-prolog r5rs
     ,@(call-with-input-file prolog-path formas-leidas)
     ,@(formas-leidas puerto)))

(define (leido puerto) (modulo-r5rs puerto))

(define (leido-como-sintaxis fuente puerto)
  (datum->syntax #f (modulo-r5rs puerto)))
