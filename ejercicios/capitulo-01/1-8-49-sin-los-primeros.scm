; fuentes: CA-7.10
;;; propuesto
; sin-los-primeros: la lista sin sus primeros n elementos, escrita a mano,
; sin list-tail. Si n es mayor que el largo de la lista, el resultado es la
; lista vacía.
; (sin-los-primeros 2 '(a b c d)) ; ⇒ (c d)
(define (sin-los-primeros n lista)
  ...)
;;; solucion
(define (sin-los-primeros n lista)
  (if (or (= n 0) (null? lista))
      lista
      (sin-los-primeros (- n 1) (cdr lista))))
;;; pruebas
(probar "(sin-los-primeros 2 '(a b c d))" (sin-los-primeros 2 '(a b c d)) '(c d))
(probar "(sin-los-primeros 0 '(a b c))" (sin-los-primeros 0 '(a b c)) '(a b c))
(probar "(sin-los-primeros 3 '(a b c))" (sin-los-primeros 3 '(a b c)) '())
(probar "(sin-los-primeros 5 '(a b c))" (sin-los-primeros 5 '(a b c)) '())
(probar "(sin-los-primeros 1 '())" (sin-los-primeros 1 '()) '())
(probar "igual que list-tail" (sin-los-primeros 2 '(1 2 3 4 5)) (list-tail '(1 2 3 4 5) 2))
