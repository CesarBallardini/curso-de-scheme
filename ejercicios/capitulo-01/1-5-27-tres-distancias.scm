; fuentes: UCO-P1-E11
;;; propuesto
; Los puntos son pares (x . y), como en el ejercicio 1-5-03. Con
; dx = x2 − x1 y dy = y2 − y1:
; 1. euclidea:  √(dx² + dy²)
(define (distancia-euclidea p q)
  ...)
; 2. manhattan: |dx| + |dy|
(define (distancia-manhattan p q)
  ...)
; 3. chebyshev: el mayor de |dx| y |dy|
(define (distancia-chebyshev p q)
  ...)
;;; solucion
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (distancia-manhattan p q)
  (+ (abs (- (car q) (car p)))
     (abs (- (cdr q) (cdr p)))))
(define (distancia-chebyshev p q)
  (max (abs (- (car q) (car p)))
       (abs (- (cdr q) (cdr p)))))
;;; alternativa con-auxiliares
(define (dx p q) (abs (- (car q) (car p))))
(define (dy p q) (abs (- (cdr q) (cdr p))))
(define (distancia-euclidea p q)
  (sqrt (+ (* (dx p q) (dx p q)) (* (dy p q) (dy p q)))))
(define (distancia-manhattan p q)
  (+ (dx p q) (dy p q)))
(define (distancia-chebyshev p q)
  (max (dx p q) (dy p q)))
;;; pruebas
(probar-aprox "euclídea de (0, 0) a (3, 4)" (distancia-euclidea '(0 . 0) '(3 . 4)) 5 1e-9)
(probar-aprox "euclídea de (1, 5) a (4, 1)" (distancia-euclidea '(1 . 5) '(4 . 1)) 5 1e-9)
(probar "manhattan de (0, 0) a (3, 4)" (distancia-manhattan '(0 . 0) '(3 . 4)) 7)
(probar "manhattan de (1, 5) a (4, 1)" (distancia-manhattan '(1 . 5) '(4 . 1)) 7)
(probar "manhattan de (-2, 3) a (2, -3)" (distancia-manhattan '(-2 . 3) '(2 . -3)) 10)
(probar "chebyshev de (0, 0) a (3, 4)" (distancia-chebyshev '(0 . 0) '(3 . 4)) 4)
(probar "chebyshev de (1, 5) a (4, 1)" (distancia-chebyshev '(1 . 5) '(4 . 1)) 4)
(probar "chebyshev de (-2, 3) a (2, -3)" (distancia-chebyshev '(-2 . 3) '(2 . -3)) 6)
