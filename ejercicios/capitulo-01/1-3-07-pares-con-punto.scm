; fuentes: PY-fa22-lab10.wwsd-lists, CS3-fa00-f-P1a, CS3-sp01-f-P1c, TLS-1.38-1.47
; Escribir el valor de cada expresión como lo escribe el intérprete, o error
; si da un error. Un par se escribe sin comilla, como (1 . 2).
;;; predecir
(cons 1 2)                               ; ⇒ (1 . 2)
(cons 1 (cons 2 '()))                    ; ⇒ (1 2)
(cons (list 1 2) 3)                      ; ⇒ ((1 2) . 3)
(list 1 (cons 2 3))                      ; ⇒ (1 (2 . 3))
(cons '() '())                           ; ⇒ (())
(cdr (cons '() '()))                     ; ⇒ ()
(car '((1 . 2) 3))                       ; ⇒ (1 . 2)
(cdr '(1 . (2 . 3)))                     ; ⇒ (2 . 3)
(caaddr '(a b ((c d) e)))                ; ⇒ (c d)
(cons 'a '(b . c))                       ; ⇒ (a b . c)
(list '(1 . 2))                          ; ⇒ ((1 . 2))
'(1 . (2 3))                             ; ⇒ (1 2 3)
(cdr '(1 . 2))                           ; ⇒ 2
(cdr (cdr '(1 . 2)))                     ; ⇒ error
(cons 'tala 'ombu)                       ; ⇒ (tala . ombu)
(cons (car '(tala ombu)) (cdr '(ceibo sauce))) ; ⇒ (tala sauce)
(cons (car '(tala ombu)) (car '(ceibo sauce))) ; ⇒ (tala . ceibo)
