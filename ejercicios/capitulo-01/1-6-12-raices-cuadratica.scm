; fuentes: P1-2, UA-S-5, PF-1..7
;;; propuesto
; discriminante recibe los coeficientes a, b y c de a·x² + b·x + c, y
; devuelve b² - 4·a·c.
(define (discriminante a b c)
  ...)

; raices recibe a, b y c, con a distinto de 0. Si la ecuación tiene
; raíces reales, devuelve el par (x1 . x2), con
;   x1 = (-b + √discriminante) / 2a   y   x2 = (-b - √discriminante) / 2a.
; Si no las tiene, devuelve #f.
(define (raices a b c)
  ...)
;;; solucion
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))

(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))
;;; pruebas
(probar "discriminante de x² - 3x + 2" (discriminante 1 -3 2) 1)
(probar "discriminante de x² + 2x + 5" (discriminante 1 2 5) -16)
(probar-aprox "x² - 3x + 2: x1" (car (raices 1 -3 2)) 2 1e-9)
(probar-aprox "x² - 3x + 2: x2" (cdr (raices 1 -3 2)) 1 1e-9)
(probar-aprox "2x² - 8: x1" (car (raices 2 0 -8)) 2 1e-9)
(probar-aprox "2x² - 8: x2" (cdr (raices 2 0 -8)) -2 1e-9)
(probar-aprox "x² - 2x + 1: raíz doble" (car (raices 1 -2 1)) 1 1e-9)
(probar-aprox "x² - 2x + 1: la otra es la misma" (cdr (raices 1 -2 1)) 1 1e-9)
(probar-aprox "-x² + x + 6: x1" (car (raices -1 1 6)) -2 1e-9)
(probar "x² + 2x + 5 no tiene raíces reales" (raices 1 2 5) #f)
