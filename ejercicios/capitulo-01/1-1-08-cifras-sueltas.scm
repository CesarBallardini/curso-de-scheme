; fuentes: CA-1.13
;;; propuesto
; Escribir una expresión para cada número, sin ningún número de más de
; una cifra: solo las cifras sueltas, de 0 a 9, y +, -, * o /.
; Por ejemplo, (+ (* 4 5) 3) vale 23.

; Una expresión que valga 246.
(define numero-1 ...)
; Una expresión que valga 1000.
(define numero-2 ...)
; Una expresión que valga 365.
(define numero-3 ...)
;;; solucion
(define numero-1 (+ (* 2 (* 2 5) (* 2 5)) (* 4 (* 2 5)) 6))
(define numero-2 (* (* 2 5) (* 2 5) (* 2 5)))
(define numero-3 (+ (* 3 (* 2 5) (* 2 5)) (* 6 (* 2 5)) 5))
;;; alternativa con-factores
(define numero-1 (* 6 (+ (* 5 8) 1)))
(define numero-2 (* 8 5 5 5))
(define numero-3 (* 5 (+ (* 8 9) 1)))
;;; pruebas
(probar "numero-1 vale 246" (equal? numero-1 246) #t)
(probar "numero-2 vale 1000" (equal? numero-2 1000) #t)
(probar "numero-3 vale 365" (equal? numero-3 365) #t)
