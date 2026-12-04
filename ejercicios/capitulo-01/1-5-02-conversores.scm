; fuentes: CHI-EJ-1.14..1.16, FRBA-G1-E6/E7, UCO-P1-E8, UA-S-5, CA-1.4
;;; propuesto
; 1. Temperaturas. F = C × 9/5 + 32.
;    fahrenheit recibe grados Celsius y devuelve grados Fahrenheit;
;    celsius hace la conversión inversa.
(define (fahrenheit c)
  ...)
(define (celsius f)
  ...)

; 2. Distancias. Una milla mide 1.609344 km.
;    kilometros recibe millas; millas recibe kilómetros.
(define (kilometros mi)
  ...)
(define (millas km)
  ...)

; 3. Monedas. pesos recibe un monto en otra moneda (dólares, euros) y la
;    cotización, en pesos por unidad de esa moneda.
(define (pesos monto cotizacion)
  ...)

; 4. Almíbar en la altura. Una receta da la temperatura del almíbar, en
;    °C, a la altura del mar. Más arriba el agua hierve antes, y la
;    temperatura se baja un grado cada 300 m. temperatura-almibar recibe
;    la temperatura de la receta y la altura en metros, y devuelve la
;    temperatura corregida, redondeada con round al grado más cercano:
;    los termómetros de cocina marcan grados enteros.
(define (temperatura-almibar receta altura)
  ...)
;;; solucion
(define (fahrenheit c)
  (+ (* c 9/5) 32))
(define (celsius f)
  (* (- f 32) 5/9))

(define (kilometros mi)
  (* mi 1.609344))
(define (millas km)
  (/ km 1.609344))

(define (pesos monto cotizacion)
  (* monto cotizacion))

(define (temperatura-almibar receta altura)
  (round (- receta (/ altura 300))))
;;; alternativa con-constantes
(define cero-fahrenheit 32)
(define grados-f-por-grado-c 9/5)
(define (fahrenheit c)
  (+ (* c grados-f-por-grado-c) cero-fahrenheit))
(define (celsius f)
  (/ (- f cero-fahrenheit) grados-f-por-grado-c))

(define km-por-milla 1.609344)
(define (kilometros mi)
  (* mi km-por-milla))
(define (millas km)
  (/ km km-por-milla))

(define (pesos monto cotizacion)
  (* monto cotizacion))

(define metros-por-grado 300)
(define (temperatura-almibar receta altura)
  (round (- receta (/ altura metros-por-grado))))
;;; pruebas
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
(probar-aprox "almíbar: 118 °C al nivel del mar" (temperatura-almibar 118 0) 118 1e-9)
(probar-aprox "almíbar: 118 °C a 1259 m, redondeado" (temperatura-almibar 118 1259) 114 1e-9)
(probar-aprox "almíbar: 120 °C a 3500 m, redondeado" (temperatura-almibar 120 3500) 108 1e-9)
(probar-aprox "almíbar: 115 °C a 2640 m, redondeado" (temperatura-almibar 115 2640) 106 1e-9)
