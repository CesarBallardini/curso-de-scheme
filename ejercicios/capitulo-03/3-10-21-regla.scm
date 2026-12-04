; fuentes: CA-4.20
;;; propuesto
; Una marca de una regla es la lista (posicion altura). marcas-de-regla,
; ya escrita, da las marcas de una regla de nivel n entre dos posiciones,
; de izquierda a derecha: la del medio, de altura n, y a cada lado una
; regla de nivel n - 1.
; cantidad-de-marcas: cuántas marcas tiene una regla de nivel n.
; suma-de-alturas: la suma de las alturas de sus marcas (la tinta que
; lleva dibujarla).
; (cantidad-de-marcas 2) ; ⇒ 3
; (suma-de-alturas 2)    ; ⇒ 4

; firma: numero numero natural -> (lista-de marca)
(define (marcas-de-regla desde hasta nivel)
  (if (= nivel 0)
      '()
      (let ((medio (/ (+ desde hasta) 2)))
        (append (marcas-de-regla desde medio (- nivel 1))
                (list (list medio nivel))
                (marcas-de-regla medio hasta (- nivel 1))))))

; firma: natural -> natural
(define (cantidad-de-marcas nivel)
  ...)

; firma: natural -> natural
(define (suma-de-alturas nivel)
  ...)
;;; solucion
; firma: numero numero natural -> (lista-de marca)
(define (marcas-de-regla desde hasta nivel)
  (if (= nivel 0)
      '()
      (let ((medio (/ (+ desde hasta) 2)))
        (append (marcas-de-regla desde medio (- nivel 1))
                (list (list medio nivel))
                (marcas-de-regla medio hasta (- nivel 1))))))

; Las gemelas: ninguna marca en el nivel 0; en el nivel n, las de las dos
; reglas de un nivel menos, que tienen la misma cuenta, y la del medio.
; firma: natural -> natural
(define (cantidad-de-marcas nivel)
  (if (= nivel 0)
      0
      (+ (* 2 (cantidad-de-marcas (- nivel 1))) 1)))

; firma: natural -> natural
(define (suma-de-alturas nivel)
  (if (= nivel 0)
      0
      (+ (* 2 (suma-de-alturas (- nivel 1))) nivel)))
;;; alternativa con-las-formulas
; Las formas cerradas: 2^n - 1 marcas, y 2^(n+1) - n - 2 de tinta.
; firma: numero numero natural -> (lista-de marca)
(define (marcas-de-regla desde hasta nivel)
  (if (= nivel 0)
      '()
      (let ((medio (/ (+ desde hasta) 2)))
        (append (marcas-de-regla desde medio (- nivel 1))
                (list (list medio nivel))
                (marcas-de-regla medio hasta (- nivel 1))))))

; firma: natural -> natural
(define (cantidad-de-marcas nivel)
  (- (expt 2 nivel) 1))

; firma: natural -> natural
(define (suma-de-alturas nivel)
  (- (expt 2 (+ nivel 1)) nivel 2))
;;; pruebas
; alturas-sumadas: la suma de las alturas de una lista de marcas.
(define (alturas-sumadas marcas)
  (if (null? marcas)
      0
      (+ (car (cdr (car marcas))) (alturas-sumadas (cdr marcas)))))
(probar "marcas del nivel 0" (cantidad-de-marcas 0) 0)
(probar "marcas del nivel 1" (cantidad-de-marcas 1) 1)
(probar "marcas del nivel 3" (cantidad-de-marcas 3) 7)
(probar "marcas del nivel 5" (cantidad-de-marcas 5) 31)
(probar "marcas del nivel 8, como la lista"
        (cantidad-de-marcas 8)
        (length (marcas-de-regla 0 1 8)))
(probar "marcas del nivel 60" (cantidad-de-marcas 60) 1152921504606846975)
(probar "tinta del nivel 0" (suma-de-alturas 0) 0)
(probar "tinta del nivel 1" (suma-de-alturas 1) 1)
(probar "tinta del nivel 3" (suma-de-alturas 3) 11)
(probar "tinta del nivel 8, como la lista"
        (suma-de-alturas 8)
        (alturas-sumadas (marcas-de-regla 0 256 8)))
(probar "tinta del nivel 40" (suma-de-alturas 40) 2199023255510)
;;; contexto
(define (marcas-de-regla desde hasta nivel)
  (if (= nivel 0)
      '()
      (let ((medio (/ (+ desde hasta) 2)))
        (append (marcas-de-regla desde medio (- nivel 1))
                (list (list medio nivel))
                (marcas-de-regla medio hasta (- nivel 1))))))
;;; predecir
(marcas-de-regla 0 8 0)                        ; ⇒ ()
; Una regla de nivel 0 no tiene marcas.
(marcas-de-regla 0 8 1)                        ; ⇒ ((4 1))
; Solo la marca del medio, de altura 1: las dos reglas de nivel 0 no agregan nada.
(marcas-de-regla 0 8 2)                        ; ⇒ ((2 1) (4 2) (6 1))
; La del medio, de altura 2, entre las marcas de dos reglas de nivel 1, de 0 a 4 y de 4 a 8.
(length (marcas-de-regla 0 8 3))               ; ⇒ 7
; Dos reglas de nivel 2, de 3 marcas cada una, y la del medio: 2 · 3 + 1.
(length (marcas-de-regla 0 8 4))               ; ⇒ 15
; 2 · 7 + 1. Las posiciones ya no son enteras: la regla de 0 a 1 tiene su marca en 1/2.
(marcas-de-regla 0 1 2)                        ; ⇒ ((1/4 1) (1/2 2) (3/4 1))
; Las posiciones son exactas: el medio de 0 y 1 es 1/2, y el de 0 y 1/2, 1/4.
;;; clasificar
; ¿Qué proceso genera cada procedimiento?
; opciones: recursivo lineal, iterativo, recursivo en árbol
"marcas-de-regla" ; ⇒ recursivo en árbol
; Cada llamada con nivel positivo hace dos llamadas recursivas, una por mitad, y las dos quedan pendientes del append.
"cantidad-de-marcas, escrita como gemela con (* 2 …)" ; ⇒ recursivo lineal
; Una sola llamada recursiva, y queda pendiente multiplicar por 2 y sumar 1.
;;; clasificar
; ¿Cómo crece cada cantidad, según el nivel?
; opciones: constante, lineal, cuadrático, exponencial
"Las marcas de la regla." ; ⇒ exponencial
; 2^n - 1.
"La tinta, la suma de las alturas." ; ⇒ exponencial
; 2^(n+1) - n - 2: casi el doble de las marcas.
"La altura de la marca más alta." ; ⇒ lineal
; Es el nivel mismo.
