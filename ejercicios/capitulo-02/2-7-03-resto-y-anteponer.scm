; fuentes: ML-2.22, ML-2.23
; Demostraciones con las leyes de los pares y la notación de listas, como
; la del car de una lista literal en el ejemplo 2-7-leyes-de-los-pares.
;;; clasificar
; El resto de una lista literal: (cdr '(7 4 9)) = '(4 9). Elegir lo que
; justifica cada paso, o «no vale» si el paso es falso.
; opciones: notación de listas, ley del car, ley del cdr, ley del rearmado, no vale
"(cdr '(7 4 9)) = (cdr (cons 7 '(4 9)))"      ; ⇒ notación de listas
; La lista citada se escribe como el cons de su primer elemento y de la lista citada del resto.
"(cdr (cons 7 '(4 9))) = '(4 9)"               ; ⇒ ley del cdr
; El cdr de un cons es su segunda parte, sea cual sea la primera.
"(cdr (cons 7 '(4 9))) = 7"                    ; ⇒ no vale
; 7 es el car del par, no el cdr.
"(cdr '(7 4 9)) = '(9)"                        ; ⇒ no vale
; El resto de la lista es todo menos el primero, no el último elemento solo.
;;; clasificar
; Anteponer un elemento: (cons 5 '(7 4 9)) = '(5 7 4 9).
; opciones: notación de listas, ley del car, ley del cdr, ley del rearmado, no vale
"(cons 5 '(7 4 9)) = '(5 7 4 9)"               ; ⇒ notación de listas
; La misma ecuación de la notación, leída de derecha a izquierda: el cons de 5 y de la lista citada (7 4 9) es la lista citada (5 7 4 9).
"(car (cons 5 '(7 4 9))) = 5"                  ; ⇒ ley del car
; Lo que se antepone queda primero.
"(cons (car '(5 7)) (cdr '(5 7))) = '(5 7)"    ; ⇒ ley del rearmado
; '(5 7) es un par: armarlo de nuevo con su car y su cdr da una lista igual.
"(cons 5 '(7 4 9)) = '(5 (7 4 9))"             ; ⇒ no vale
; '(5 (7 4 9)) es (cons 5 '((7 4 9))): una lista de dos elementos, el segundo de ellos una lista. Anteponer agrega un elemento, no anida la lista.
"(cons '(7 4 9) 5) = '(5 7 4 9)"               ; ⇒ no vale
; Con los argumentos al revés, el par tiene la lista como car y 5 como cdr: (cons '(7 4 9) 5) es ((7 4 9) . 5), que ni siquiera es una lista.
;;; escribir
; ? Una expresión hecha solo con cons, números y '() que valga lo mismo
;   que '(5 7 4 9).
(cons 5 (cons 7 (cons 4 (cons 9 '()))))
; La notación de listas aplicada cuatro veces. Verificar compara el valor: no ve si la expresión usa solo cons.
; ? El cdr del cdr de '(a b c d), escrito como lista citada.
'(c d)
; Con la notación de listas y la ley del cdr, dos veces: (cdr '(a b c d)) = '(b c d), y (cdr '(b c d)) = '(c d).
;;; predecir
(cdr '(7 4 9))                                 ; ⇒ (4 9)
; La demostración de la primera tabla, comprobada.
(cons 5 '(7 4 9))                              ; ⇒ (5 7 4 9)
; La de la segunda.
(cons '(7 4 9) 5)                              ; ⇒ ((7 4 9) . 5)
; El par al revés: una lista como car y un número como cdr.
(cdr (cons 5 '()))                             ; ⇒ ()
; La ley del cdr con una lista de un elemento: el resto es la lista vacía.
