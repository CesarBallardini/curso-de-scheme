; fuentes: UCO-P4-E11, UCO13-P4-E19, UNAM-P2-E7
;;; propuesto
; Las posiciones se cuentan desde 1: el primer elemento está en una posición
; impar, el segundo en una par, y así.
; en-posiciones-impares: los elementos de las posiciones 1, 3, 5, ...
; en-posiciones-pares: los de las posiciones 2, 4, 6, ...
; repartidas: la lista de dos listas, la de las posiciones impares y la de
; las pares, como si se repartieran cartas a dos personas.
; (en-posiciones-impares '(a b c d e)) ; ⇒ (a c e)
; (en-posiciones-pares '(a b c d e)) ; ⇒ (b d)
; (repartidas '(a b c d e)) ; ⇒ ((a c e) (b d))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  ...)

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  ...)
;;; solucion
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
;;; alternativa de-a-dos
; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-impares l)
  (cond ((null? l) '())
        ((null? (cdr l)) (list (car l)))
        (else (cons (car l) (en-posiciones-impares (cdr (cdr l)))))))

; firma: (lista-de a) -> (lista-de a)
(define (en-posiciones-pares l)
  (if (null? l)
      '()
      (en-posiciones-impares (cdr l))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (repartidas l)
  (list (en-posiciones-impares l) (en-posiciones-pares l)))
;;; pruebas
(probar "impares de cinco" (en-posiciones-impares '(a b c d e)) '(a c e))
(probar "impares de cuatro" (en-posiciones-impares '(a b c d)) '(a c))
(probar "impares de uno" (en-posiciones-impares '(a)) '(a))
(probar "impares de la vacía" (en-posiciones-impares '()) '())
(probar "pares de cinco" (en-posiciones-pares '(a b c d e)) '(b d))
(probar "pares de uno" (en-posiciones-pares '(a)) '())
(probar "pares de dos" (en-posiciones-pares '(1 2)) '(2))
(probar "repartidas de cinco" (repartidas '(a b c d e)) '((a c e) (b d)))
(probar "repartidas de la vacía" (repartidas '()) '(() ()))
(probar "no se pierde ninguno"
        (let ((r (repartidas '(1 2 3 4 5 6 7))))
          (+ (length (car r)) (length (car (cdr r)))))
        7)
