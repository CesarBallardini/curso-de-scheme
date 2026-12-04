; fuentes: HtDP2e-ej-151, HtDP2e-ej-150, 6090-HW2-3, 6090-HW3, TLS-suma, TLS-resta, TLS-producto, CA-2.5
;;; propuesto
; Con solo estas dos operaciones y zero?, definir la suma, la resta y el
; producto de enteros no negativos. No usar +, - ni * en las partes A a C
; (sí en sucesor y predecesor).
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

; A. (suma-por-sucesor 3 4) ; ⇒ 7
(define (suma-por-sucesor a b)
  ...)
; B. (resta-por-predecesor 9 4) ; ⇒ 5 (con a ≥ b)
(define (resta-por-predecesor a b)
  ...)
; C. (producto-por-sumas 3 4) ; ⇒ 12, con suma-por-sucesor
(define (producto-por-sumas a b)
  ...)
; D. El producto también para un b negativo; aquí sí vale usar -.
; (producto-entero 3 -4) ; ⇒ -12
(define (producto-entero a b)
  ...)
;;; solucion
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (resta-por-predecesor a b)
  (if (zero? b)
      a
      (predecesor (resta-por-predecesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))
(define (producto-entero a b)
  (cond ((< a 0) (- (producto-entero (- a) b)))
        ((< b 0) (- (producto-por-sumas a (- b))))
        (else (producto-por-sumas a b))))
;;; pruebas
(probar "A: (suma-por-sucesor 3 4)" (suma-por-sucesor 3 4) 7)
(probar "A: (suma-por-sucesor 0 0)" (suma-por-sucesor 0 0) 0)
(probar "A: (suma-por-sucesor 5 0)" (suma-por-sucesor 5 0) 5)
(probar "A: (suma-por-sucesor 0 6)" (suma-por-sucesor 0 6) 6)
(probar "B: (resta-por-predecesor 9 4)" (resta-por-predecesor 9 4) 5)
(probar "B: (resta-por-predecesor 7 7)" (resta-por-predecesor 7 7) 0)
(probar "B: (resta-por-predecesor 5 0)" (resta-por-predecesor 5 0) 5)
(probar "C: (producto-por-sumas 3 4)" (producto-por-sumas 3 4) 12)
(probar "C: (producto-por-sumas 6 0)" (producto-por-sumas 6 0) 0)
(probar "C: (producto-por-sumas 0 6)" (producto-por-sumas 0 6) 0)
(probar "C: (producto-por-sumas 1 9)" (producto-por-sumas 1 9) 9)
(probar "D: (producto-entero 3 -4)" (producto-entero 3 -4) -12)
(probar "D: (producto-entero -3 -4)" (producto-entero -3 -4) 12)
(probar "D: (producto-entero -3 4)" (producto-entero -3 4) -12)
