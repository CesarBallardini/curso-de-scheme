; fuentes: CHI-EJ-1.4..1.10, TEC-EX-10, CS017-F07-HW4-3, CA-ej-suma-entre, CA-2.7, CA-2.8
;;; propuesto
; Escribir cada suma como una recursión sobre su último término.
; A. (suma-de-cuadrados 3) ; ⇒ 14, que es 1 + 4 + 9. Con k = 0, vale 0.
(define (suma-de-cuadrados k)
  ...)
; B. (suma-de-cubos 3) ; ⇒ 36
(define (suma-de-cubos k)
  ...)
; C. La suma de las potencias p de 1 a k: (suma-de-potencias 2 3) ; ⇒ 14.
(define (suma-de-potencias p k)
  ...)
; D. La suma de cos(i) para i de 1 a k.
(define (suma-de-cosenos k)
  ...)
; E. La suma de 1/(i · (i + 1)) para i de 1 a k: (suma-telescopica 3) ; ⇒ 3/4.
(define (suma-telescopica k)
  ...)
; F. La suma de los enteros de a hasta b, bajando b hasta a; vale 0 si a > b.
; (suma-entre 3 6) ; ⇒ 18
(define (suma-entre a b)
  ...)
; G. La serie armónica 1 + 1/2 + ... + 1/k, y la alternada 1 − 1/2 + 1/3 − ...
; (armonica 4) ; ⇒ 25/12, (armonica-alternada 4) ; ⇒ 7/12
(define (armonica k)
  ...)
(define (armonica-alternada k)
  ...)
;;; solucion
(define (suma-de-cuadrados k)
  (if (= k 0)
      0
      (+ (* k k) (suma-de-cuadrados (- k 1)))))
(define (suma-de-cubos k)
  (if (= k 0)
      0
      (+ (* k k k) (suma-de-cubos (- k 1)))))
(define (suma-de-potencias p k)
  (if (= k 0)
      0
      (+ (expt k p) (suma-de-potencias p (- k 1)))))
(define (suma-de-cosenos k)
  (if (= k 0)
      0
      (+ (cos k) (suma-de-cosenos (- k 1)))))
(define (suma-telescopica k)
  (if (= k 0)
      0
      (+ (/ 1 (* k (+ k 1))) (suma-telescopica (- k 1)))))
(define (suma-entre a b)
  (if (> a b)
      0
      (+ b (suma-entre a (- b 1)))))
(define (armonica k)
  (if (= k 0)
      0
      (+ (/ 1 k) (armonica (- k 1)))))
(define (armonica-alternada k)
  (cond ((= k 0) 0)
        ((odd? k) (+ (/ 1 k) (armonica-alternada (- k 1))))
        (else (- (armonica-alternada (- k 1)) (/ 1 k)))))
;;; pruebas
(probar "A: (suma-de-cuadrados 3)" (suma-de-cuadrados 3) 14)
(probar "A: (suma-de-cuadrados 0)" (suma-de-cuadrados 0) 0)
(probar "A: (suma-de-cuadrados 10)" (suma-de-cuadrados 10) 385)
(probar "B: (suma-de-cubos 3)" (suma-de-cubos 3) 36)
(probar "B: (suma-de-cubos 5)" (suma-de-cubos 5) 225)
(probar "C: (suma-de-potencias 2 3)" (suma-de-potencias 2 3) 14)
(probar "C: (suma-de-potencias 3 3)" (suma-de-potencias 3 3) 36)
(probar "C: (suma-de-potencias 1 100)" (suma-de-potencias 1 100) 5050)
(probar-aprox "D: (suma-de-cosenos 2)" (suma-de-cosenos 2) 0.1241554693209974 1e-9)
(probar-aprox "D: (suma-de-cosenos 0)" (suma-de-cosenos 0) 0 1e-9)
(probar "E: (suma-telescopica 3)" (suma-telescopica 3) 3/4)
(probar "E: (suma-telescopica 9)" (suma-telescopica 9) 9/10)
(probar "F: (suma-entre 3 6)" (suma-entre 3 6) 18)
(probar "F: (suma-entre 5 5)" (suma-entre 5 5) 5)
(probar "F: (suma-entre 6 3)" (suma-entre 6 3) 0)
(probar "F: (suma-entre -2 2)" (suma-entre -2 2) 0)
(probar "G: (armonica 4)" (armonica 4) 25/12)
(probar "G: (armonica 1)" (armonica 1) 1)
(probar "G: (armonica-alternada 4)" (armonica-alternada 4) 7/12)
(probar "G: (armonica-alternada 3)" (armonica-alternada 3) 5/6)
