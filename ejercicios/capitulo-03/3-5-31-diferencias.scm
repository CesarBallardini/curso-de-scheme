; fuentes: CS3-fa02-mt2-P1c, FRBA08-G3-1.8/1.9, ML-3.73
;;; propuesto
; Las tres recorren los elementos de a dos vecinos, y el resultado tiene
; un elemento menos que l (ninguno si l tiene menos de dos).
; diferencias-absolutas: el valor absoluto de la diferencia entre cada
; número y el siguiente.
; diferencias-hacia-adelante: el siguiente menos cada número; con
; mediciones tomadas a intervalos iguales, aproxima la derivada.
; promedios-de-vecinos: el promedio de cada número y el siguiente.
; (diferencias-absolutas '(3 7 2 2)) ; ⇒ (4 5 0)
; (diferencias-hacia-adelante '(3 7 2 2)) ; ⇒ (4 -5 0)
; (promedios-de-vecinos '(3 7 2)) ; ⇒ (5 9/2)

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-hacia-adelante l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (promedios-de-vecinos l)
  ...)
;;; solucion
; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (abs (- (car (cdr l)) (car l)))
            (diferencias-absolutas (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-hacia-adelante l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (- (car (cdr l)) (car l))
            (diferencias-hacia-adelante (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (promedios-de-vecinos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (/ (+ (car l) (car (cdr l))) 2)
            (promedios-de-vecinos (cdr l)))))
;;; pruebas
(probar "absolutas" (diferencias-absolutas '(3 7 2 2)) '(4 5 0))
(probar "absolutas de uno" (diferencias-absolutas '(3)) '())
(probar "absolutas de la vacía" (diferencias-absolutas '()) '())
(probar "hacia adelante" (diferencias-hacia-adelante '(3 7 2 2)) '(4 -5 0))
(probar "de una recta" (diferencias-hacia-adelante '(1 3 5 7)) '(2 2 2))
(probar "de los cuadrados" (diferencias-hacia-adelante '(0 1 4 9 16)) '(1 3 5 7))
(probar "promedios" (promedios-de-vecinos '(3 7 2)) '(5 9/2))
(probar "promedios de uno" (promedios-de-vecinos '(8)) '())
