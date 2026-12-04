; fuentes: ST98-PS1-T2, FRBA-G1-E3/E4, PRE-1.5a, CA-1.2, CA-1.14
;;; propuesto
; 1. cubo recibe un número y devuelve su cubo. Escribirlo con lambda
;    explícito: (define cubo (lambda ...)).
(define cubo
  ...)
; 2. area-rectangulo recibe la base y la altura de un rectángulo y
;    devuelve su área. Escribirlo con el define corto.
(define (area-rectangulo base altura)
  ...)
; 3. suma-de-dos recibe dos números y devuelve su suma. Con la forma
;    que se prefiera.
...
; 4. con-iva recibe un precio y devuelve el precio con el 21 % de IVA,
;    la cuenta del ejemplo de lambda. Con lambda explícito.
(define con-iva
  ...)
; 5. promedio-de-dos recibe dos números y devuelve su promedio. Con la
;    forma que se prefiera.
...
;;; solucion
(define cubo
  (lambda (x) (* x x x)))
(define (area-rectangulo base altura)
  (* base altura))
(define (suma-de-dos a b)
  (+ a b))
(define con-iva
  (lambda (precio) (* precio 121/100)))
(define (promedio-de-dos a b)
  (/ (+ a b) 2))
;;; alternativa formas-cambiadas
(define (cubo x)
  (* x x x))
(define area-rectangulo
  (lambda (base altura) (* base altura)))
(define suma-de-dos
  (lambda (a b) (+ a b)))
(define (con-iva precio)
  (* precio 121/100))
(define promedio-de-dos
  (lambda (a b) (/ (+ a b) 2)))
;;; pruebas
(probar "cubo de 3" (cubo 3) 27)
(probar "cubo de -2" (cubo -2) -8)
(probar "cubo de 1/2" (cubo 1/2) 1/8)
(probar "área de 4 por 7" (area-rectangulo 4 7) 28)
(probar-aprox "área de 2.5 por 2" (area-rectangulo 2.5 2) 5 1e-9)
(probar "suma de 2 y 3" (suma-de-dos 2 3) 5)
(probar "suma de -1 y 1" (suma-de-dos -1 1) 0)
(probar "suma de 1/2 y 1/3" (suma-de-dos 1/2 1/3) 5/6)
(probar-aprox "con IVA: 1000" (con-iva 1000) 1210 1e-9)
(probar-aprox "con IVA: 250" (con-iva 250) 302.5 1e-9)
(probar-aprox "con IVA: 0" (con-iva 0) 0 1e-9)
(probar-aprox "promedio de 4 y 10" (promedio-de-dos 4 10) 7 1e-9)
(probar-aprox "promedio de 3 y 4" (promedio-de-dos 3 4) 3.5 1e-9)
(probar-aprox "promedio de -6 y 6" (promedio-de-dos -6 6) 0 1e-9)
(probar-aprox "promedio de 9 y 1, en el otro orden" (promedio-de-dos 9 1) 5 1e-9)
