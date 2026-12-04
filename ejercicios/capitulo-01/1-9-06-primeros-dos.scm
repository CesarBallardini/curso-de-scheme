; fuentes: —
; Un flujo es un par cuyo car es el primer elemento y cuyo cdr es una
; promesa del resto del flujo. En el capítulo 6 se estudian a fondo.
;;; propuesto
; Los dos primeros elementos de un flujo, en una lista.
(define (primeros-dos flujo)
  ...)
;;; solucion
(define (primeros-dos flujo)
  (list (car flujo) (car (force (cdr flujo)))))
;;; pruebas
(define (desde n) (cons n (delay (desde (+ n 1)))))
(define (pares-de-a-dos n) (cons n (delay (pares-de-a-dos (+ n 2)))))
(probar "naturales" (primeros-dos (desde 1)) '(1 2))
(probar "desde 10" (primeros-dos (desde 10)) '(10 11))
(probar "de a dos" (primeros-dos (pares-de-a-dos 0)) '(0 2))
(probar "flujo finito"
        (primeros-dos (cons 'a (delay (cons 'b (delay '())))))
        '(a b))
