; fuentes: FRBA08-G3-1.13, 6090-HW2-3
;;; propuesto
; Sin even?, odd?, remainder, quotient ni modulo.
; A. par-por-restas? resta 2 hasta llegar a 0 o a 1, para un natural.
; (par-por-restas? 10) ; ⇒ #t
(define (par-por-restas? n)
  ...)
; B. par-con-acumulador? resta 1 y lleva en un acumulador si lo restado
; hasta ahora es par o impar, con un letrec.
(define (par-con-acumulador? n)
  ...)
; C. par-entero? acepta también un entero negativo.
; (par-entero? -7) ; ⇒ #f
(define (par-entero? n)
  ...)
;;; solucion
(define (par-por-restas? n)
  (cond ((= n 0) #t)
        ((= n 1) #f)
        (else (par-por-restas? (- n 2)))))
(define (par-con-acumulador? n)
  (letrec ((restar (lambda (resto es-par)
                     (if (= resto 0)
                         es-par
                         (restar (- resto 1) (not es-par))))))
    (restar n #t)))
(define (par-entero? n)
  (if (< n 0)
      (par-entero? (- n))
      (par-por-restas? n)))
;;; pruebas
(probar "A: (par-por-restas? 10)" (par-por-restas? 10) #t)
(probar "A: (par-por-restas? 7)" (par-por-restas? 7) #f)
(probar "A: (par-por-restas? 0)" (par-por-restas? 0) #t)
(probar "A: (par-por-restas? 1)" (par-por-restas? 1) #f)
(probar "B: (par-con-acumulador? 10)" (par-con-acumulador? 10) #t)
(probar "B: (par-con-acumulador? 7)" (par-con-acumulador? 7) #f)
(probar "B: (par-con-acumulador? 0)" (par-con-acumulador? 0) #t)
(probar "C: (par-entero? -7)" (par-entero? -7) #f)
(probar "C: (par-entero? -8)" (par-entero? -8) #t)
(probar "C: (par-entero? 12)" (par-entero? 12) #t)
