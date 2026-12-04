; fuentes: DP-5.2-20
;;; propuesto
; entre: los números de l que están entre n y m, los dos incluidos, en el
; mismo orden.
; fuera-de: los otros: los menores que n y los mayores que m.
; (entre 3 7 '(1 5 9 3 7 8)) ; ⇒ (5 3 7)
; (fuera-de 3 7 '(1 5 9 3 7 8)) ; ⇒ (1 9 8)

; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (entre n m l)
  ...)

; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (fuera-de n m l)
  ...)
;;; solucion
; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (entre n m l)
  (cond ((null? l) '())
        ((<= n (car l) m) (cons (car l) (entre n m (cdr l))))
        (else (entre n m (cdr l)))))

; firma: numero numero (lista-de numero) -> (lista-de numero)
(define (fuera-de n m l)
  (cond ((null? l) '())
        ((<= n (car l) m) (fuera-de n m (cdr l)))
        (else (cons (car l) (fuera-de n m (cdr l))))))
;;; pruebas
(probar "entre" (entre 3 7 '(1 5 9 3 7 8)) '(5 3 7))
(probar "fuera" (fuera-de 3 7 '(1 5 9 3 7 8)) '(1 9 8))
(probar "un rango de un número" (entre 4 4 '(4 5 4)) '(4 4))
(probar "un rango vacío" (entre 5 1 '(1 3 5)) '())
(probar "la vacía" (entre 0 10 '()) '())
(probar "se reparten todos" (+ (length (entre 0 5 '(-1 0 2 5 6 3))) (length (fuera-de 0 5 '(-1 0 2 5 6 3)))) 6)
