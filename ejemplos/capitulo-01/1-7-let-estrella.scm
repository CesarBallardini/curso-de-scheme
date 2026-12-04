; fuentes: TYS-5.1-ej3, TYS-5.1-ej4, TEC-EX-06..09
; let* liga sus variables una por una: cada expresión ve las anteriores.
(let* ((x 1) (y x))
  (+ x y))                                    ; ⇒ 2

; El mismo cálculo con let anidados: let* es una abreviatura.
(let ((x 1))
  (let ((y x))
    (+ x y)))                                 ; ⇒ 2

; Una cadena de pasos, cada uno con nombre.
(define (total-a-pagar precio cantidad)
  (let* ((subtotal (* precio cantidad))
         (descuento (if (>= subtotal 10000) (/ subtotal 10) 0))
         (neto (- subtotal descuento)))
    (list subtotal descuento neto)))
(total-a-pagar 1500 4)                        ; ⇒ (6000 0 6000)
(total-a-pagar 1500 8)                        ; ⇒ (12000 1200 10800)

; Con let, la segunda expresión no ve la primera variable.
(define x 20)
(let ((x 1) (y x))
  (+ x y))                                    ; ⇒ 21
(let* ((x 1) (y x))
  (+ x y))                                    ; ⇒ 2

; Un let* puede repetir un nombre: cada ligadura sombrea a la anterior.
(let* ((n 5) (n (* n n)) (n (+ n 1)))
  n)                                          ; ⇒ 26
