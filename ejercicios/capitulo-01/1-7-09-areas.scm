; fuentes: UCO-P1-E10
;;; propuesto
; area-rombo recibe las dos diagonales de un rombo y devuelve su área.
(define (area-rombo diagonal-mayor diagonal-menor)
  ...)

; area-trapecio recibe las dos bases y la altura de un trapecio, y
; devuelve su área.
(define (area-trapecio base-mayor base-menor altura)
  ...)

; area-triangulo recibe los tres lados de un triángulo y devuelve su área
; por la fórmula de Herón, con el semiperímetro en un let.
(define (area-triangulo a b c)
  ...)
;;; solucion
(define (area-rombo diagonal-mayor diagonal-menor)
  (/ (* diagonal-mayor diagonal-menor) 2))

(define (area-trapecio base-mayor base-menor altura)
  (* (/ (+ base-mayor base-menor) 2) altura))

(define (area-triangulo a b c)
  (let ((s (/ (+ a b c) 2)))
    (sqrt (* s (- s a) (- s b) (- s c)))))
;;; pruebas
(probar-aprox "rombo de diagonales 6 y 4" (area-rombo 6 4) 12 1e-9)
(probar-aprox "rombo de diagonales 5/2 y 2" (area-rombo 5/2 2) 2.5 1e-9)
(probar-aprox "rombo de diagonales 3.0 y 1.5" (area-rombo 3.0 1.5) 2.25 1e-9)
(probar-aprox "trapecio de bases 8 y 4, altura 3" (area-trapecio 8 4 3) 18 1e-9)
(probar-aprox "trapecio de bases iguales: un rectángulo" (area-trapecio 5 5 2) 10 1e-9)
(probar-aprox "trapecio de bases 7 y 3, altura 0.5" (area-trapecio 7 3 0.5) 2.5 1e-9)
(probar-aprox "triángulo de lados 3, 4 y 5" (area-triangulo 3 4 5) 6 1e-9)
(probar-aprox "triángulo de lados 5, 5 y 6" (area-triangulo 5 5 6) 12 1e-9)
(probar-aprox "triángulo equilátero de lado 2" (area-triangulo 2 2 2) 1.7320508075688772 1e-9)
(probar-aprox "triángulo degenerado: 1, 2 y 3" (area-triangulo 1 2 3) 0 1e-9)
