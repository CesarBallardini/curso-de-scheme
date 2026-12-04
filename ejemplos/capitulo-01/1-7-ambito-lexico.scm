; fuentes: TYS-5-ej1, TYS-5-ej3, TYS-5.1-ej2, TSPL-2.4-ej4
; Una x global y el parámetro x de mas-dos son dos variables distintas.
(define x 20)
(define (mas-dos x) (+ x 2))
x                                             ; ⇒ 20
(mas-dos 3)                                   ; ⇒ 5
(mas-dos x)                                   ; ⇒ 22
x                                             ; ⇒ 20

; Las expresiones de un let se evalúan afuera: la y ve la x global.
(let ((x 1) (y x))
  (+ x y))                                    ; ⇒ 21

; Un let dentro de otro: la x de adentro hace sombra a la de afuera.
(let ((x 1))
  (let ((x (+ x 1)))
    (+ x x)))                                 ; ⇒ 4

; Cuando el let de adentro termina, vuelve a verse la x de afuera.
(let ((x 1))
  (list (let ((x 2)) x) x))                   ; ⇒ (2 1)

; Con otro nombre, no hay sombra, y el valor es el mismo.
(let ((x 1))
  (let ((x-mas-uno (+ x 1)))
    (+ x-mas-uno x-mas-uno)))                 ; ⇒ 4

; Después de todos los let, la global sigue igual.
x                                             ; ⇒ 20
