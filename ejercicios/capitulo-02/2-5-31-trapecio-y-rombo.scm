; fuentes: UCO-P2-E10, UCO-P2-E11
;;; propuesto
; Los cuatro vértices de un trapecio, o de un rombo, llegan en un orden
; cualquiera. Cuatro puntos se pueden partir en dos pares de tres maneras:
; (p1 p2 | p3 p4), (p1 p3 | p2 p4) y (p1 p4 | p2 p3). En un trapecio que
; no es un paralelogramo, una sola de esas particiones da dos segmentos
; paralelos: las bases. En un rombo, una sola da dos segmentos
; perpendiculares: las diagonales.
; Dadas: paralelos? y perpendiculares? (ejercicio 1-6-35), con los
; segmentos p1p2 y q1q2; distancia-euclidea (1-5-27); y distancia-a-recta
; y area-trapecio-por-vertices (2-5-20), con las bases ab y cd.
; 1. area-trapecio-desordenado: el área, con las bases deducidas.
; 2. area-rombo-desordenado: el área, la mitad del producto de las
;    diagonales deducidas.
; (area-trapecio-desordenado '(4 . 2) '(0 . 0) '(1 . 2) '(6 . 0)) ; ⇒ 9.0 (9 en Racket)
(define (paralelos? p1 p2 q1 q2)
  (= (* (- (car p2) (car p1)) (- (cdr q2) (cdr q1)))
     (* (- (cdr p2) (cdr p1)) (- (car q2) (car q1)))))
(define (perpendiculares? p1 p2 q1 q2)
  (= (+ (* (- (car p2) (car p1)) (- (car q2) (car q1)))
        (* (- (cdr p2) (cdr p1)) (- (cdr q2) (cdr q1))))
     0))
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (distancia-a-recta p a b)
  (/ (abs (- (* (- (car b) (car a)) (- (cdr p) (cdr a)))
             (* (- (cdr b) (cdr a)) (- (car p) (car a)))))
     (distancia-euclidea a b)))
(define (area-trapecio-por-vertices a b c d)
  (* (/ (+ (distancia-euclidea a b) (distancia-euclidea c d)) 2)
     (distancia-a-recta c a b)))

(define (area-trapecio-desordenado p1 p2 p3 p4)
  ...)

(define (area-rombo-desordenado p1 p2 p3 p4)
  ...)
;;; solucion
(define (paralelos? p1 p2 q1 q2)
  (= (* (- (car p2) (car p1)) (- (cdr q2) (cdr q1)))
     (* (- (cdr p2) (cdr p1)) (- (car q2) (car q1)))))
(define (perpendiculares? p1 p2 q1 q2)
  (= (+ (* (- (car p2) (car p1)) (- (car q2) (car q1)))
        (* (- (cdr p2) (cdr p1)) (- (cdr q2) (cdr q1))))
     0))
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (distancia-a-recta p a b)
  (/ (abs (- (* (- (car b) (car a)) (- (cdr p) (cdr a)))
             (* (- (cdr b) (cdr a)) (- (car p) (car a)))))
     (distancia-euclidea a b)))
(define (area-trapecio-por-vertices a b c d)
  (* (/ (+ (distancia-euclidea a b) (distancia-euclidea c d)) 2)
     (distancia-a-recta c a b)))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) (par-de numero numero) -> numero
(define (area-trapecio-desordenado p1 p2 p3 p4)
  (cond ((paralelos? p1 p2 p3 p4) (area-trapecio-por-vertices p1 p2 p3 p4))
        ((paralelos? p1 p3 p2 p4) (area-trapecio-por-vertices p1 p3 p2 p4))
        (else (area-trapecio-por-vertices p1 p4 p2 p3))))

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (mitad-del-producto p1 p2 q1 q2)
  (/ (* (distancia-euclidea p1 p2) (distancia-euclidea q1 q2)) 2))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) (par-de numero numero) -> numero
(define (area-rombo-desordenado p1 p2 p3 p4)
  (cond ((perpendiculares? p1 p2 p3 p4) (mitad-del-producto p1 p2 p3 p4))
        ((perpendiculares? p1 p3 p2 p4) (mitad-del-producto p1 p3 p2 p4))
        (else (mitad-del-producto p1 p4 p2 p3))))
;;; pruebas
(probar-aprox "un trapecio, en orden" (area-trapecio-desordenado '(0 . 0) '(6 . 0) '(4 . 2) '(1 . 2)) 9 1e-9)
(probar-aprox "el mismo, desordenado" (area-trapecio-desordenado '(4 . 2) '(0 . 0) '(1 . 2) '(6 . 0)) 9 1e-9)
(probar-aprox "otro orden" (area-trapecio-desordenado '(0 . 0) '(4 . 2) '(6 . 0) '(1 . 2)) 9 1e-9)
(probar-aprox "un trapecio con bases verticales"
              (area-trapecio-desordenado '(0 . 0) '(3 . 1) '(0 . 4) '(3 . 3)) 9 1e-9)
(probar-aprox "un rombo, en orden" (area-rombo-desordenado '(0 . 0) '(5 . 0) '(8 . 4) '(3 . 4)) 20 1e-9)
(probar-aprox "el mismo, desordenado" (area-rombo-desordenado '(8 . 4) '(5 . 0) '(0 . 0) '(3 . 4)) 20 1e-9)
(probar-aprox "un rombo con las diagonales en los ejes"
              (area-rombo-desordenado '(0 . 3) '(2 . 0) '(0 . -3) '(-2 . 0)) 12 1e-9)
(probar-aprox "otro orden" (area-rombo-desordenado '(0 . 3) '(0 . -3) '(2 . 0) '(-2 . 0)) 12 1e-9)
