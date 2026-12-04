; fuentes: C311-a0-4, C311-a0-5
;;; propuesto
(define pi 3.141592653589793)
; 1. medidas-circulo recibe el radio y devuelve una lista de dos números:
;    el área y el perímetro del círculo.
(define (medidas-circulo radio)
  ...)
; 2. medidas-rectangulo recibe una lista con los dos lados de un
;    rectángulo y devuelve la lista de su área y su perímetro.
(define (medidas-rectangulo lados)
  ...)
;;; solucion
(define pi 3.141592653589793)
(define (medidas-circulo radio)
  (list (* pi radio radio)
        (* 2 pi radio)))
(define (medidas-rectangulo lados)
  (list (* (car lados) (cadr lados))
        (* 2 (+ (car lados) (cadr lados)))))
;;; pruebas
(probar "círculo: una lista de dos" (length (medidas-circulo 1)) 2)
(probar-aprox "círculo de radio 1: área" (car (medidas-circulo 1)) 3.141592653589793 1e-9)
(probar-aprox "círculo de radio 1: perímetro" (cadr (medidas-circulo 1)) 6.283185307179586 1e-9)
(probar-aprox "círculo de radio 3: área" (car (medidas-circulo 3)) 28.274333882308138 1e-9)
(probar-aprox "círculo de radio 3: perímetro" (cadr (medidas-circulo 3)) 18.84955592153876 1e-9)
(probar "rectángulo de 3 por 4" (medidas-rectangulo '(3 4)) '(12 14))
(probar "rectángulo de 1/2 por 6" (medidas-rectangulo '(1/2 6)) '(3 13))
(probar "cuadrado de lado 5" (medidas-rectangulo (list 5 5)) '(25 20))
