; fuentes: ML-3.10, ML-3.11, ML-3.12, ML-10.12
; concatenada, de la sección, con tres pares de listas. Las filas 2 a 4 son
; los pasos de la traza de la fila 1, y la 6 es un paso de la 5.
;;; contexto
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))
;;; predecir
(concatenada '("sol" "luna") '("mar"))         ; ⇒ ("sol" "luna" "mar")
; Los elementos de la primera, seguidos de los de la segunda. Las cadenas se escriben con sus comillas.
(cons "sol" (concatenada '("luna") '("mar")))  ; ⇒ ("sol" "luna" "mar")
; Primer paso: la primera lista es un cons, y su car queda pendiente delante de la concatenación del resto.
(cons "sol" (cons "luna" (concatenada '() '("mar")))) ; ⇒ ("sol" "luna" "mar")
; Segundo paso: lo mismo con ("luna"). La concatenación que queda empieza con la vacía.
(cons "sol" (cons "luna" '("mar")))            ; ⇒ ("sol" "luna" "mar")
; Tercer paso: con la vacía, el resultado es la segunda lista. Solo quedan los cons pendientes.
(concatenada '(1 2) '())                       ; ⇒ (1 2)
; Con la vacía a la derecha, el resultado es una copia de la primera.
(cons 1 (cons 2 (concatenada '() '())))        ; ⇒ (1 2)
; El último paso antes de usar la ecuación de la vacía: (concatenada '() '()) vale (), que cierra la copia.
(concatenada '((1 . 2)) '((3 . 4) (5 . 6)))    ; ⇒ ((1 . 2) (3 . 4) (5 . 6))
; Los elementos son pares con punto, pero concatenada no entra en ellos: solo mira la lista de arriba.
(cons '(1 . 2) (concatenada '() '((3 . 4) (5 . 6)))) ; ⇒ ((1 . 2) (3 . 4) (5 . 6))
; El único paso de la traza: la primera lista tiene un solo elemento.
;;; clasificar
; Las dos ecuaciones de concatenada, leídas como reglas que reescriben una
; expresión: la de la vacía, (concatenada '() l2) = l2; y la del cons,
; (concatenada (cons x r) l2) = (cons x (concatenada r l2)). ¿Cuál se usa en
; cada paso?
; opciones: la de la vacía, la del cons
"De la fila 1 a la fila 2."                    ; ⇒ la del cons
; La primera lista, ("sol" "luna"), es un cons de "sol" y ("luna").
"De la fila 2 a la fila 3."                    ; ⇒ la del cons
; La concatenación de adentro empieza con ("luna"), otro cons.
"De la fila 3 a la fila 4."                    ; ⇒ la de la vacía
; (concatenada '() '("mar")) se reemplaza por ("mar").
"De la fila 6 al valor de la fila 5."          ; ⇒ la de la vacía
; (concatenada '() '()) se reemplaza por su segunda lista, ().
;;; clasificar
; ¿Cuántas llamadas a concatenada hace cada expresión, contando la primera?
; opciones: 1, 2, 3, 4
"(concatenada '(1 2) '())"                     ; ⇒ 3
; Una por cada elemento de la primera lista, dos, y una más con la vacía. La segunda lista no influye.
"(concatenada '() '(a b c d))"                 ; ⇒ 1
; La primera es vacía: la ecuación de la vacía responde enseguida, sin mirar la segunda.
"(concatenada '(a b c) '(d))"                  ; ⇒ 4
; Tres elementos en la primera, más la llamada con la vacía.
