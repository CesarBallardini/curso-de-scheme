; fuentes: TLS-4.21-4.25, HtDP2e-ej-130
; Una lista de números es '(), o (cons n l), con n un número y l una lista
; de números. Decidir, con esa definición, qué es cada dato.
;;; clasificar
; opciones: lista de números, lista de otra cosa, no es una lista
'(3 1 4)                                       ; ⇒ lista de números
; (cons 3 (cons 1 (cons 4 '()))): tres veces la segunda cláusula, con un número cada vez, y la primera al final.
'()                                            ; ⇒ lista de números
; La primera cláusula de la definición. La vacía es también una lista de símbolos y de cualquier otra cosa: no tiene ningún elemento que lo impida.
'(3 (1 4))                                     ; ⇒ lista de otra cosa
; El segundo elemento, (1 4), es una lista y no un número: la segunda cláusula no se cumple para él.
'(uno dos)                                     ; ⇒ lista de otra cosa
; Es una lista de símbolos.
'(3 . 4)                                       ; ⇒ no es una lista
; Es un cons, pero su cdr, 4, no es ni '() ni otro cons.
'(7 "8" 9)                                     ; ⇒ lista de otra cosa
; "8" es una cadena, aunque se lea como un número.
'(5 . (6))                                     ; ⇒ lista de números
; Es la misma lista que '(5 6): el cdr del primer par es la lista (6). La notación con punto también escribe listas propias (sección 1.3).
