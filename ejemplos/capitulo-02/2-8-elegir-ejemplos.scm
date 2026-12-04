; fuentes: L7-ej6, CS017-F17-Lab02, RFSE-ej-funciones-parciales, DP-Q6.1-2
; firma: numero -> numero
; propósito: el precio del boleto, en pesos, de un viaje de km kilómetros.
; precondición: km es positivo.
(define (boleto km)
  (cond ((<= km 3) 700)
        ((<= km 6) 800)
        ((<= km 12) 950)
        (else 1100)))
; Un ejemplo por cláusula, con un valor típico de cada tramo.
(probar "un viaje corto" (boleto 2) 700)
(probar "un viaje mediano" (boleto 5) 800)
(probar "un viaje largo" (boleto 10) 950)
(probar "un viaje muy largo" (boleto 30) 1100)
; Los bordes, donde cambia la cláusula.
(probar "justo 3 km" (boleto 3) 700)
(probar "apenas más de 3 km" (boleto 3.1) 800)
(probar "justo 6 km" (boleto 6) 800)
(probar "justo 12 km" (boleto 12) 950)

; Un dominio chico se prueba entero.
; firma: simbolo -> booleano
(define (fin-de-semana? dia)
  (if (memq dia '(sabado domingo)) #t #f))
(map fin-de-semana?
     '(lunes martes miercoles jueves viernes sabado domingo))
                                               ; ⇒ (#f #f #f #f #f #t #t)

; Dos funciones distintas que coinciden en ejemplos mal elegidos.
(define (doble n) (+ n n))
(define (cuadrado n) (* n n))
(map doble '(0 2))                             ; ⇒ (0 4)
(map cuadrado '(0 2))                          ; ⇒ (0 4)
(map doble '(0 1 2 3))                         ; ⇒ (0 2 4 6)
(map cuadrado '(0 1 2 3))                      ; ⇒ (0 1 4 9)

; Una función parcial: el promedio de una lista vacía no existe.
; firma: (lista-de numero) -> numero
; propósito: el promedio de los números de la lista.
; precondición: la lista no es vacía.
(define (promedio-de lista)
  (/ (apply + lista) (length lista)))
(promedio-de '(4 8 9))                         ; ⇒ 7
(promedio-de '(1 2))                           ; ⇒ 3/2
(promedio-de '())                              ; ⇒ error
