;;; prelude.scm -- the course library, available in every Scheme block.
;;;
;;; Loaded once per runner instance with loadPrelude(); every fresh
;;; environment imports the names listed in *exports* at the end.  It is not
;;; student code: it may use syntax-rules, display and guard internally, and
;;; the purity and R5RS checks do not read it.
;;;
;;; Public names (documented for authors in README.md):
;;;
;;;   (probar descripcion obtenido esperado)
;;;       Passes when (equal? obtenido esperado).
;;;   (probar-aprox descripcion obtenido esperado tolerancia)
;;;       Passes when |obtenido - esperado| <= tolerancia.
;;;   (probar-error descripcion expresion)
;;;       Passes when evaluating expresion raises an error.
;;;   (sort lista menor?)
;;;       A new list with the elements of lista in order; stable merge sort.
;;;   (aleatorio semilla n)
;;;       A pure pseudo-random generator: returns (valor . nueva-semilla), with
;;;       valor an exact integer in [0, n).  The same semilla always gives the
;;;       same pair; pass nueva-semilla to the next call.
;;;   (error mensaje irritante ...)
;;;       Not defined here: Hoot provides it (SRFI 23); listed so that the R5RS
;;;       check accepts it.
;;;
;;; The probar forms are syntax, so their expressions are evaluated inside a
;;; handler: an error in one test is reported as that test failing and the
;;; following tests still run.  Each test writes one record to the output
;;; port, which the page and the tools parse (src/core/results/test-record.ts):
;;;
;;;   U+001C status U+001F descripcion U+001F obtenido U+001F esperado U+001D
;;;
;;; status is "+" (passed) or "-" (failed); obtenido is the written value or
;;; "error: <message>"; esperado is the written expected value (or a short
;;; description of what was expected).

(define (%texto-escrito x)
  (let ((p (open-output-string)))
    (write x p)
    (get-output-string p)))

(define (%registrar paso? descripcion obtenido esperado)
  (display (string (integer->char 28)))
  (display (if paso? "+" "-"))
  (display (string (integer->char 31)))
  (display descripcion)
  (display (string (integer->char 31)))
  (display obtenido)
  (display (string (integer->char 31)))
  (display esperado)
  (display (string (integer->char 29))))

;; Calls (exito valor) with the value of (thunk), or (fallo mensaje) when the
;; thunk raises.
(define (%evaluar thunk exito fallo)
  ((guard (condicion
           (#t (lambda () (fallo (mensaje-de-error condicion)))))
     (let ((valor (thunk)))
       (lambda () (exito valor))))))

(define (%probar descripcion obtenido-thunk esperado comparar texto-esperado)
  (%evaluar obtenido-thunk
            (lambda (obtenido)
              (%registrar (comparar obtenido esperado) descripcion
                          (%texto-escrito obtenido) texto-esperado))
            (lambda (mensaje)
              (%registrar #f descripcion (string-append "error: " mensaje)
                          texto-esperado))))

(define-syntax probar
  (syntax-rules ()
    ((_ descripcion obtenido esperado)
     (let ((e esperado))
       (%probar descripcion (lambda () obtenido) e equal? (%texto-escrito e))))))

(define-syntax probar-aprox
  (syntax-rules ()
    ((_ descripcion obtenido esperado tolerancia)
     (let ((e esperado) (t tolerancia))
       (%probar descripcion (lambda () obtenido) e
                (lambda (o e) (and (number? o) (<= (abs (- o e)) t)))
                (string-append (%texto-escrito e) " ± " (%texto-escrito t)))))))

(define-syntax probar-error
  (syntax-rules ()
    ((_ descripcion expresion)
     (%evaluar (lambda () expresion)
               (lambda (valor)
                 (%registrar #f descripcion (%texto-escrito valor) "un error"))
               (lambda (mensaje)
                 (%registrar #t descripcion (string-append "error: " mensaje)
                             "un error"))))))

;;; sort -- stable merge sort.

(define (%mezclar a b menor?)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a)) (cons (car b) (%mezclar a (cdr b) menor?)))
        (else (cons (car a) (%mezclar (cdr a) b menor?)))))

;; The first n elements of lista.
(define (%primeros lista n)
  (if (= n 0)
      '()
      (cons (car lista) (%primeros (cdr lista) (- n 1)))))

;; Splits lista into its first and second halves, in order: equal elements
;; of the first half then stay ahead of those of the second, which keeps the
;; sort stable (splitting by alternate positions would not).
(define (%partir lista)
  (let ((mitad (quotient (length lista) 2)))
    (cons (%primeros lista mitad) (list-tail lista mitad))))

(define (sort lista menor?)
  (if (or (null? lista) (null? (cdr lista)))
      lista
      (let ((mitades (%partir lista)))
        (%mezclar (sort (car mitades) menor?)
                  (sort (cdr mitades) menor?)
                  menor?))))

;;; aleatorio -- Park and Miller's minimal standard generator,
;;; semilla' = 16807 * semilla mod (2^31 - 1), on exact integers.

(define %modulo-aleatorio 2147483647)

(define (%normalizar-semilla semilla)
  (+ 1 (modulo (if (exact? semilla) semilla (exact (round semilla)))
               (- %modulo-aleatorio 1))))

(define (aleatorio semilla n)
  (let ((siguiente (modulo (* 16807 (%normalizar-semilla semilla))
                           %modulo-aleatorio)))
    (cons (modulo siguiente n) siguiente)))

;; Only the public names: the macros reach their % helpers hygienically.
(define *exports* '(probar probar-aprox probar-error sort aleatorio))
