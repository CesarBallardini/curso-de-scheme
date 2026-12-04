; fuentes: 6037-P0-1, CS2500-S23-HW1-2
;;; propuesto
; 1. p(x) = 3x⁴ − 2x³ + x − 7
(define (p x)
  ...)
; 2. q(x) = 2x³ + 5x² − x + 4
(define (q x)
  ...)
;;; solucion
(define (p x)
  (+ (* 3 x x x x) (* -2 x x x) x -7))
(define (q x)
  (+ (* 2 x x x) (* 5 x x) (- x) 4))
;;; alternativa horner
(define (p x)
  (- (* x (+ (* x x (- (* 3 x) 2)) 1)) 7))
(define (q x)
  (+ (* x (- (* x (+ (* 2 x) 5)) 1)) 4))
;;; pruebas
(probar-aprox "p(0)" (p 0) -7 1e-9)
(probar-aprox "p(1)" (p 1) -5 1e-9)
(probar-aprox "p(2)" (p 2) 27 1e-9)
(probar-aprox "p(-1)" (p -1) -3 1e-9)
(probar-aprox "p(1/2)" (p 1/2) -105/16 1e-9)
(probar-aprox "q(0)" (q 0) 4 1e-9)
(probar-aprox "q(1)" (q 1) 10 1e-9)
(probar-aprox "q(-2)" (q -2) 10 1e-9)
(probar-aprox "q(3)" (q 3) 100 1e-9)
