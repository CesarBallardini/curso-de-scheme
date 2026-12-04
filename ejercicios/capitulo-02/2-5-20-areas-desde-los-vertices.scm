; fuentes: UCO-P1-E12, UCO-P1-E15, UCO-P4-E5
;;; propuesto
; Un punto es un par (x . y). Dadas: distancia-euclidea (ejercicio 1-5-27)
; y area-triangulo, con la fórmula de Herón (ejercicio 1-7-09).
; 1. area-por-vertices: el área del triángulo de vértices p, q, r, con Herón.
; 2. distancia-a-recta: la distancia del punto p a la recta que pasa por
;    a y b: |(b - a) × (p - a)| / |b - a|, donde × da
;    (xb - xa)(yp - ya) - (yb - ya)(xp - xa).
; 3. area-trapecio-por-vertices: el área del trapecio abcd, con las bases
;    ab y cd paralelas: la semisuma de las bases por la altura, que es la
;    distancia de c a la recta ab.
; 4. determinante: el de una matriz 3 × 3 dada como tres filas, cada una
;    una lista de tres números.
; 5. area-por-determinante: el valor absoluto del determinante de las
;    filas (x y 1) de los tres vértices, dividido por 2.
; (area-por-determinante '(0 . 0) '(4 . 0) '(0 . 3)) ; ⇒ 6
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

(define (area-triangulo a b c)
  (let ((s (/ (+ a b c) 2)))
    (sqrt (* s (- s a) (- s b) (- s c)))))

(define (area-por-vertices p q r)
  ...)

(define (distancia-a-recta p a b)
  ...)

(define (area-trapecio-por-vertices a b c d)
  ...)

(define (determinante f1 f2 f3)
  ...)

(define (area-por-determinante p q r)
  ...)
;;; solucion
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

(define (area-triangulo a b c)
  (let ((s (/ (+ a b c) 2)))
    (sqrt (* s (- s a) (- s b) (- s c)))))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> numero
(define (area-por-vertices p q r)
  (area-triangulo (distancia-euclidea p q)
                  (distancia-euclidea q r)
                  (distancia-euclidea r p)))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> numero
(define (distancia-a-recta p a b)
  (/ (abs (- (* (- (car b) (car a)) (- (cdr p) (cdr a)))
             (* (- (cdr b) (cdr a)) (- (car p) (car a)))))
     (distancia-euclidea a b)))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) (par-de numero numero) -> numero
(define (area-trapecio-por-vertices a b c d)
  (* (/ (+ (distancia-euclidea a b) (distancia-euclidea c d)) 2)
     (distancia-a-recta c a b)))

; firma: (lista-de numero) (lista-de numero) (lista-de numero) -> numero
(define (determinante f1 f2 f3)
  (let ((a (car f1)) (b (cadr f1)) (c (caddr f1))
        (d (car f2)) (e (cadr f2)) (f (caddr f2))
        (g (car f3)) (h (cadr f3)) (i (caddr f3)))
    (+ (* a (- (* e i) (* f h)))
       (- (* b (- (* d i) (* f g))))
       (* c (- (* d h) (* e g))))))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> numero
(define (area-por-determinante p q r)
  (/ (abs (determinante (list (car p) (cdr p) 1)
                        (list (car q) (cdr q) 1)
                        (list (car r) (cdr r) 1)))
     2))
;;; pruebas
(probar-aprox "(area-por-vertices '(0 . 0) '(4 . 0) '(0 . 3))"
              (area-por-vertices '(0 . 0) '(4 . 0) '(0 . 3)) 6 1e-9)
(probar-aprox "otro triángulo" (area-por-vertices '(1 . 1) '(5 . 2) '(2 . 6)) 19/2 1e-9)
(probar-aprox "(distancia-a-recta '(3 . 4) '(0 . 0) '(1 . 0))"
              (distancia-a-recta '(3 . 4) '(0 . 0) '(1 . 0)) 4 1e-9)
(probar-aprox "a una recta oblicua" (distancia-a-recta '(0 . 2) '(0 . 0) '(1 . 1))
              1.4142135623730951 1e-9)
(probar-aprox "(area-trapecio-por-vertices '(0 . 0) '(6 . 0) '(4 . 2) '(1 . 2))"
              (area-trapecio-por-vertices '(0 . 0) '(6 . 0) '(4 . 2) '(1 . 2)) 9 1e-9)
(probar "(determinante '(1 2 3) '(4 5 6) '(7 8 10))"
        (determinante '(1 2 3) '(4 5 6) '(7 8 10)) -3)
(probar "la identidad" (determinante '(1 0 0) '(0 1 0) '(0 0 1)) 1)
(probar "(area-por-determinante '(0 . 0) '(4 . 0) '(0 . 3))"
        (area-por-determinante '(0 . 0) '(4 . 0) '(0 . 3)) 6)
(probar "exacta, con los vértices al revés"
        (area-por-determinante '(2 . 6) '(5 . 2) '(1 . 1)) 19/2)
(probar "tres puntos alineados" (area-por-determinante '(0 . 0) '(1 . 1) '(3 . 3)) 0)
