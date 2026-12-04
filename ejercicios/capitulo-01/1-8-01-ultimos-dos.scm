; fuentes: L99-P02
;;; propuesto
; ultimos-dos devuelve la lista de los dos últimos elementos de una lista.
; Con menos de dos elementos, es un error.
; (ultimos-dos '(a b c d)) ; ⇒ (c d)
(define (ultimos-dos l)
  ...)
;;; solucion
(define (ultimos-dos l)
  (if (null? (cddr l))
      l
      (ultimos-dos (cdr l))))
;;; pruebas
(probar "(ultimos-dos '(a b c d))" (ultimos-dos '(a b c d)) '(c d))
(probar "(ultimos-dos '(1 2))" (ultimos-dos '(1 2)) '(1 2))
(probar "(ultimos-dos '((a) (b c) d))" (ultimos-dos '((a) (b c) d)) '((b c) d))
(probar "(ultimos-dos '(x y z w v))" (ultimos-dos '(x y z w v)) '(w v))
(probar-error "(ultimos-dos '(a)) da un error" (ultimos-dos '(a)))
(probar-error "(ultimos-dos '()) da un error" (ultimos-dos '()))
