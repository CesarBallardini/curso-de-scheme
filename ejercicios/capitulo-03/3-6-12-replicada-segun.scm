; fuentes: USM-T4-4
;;; propuesto
; replicada-segun: cada elemento de l repetido tantas veces como dice el
; número de la misma posición en cantidades. Las dos listas tienen el
; mismo largo.
; copias y concatenada ya están escritas.
; (replicada-segun '(a b c) '(2 0 3)) ; ⇒ (a a c c c)

; firma: a natural -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de natural) -> (lista-de a)
(define (replicada-segun l cantidades)
  ...)
;;; solucion
; firma: a natural -> (lista-de a)
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de natural) -> (lista-de a)
(define (replicada-segun l cantidades)
  (if (null? l)
      '()
      (concatenada (copias (car l) (car cantidades))
                   (replicada-segun (cdr l) (cdr cantidades)))))
;;; pruebas
(probar "con un cero" (replicada-segun '(a b c) '(2 0 3)) '(a a c c c))
(probar "de a uno" (replicada-segun '(1 2 3) '(1 1 1)) '(1 2 3))
(probar "todos cero" (replicada-segun '(x y) '(0 0)) '())
(probar "la vacía" (replicada-segun '() '()) '())
(probar "sublistas" (replicada-segun '((1) (2)) '(1 2)) '((1) (2) (2)))
