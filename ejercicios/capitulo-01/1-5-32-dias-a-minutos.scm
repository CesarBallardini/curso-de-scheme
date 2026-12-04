; fuentes: 6090-HW2-2
;;; propuesto
; 1. raiz-mayor recibe los coeficientes a, b y c de a·x² + b·x + c = 0,
;    con a > 0, y devuelve la mayor de sus raíces:
;    (−b + √(b² − 4·a·c)) / (2·a).
(define (raiz-mayor a b c)
  ...)
; 2. minutos recibe una cantidad de días y devuelve cuántos minutos son.
(define (minutos dias)
  ...)
; 3. hipotenusa recibe los dos catetos de un triángulo rectángulo.
(define (hipotenusa a b)
  ...)
;;; solucion
(define (raiz-mayor a b c)
  (/ (+ (- b) (sqrt (- (* b b) (* 4 a c))))
     (* 2 a)))
(define (minutos dias)
  (* dias 24 60))
(define (hipotenusa a b)
  (sqrt (+ (* a a) (* b b))))
;;; pruebas
(probar-aprox "raíz de x² − 5x + 6" (raiz-mayor 1 -5 6) 3 1e-9)
(probar-aprox "raíz de 2x² − 7x + 3" (raiz-mayor 2 -7 3) 3 1e-9)
(probar-aprox "raíz de x² − 4" (raiz-mayor 1 0 -4) 2 1e-9)
(probar-aprox "raíz de x² + 5x + 6" (raiz-mayor 1 5 6) -2 1e-9)
(probar "minutos de 1 día" (minutos 1) 1440)
(probar "minutos de una semana" (minutos 7) 10080)
(probar-aprox "minutos de medio día" (minutos 1/2) 720 1e-9)
(probar-aprox "hipotenusa de 3 y 4" (hipotenusa 3 4) 5 1e-9)
(probar-aprox "hipotenusa de 8 y 15" (hipotenusa 8 15) 17 1e-9)
