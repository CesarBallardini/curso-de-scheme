; fuentes: —
; sort, de la biblioteca del curso: (sort lista menor?).
(sort '(5 2 9 1 7) <)                      ; ⇒ (1 2 5 7 9)
(sort '(5 2 9 1 7) >)                      ; ⇒ (9 7 5 2 1)
(sort '() <)                               ; ⇒ ()
(sort '("pera" "higo" "manzana") string<?) ; ⇒ ("higo" "manzana" "pera")
(sort '(#\p #\a #\z) char<?)               ; ⇒ (#\a #\p #\z)

; El criterio es cualquier procedimiento de dos argumentos.
(define (mas-corta? a b) (< (string-length a) (string-length b)))
(sort '("pera" "higo" "manzana" "uva") mas-corta?) ; ⇒ ("uva" "pera" "higo" "manzana")

; Estable: "pera" e "higo" empatan en largo, y siguen en su orden original.
(sort '("higo" "pera" "uva") mas-corta?)   ; ⇒ ("uva" "higo" "pera")

; Los datos originales no cambian: sort devuelve una lista nueva.
(define notas '(7 3 9))
(sort notas <)                             ; ⇒ (3 7 9)
notas                                      ; ⇒ (7 3 9)
