; fuentes: CS017-F17-Lab03
; producto, de la sección, con la lista (2 3 4). Las filas 1 a 5 son los
; pasos de su traza; las filas 6 y 7, dos pasos de la traza de suma.
;;; contexto
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))

(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))
;;; predecir
(producto '(2 3 4))                            ; ⇒ 24
; El producto de los tres: 2 por 3 por 4.
(* 2 (producto '(3 4)))                        ; ⇒ 24
; Primer paso: la lista es un cons, y su car queda esperando para multiplicar el producto del resto.
(* 2 (* 3 (producto '(4))))                    ; ⇒ 24
; Segundo paso: lo mismo con (3 4). Hay dos multiplicaciones pendientes.
(* 2 (* 3 (* 4 (producto '()))))               ; ⇒ 24
; Tercer paso: queda el producto de la vacía, y tres multiplicaciones pendientes.
(* 2 (* 3 (* 4 1)))                            ; ⇒ 24
; Cuarto paso: el producto de la vacía es 1. Ahora las multiplicaciones se hacen de adentro hacia afuera.
(suma '(2 3 4))                                ; ⇒ 9
; La misma lista, con la suma.
(+ 2 (+ 3 (+ 4 0)))                            ; ⇒ 9
; El último paso de la traza de suma antes de sumar: la misma forma que la del producto, con + y 0.
;;; clasificar
; Sobre la traza de (producto '(2 3 4)).
; opciones: 1, 2, 3, 4
"¿Cuántas llamadas a producto hace, contando la primera?" ; ⇒ 4
; Una por cada elemento, tres, y una más con la vacía.
"¿Cuántas multiplicaciones hace?"              ; ⇒ 3
; Una por cada elemento. El caso base no multiplica: devuelve 1.
"¿Cuántas multiplicaciones hay pendientes cuando se llega a la vacía?" ; ⇒ 3
; (* 2 …), (* 3 …) y (* 4 …): ninguna se pudo hacer todavía, porque a cada una le falta el producto del resto.
;;; clasificar
; ¿Qué multiplicación se hace primero?
; opciones: la de 2, la de 3, la de 4
"En (producto '(2 3 4))."                      ; ⇒ la de 4
; La de 4 es la única que tiene sus dos números cuando se llega a la vacía: (* 4 1). Después, (* 3 4) y al final (* 2 12).
