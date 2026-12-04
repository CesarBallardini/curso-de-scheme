; fuentes: X-3
;;; propuesto
(define (triple n)
  ...)
;;; solucion
(define (triple n)
  (+ n n))
;;; pruebas
(probar "cero" (triple 0) 0)
(probar "uno" (triple 1) 3)
(probar "dos" (triple 2) 6)
