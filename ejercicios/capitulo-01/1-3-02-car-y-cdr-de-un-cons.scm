; fuentes: FRSF-carcdr-ej2, FRSF-carcdr-ej3, UA-P01-E2, UA-P01-E3, 61A-L4.2, TLS-1.20-1.37, CA-ej-nim-pares
; Escribir el valor de cada expresión como lo escribe el intérprete, sin
; comilla: mate, (1 . 2), (). Si la expresión da un error, se escribe error.
;;; predecir
; Parte A. Para cada x y l, el valor de (car (cons x l)) y de (cdr (cons x l)).
(define x 'mate)
(define l '(dulce))
(car (cons x l))                         ; ⇒ mate
(cdr (cons x l))                         ; ⇒ (dulce)
(define x '(yerba mate))
(define l '(con azucar))
(car (cons x l))                         ; ⇒ (yerba mate)
(cdr (cons x l))                         ; ⇒ (con azucar)
(define x 'mate)
(define l '())
(car (cons x l))                         ; ⇒ mate
(cdr (cons x l))                         ; ⇒ ()
(define x '())
(define l '())
(car (cons x l))                         ; ⇒ ()
(cdr (cons x l))                         ; ⇒ ()
(define x 3)
(define l 4)
(car (cons x l))                         ; ⇒ 3
(cdr (cons x l))                         ; ⇒ 4
;;; predecir
; Parte B. El valor de cada expresión.
(cons 'x 'y)                             ; ⇒ (x . y)
(cons 'x '(y))                           ; ⇒ (x y)
(cons (cons 1 2) (cons 3 4))             ; ⇒ ((1 . 2) 3 . 4)
(car (car '((a) b)))                     ; ⇒ a
(cdr '(()))                              ; ⇒ ()
(car 5)                                  ; ⇒ error
(cons 'a (list 'b 'c))                   ; ⇒ (a b c)
(list 'a (list 'b 'c))                   ; ⇒ (a (b c))
(car '())                                ; ⇒ error
(cdr 'ombu)                              ; ⇒ error
(cdr (car '((ombu tala) ceibo)))         ; ⇒ (tala)
(car (cdr (cdr '(ceibo (ombu) tala))))   ; ⇒ tala
