; fuentes: HtDP2e-ej-136, ML-2.8, ML-2.9, ML-2.10, WFM-ej-tipo-lista, EAF-2
; Las leyes de car, cdr, cons y null?, puestas a prueba con árboles
; nativos. Predecir el valor de cada expresión.
;;; predecir
(car (cons 'ceibo '(tala ombu)))               ; ⇒ ceibo
; La ley del car: lo que se antepone queda primero.
(cdr (cons 'ceibo '(tala ombu)))               ; ⇒ (tala ombu)
; La ley del cdr: el resto es la lista a la que se antepuso, sin cambios.
(cons 'ceibo '())                              ; ⇒ (ceibo)
; Anteponer a la vacía da la lista de un solo elemento.
(cons 'ceibo (cons 'tala '()))                 ; ⇒ (ceibo tala)
; Dos cons sobre la vacía: la lista de dos elementos, en el orden en que se escriben.
(cons '(ceibo) '(tala))                        ; ⇒ ((ceibo) tala)
; El primer argumento es una lista, y queda como primer elemento, entera: cons no junta dos listas.
(cons '() '(tala))                             ; ⇒ (() tala)
; La vacía también es un valor, y puede ser un elemento: la lista tiene dos.
(cons '(ceibo) '())                            ; ⇒ ((ceibo))
; Una lista de un elemento, que es a su vez una lista de un elemento.
(cons 'ceibo 'tala)                            ; ⇒ (ceibo . tala)
; El segundo argumento no es una lista. La ley de The Little Schemer lo prohíbe; R5RS no: arma un par con punto, que no es una lista.
(cons '(1 2) 3)                                ; ⇒ ((1 2) . 3)
; Otro par con punto: el car es una lista y el cdr un número.
(cons 'ceibo)                                  ; ⇒ error
; cons recibe exactamente dos argumentos: con uno, el intérprete avisa que la cantidad no es la correcta.
(cdr '(ceibo))                                 ; ⇒ ()
; El resto de una lista de un elemento es la vacía.
(null? (cons '() '()))                         ; ⇒ #f
; Un cons nunca es la vacía, aunque su único elemento lo sea.
(null? 'ceibo)                                 ; ⇒ #f
; null? acepta cualquier valor: la ley de The Little Schemer la reserva para listas, R5RS no.
(car '())                                      ; ⇒ error
; La vacía no tiene primer elemento: car pide un par.
(car (cdr '(ceibo . tala)))                    ; ⇒ error
; El cdr del par con punto es el símbolo tala, que no es un par: car no tiene qué devolver.
;;; clasificar
; La función (lambda (x y) (cons x (cons y '()))) arma la lista de sus dos
; argumentos. Elegir el nombre que dice lo que devuelve, y la primitiva de
; R5RS que da lo mismo con dos argumentos.
; opciones: lista-de-dos, armar-lista, anteponer-dos, segundo
"(lambda (x y) (cons x (cons y '())))"         ; ⇒ lista-de-dos
; Devuelve una lista de dos elementos: un sustantivo. armar-lista es una orden, anteponer-dos describe cómo se calcula y no qué sale, y segundo es otra función.
;;; clasificar
; opciones: list, cons, append, car
"(lista-de-dos 'ceibo 'tala)"                  ; ⇒ list
; (list 'ceibo 'tala) vale (ceibo tala). (cons 'ceibo 'tala) es un par con punto, y append pide listas.
