; fuentes: TSPL-2.7.2
;;; propuesto
; mas-corta recibe dos listas y devuelve la de menos elementos. Si tienen
; los mismos, devuelve la primera.
(define (mas-corta l1 l2)
  ...)
;;; solucion
(define (mas-corta l1 l2)
  (if (<= (length l1) (length l2))
      l1
      l2))
;;; pruebas
(probar "la segunda es más corta" (mas-corta '(a b) '(c)) '(c))
(probar "la primera es más corta" (mas-corta '(a) '(b c)) '(a))
(probar "empatan: la primera" (mas-corta '(a b) '(c d)) '(a b))
(probar "la vacía es más corta" (mas-corta '(1 2 3) '()) '())
(probar "dos vacías" (mas-corta '() '()) '())
