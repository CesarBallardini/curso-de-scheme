; fuentes: L2-ej4, UCO-T2-EJ
; La hipotenusa en tres pasos: cada uno es un procedimiento con nombre.
(define (cuadrado x) (* x x))
(define (suma-de-cuadrados x y) (+ (cuadrado x) (cuadrado y)))
(define (hipotenusa a b) (sqrt (suma-de-cuadrados a b)))

(cuadrado 3)                        ; ⇒ 9
(suma-de-cuadrados 3 4)             ; ⇒ 25
(hipotenusa 3 4)                    ; ⇒ 5.0
(hipotenusa 5 12)                   ; ⇒ 13.0
(hipotenusa 1 1)                    ; ⇒ 1.4142135623730951

; Los parámetros son locales: el x de cuadrado no es el x de
; suma-de-cuadrados, ni este x global.
(define x 100)
(suma-de-cuadrados 3 4)             ; ⇒ 25
(cuadrado 7)                        ; ⇒ 49
x                                   ; ⇒ 100

; Fuera de su procedimiento, un parámetro no tiene valor.
a                                   ; ⇒ error
