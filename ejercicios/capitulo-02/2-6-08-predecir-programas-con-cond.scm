; fuentes: CS2500-F14-Ex1-2, CS2500-F17-Ex1-1
; Dos programas cortos de examen, con registros guardados en listas: cada
; campo se lee con su selector. Predecir el valor de cada expresión.
;;; contexto
; Un pedido: el producto, la cantidad y el precio de cada unidad.
(define (pedido producto cantidad precio)
  (list producto cantidad precio))
(define (producto-de p) (car p))
(define (cantidad-de p) (car (cdr p)))
(define (precio-de p) (car (cdr (cdr p))))

; Desde 10 unidades, el costo tiene un 10 % de descuento.
(define (costo p)
  (cond ((>= (cantidad-de p) 10) (* 9/10 (cantidad-de p) (precio-de p)))
        (else (* (cantidad-de p) (precio-de p)))))

; Un punto del plano: x e y.
(define (punto x y) (list x y))
(define (x-de p) (car p))
(define (y-de p) (car (cdr p)))

(define (cuadrante p)
  (cond ((and (> (x-de p) 0) (> (y-de p) 0)) 1)
        ((> (y-de p) 0) 2)
        ((< (x-de p) 0) 3)
        ((< (y-de p) 0) 4)
        (else 0)))
;;; predecir
(costo (pedido 'yerba 4 1500))                 ; ⇒ 6000
; 4 unidades: no llega a 10, así que es 4 · 1500.
(costo (pedido 'yerba 10 1500))                ; ⇒ 13500
; 10 cumple >= 10: 9/10 · 10 · 1500. El cálculo es exacto, porque 9/10 es un racional.
(producto-de (pedido 'mate 1 9000))            ; ⇒ mate
; El selector devuelve el símbolo, que el intérprete escribe sin comilla.
(pedido 'bombilla 2 3500)                      ; ⇒ (bombilla 2 3500)
; Un pedido es una lista de tres elementos.
(costo (pedido 'termo (- 12 3) 20000))         ; ⇒ 180000
; La cantidad es 9: sin descuento.
(cuadrante (punto 3 5))                        ; ⇒ 1
; Las dos coordenadas son positivas: la primera cláusula.
(cuadrante (punto -3 5))                       ; ⇒ 2
; La primera no se cumple, porque x es negativo; la segunda solo mira y.
(cuadrante (punto -3 -5))                      ; ⇒ 3
; y no es positivo y x es negativo.
(cuadrante (punto 0 5))                        ; ⇒ 2
; Un punto sobre el eje y no está en ningún cuadrante, pero la segunda cláusula solo pregunta por y: el orden de las cláusulas decide.
(cuadrante (punto 0 -5))                       ; ⇒ 4
; Las tres primeras fallan, y la cuarta pregunta solo por y.
(cuadrante (punto 0 0))                        ; ⇒ 0
; El origen llega hasta el else.
