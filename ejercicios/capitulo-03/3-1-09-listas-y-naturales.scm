; fuentes: CS2500-S23-Lab6-2
; Un natural es 0 o el sucesor de un natural (sección 2.5); una lista es
; '() o el cons de un elemento y una lista. Emparejar cada operación de
; listas con la de naturales que hace el mismo papel.
;;; clasificar
; opciones: 0, (+ n 1), (- n 1), zero?, nada
"'()"                                          ; ⇒ 0
; El caso base de cada definición: la lista vacía y el cero.
"(cons x l)"                                   ; ⇒ (+ n 1)
; El constructor que agrega uno: cons agrega un elemento, el sucesor agrega una unidad.
"(cdr l)"                                      ; ⇒ (- n 1)
; El selector que quita lo que agregó el constructor: el resto y el predecesor.
"(null? l)"                                    ; ⇒ zero?
; La pregunta que distingue los dos casos.
"(car l)"                                      ; ⇒ nada
; Un sucesor no lleva carga: (+ n 1) agrega una unidad, siempre la misma, y no hay qué sacar. Una lista es un natural que en cada unidad lleva un elemento.
;;; clasificar
; opciones: length, car, list?, null?
"La función que lleva cada lista a su natural: '() a 0, y (cons x l) al sucesor del natural de l" ; ⇒ length
; El largo olvida los elementos y se queda con la cuenta de los cons.
;;; predecir
(length (cons 'x '(a b)))                      ; ⇒ 3
; El largo de un cons es el sucesor del largo del resto: 2 + 1.
(length (cdr '(a b c d)))                      ; ⇒ 3
; El largo del resto es el predecesor del largo de la lista.
