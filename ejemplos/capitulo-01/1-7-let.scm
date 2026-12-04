; fuentes: TYS-5.1-ej1, TSPL-2.4-ej1, TSPL-2.4-ej2
; let liga nombres locales, y su cuerpo se evalúa con esas ligaduras.
(let ((x 4))
  (* x x))                                    ; ⇒ 16
(let ((x 1) (y 2) (z 3))
  (list x y z))                               ; ⇒ (1 2 3)
(let ((base 6) (altura 5))
  (/ (* base altura) 2))                      ; ⇒ 15

; El valor de cada variable es una expresión cualquiera, y se evalúa antes
; que el cuerpo.
(let ((a (+ 2 3)) (b (* 2 3)))
  (list a b (+ a b)))                         ; ⇒ (5 6 11)

; Un let para no escribir dos veces la misma subexpresión.
(+ (* 7 4) (- (* 7 4) 1))                     ; ⇒ 55
(let ((p (* 7 4)))
  (+ p (- p 1)))                              ; ⇒ 55

; En un procedimiento: el precio con IVA se calcula una sola vez.
(define (precio-y-descuento precio)
  (let ((con-iva (* precio 121/100)))
    (list con-iva (* con-iva 9/10))))
(precio-y-descuento 1000)                     ; ⇒ (1210 1089)

; Un let es una expresión: vale lo que vale su cuerpo.
(+ 1 (let ((x 10)) (* x x)))                  ; ⇒ 101

; Las expresiones de las ligaduras no ven las otras variables del mismo let.
(let ((a 2) (b (* a 10)))
  (+ a b))                                    ; ⇒ error
