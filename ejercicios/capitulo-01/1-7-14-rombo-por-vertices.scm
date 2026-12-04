; fuentes: UCO-P1-E13
;;; propuesto
; Un punto del plano es un par (x . y). area-rombo-por-vertices recibe los
; cuatro vértices de un rombo, en el orden en que se recorre su borde, y
; devuelve su área. Las diagonales unen el primer vértice con el tercero,
; y el segundo con el cuarto: nombrar sus largos con un let.
(define (area-rombo-por-vertices p1 p2 p3 p4)
  ...)
;;; solucion
(define (distancia p q)
  (let ((dx (- (car q) (car p)))
        (dy (- (cdr q) (cdr p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

(define (area-rombo-por-vertices p1 p2 p3 p4)
  (let ((diagonal-1 (distancia p1 p3))
        (diagonal-2 (distancia p2 p4)))
    (/ (* diagonal-1 diagonal-2) 2)))
;;; pruebas
(probar-aprox "diagonales sobre los ejes: 6 y 4" (area-rombo-por-vertices '(0 . 2) '(3 . 0) '(0 . -2) '(-3 . 0)) 12 1e-9)
(probar-aprox "un cuadrado de lado 1" (area-rombo-por-vertices '(0 . 0) '(1 . 0) '(1 . 1) '(0 . 1)) 1 1e-9)
(probar-aprox "un rombo inclinado" (area-rombo-por-vertices '(1 . 1) '(4 . 2) '(5 . 5) '(2 . 4)) 8 1e-9)
(probar-aprox "empezando por otro vértice" (area-rombo-por-vertices '(3 . 0) '(0 . -2) '(-3 . 0) '(0 . 2)) 12 1e-9)
(probar-aprox "con coordenadas decimales" (area-rombo-por-vertices '(0 . 1.5) '(1 . 0) '(0 . -1.5) '(-1 . 0)) 3 1e-9)
