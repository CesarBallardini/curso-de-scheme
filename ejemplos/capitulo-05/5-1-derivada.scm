; fuentes: L6-ej9, SICP-ej-derivada-devuelta
; derivada recibe una función de números y devuelve otra: la que
; aproxima su derivada, con la pendiente entre x y x + dx.

(define dx 0.00001)

; firma: (numero -> numero) -> (numero -> numero)
(define (derivada f)
  (lambda (x)
    (/ (- (f (+ x dx)) (f x))
       dx)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (cubo x)
  (* x x x))

(derivada cuadrado)                            ; ⇒ #<procedure>

; La derivada de x² es 2x, que en 5 vale 10; la aproximación se acerca.
((derivada cuadrado) 5)                        ; ⇒ 10.000009999444615

; La derivada de x³ es 3x², que en 5 vale 75.
(define pendiente-del-cubo (derivada cubo))
(pendiente-del-cubo 5)                         ; ⇒ 75.00014999664018

; Con una lambda: la derivada de 3x es 3 en todas partes.
((derivada (lambda (x) (* 3 x))) 2)            ; ⇒ 3.000000000064062

; El resultado es una función de números, así que se le puede volver a
; aplicar derivada: la segunda derivada de x³ es 6x, que en 5 vale 30.
; El error crece: cada nivel aproxima sobre una aproximación.
((derivada (derivada cubo)) 5)                 ; ⇒ 30.000251172168642
