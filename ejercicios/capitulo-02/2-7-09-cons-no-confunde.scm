; fuentes: ML-2.15, ML-2.16, ML-2.17
; Tres demostraciones de que cons no confunde valores: la lista vacía nunca
; es un cons, y dos cons con primeros o restos distintos son distintos.
; Cada una supone lo contrario, aplica lo mismo a los dos lados de la
; igualdad supuesta, y llega a algo falso.
;;; clasificar
; La vacía no es un cons: '() = (cons x s) es falso para todo x y todo s.
; Elegir lo que justifica cada paso, o «no vale» si el paso es falso.
; opciones: lo mismo a los dos lados, ecuación de null?, ley del car, ley del cdr, #t no es #f, no vale
"Si '() = (cons x s), entonces (null? '()) = (null? (cons x s))" ; ⇒ lo mismo a los dos lados
; Si dos expresiones valen lo mismo, aplicarles la misma función da lo mismo: iguales por iguales.
"(null? '()) = #t"                             ; ⇒ ecuación de null?
; La pregunta por la lista vacía.
"(null? (cons x s)) = #f"                      ; ⇒ ecuación de null?
; Un par nunca es la lista vacía.
"Entonces #t = #f, que es falso: la igualdad supuesta no vale" ; ⇒ #t no es #f
; Hace falta saber que los dos booleanos son distintos; si fueran iguales, la prueba no llegaría a nada.
;;; clasificar
; Primeros distintos dan cons distintos: si x ≠ y, entonces (cons x s) ≠
; (cons y t). Se supone lo contrario, (cons x s) = (cons y t).
; opciones: lo mismo a los dos lados, ecuación de null?, ley del car, ley del cdr, #t no es #f, no vale
"Si (cons x s) = (cons y t), entonces (car (cons x s)) = (car (cons y t))" ; ⇒ lo mismo a los dos lados
; Se aplica car a los dos lados.
"(car (cons x s)) = x, y (car (cons y t)) = y" ; ⇒ ley del car
; Entonces x = y, que contradice x ≠ y: los cons no pueden ser iguales.
"Si (cons x s) = (cons y t), entonces s = y"   ; ⇒ no vale
; El car de un lado es x, no s: los nombres se mezclaron.
;;; clasificar
; Restos distintos dan cons distintos: si s ≠ t, entonces (cons x s) ≠
; (cons y t). Se supone lo contrario.
; opciones: lo mismo a los dos lados, ecuación de null?, ley del car, ley del cdr, #t no es #f, no vale
"Si (cons x s) = (cons y t), entonces (cdr (cons x s)) = (cdr (cons y t))" ; ⇒ lo mismo a los dos lados
; Ahora se aplica cdr.
"(cdr (cons x s)) = s, y (cdr (cons y t)) = t" ; ⇒ ley del cdr
; Entonces s = t, que contradice s ≠ t.
"Si (car l) = (car m), entonces l = m"         ; ⇒ no vale
; Al revés no vale: '(1 2) y '(1 3) tienen el mismo car y son distintas. De listas iguales salen car iguales, pero no de car iguales listas iguales.
;;; predecir
(equal? '() (cons 1 '()))                      ; ⇒ #f
; La vacía no es un cons, ni siquiera el de una lista de un elemento.
(equal? (cons 1 '(2)) (cons 3 '(2)))           ; ⇒ #f
; Mismos restos, primeros distintos.
(equal? (cons 1 '(2)) (cons 1 '(4)))           ; ⇒ #f
; Mismos primeros, restos distintos.
(equal? (cons 1 '(2)) '(1 2))                  ; ⇒ #t
; Mismo primero y mismo resto: el mismo valor.
(null? (cons '() '()))                         ; ⇒ #f
; Una lista cuyo único elemento es la lista vacía no es vacía: es un cons.
