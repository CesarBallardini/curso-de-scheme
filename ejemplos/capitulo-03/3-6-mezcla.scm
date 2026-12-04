; fuentes: ML-3.64, ML-3.66, UCO-P4-E12, UNAM-P2-E8, HtDP2e-ej-394, UCO-P4-E13
; mezcla: una sola lista ordenada con los elementos de dos listas
; ordenadas, repetidos incluidos. Se comparan los dos primeros: el menor
; va adelante, y la mezcla sigue con lo que queda.
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

(mezcla '(1 4 6) '(2 3 7 8))                   ; ⇒ (1 2 3 4 6 7 8)
(mezcla '(1 3) '(1 2 3))                       ; ⇒ (1 1 2 3 3)
(mezcla '() '(5 9))                            ; ⇒ (5 9)
(mezcla '(5 9) '())                            ; ⇒ (5 9)

; La traza de (mezcla '(1 4) '(2 3)): cada renglón vale lo mismo. Una
; vez avanza la primera lista y otra la segunda.
(cons 1 (mezcla '(4) '(2 3)))                  ; ⇒ (1 2 3 4)
(cons 1 (cons 2 (mezcla '(4) '(3))))           ; ⇒ (1 2 3 4)
(cons 1 (cons 2 (cons 3 (mezcla '(4) '()))))   ; ⇒ (1 2 3 4)
(cons 1 (cons 2 (cons 3 '(4))))                ; ⇒ (1 2 3 4)

; repartidas, del ejercicio 3-2-22: los elementos de las posiciones
; impares y los de las pares, en una lista de dos listas.
; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (if (null? l)
      '()
      (cons (car l) (en-posiciones-pares (cdr l)))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))

(repartidas '(5 2 8 1 9 3))                    ; ⇒ ((5 8 9) (2 1 3))

; ordenada-por-mezcla: la lista se reparte en dos mitades, cada mitad se
; ordena, y las dos mitades ordenadas se mezclan. Una lista de cero o un
; elemento ya está ordenada.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-mezcla l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (repartidas l)))
        (mezcla (ordenada-por-mezcla (car mitades))
                (ordenada-por-mezcla (car (cdr mitades)))))))

(ordenada-por-mezcla '(5 2 8 1 9 3))           ; ⇒ (1 2 3 5 8 9)
(ordenada-por-mezcla '(4 4 1))                 ; ⇒ (1 4 4)
(ordenada-por-mezcla '())                      ; ⇒ ()

; Las mitades de (5 2 8 1 9 3), ordenadas cada una, y su mezcla.
(ordenada-por-mezcla '(5 8 9))                 ; ⇒ (5 8 9)
(ordenada-por-mezcla '(2 1 3))                 ; ⇒ (1 2 3)
(mezcla '(5 8 9) '(1 2 3))                     ; ⇒ (1 2 3 5 8 9)
