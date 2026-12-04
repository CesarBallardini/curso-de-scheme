; fuentes: UCO-P1-E9
;;; propuesto
; Un polígono regular de n lados, cada uno de largo lado. Cada función usa
; la anterior:
; - perimetro: n por lado;
; - angulo-central: 360/n, en grados;
; - apotema: lado / (2 tan(α/2)), con α el ángulo central en radianes;
; - area: perímetro por apotema, dividido por 2.
; tan recibe radianes: radianes convierte grados.
; (apotema 4 2) ; ⇒ 1, aproximadamente
(define pi (* 4 (atan 1)))

; firma: numero -> numero
(define (radianes grados)
  (* grados (/ pi 180)))

; firma: numero numero -> numero
(define (perimetro n lado)
  ...)

; firma: numero -> numero
(define (angulo-central n)
  ...)

; firma: numero numero -> numero
(define (apotema n lado)
  ...)

; firma: numero numero -> numero
(define (area n lado)
  ...)
;;; solucion
(define pi (* 4 (atan 1)))

; firma: numero -> numero
(define (radianes grados)
  (* grados (/ pi 180)))

; firma: numero numero -> numero
(define (perimetro n lado)
  (* n lado))

; firma: numero -> numero
(define (angulo-central n)
  (/ 360 n))

; firma: numero numero -> numero
(define (apotema n lado)
  (/ lado (* 2 (tan (/ (radianes (angulo-central n)) 2)))))

; firma: numero numero -> numero
(define (area n lado)
  (/ (* (perimetro n lado) (apotema n lado)) 2))
;;; pruebas
(probar "(perimetro 6 5)" (perimetro 6 5) 30)
(probar "(angulo-central 6)" (angulo-central 6) 60)
(probar "(angulo-central 8)" (angulo-central 8) 45)
(probar-aprox "(apotema 4 2), el cuadrado" (apotema 4 2) 1 1e-9)
(probar-aprox "(area 4 2), el cuadrado" (area 4 2) 4 1e-9)
(probar-aprox "(apotema 6 1), el hexágono" (apotema 6 1) 0.8660254037844386 1e-9)
(probar-aprox "(area 6 1), el hexágono" (area 6 1) 2.598076211353316 1e-9)
(probar-aprox "(area 3 2), el triángulo equilátero" (area 3 2) 1.7320508075688772 1e-9)
