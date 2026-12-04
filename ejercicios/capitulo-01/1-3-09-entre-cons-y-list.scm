; fuentes: HtDP2e-ej-181, HtDP2e-ej-182, HtDP2e-ej-183, HtDP2e-ej-184
;;; propuesto
; Parte A. Reescribir con list, sin cons:
;    (cons 'uno (cons 'dos (cons 'tres '())))
(define con-list-1 ...)
;    (cons (cons 1 (cons 2 '())) (cons (cons 3 '()) '()))
(define con-list-2 ...)

; Parte B. Reescribir solo con cons y '(), sin list:
;    (list 'x 'y)
(define con-cons-1 ...)
;    (list 1 (list 2 3) 4)
(define con-cons-2 ...)

; Parte C. Reescribir solo con list, sin cons:
;    (cons 'a (list 'b 'c))
(define solo-list-1 ...)
;    (list (cons 1 '()) (cons 2 (list 3)))
(define solo-list-2 ...)
;;; solucion
(define con-list-1 (list 'uno 'dos 'tres))
(define con-list-2 (list (list 1 2) (list 3)))

(define con-cons-1 (cons 'x (cons 'y '())))
(define con-cons-2 (cons 1 (cons (cons 2 (cons 3 '())) (cons 4 '()))))

(define solo-list-1 (list 'a 'b 'c))
(define solo-list-2 (list (list 1) (list 2 3)))
;;; pruebas
(probar "A1: la misma lista que el cons anidado" (equal? con-list-1 (cons 'uno (cons 'dos (cons 'tres '())))) #t)
(probar "A2: la misma lista que el cons anidado" (equal? con-list-2 (cons (cons 1 (cons 2 '())) (cons (cons 3 '()) '()))) #t)
(probar "B1: la misma lista que (list 'x 'y)" (equal? con-cons-1 (list 'x 'y)) #t)
(probar "B2: la misma lista que (list 1 (list 2 3) 4)" (equal? con-cons-2 (list 1 (list 2 3) 4)) #t)
(probar "C1: la misma lista que (cons 'a (list 'b 'c))" (equal? solo-list-1 (cons 'a (list 'b 'c))) #t)
(probar "C2: la misma lista que (list (cons 1 '()) (cons 2 (list 3)))" (equal? solo-list-2 (list (cons 1 '()) (cons 2 (list 3)))) #t)
;;; predecir
; Parte D. El valor de cada expresión, como lo escribe el intérprete.
(list (list 'a) 'b)         ; ⇒ ((a) b)
(list '() '())              ; ⇒ (() ())
(list (list) (list (list))) ; ⇒ (() (()))
(list 1 '(2 3) (list 4))    ; ⇒ (1 (2 3) (4))
