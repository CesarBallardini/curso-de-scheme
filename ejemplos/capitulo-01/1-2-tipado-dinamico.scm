; fuentes: UA-S-ej, MK-TD-1..15
; Cada valor lleva su tipo, y el intérprete lo mira al aplicar una operación.

; Un predicado de tipo pregunta por la clase de un valor.
(number? 7)                ; ⇒ #t
(number? #\a)              ; ⇒ #f
(char? #\a)                ; ⇒ #t
(boolean? #t)              ; ⇒ #t

; siguiente suma 1. Nada en su definición dice de qué tipo es x.
(define siguiente (lambda (x) (+ x 1)))
(siguiente 7)              ; ⇒ 8
(siguiente 4.5)            ; ⇒ 5.5
(siguiente 2/3)            ; ⇒ 5/3

; El error aparece recién al sumar 1 a un carácter.
(siguiente #\a)            ; ⇒ error
