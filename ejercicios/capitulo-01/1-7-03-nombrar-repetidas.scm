; fuentes: TSPL-2.4.1, CS2500-S23-Lab1-7, HtDP2e-ej-261
;;; propuesto
; Reescribir el cuerpo de cada procedimiento con un let, de modo que cada
; subexpresión repetida aparezca una sola vez. Sin simplificar el álgebra:
; el cálculo tiene que ser el mismo.

; 1. (define (producto-de-suma-y-resta x y)
;      (* (+ (* 3 x) y) (- (* 3 x) y)))
(define (producto-de-suma-y-resta x y)
  ...)

; 2. (define (primero-y-largo p q)
;      (list (car (append p q)) (length (append p q))))
(define (primero-y-largo p q)
  ...)

; 3. (define (precio-final precio)
;      (if (> (* precio 121/100) 10000)
;          (- (* precio 121/100) 500)
;          (* precio 121/100)))
(define (precio-final precio)
  ...)
;;; solucion
(define (producto-de-suma-y-resta x y)
  (let ((triple (* 3 x)))
    (* (+ triple y) (- triple y))))

(define (primero-y-largo p q)
  (let ((unidas (append p q)))
    (list (car unidas) (length unidas))))

(define (precio-final precio)
  (let ((con-iva (* precio 121/100)))
    (if (> con-iva 10000)
        (- con-iva 500)
        con-iva)))
;;; alternativa con-auxiliares
(define (suma-por-resta a b)
  (* (+ a b) (- a b)))

(define (producto-de-suma-y-resta x y)
  (suma-por-resta (* 3 x) y))

(define (primero-y-largo-de lista)
  (list (car lista) (length lista)))

(define (primero-y-largo p q)
  (primero-y-largo-de (append p q)))

(define (con-descuento-si-supera monto)
  (if (> monto 10000)
      (- monto 500)
      monto))

(define (precio-final precio)
  (con-descuento-si-supera (* precio 121/100)))
;;; pruebas
(probar "1: (producto-de-suma-y-resta 2 1)" (producto-de-suma-y-resta 2 1) 35)
(probar "1: (producto-de-suma-y-resta 0 4)" (producto-de-suma-y-resta 0 4) -16)
(probar "1: (producto-de-suma-y-resta 1/3 1)" (producto-de-suma-y-resta 1/3 1) 0)
(probar "2: (primero-y-largo '(a b) '(c))" (primero-y-largo '(a b) '(c)) '(a 3))
(probar "2: (primero-y-largo '() '(z))" (primero-y-largo '() '(z)) '(z 1))
(probar "2: (primero-y-largo '(1 2 3) '())" (primero-y-largo '(1 2 3) '()) '(1 3))
(probar "3: (precio-final 1000)" (precio-final 1000) 1210)
(probar "3: (precio-final 10000)" (precio-final 10000) 11600)
(probar "3: con IVA justo 10000, sin descuento" (precio-final 1000000/121) 10000)
(probar "3: (precio-final 9000)" (precio-final 9000) 10390)
