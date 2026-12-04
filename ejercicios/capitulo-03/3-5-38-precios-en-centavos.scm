; fuentes: CA-14.4, CA-15.4
;;; propuesto
; Los precios se guardan en centavos, como enteros.
; precio-como-texto: el precio escrito con signo pesos, los pesos, un
; punto y siempre dos cifras de centavos.
; rebajados: cada precio con un descuento del 10 %, en centavos enteros:
; se descartan las fracciones de centavo.
; (precio-como-texto 1950) ; ⇒ "$19.50"
; (precio-como-texto 7) ; ⇒ "$0.07"
; (rebajados '(1000 15)) ; ⇒ (900 13)

; suma, de la sección 3.4, ya escrita.
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: numero -> cadena
(define (precio-como-texto centavos)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (rebajados l)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; dos-cifras: un número de 0 a 99 escrito con dos cifras.
; firma: numero -> cadena
(define (dos-cifras n)
  (if (< n 10)
      (string-append "0" (number->string n))
      (number->string n)))

; firma: numero -> cadena
(define (precio-como-texto centavos)
  (string-append "$"
                 (number->string (quotient centavos 100))
                 "."
                 (dos-cifras (remainder centavos 100))))

; firma: numero -> numero
(define (rebajado p)
  (quotient (* 9 p) 10))

; firma: (lista-de numero) -> (lista-de numero)
(define (rebajados l)
  (if (null? l)
      '()
      (cons (rebajado (car l)) (rebajados (cdr l)))))
;;; pruebas
(probar "precio" (precio-como-texto 1950) "$19.50")
(probar "centavos solos" (precio-como-texto 7) "$0.07")
(probar "pesos justos" (precio-como-texto 300) "$3.00")
(probar "cero" (precio-como-texto 0) "$0.00")
(probar "rebajados" (rebajados '(1000 15)) '(900 13))
(probar "rebajados de ninguno" (rebajados '()) '())
(probar "rebajado de 9" (rebajados '(9)) '(8))
;;; contexto
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

(define (rebajados l)
  (if (null? l)
      '()
      (cons (quotient (* 9 (car l)) 10) (rebajados (cdr l)))))

(define compra '(15 15 15 15))
;;; predecir
(rebajados compra)                             ; ⇒ (13 13 13 13)
; 9 por 15 es 135, y 135 dividido 10 da 13 con resto 5: los 5 décimos de centavo se pierden en cada uno.
(suma (rebajados compra))                      ; ⇒ 52
; La suma de los precios rebajados.
(quotient (* 9 (suma compra)) 10)              ; ⇒ 54
; El total, 60, rebajado de una vez: 54. Rebajar cada precio y sumar no da lo mismo que sumar y rebajar el total, porque cada rebaja descarta su fracción.
