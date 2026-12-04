; fuentes: —
; sumador recibe n y devuelve un procedimiento: el que suma n.
(define (sumador n)
  (lambda (m) (+ n m)))
(sumador 2)                                   ; ⇒ #<procedure>
((sumador 2) 3)                               ; ⇒ 5

; Cada llamada arma un procedimiento distinto, con su propio n.
(define mas-cinco (sumador 5))
(define mas-cien (sumador 100))
(mas-cinco 10)                                ; ⇒ 15
(mas-cien 10)                                 ; ⇒ 110
(mas-cinco (mas-cien 1))                      ; ⇒ 106

; Lo mismo con un producto, y con la forma larga de define.
(define multiplicador
  (lambda (k)
    (lambda (x) (* k x))))
(define doble (multiplicador 2))
(define triple (multiplicador 3))
(list (doble 7) (triple 7))                   ; ⇒ (14 21)

; El n de mas-cinco sigue valiendo 5, aunque haya otro n a la vista.
(let ((n 1000))
  (mas-cinco 1))                              ; ⇒ 6
