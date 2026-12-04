; fuentes: L5-ej16
;;; propuesto
; Un punto es una lista (x y).
; suma-de-puntos: el punto cuyas coordenadas son la suma de las x y la suma
; de las y de una lista de puntos.
; centroide: el punto medio de una lista no vacía de puntos: el promedio de
; las x y el promedio de las y. Usar let para recorrer la lista una sola
; vez con suma-de-puntos.
; (suma-de-puntos '((0 0) (4 0) (2 6))) ; ⇒ (6 6)
; (centroide '((0 0) (4 0) (2 6))) ; ⇒ (2 2)

; firma: (lista-de punto) -> punto
(define (suma-de-puntos puntos)
  ...)

; firma: (lista-no-vacia-de punto) -> punto
(define (centroide puntos)
  ...)
;;; solucion
; firma: (lista-de punto) -> punto
(define (suma-de-puntos puntos)
  (if (null? puntos)
      (list 0 0)
      (let ((del-resto (suma-de-puntos (cdr puntos))))
        (list (+ (car (car puntos)) (car del-resto))
              (+ (car (cdr (car puntos))) (car (cdr del-resto)))))))

; firma: (lista-no-vacia-de punto) -> punto
(define (centroide puntos)
  (let ((suma (suma-de-puntos puntos))
        (n (length puntos)))
    (list (/ (car suma) n) (/ (car (cdr suma)) n))))
;;; pruebas
(probar "suma de tres puntos" (suma-de-puntos '((0 0) (4 0) (2 6))) '(6 6))
(probar "suma de ninguno" (suma-de-puntos '()) '(0 0))
(probar "centroide de un triángulo" (centroide '((0 0) (4 0) (2 6))) '(2 2))
(probar "centroide con fracciones" (centroide '((0 0) (1 0) (0 1))) '(1/3 1/3))
(probar "centroide de un punto" (centroide '((5 -3))) '(5 -3))
(probar-aprox "inexacto: la x" (car (centroide '((0.5 1.5) (2.5 3.0)))) 1.5 1e-9)
(probar-aprox "inexacto: la y" (car (cdr (centroide '((0.5 1.5) (2.5 3.0))))) 2.25 1e-9)
