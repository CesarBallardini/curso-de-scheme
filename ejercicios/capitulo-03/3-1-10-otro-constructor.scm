; fuentes: ML-2.3, ML-2.4, ML-2.14
; Tres preguntas sobre los constructores de las listas. Cada una tiene su
; menú; la solución discute las respuestas.
;;; clasificar
; Si el único constructor, además de la vacía, agregara un elemento al
; final, como (con-ultimo l x), ¿qué selectores serían los naturales?
; opciones: el último y todos menos el último, el primero y el resto, el primero y el último
"Los selectores que deshacen (con-ultimo l x)" ; ⇒ el último y todos menos el último
; Un selector devuelve una de las partes con que se armó el dato: con-ultimo junta una lista l y un elemento x, así que los selectores naturales devuelven x (el último) y l (todos menos el último).
;;; clasificar
; Con tres constructores, la vacía, la lista de un elemento (unitaria x) y
; la concatenación (concatenada l m), ¿se escribe cada lista de una sola
; manera?
; opciones: sí: de una sola manera, no: de muchas maneras, solo la vacía tiene muchas
"¿De cuántas maneras se escribe la lista (1 2 3)?" ; ⇒ no: de muchas maneras
; (concatenada (unitaria 1) (concatenada (unitaria 2) (unitaria 3))) y (concatenada (concatenada (unitaria 1) (unitaria 2)) (unitaria 3)) dan la misma lista, y se puede concatenar la vacía en cualquier lugar. Por eso un selector como «la primera parte» no tiene un valor definido.
;;; clasificar
; Con '() y cons, cada lista se escribe de una sola manera: o es la vacía,
; o es (cons x l) para un único x y una única l. ¿Qué lo garantiza?
; opciones: las leyes del car y del cdr y que la vacía no es un cons, que toda lista es finita, que cons recibe dos argumentos
"Si (cons x l) = (cons y m), entonces x = y y l = m; y '() no es igual a ningún cons" ; ⇒ las leyes del car y del cdr y que la vacía no es un cons
; Si una lista se escribiera como (cons x l) y como (cons y m), aplicar car a los dos lados da x = y, y aplicar cdr da l = m (las leyes de la sección 2.7). Y no puede ser a la vez vacía y un cons, porque null? da #t para una y #f para el otro.
;;; predecir
(equal? (cons 1 '(2 3)) (cons 1 (cons 2 '(3))))  ; ⇒ #t
; Es la misma escritura vista más de cerca: '(2 3) es (cons 2 '(3)).
(append '(1) '(2 3))                           ; ⇒ (1 2 3)
; Con la concatenación como constructor, esta es una manera de escribir (1 2 3).
(append '(1 2) '(3))                           ; ⇒ (1 2 3)
; Y esta es otra: la misma lista, partida en otro lugar.
