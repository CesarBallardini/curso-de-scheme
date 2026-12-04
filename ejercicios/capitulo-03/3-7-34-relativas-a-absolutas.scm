; fuentes: HtDP2e-mp-31.1, HtDP2e-ej-490
;;; propuesto
; Los mojones de una ruta se dan por la distancia, en kilómetros, desde el
; mojón anterior; el primero, desde la salida. Las distancias absolutas son
; las distancias de cada mojón a la salida.
; sumado-a-cada-uno: x sumado a cada número de l.
; absolutas: las distancias absolutas, sin acumulador: las del resto se
; calculan como si el resto empezara en la salida, y después se les suma el
; primero a todas.
; absolutas-desde: las distancias absolutas de l, si antes de l ya se
; recorrieron recorrido kilómetros. El acumulador es recorrido.
; Invariante: el primer número de l está a recorrido + (car l) de la salida
; absolutas-con-acumulador: las mismas distancias, con absolutas-desde.
; (absolutas '(10 5 20)) ; ⇒ (10 15 35)

; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumado-a-cada-uno x l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (absolutas l)
  ...)

; firma: (lista-de numero) numero -> (lista-de numero)
(define (absolutas-desde l recorrido)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (absolutas-con-acumulador l)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> (lista-de numero)
(define (sumado-a-cada-uno x l)
  (if (null? l)
      '()
      (cons (+ x (car l)) (sumado-a-cada-uno x (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (absolutas l)
  (if (null? l)
      '()
      (cons (car l)
            (sumado-a-cada-uno (car l) (absolutas (cdr l))))))

; Invariante: el primer número de l está a recorrido + (car l) de la salida
; firma: (lista-de numero) numero -> (lista-de numero)
(define (absolutas-desde l recorrido)
  (if (null? l)
      '()
      (let ((hasta-aqui (+ recorrido (car l))))
        (cons hasta-aqui (absolutas-desde (cdr l) hasta-aqui)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (absolutas-con-acumulador l)
  (absolutas-desde l 0))
;;; pruebas
(probar "tres mojones" (absolutas '(10 5 20)) '(10 15 35))
(probar "uno" (absolutas '(7)) '(7))
(probar "ninguno" (absolutas '()) '())
(probar "sumado a cada uno" (sumado-a-cada-uno 3 '(1 2)) '(4 5))
(probar "con acumulador" (absolutas-con-acumulador '(10 5 20)) '(10 15 35))
(probar "con acumulador, la vacía" (absolutas-con-acumulador '()) '())
(probar "desde un recorrido" (absolutas-desde '(1 1) 100) '(101 102))
(probar "las dos iguales" (absolutas-con-acumulador '(3 0 4 1 5)) (absolutas '(3 0 4 1 5)))
;;; clasificar
; opciones: 3, 6, 100, 4950, 10000
"Las sumas que hace absolutas con 4 distancias" ; ⇒ 6
; sumado-a-cada-uno suma a las 3 del resto, absolutas del resto suma a 2,
; y así: 3 + 2 + 1 + 0.
"Las sumas que hace absolutas con 100 distancias" ; ⇒ 4950
; 99 + 98 + ... + 1 + 0, que es 100 por 99 sobre 2.
"Las sumas que hace absolutas-con-acumulador con 100 distancias" ; ⇒ 100
; Una por mojón: recorrido más la distancia del mojón.
