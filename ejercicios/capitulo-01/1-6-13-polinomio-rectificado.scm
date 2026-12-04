; fuentes: 6037-P0-2
;;; propuesto
; El polinomio p del ejercicio 1-5-12: p(x) = 3x⁴ - 2x³ + x - 7.
(define (p x)
  (+ (* 3 x x x x) (* -2 x x x) x -7))

; p-rectificado vale p(x) donde p(x) no es negativo, y 0 donde lo es.
(define (p-rectificado x)
  ...)
;;; solucion
(define (p x)
  (+ (* 3 x x x x) (* -2 x x x) x -7))

(define (p-rectificado x)
  (if (< (p x) 0)
      0
      (p x)))
;;; alternativa con-max
(define (p x)
  (+ (* 3 x x x x) (* -2 x x x) x -7))

(define (p-rectificado x)
  (max 0 (p x)))
;;; pruebas
(probar "en 0, p vale -7" (p-rectificado 0) 0)
(probar "en 1, p vale -5" (p-rectificado 1) 0)
(probar "en -1, p vale -3" (p-rectificado -1) 0)
(probar "en 2, p vale 27" (p-rectificado 2) 27)
(probar "en -2, p vale 55" (p-rectificado -2) 55)
(probar "en 3/2, p vale 47/16" (p-rectificado 3/2) 47/16)
