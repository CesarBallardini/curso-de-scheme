; fuentes: HtDP2e-ej-1
;;; propuesto
; La distancia del punto (x, y) al origen, (0, 0).
(define x 5)
(define y 12)
(define distancia ...)
;;; solucion
(define x 5)
(define y 12)
(define distancia (sqrt (+ (* x x) (* y y))))
;;; alternativa con-expt
(define x 5)
(define y 12)
(define distancia (sqrt (+ (expt x 2) (expt y 2))))
;;; pruebas
(probar "distancia es un número" (number? distancia) #t)
(probar "distancia no es negativa" (>= distancia 0) #t)
(probar "distancia es la del punto (x, y) definido" (< (abs (- distancia (sqrt (+ (* x x) (* y y))))) 1e-9) #t)
(probar "con x = 5 e y = 12, distancia vale 13" (if (and (= x 5) (= y 12)) (= distancia 13) #t) #t)
