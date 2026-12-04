; fuentes: CS2500-S23-HW1-4
;;; propuesto
; El polinomio del ejercicio 2-3-01 y su forma de Horner, y otra forma de
; Horner con un error.
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))
(define (polinomio-horner x)
  (- (* (+ (* (- (* 2 x) 3) x) 5) x) 7))
(define (polinomio-con-error x)
  (- (* (+ (* (- (* 3 x) 4) x) 5) x) 7))

; puntos-distintos: la lista de los enteros x entre desde y hasta, en
; orden, en los que (f x) y (g x) no valen lo mismo.
; (puntos-distintos polinomio polinomio-horner -10 10) ; ⇒ ()
; firma: (numero -> numero) (numero -> numero) numero numero -> (lista-de numero)
(define (puntos-distintos f g desde hasta)
  ...)
;;; solucion
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))
(define (polinomio-horner x)
  (- (* (+ (* (- (* 2 x) 3) x) 5) x) 7))
(define (polinomio-con-error x)
  (- (* (+ (* (- (* 3 x) 4) x) 5) x) 7))

; firma: (numero -> numero) (numero -> numero) numero numero -> (lista-de numero)
(define (puntos-distintos f g desde hasta)
  (cond ((> desde hasta) '())
        ((= (f desde) (g desde)) (puntos-distintos f g (+ desde 1) hasta))
        (else (cons desde (puntos-distintos f g (+ desde 1) hasta)))))
;;; pruebas
(probar "el polinomio y su forma de Horner, de -10 a 10"
        (puntos-distintos polinomio polinomio-horner -10 10)
        '())
(probar "de -1000 a 1000"
        (puntos-distintos polinomio polinomio-horner -1000 1000)
        '())
(probar "la forma con error, de -3 a 3"
        (puntos-distintos polinomio polinomio-con-error -3 3)
        '(-3 -2 -1 2 3))
(probar "la forma con error coincide en 0 y en 1"
        (puntos-distintos polinomio polinomio-con-error 0 1)
        '())
(probar "un intervalo vacío"
        (puntos-distintos polinomio polinomio-con-error 5 4)
        '())
(probar "x por x y x más x coinciden solo en 0 y en 2"
        (puntos-distintos (lambda (x) (* x x)) (lambda (x) (+ x x)) 0 4)
        '(1 3 4))
