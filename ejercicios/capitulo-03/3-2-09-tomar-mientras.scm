; fuentes: FRBA-G4-OSL14/15
;;; propuesto
; Tres prefijos: los elementos del principio de la lista que cumplen una
; condición, hasta el primero que no la cumple (sin incluirlo).
; pares-del-principio: los pares del principio de una lista de enteros.
; divisores-del-principio: los del principio que dividen a n.
; no-divisores-del-principio: los del principio que no dividen a n.
; (pares-del-principio '(2 8 3 4)) ; ⇒ (2 8)
; (divisores-del-principio 12 '(1 2 3 5 6)) ; ⇒ (1 2 3)
; (no-divisores-del-principio 12 '(5 7 4 9)) ; ⇒ (5 7)

; firma: (lista-de numero) -> (lista-de numero)
(define (pares-del-principio l)
  ...)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (divisores-del-principio n l)
  ...)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (no-divisores-del-principio n l)
  ...)
;;; solucion
; firma: (lista-de numero) -> (lista-de numero)
(define (pares-del-principio l)
  (cond ((null? l) '())
        ((even? (car l)) (cons (car l) (pares-del-principio (cdr l))))
        (else '())))

; firma: numero numero -> booleano
(define (divide? d n)
  (= (remainder n d) 0))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (divisores-del-principio n l)
  (cond ((null? l) '())
        ((divide? (car l) n) (cons (car l) (divisores-del-principio n (cdr l))))
        (else '())))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (no-divisores-del-principio n l)
  (cond ((null? l) '())
        ((divide? (car l) n) '())
        (else (cons (car l) (no-divisores-del-principio n (cdr l))))))
;;; pruebas
(probar "pares: dos del principio" (pares-del-principio '(2 8 3 4)) '(2 8))
(probar "pares: el primero es impar" (pares-del-principio '(1 2 4)) '())
(probar "pares: todos" (pares-del-principio '(0 -2 6)) '(0 -2 6))
(probar "pares: la vacía" (pares-del-principio '()) '())
(probar "divisores: tres" (divisores-del-principio 12 '(1 2 3 5 6)) '(1 2 3))
(probar "divisores: ninguno" (divisores-del-principio 12 '(5 6)) '())
(probar "divisores: todos" (divisores-del-principio 30 '(2 3 5)) '(2 3 5))
(probar "no divisores: dos" (no-divisores-del-principio 12 '(5 7 4 9)) '(5 7))
(probar "no divisores: el primero divide" (no-divisores-del-principio 12 '(4 5)) '())
(probar "no divisores: la vacía" (no-divisores-del-principio 12 '()) '())
