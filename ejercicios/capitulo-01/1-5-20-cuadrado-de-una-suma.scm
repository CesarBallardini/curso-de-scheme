; fuentes: CS2500-S23-Lab1-5
;;; propuesto
; cuadrado-de-suma recibe dos números y devuelve el cuadrado de su suma.
(define (cuadrado-de-suma a b)
  ...)
;;; solucion
(define (cuadrado-de-suma a b)
  (* (+ a b) (+ a b)))
;;; alternativa desarrollado
(define (cuadrado-de-suma a b)
  (+ (* a a) (* 2 a b) (* b b)))
;;; pruebas
(probar-aprox "2 y 3" (cuadrado-de-suma 2 3) 25 1e-9)
(probar-aprox "-1 y 1" (cuadrado-de-suma -1 1) 0 1e-9)
(probar-aprox "1/2 y 1/2" (cuadrado-de-suma 1/2 1/2) 1 1e-9)
(probar-aprox "1.5 y 1.5" (cuadrado-de-suma 1.5 1.5) 9 1e-9)
(probar-aprox "-4 y -6" (cuadrado-de-suma -4 -6) 100 1e-9)
