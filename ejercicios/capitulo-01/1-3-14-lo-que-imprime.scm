; fuentes: FT98-PS2-T1, FT98-Q1-1, TSPL-2.2.6, UA06-C4-E1/E2, 6090-Q1-1
; Para cada expresión, escribir su valor como lo escribe el intérprete, y
; después decir si ese valor es una lista o no.
;;; predecir
; Parte A. El valor de cada expresión.
(cons 1 (cons 2 3))            ; ⇒ (1 2 . 3)
(cons (cons 1 2) (cons 3 '())) ; ⇒ ((1 . 2) 3)
(list (cons 'a 'b) '())        ; ⇒ ((a . b) ())
(cons (list 1 2) (list 3 4))   ; ⇒ ((1 2) 3 4)
(cons '() (cons '() 'x))       ; ⇒ (() () . x)
'((a . b) . (c . (d)))         ; ⇒ ((a . b) c d)
(cons (cons (cons 1 2) 3) 4)   ; ⇒ (((1 . 2) . 3) . 4)
(list (list (list 'x)))        ; ⇒ (((x)))
;;; clasificar
; Parte B. Las mismas expresiones: ¿su valor es una lista?
; opciones: es una lista, no es una lista
(cons 1 (cons 2 3))            ; ⇒ no es una lista
(cons (cons 1 2) (cons 3 '())) ; ⇒ es una lista
(list (cons 'a 'b) '())        ; ⇒ es una lista
(cons (list 1 2) (list 3 4))   ; ⇒ es una lista
(cons '() (cons '() 'x))       ; ⇒ no es una lista
'((a . b) . (c . (d)))         ; ⇒ es una lista
(cons (cons (cons 1 2) 3) 4)   ; ⇒ no es una lista
(list (list (list 'x)))        ; ⇒ es una lista
