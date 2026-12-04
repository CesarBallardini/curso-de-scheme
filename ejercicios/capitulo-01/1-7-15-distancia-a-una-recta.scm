; fuentes: UCO-P1-E14
;;; propuesto
; Un punto del plano es un par (x . y).
;
; Parte A. La recta a·x + b·y + c = 0 está dada por sus coeficientes, con a
; y b no ambos nulos. distancia-a-recta recibe a, b, c y un punto, y
; devuelve la distancia del punto a la recta:
; |a·x + b·y + c| / √(a² + b²).
(define (distancia-a-recta a b c punto)
  ...)

; Parte B. La recta pasa por dos puntos distintos, p y q. Sus coeficientes
; son a = y_q − y_p, b = x_p − x_q y c = x_q·y_p − x_p·y_q. Escribir
; distancia-a-recta-por-puntos, que los nombra en un let y usa
; distancia-a-recta.
(define (distancia-a-recta-por-puntos p q punto)
  ...)
;;; solucion
(define (distancia-a-recta a b c punto)
  (/ (abs (+ (* a (car punto)) (* b (cdr punto)) c))
     (sqrt (+ (* a a) (* b b)))))

(define (distancia-a-recta-por-puntos p q punto)
  (let ((a (- (cdr q) (cdr p)))
        (b (- (car p) (car q)))
        (c (- (* (car q) (cdr p)) (* (car p) (cdr q)))))
    (distancia-a-recta a b c punto)))
;;; pruebas
(probar-aprox "A: el origen y la recta 3x + 4y - 5 = 0" (distancia-a-recta 3 4 -5 '(0 . 0)) 1 1e-9)
(probar-aprox "A: el eje x, y = 0, y el punto (7, -3)" (distancia-a-recta 0 1 0 '(7 . -3)) 3 1e-9)
(probar-aprox "A: el origen y la recta x + y - 2 = 0" (distancia-a-recta 1 1 -2 '(0 . 0)) 1.4142135623730951 1e-9)
(probar-aprox "A: un punto sobre la recta" (distancia-a-recta 1 1 -2 '(1 . 1)) 0 1e-9)
(probar-aprox "B: la recta y = x y el punto (2, 0)" (distancia-a-recta-por-puntos '(0 . 0) '(1 . 1) '(2 . 0)) 1.4142135623730951 1e-9)
(probar-aprox "B: una recta horizontal, y = 3" (distancia-a-recta-por-puntos '(0 . 3) '(4 . 3) '(1 . 7)) 4 1e-9)
(probar-aprox "B: una recta vertical, x = 2" (distancia-a-recta-por-puntos '(2 . 0) '(2 . 5) '(-1 . 9)) 3 1e-9)
(probar-aprox "B: un punto sobre la recta" (distancia-a-recta-por-puntos '(1 . 2) '(3 . 6) '(2 . 4)) 0 1e-9)
