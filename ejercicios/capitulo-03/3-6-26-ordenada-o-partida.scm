; fuentes: NAV-9.18
;;; propuesto
; ordenada-o-partida: si la lista de números viene de mayor a menor (cada
; uno mayor o igual que el siguiente), el par (pares . impares) de sus
; números pares y sus números impares; si no, la lista ordenada de menor a
; mayor.
; no-creciente?: si cada número es mayor o igual que el siguiente.
; ordenada-por-insercion, pares e impares ya están escritas.
; (ordenada-o-partida '(9 6 5 2)) ; ⇒ ((6 2) 9 5)
; (ordenada-o-partida '(5 9 2)) ; ⇒ (2 5 9)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: (lista-de entero) -> (lista-de entero)
(define (pares l)
  (cond ((null? l) '())
        ((even? (car l)) (cons (car l) (pares (cdr l))))
        (else (pares (cdr l)))))

; firma: (lista-de entero) -> (lista-de entero)
(define (impares l)
  (cond ((null? l) '())
        ((odd? (car l)) (cons (car l) (impares (cdr l))))
        (else (impares (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (no-creciente? l)
  ...)

; firma: (lista-de entero) -> (par-de (lista-de entero) (lista-de entero)) o (lista-de entero)
(define (ordenada-o-partida l)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: (lista-de entero) -> (lista-de entero)
(define (pares l)
  (cond ((null? l) '())
        ((even? (car l)) (cons (car l) (pares (cdr l))))
        (else (pares (cdr l)))))

; firma: (lista-de entero) -> (lista-de entero)
(define (impares l)
  (cond ((null? l) '())
        ((odd? (car l)) (cons (car l) (impares (cdr l))))
        (else (impares (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (no-creciente? l)
  (cond ((or (null? l) (null? (cdr l))) #t)
        (else (and (>= (car l) (car (cdr l)))
                   (no-creciente? (cdr l))))))

; firma: (lista-de entero) -> (par-de (lista-de entero) (lista-de entero)) o (lista-de entero)
(define (ordenada-o-partida l)
  (if (no-creciente? l)
      (cons (pares l) (impares l))
      (ordenada-por-insercion l)))
;;; pruebas
(probar "de mayor a menor" (ordenada-o-partida '(9 6 5 2)) '((6 2) 9 5))
(probar "desordenada" (ordenada-o-partida '(5 9 2)) '(2 5 9))
(probar "con empates" (ordenada-o-partida '(4 4 3)) '((4 4) 3))
(probar "creciente" (ordenada-o-partida '(1 2 3)) '(1 2 3))
(probar "la vacía" (ordenada-o-partida '()) '(()))
(probar "no creciente" (no-creciente? '(7 7 1)) #t)
(probar "creciente al final" (no-creciente? '(7 1 2)) #f)
