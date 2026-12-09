; fuentes: 61A-H1.6
;;; predecir
; Dos pruebas para saber si algo es una forma especial. La primera: ¿se
; calcula siempre el segundo operando? Se le pone uno que da error.
(and #f (car '()))              ; ⇒ #f
; and se detiene en el #f y no calcula el car: no puede ser un procedimiento, porque un procedimiento calcularía antes sus dos argumentos.
(and #t (car '()))              ; ⇒ error
; Con #t adelante, and tiene que mirar el segundo operando, y el error aparece. Esta fila no prueba nada: un procedimiento también daría error. La prueba sirve solo si el primer operando decide el resultado.
(or #t (car '()))               ; ⇒ #t
; or se detiene en el primer valor que no es #f.
(or #f (car '()))               ; ⇒ error
; Con #f adelante, or sigue, y el error aparece.
(max 7 (car '()))               ; ⇒ error
; max necesita los dos números para comparar, así que esta fila no decide sola: una forma especial que usara los dos operandos también daría error. La segunda prueba, más abajo, lo decide.
not                             ; ⇒ procedimiento
; La segunda prueba: un procedimiento es un valor, y su nombre solo vale ese procedimiento. not lo es. Una forma especial no es un valor: su nombre solo, sin paréntesis, da un error.
max                             ; ⇒ procedimiento
; Lo mismo con max.
and                             ; ⇒ error
; and solo, sin paréntesis, no es una expresión con valor: es una forma especial, y el intérprete la rechaza.
(map not '(#t #f))              ; ⇒ (#f #t)
; Como es un valor, se le puede pasar a map.
(and)                           ; ⇒ #t
; Sin operandos, and da #t, el neutro de la conjunción. No sirve para decidir: un procedimiento podría hacer lo mismo.
;;; clasificar
; ¿Es una forma especial o un procedimiento?
; opciones: forma especial, procedimiento
"and"   ; ⇒ forma especial
; La fila (and #f (car '())) da #f sin calcular el car.
"or"    ; ⇒ forma especial
; La fila (or #t (car '())) da #t sin calcular el car.
"if"    ; ⇒ forma especial
; (if #t 1 (car '())) da 1: solo calcula la rama que elige.
"not"   ; ⇒ procedimiento
; Su nombre vale un procedimiento, y necesita siempre su argumento.
"max"   ; ⇒ procedimiento
; La fila (max 7 (car '())) da error, y su nombre vale un procedimiento.
"cond"  ; ⇒ forma especial
; Solo calcula las condiciones hasta la primera que se cumple, y la expresión de esa cláusula.
"list"  ; ⇒ procedimiento
; Arma la lista con los valores de todos sus argumentos.
