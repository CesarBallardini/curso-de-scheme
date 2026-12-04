; fuentes: CS2500-S23-HW1-3, PLLC-ej-equivalencia-observacional
;;; propuesto
; El polinomio p(x) = 2x³ - 3x² + 5x - 7, escrito como suma de potencias.
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))

; polinomio-horner: el mismo polinomio en la forma de Horner,
; ((2x - 3)x + 5)x - 7, sin expt.
; (polinomio-horner 2) ; ⇒ 7
(define (polinomio-horner x)
  ...)
;;; solucion
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))

(define (polinomio-horner x)
  (- (* (+ (* (- (* 2 x) 3) x) 5) x) 7))
;;; alternativa con-paso
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))

; Un paso de Horner: lo acumulado por x, más el coeficiente siguiente.
(define (paso acumulado coeficiente x)
  (+ (* acumulado x) coeficiente))

(define (polinomio-horner x)
  (paso (paso (paso 2 -3 x) 5 x) -7 x))
;;; pruebas
(probar "(polinomio-horner 2)" (polinomio-horner 2) 7)
(probar "en 0, el término independiente" (polinomio-horner 0) -7)
(probar "en 1, la suma de los coeficientes" (polinomio-horner 1) -3)
(probar "en -1" (polinomio-horner -1) -17)
(probar "en 1/2, exacto" (polinomio-horner 1/2) -5)
(probar "en 10" (polinomio-horner 10) 1743)
(probar "igual que polinomio en 3" (polinomio-horner 3) (polinomio 3))
(probar "igual que polinomio en -2/3" (polinomio-horner -2/3) (polinomio -2/3))
