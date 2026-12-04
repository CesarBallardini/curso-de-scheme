; fuentes: ML-3.50, ML-3.54, MIC-10.2
;;; propuesto
; productos: el producto de cada sublista de una lista de listas de
; números.
; restas-desde-la-derecha: la resta desde la derecha de cada sublista.
; Las dos usan una reducción ya escrita, en el ejercicio 3-4-17 y en la
; sección 3.4.
; (productos '((2 3) (4) ())) ; ⇒ (6 4 1)
; (restas-desde-la-derecha '((10 4 1) (5))) ; ⇒ (7 5)

; firma: (lista-de numero) -> numero
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))

; La resta desde la derecha: (a b c) da a - (b - (c - 0)).
; firma: (lista-de numero) -> numero
(define (resta-desde-la-derecha l)
  (if (null? l)
      0
      (- (car l) (resta-desde-la-derecha (cdr l)))))

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (productos ls)
  ...)

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (restas-desde-la-derecha ls)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (producto l)
  (if (null? l)
      1
      (* (car l) (producto (cdr l)))))

; firma: (lista-de numero) -> numero
(define (resta-desde-la-derecha l)
  (if (null? l)
      0
      (- (car l) (resta-desde-la-derecha (cdr l)))))

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (productos ls)
  (if (null? ls)
      '()
      (cons (producto (car ls)) (productos (cdr ls)))))

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (restas-desde-la-derecha ls)
  (if (null? ls)
      '()
      (cons (resta-desde-la-derecha (car ls))
            (restas-desde-la-derecha (cdr ls)))))
;;; pruebas
(probar "productos" (productos '((2 3) (4) ())) '(6 4 1))
(probar "productos de ninguna" (productos '()) '())
(probar "productos con fracciones" (productos '((1/2 4) (3 3 3))) '(2 27))
(probar "restas" (restas-desde-la-derecha '((10 4 1) (5))) '(7 5))
(probar "restas con la vacía" (restas-desde-la-derecha '(() (1 2))) '(0 -1))
(probar "restas de ninguna" (restas-desde-la-derecha '()) '())
