; fuentes: CHI-EJ-1.17
;;; propuesto
; El ejercicio 1-5-02 escribió cada conversor de unidades por separado.
; Todos multiplican por un factor y algunos, además, suman algo.
; A. conversor: recibe un factor y un desplazamiento, y devuelve la
;    función que lleva x a factor · x + desplazamiento.
; B. Redefinir con conversor, en una línea cada uno, los conversores de
;    1-5-02: fahrenheit (de grados Celsius a Fahrenheit, F = C · 9/5 + 32),
;    celsius (la inversa), kilometros (de millas a kilómetros; una milla
;    mide 1.609344 km) y millas (la inversa). Los factores y los
;    desplazamientos de las temperaturas, con racionales exactos.
; C. pesos recibe un monto en otra moneda y la cotización, en pesos por
;    unidad de esa moneda. Redefinirla con conversor.
; ((conversor 2 1) 5)                              ; ⇒ 11
; (fahrenheit 100)                                 ; ⇒ 212
; (celsius (fahrenheit 37))                        ; ⇒ 37

; firma: numero numero -> (numero -> numero)
(define (conversor factor desplazamiento)
  ...)

; firma: numero -> numero
(define fahrenheit
  ...)

; firma: numero -> numero
(define celsius
  ...)

; firma: numero -> numero
(define kilometros
  ...)

; firma: numero -> numero
(define millas
  ...)

; firma: numero numero -> numero
(define (pesos monto cotizacion)
  ...)
;;; solucion
; firma: numero numero -> (numero -> numero)
(define (conversor factor desplazamiento)
  (lambda (x) (+ (* factor x) desplazamiento)))

; firma: numero -> numero
(define fahrenheit (conversor 9/5 32))

; C = (F - 32) · 5/9 = 5/9 · F - 160/9.
; firma: numero -> numero
(define celsius (conversor 5/9 -160/9))

; firma: numero -> numero
(define kilometros (conversor 1.609344 0))

; firma: numero -> numero
(define millas (conversor (/ 1 1.609344) 0))

; La cotización cambia en cada llamada: se fabrica el conversor y se lo
; aplica en el mismo paso.
; firma: numero numero -> numero
(define (pesos monto cotizacion)
  ((conversor cotizacion 0) monto))
;;; alternativa con-inversa
; La inversa de x -> f · x + d es y -> (y - d) / f. Con una fábrica de
; inversas, celsius y millas se escriben con los mismos números que
; fahrenheit y kilometros, sin despejar a mano.
; firma: numero numero -> (numero -> numero)
(define (conversor factor desplazamiento)
  (lambda (x) (+ (* factor x) desplazamiento)))

; firma: numero numero -> (numero -> numero)
(define (conversor-inverso factor desplazamiento)
  (lambda (y) (/ (- y desplazamiento) factor)))

; firma: numero -> numero
(define fahrenheit (conversor 9/5 32))

; firma: numero -> numero
(define celsius (conversor-inverso 9/5 32))

; firma: numero -> numero
(define kilometros (conversor 1.609344 0))

; firma: numero -> numero
(define millas (conversor-inverso 1.609344 0))

; Una fábrica por cotización: (a-pesos 1250) es el conversor de una
; moneda que vale 1250 pesos.
; firma: numero -> (numero -> numero)
(define (a-pesos cotizacion)
  (conversor cotizacion 0))

; firma: numero numero -> numero
(define (pesos monto cotizacion)
  ((a-pesos cotizacion) monto))
;;; pruebas
(probar "A: por 2, más 1" ((conversor 2 1) 5) 11)
(probar "A: a la mitad, menos 1" ((conversor 1/2 -1) 10) 4)
(probar "A: sin desplazamiento" ((conversor 3 0) -4) -12)
(probar "A: dos conversores a la vez"
        (let ((a-minutos (conversor 60 0)) (a-kilos (conversor 1/1000 0)))
          (list (a-minutos 3) (a-kilos 2500)))
        '(180 5/2))
; Las pruebas del ejercicio 1-5-02, con sus valores.
(probar-aprox "fahrenheit: 0 °C" (fahrenheit 0) 32 1e-9)
(probar-aprox "fahrenheit: 100 °C" (fahrenheit 100) 212 1e-9)
(probar-aprox "fahrenheit: -40 °C" (fahrenheit -40) -40 1e-9)
(probar-aprox "celsius: 212 °F" (celsius 212) 100 1e-9)
(probar-aprox "celsius: 50 °F" (celsius 50) 10 1e-9)
(probar-aprox "celsius deshace fahrenheit: 37 °C" (celsius (fahrenheit 37)) 37 1e-9)
(probar-aprox "fahrenheit deshace celsius: 98.6 °F" (fahrenheit (celsius 98.6)) 98.6 1e-9)
(probar-aprox "kilometros: 1 milla" (kilometros 1) 1.609344 1e-9)
(probar-aprox "kilometros: 26.2 millas" (kilometros 26.2) 42.1648128 1e-6)
(probar-aprox "millas: 100 km" (millas 100) 62.13711922373339 1e-9)
(probar-aprox "millas deshace kilometros: 5 millas" (millas (kilometros 5)) 5 1e-9)
(probar-aprox "pesos: 20 dólares a 1250" (pesos 20 1250) 25000 1e-9)
(probar-aprox "pesos: 3.5 euros a 1400" (pesos 3.5 1400) 4900 1e-9)
; Con racionales exactos, las temperaturas dan valores exactos.
(probar "exacto: 100 °C" (fahrenheit 100) 212)
(probar "exacto: 451 °F" (celsius 451) 2095/9)
(probar "exacto: celsius deshace fahrenheit" (celsius (fahrenheit 37)) 37)
(probar "exacto: fahrenheit deshace celsius" (fahrenheit (celsius 451)) 451)
(probar "exacto: -40 es -40 en las dos" (list (celsius -40) (fahrenheit -40)) '(-40 -40))
