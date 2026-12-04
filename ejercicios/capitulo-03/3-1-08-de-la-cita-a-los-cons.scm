; fuentes: ML-2.13
; Escribir cada lista citada con cons, '() y los átomos, sin citar ninguna
; lista que no sea la vacía. Se puede empezar desde afuera: una lista no
; vacía es el cons de su primer elemento y de la lista del resto.
;;; escribir
; ? Una expresión hecha solo con cons, '() y números que valga lo mismo que
;   '((1 2) (3)).
(cons (cons 1 (cons 2 '()))
      (cons (cons 3 '()) '()))
; La lista tiene dos elementos, (1 2) y (3): es (cons (1 2) (cons (3) '())). Después se escribe cada elemento de la misma manera.
; ? Lo mismo para '(a (b) ()), con símbolos citados como 'a.
(cons 'a (cons (cons 'b '()) (cons '() '())))
; Tres elementos: a, (b) y (). El tercero es la vacía, que se escribe '() y queda como elemento.
; ? Lo mismo para '((sol) (luna estrella)).
(cons (cons 'sol '())
      (cons (cons 'luna (cons 'estrella '())) '()))
; Dos elementos, (sol) y (luna estrella), cada uno escrito con cons.
;;; predecir
(cons (cons 1 '()) '())                        ; ⇒ ((1))
; Una lista de un elemento cuyo elemento es la lista (1).
(cons '() (cons '() '()))                      ; ⇒ (() ())
; Dos elementos, los dos la vacía.
