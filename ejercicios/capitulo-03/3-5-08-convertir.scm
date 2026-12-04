; fuentes: HtDP2e-ej-163, HtDP2e-ej-164, L5-ej15, CS2500-S23-HW6-3, CS017-F17-HW3-2, CS2500-F16-Ex2-2c
;;; propuesto
; Resolver cada una con recursión, sin map.
; en-celsius: cada temperatura, de grados Fahrenheit a Celsius:
; c = 5/9 (f - 32).
; en-pesos: cada monto en dólares, convertido a pesos a 1000 pesos por dólar.
; convertidos: cada monto multiplicado por una tasa dada.
; escalados: cada punto (x y) con las dos coordenadas multiplicadas por k.
; sumados: cada número con n sumado.
; (en-celsius '(32 212 50)) ; ⇒ (0 100 10)
; (convertidos 3/2 '(10 4)) ; ⇒ (15 6)
; (escalados 2 '((1 3) (0 -1))) ; ⇒ ((2 6) (0 -2))
; (sumados 5 '(1 2)) ; ⇒ (6 7)

; firma: (lista-de numero) -> (lista-de numero)
(define (en-celsius l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (en-pesos l)
  ...)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (convertidos tasa l)
  ...)

; firma: numero (lista-de punto) -> (lista-de punto)
(define (escalados k puntos)
  ...)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumados n l)
  ...)
;;; solucion
; firma: (lista-de numero) -> (lista-de numero)
(define (en-celsius l)
  (if (null? l)
      '()
      (cons (* 5/9 (- (car l) 32))
            (en-celsius (cdr l)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (convertidos tasa l)
  (if (null? l)
      '()
      (cons (* tasa (car l))
            (convertidos tasa (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (en-pesos l)
  (convertidos 1000 l))

; firma: numero punto -> punto
(define (escalado k p)
  (list (* k (car p)) (* k (car (cdr p)))))

; firma: numero (lista-de punto) -> (lista-de punto)
(define (escalados k puntos)
  (if (null? puntos)
      '()
      (cons (escalado k (car puntos))
            (escalados k (cdr puntos)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumados n l)
  (if (null? l)
      '()
      (cons (+ n (car l))
            (sumados n (cdr l)))))
;;; pruebas
(probar "celsius" (en-celsius '(32 212 50)) '(0 100 10))
(probar "celsius con fracción" (en-celsius '(0)) '(-160/9))
(probar "celsius de la vacía" (en-celsius '()) '())
(probar "pesos" (en-pesos '(2 1/2)) '(2000 500))
(probar "convertidos" (convertidos 3/2 '(10 4)) '(15 6))
(probar "convertidos de la vacía" (convertidos 2 '()) '())
(probar "escalados" (escalados 2 '((1 3) (0 -1))) '((2 6) (0 -2)))
(probar "escalados por cero" (escalados 0 '((5 5))) '((0 0)))
(probar "sumados" (sumados 5 '(1 2)) '(6 7))
(probar "sumado uno" (sumados 1 '(-1 9)) '(0 10))
