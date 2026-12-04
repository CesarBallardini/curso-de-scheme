; fuentes: HtDP2e-ej-185
; Escribir el valor de cada expresión como lo escribe el intérprete, o error
; si da un error.
;;; contexto
(define larga (list 1 2 3 4 5))
(define corta (list 'sol 'luna))
;;; predecir
(car larga)           ; ⇒ 1
(cdr larga)           ; ⇒ (2 3 4 5)
(cadr larga)          ; ⇒ 2
(caddr larga)         ; ⇒ 3
(cadddr larga)        ; ⇒ 4
(cddddr larga)        ; ⇒ (5)
(caddddr larga)       ; ⇒ error
(cadr corta)          ; ⇒ luna
(cddr corta)          ; ⇒ ()
(caddr corta)         ; ⇒ error
(cdr (list 7))        ; ⇒ ()
(cadr (list 7))       ; ⇒ error
(cadr '((a b) (c d))) ; ⇒ (c d)
