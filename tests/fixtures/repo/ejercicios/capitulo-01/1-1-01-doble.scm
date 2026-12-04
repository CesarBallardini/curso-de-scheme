; fuentes: X-1, X-2
;;; propuesto
(define (doble n)
  ...)
;;; solucion
(define (doble n)
  (* 2 n))
;;; pruebas
(probar "cero" (doble 0) 0)
(probar "uno" (doble 1) 2)
(probar "negativo" (doble -3) -6)
