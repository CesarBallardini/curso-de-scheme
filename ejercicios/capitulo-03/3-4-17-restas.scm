; fuentes: CHI-EJ-2.8..2.10, ML-3.39
;;; propuesto
; resta-sucesiva: el primero menos el segundo, menos el tercero, y así,
; asociando a izquierda: (resta-sucesiva '(a b c d)) es (- (- (- a b) c) d).
; La lista no es vacía.
; resta-desde-la-derecha: la reducción con - desde la derecha y 0 para la
; vacía: (resta-desde-la-derecha '(a b c d)) es (- a (- b (- c (- d 0)))).
; (resta-sucesiva '(20 5 3 2)) ; ⇒ 10
; (resta-desde-la-derecha '(20 5 3 2)) ; ⇒ 16

; firma: (lista-no-vacia-de numero) -> numero
(define (resta-sucesiva l)
  ...)

; firma: (lista-de numero) -> numero
(define (resta-desde-la-derecha l)
  ...)
;;; solucion
; restado: lo que queda de parcial después de restarle, uno por uno, los
; números de l.
; firma: numero (lista-de numero) -> numero
(define (restado parcial l)
  (if (null? l)
      parcial
      (restado (- parcial (car l)) (cdr l))))

; firma: (lista-no-vacia-de numero) -> numero
(define (resta-sucesiva l)
  (restado (car l) (cdr l)))

; firma: (lista-de numero) -> numero
(define (resta-desde-la-derecha l)
  (if (null? l)
      0
      (- (car l) (resta-desde-la-derecha (cdr l)))))
;;; alternativa con-suma
; Restar b, después c, después d es restar de una vez su suma.
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (resta-sucesiva l)
  (- (car l) (suma (cdr l))))

; firma: (lista-de numero) -> numero
(define (resta-desde-la-derecha l)
  (if (null? l)
      0
      (- (car l) (resta-desde-la-derecha (cdr l)))))
;;; pruebas
(probar "sucesiva de cuatro" (resta-sucesiva '(20 5 3 2)) 10)
(probar "sucesiva de uno" (resta-sucesiva '(7)) 7)
(probar "sucesiva de dos" (resta-sucesiva '(7 9)) -2)
(probar "la misma que - con varios argumentos" (resta-sucesiva '(100 1 2 3)) (- 100 1 2 3))
(probar "desde la derecha, de cuatro" (resta-desde-la-derecha '(20 5 3 2)) 16)
(probar "desde la derecha, de tres" (resta-desde-la-derecha '(20 5 3)) 18)
(probar "desde la derecha, de la vacía" (resta-desde-la-derecha '()) 0)
(probar "desde la derecha, de uno" (resta-desde-la-derecha '(7)) 7)
;;; predecir
(- 20 (- 5 (- 3 (- 2 0))))                     ; ⇒ 16
; La reducción desde la derecha de (20 5 3 2), escrita entera.
(+ (- 20 5) (- 3 2))                           ; ⇒ 16
; Las diferencias de a dos, sumadas: 15 + 1. Es el mismo valor, y no por casualidad.
(- (- (- 20 5) 3) 2)                           ; ⇒ 10
; La resta sucesiva, asociando a izquierda: 15, después 12, después 10.
(- 20 5 3 2)                                   ; ⇒ 10
; - con varios argumentos asocia a izquierda: es la resta sucesiva.
(+ 20 (- 5) 3 (- 2))                           ; ⇒ 16
; La reducción desde la derecha suma los de las posiciones pares y resta los de las impares: los signos se alternan.
