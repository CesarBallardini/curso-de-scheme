; fuentes: 61A-L1b.3, CHI-EJ-1.2, FT98-PS1-T1
;;; propuesto
; suma-de-cuadrados-de-los-mayores recibe tres números y devuelve la suma
; de los cuadrados de los dos mayores.
(define (suma-de-cuadrados-de-los-mayores a b c)
  ...)
;;; solucion
(define (cuadrado x)
  (* x x))

(define (suma-de-cuadrados x y)
  (+ (cuadrado x) (cuadrado y)))

(define (suma-de-cuadrados-de-los-mayores a b c)
  (cond ((and (<= a b) (<= a c)) (suma-de-cuadrados b c))
        ((and (<= b a) (<= b c)) (suma-de-cuadrados a c))
        (else (suma-de-cuadrados a b))))
;;; alternativa restando-el-menor
(define (cuadrado x)
  (* x x))

(define (suma-de-cuadrados-de-los-mayores a b c)
  (- (+ (cuadrado a) (cuadrado b) (cuadrado c))
     (cuadrado (min a b c))))
;;; pruebas
(probar "1, 2 y 3" (suma-de-cuadrados-de-los-mayores 1 2 3) 13)
(probar "3, 2 y 1" (suma-de-cuadrados-de-los-mayores 3 2 1) 13)
(probar "2, 1 y 3" (suma-de-cuadrados-de-los-mayores 2 1 3) 13)
(probar "dos iguales y menores: 1, 1 y 5" (suma-de-cuadrados-de-los-mayores 1 1 5) 26)
(probar "dos iguales y mayores: 5, 1 y 5" (suma-de-cuadrados-de-los-mayores 5 1 5) 50)
(probar "los tres iguales" (suma-de-cuadrados-de-los-mayores 4 4 4) 32)
(probar "negativos: -3, -1 y -2" (suma-de-cuadrados-de-los-mayores -3 -1 -2) 5)
(probar "racionales" (suma-de-cuadrados-de-los-mayores 1/2 1/3 1) 5/4)
