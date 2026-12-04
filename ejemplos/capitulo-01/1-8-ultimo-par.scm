; fuentes: L99-P01
; ultimo-par: el último par de una lista, que es la lista de su último elemento.
(define (ultimo-par l)
  (if (null? (cdr l))
      l
      (ultimo-par (cdr l))))
(ultimo-par '(a b c d))                       ; ⇒ (d)
(ultimo-par '(a))                             ; ⇒ (a)
(ultimo-par '((x y) (z)))                     ; ⇒ ((z))
(car (ultimo-par '(a b c d)))                 ; ⇒ d
