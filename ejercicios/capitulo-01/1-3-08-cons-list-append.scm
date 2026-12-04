; fuentes: 61A-MT1-2.P1b
; Escribir el valor de cada expresión como lo escribe el intérprete, o error
; si da un error.
;;; predecir
(cons '() '(1))             ; ⇒ (() 1)
(list '() '(1))             ; ⇒ (() (1))
(append '() '(1))           ; ⇒ (1)
(cons '(1) '())             ; ⇒ ((1))
(list '(1) '())             ; ⇒ ((1) ())
(append '(1) '())           ; ⇒ (1)
(cdar '((1 2) 3))           ; ⇒ (2)
(append '(1) '(2) '() '(3)) ; ⇒ (1 2 3)
(length (list '() '()))     ; ⇒ 2
