; fuentes: UA-P01-E6a, HtDP2e-ej-11, PRE-5.1, CA-6.26
;;; propuesto
; Parte A. Un punto del plano es un par (x . y): '(3 . 4) es el punto
; (3, 4). distancia recibe dos puntos y devuelve la distancia entre ellos.
(define (distancia p q)
  ...)

; Parte B. Ahora un punto se arma con punto y se lee con punto-x y
; punto-y. Por dentro es una lista de dos elementos, pero eso no
; debería importar: distancia-abstracta hace lo mismo que distancia, y
; usa solo punto-x y punto-y, sin car, cdr ni cadr.
(define (punto x y) (list x y))
(define (punto-x p) (car p))
(define (punto-y p) (cadr p))
(define (distancia-abstracta p q)
  ...)
;;; solucion
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

(define (punto x y) (list x y))
(define (punto-x p) (car p))
(define (punto-y p) (cadr p))
(define (distancia-abstracta p q)
  (sqrt (+ (* (- (punto-x q) (punto-x p)) (- (punto-x q) (punto-x p)))
           (* (- (punto-y q) (punto-y p)) (- (punto-y q) (punto-y p))))))
;;; alternativa con-let
(define (distancia p q)
  (let ((dx (- (car q) (car p)))
        (dy (- (cdr q) (cdr p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

(define (punto x y) (list x y))
(define (punto-x p) (car p))
(define (punto-y p) (cadr p))
(define (distancia-abstracta p q)
  (let ((dx (- (punto-x q) (punto-x p)))
        (dy (- (punto-y q) (punto-y p))))
    (sqrt (+ (* dx dx) (* dy dy)))))
;;; pruebas
(probar-aprox "del origen a (3, 4)" (distancia '(0 . 0) '(3 . 4)) 5 1e-9)
(probar-aprox "de (1, 2) a (4, 6)" (distancia '(1 . 2) '(4 . 6)) 5 1e-9)
(probar-aprox "con coordenadas negativas: de (-2, -1) a (4, 7)" (distancia '(-2 . -1) '(4 . 7)) 10 1e-9)
(probar-aprox "un punto consigo mismo" (distancia '(2.5 . -3) '(2.5 . -3)) 0 1e-9)
(probar-aprox "al origen, como en 1-2-02: (5, 12)" (distancia '(5 . 12) '(0 . 0)) 13 1e-9)
(probar-aprox "no importa el orden de los puntos" (distancia '(7 . 1) '(1 . 9)) (distancia '(1 . 9) '(7 . 1)) 1e-9)
(probar-aprox "sobre una misma vertical" (distancia '(1 . 1) '(1 . 8)) 7 1e-9)
(probar-aprox "B: de (1, 2) a (4, 6)" (distancia-abstracta (punto 1 2) (punto 4 6)) 5 1e-9)
(probar-aprox "B: con coordenadas negativas: de (-2, -1) a (4, 7)" (distancia-abstracta (punto -2 -1) (punto 4 7)) 10 1e-9)
(probar-aprox "B: un punto consigo mismo" (distancia-abstracta (punto 2.5 -3) (punto 2.5 -3)) 0 1e-9)
(probar-aprox "B: igual que distancia con los mismos números" (distancia-abstracta (punto 7 1) (punto 1 9)) (distancia '(7 . 1) '(1 . 9)) 1e-9)
