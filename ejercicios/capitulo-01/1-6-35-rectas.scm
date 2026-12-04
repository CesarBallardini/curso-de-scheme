; fuentes: UCO-P2-E9
;;; propuesto
; Una recta del plano se da por dos de sus puntos, y cada punto es un par
; (x . y). La recta que pasa por p1 y p2 tiene la dirección
; (x2 - x1, y2 - y1). Dos rectas son paralelas si sus direcciones son
; proporcionales, y perpendiculares si el producto escalar de sus
; direcciones es 0.
; 1. paralelas? recibe los dos puntos de una recta y los dos de la otra.
(define (paralelas? p1 p2 q1 q2)
  ...)
; 2. perpendiculares? recibe lo mismo.
(define (perpendiculares? p1 p2 q1 q2)
  ...)
;;; solucion
(define (paralelas? p1 p2 q1 q2)
  (= (* (- (car p2) (car p1)) (- (cdr q2) (cdr q1)))
     (* (- (cdr p2) (cdr p1)) (- (car q2) (car q1)))))

(define (perpendiculares? p1 p2 q1 q2)
  (= (+ (* (- (car p2) (car p1)) (- (car q2) (car q1)))
        (* (- (cdr p2) (cdr p1)) (- (cdr q2) (cdr q1))))
     0))
;;; pruebas
(probar "y = x e y = x + 1 son paralelas" (paralelas? '(0 . 0) '(1 . 1) '(0 . 1) '(2 . 3)) #t)
(probar "y = x e y = -x no son paralelas" (paralelas? '(0 . 0) '(1 . 1) '(0 . 0) '(1 . -1)) #f)
(probar "dos verticales son paralelas" (paralelas? '(1 . 0) '(1 . 5) '(3 . 2) '(3 . 7)) #t)
(probar "y = x e y = -x son perpendiculares" (perpendiculares? '(0 . 0) '(1 . 1) '(0 . 0) '(1 . -1)) #t)
(probar "una vertical y una horizontal" (perpendiculares? '(1 . 0) '(1 . 5) '(0 . 2) '(4 . 2)) #t)
(probar "y = x e y = x + 1 no son perpendiculares" (perpendiculares? '(0 . 0) '(1 . 1) '(0 . 1) '(2 . 3)) #f)
(probar "pendientes 2 y -1/2" (perpendiculares? '(0 . 0) '(1 . 2) '(0 . 0) '(2 . -1)) #t)
