; fuentes: UCO13-P3-E10, UNAM-P2-E1, COMP210-S03-Lab10
;;; propuesto
; Una variante de la función de Ackermann, para naturales x e y:
;   A(0, y) = 1
;   A(1, 0) = 2
;   A(x, 0) = x + 2              si x ≥ 2
;   A(x, y) = A(A(x - 1, y), y - 1)   si x ≥ 1 e y ≥ 1
; Escribirla con un cond, una cláusula por ecuación. El contrato:
; x e y son naturales; con otros argumentos, la función no está definida.
; (ackermann 3 1) ; ⇒ 6

; firma: numero numero -> numero
(define (ackermann x y)
  ...)
;;; solucion
; firma: numero numero -> numero
; contrato: x e y son naturales.
(define (ackermann x y)
  (cond ((zero? x) 1)
        ((and (= x 1) (zero? y)) 2)
        ((zero? y) (+ x 2))
        (else (ackermann (ackermann (- x 1) y) (- y 1)))))
;;; pruebas
(probar "(ackermann 0 5)" (ackermann 0 5) 1)
(probar "(ackermann 1 0)" (ackermann 1 0) 2)
(probar "(ackermann 5 0)" (ackermann 5 0) 7)
(probar "(ackermann 3 1)" (ackermann 3 1) 6)
(probar "con y = 1, el doble" (map (lambda (x) (ackermann x 1)) '(1 2 3 4 5)) '(2 4 6 8 10))
(probar "con y = 2, potencias de 2" (map (lambda (x) (ackermann x 2)) '(0 1 2 3 10)) '(1 2 4 8 1024))
(probar "(ackermann 3 3)" (ackermann 3 3) 16)
(probar "(ackermann 2 4)" (ackermann 2 4) 4)
