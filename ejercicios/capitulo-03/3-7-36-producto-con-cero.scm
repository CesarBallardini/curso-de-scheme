; fuentes: TSPL-3.3.2
;;; propuesto
; producto-contado: el producto de una lista de números y cuántas
; multiplicaciones hizo, como el par (producto . multiplicaciones). Si la
; lista tiene un 0, el producto es 0 y no hace ninguna multiplicación.
; producto-contado-desde: con un acumulador que empieza en 1 y se
; multiplica por cada número, y otro que cuenta las multiplicaciones.
; Invariante: el producto de la lista original es acumulado por el
; producto de l, y ya se hicieron veces multiplicaciones
; pertenece? (sección 3.2) ya está escrita.
; (producto-contado '(2 3 4)) ; ⇒ (24 . 3)
; (producto-contado '(2 0 4)) ; ⇒ (0 . 0)

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de numero) numero natural -> (par-de numero natural)
(define (producto-contado-desde l acumulado veces)
  ...)

; firma: (lista-de numero) -> (par-de numero natural)
(define (producto-contado l)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Invariante: el producto de la lista original es acumulado por el
; producto de l, y ya se hicieron veces multiplicaciones
; firma: (lista-de numero) numero natural -> (par-de numero natural)
(define (producto-contado-desde l acumulado veces)
  (if (null? l)
      (cons acumulado veces)
      (producto-contado-desde (cdr l) (* acumulado (car l)) (+ veces 1))))

; Primero se mira si hay un 0: esa recorrida no multiplica nada.
; firma: (lista-de numero) -> (par-de numero natural)
(define (producto-contado l)
  (if (pertenece? 0 l)
      (cons 0 0)
      (producto-contado-desde l 1 0)))
;;; pruebas
(probar "sin ceros" (producto-contado '(2 3 4)) '(24 . 3))
(probar "un cero en el medio" (producto-contado '(2 0 4)) '(0 . 0))
(probar "un cero al final" (producto-contado '(5 6 7 0)) '(0 . 0))
(probar "un cero al principio" (producto-contado '(0 9 9)) '(0 . 0))
(probar "la vacía" (producto-contado '()) '(1 . 0))
(probar "uno" (producto-contado '(7)) '(7 . 1))
(probar "desde un acumulado" (producto-contado-desde '(2 5) 3 4) '(30 . 6))
;;; contexto
; Una versión que corta: deja de recorrer al encontrar un 0.
(define (producto-que-corta l acumulado veces)
  (cond ((null? l) (cons acumulado veces))
        ((= (car l) 0) (cons 0 veces))
        (else (producto-que-corta (cdr l) (* acumulado (car l)) (+ veces 1)))))
;;; predecir
(producto-que-corta '(2 3 4) 1 0)              ; ⇒ (24 . 3)
(producto-que-corta '(0 3 4) 1 0)              ; ⇒ (0 . 0)
; El 0 es el primero: corta antes de multiplicar.
(producto-que-corta '(2 3 0 4) 1 0)            ; ⇒ (0 . 2)
; Multiplica 1 · 2 y 2 · 3 antes de ver el 0, y no mira el 4.
(producto-que-corta '(5 5 5 5 0) 1 0)          ; ⇒ (0 . 4)
