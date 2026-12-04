; fuentes: TEC-EX-18..21, FRBA08-G3-1.27
;;; propuesto
; ordenada-por-seleccion: los mismos números, de menor a mayor. El mínimo
; va primero, y después el resto ordenado, sin ese mínimo.
; minimo (3-4-01) y sin-primero (3.2) ya están escritas.
; (ordenada-por-seleccion '(4 1 3 1)) ; ⇒ (1 1 3 4)

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-seleccion l)
  ...)
;;; solucion
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; La recursión no va sobre el cdr sino sobre la lista sin su mínimo, que
; también tiene un elemento menos.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-seleccion l)
  (if (null? l)
      '()
      (let ((m (minimo l)))
        (cons m (ordenada-por-seleccion (sin-primero m l))))))
;;; pruebas
(probar "con repetidos" (ordenada-por-seleccion '(4 1 3 1)) '(1 1 3 4))
(probar "la vacía" (ordenada-por-seleccion '()) '())
(probar "ya ordenada" (ordenada-por-seleccion '(1 2 3)) '(1 2 3))
(probar "al revés" (ordenada-por-seleccion '(5 4 3 2 1)) '(1 2 3 4 5))
(probar "negativos" (ordenada-por-seleccion '(0 -3 7 -1)) '(-3 -1 0 7))
(probar "como sort" (ordenada-por-seleccion '(9 2 7 2 8 1)) (sort '(9 2 7 2 8 1) <))
