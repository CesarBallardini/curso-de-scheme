; fuentes: 61A-L3.1, 61A-L3.2, 61A-H3.3, SICP-ej-contar-cambio
;;; propuesto
; maneras-de-cambiar, el contador de cambio (SICP 1.2.2 y 2.19): de
; cuántas maneras se da monto con monedas de la lista, sin importar el
; orden. Prueba primero la primera moneda de la lista: o no se usa
; ninguna de esas, o se usa una y se sigue con el resto del monto.
; ultimo y sin-ultimo, del ejercicio 3-2-10, también están escritas.
; maneras-de-cambiar-desde-la-ultima: el mismo valor, probando primero
; la última moneda de la lista en lugar de la primera.
; llamadas-de-maneras-de-cambiar: cuántas veces se llama a
; maneras-de-cambiar para calcular (maneras-de-cambiar monto monedas),
; contando la primera.
; (maneras-de-cambiar-desde-la-ultima 10 '(5 1)) ; ⇒ 3
; (llamadas-de-maneras-de-cambiar 4 '(5 1)) ; ⇒ 11

; firma: entero (lista-de natural) -> natural
(define (maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 0)
        (else (+ (maneras-de-cambiar monto (cdr monedas))
                 (maneras-de-cambiar (- monto (car monedas)) monedas)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: entero (lista-de natural) -> natural
(define (maneras-de-cambiar-desde-la-ultima monto monedas)
  ...)

; firma: entero (lista-de natural) -> natural
(define (llamadas-de-maneras-de-cambiar monto monedas)
  ...)
;;; solucion
; firma: entero (lista-de natural) -> natural
(define (maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 0)
        (else (+ (maneras-de-cambiar monto (cdr monedas))
                 (maneras-de-cambiar (- monto (car monedas)) monedas)))))

; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; La misma recursión con la última moneda en el lugar de la primera: o
; no se usa ninguna de esas, o se usa una.
; firma: entero (lista-de natural) -> natural
(define (maneras-de-cambiar-desde-la-ultima monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 0)
        (else (+ (maneras-de-cambiar-desde-la-ultima monto (sin-ultimo monedas))
                 (maneras-de-cambiar-desde-la-ultima (- monto (ultimo monedas)) monedas)))))

; Los mismos casos que maneras-de-cambiar: un caso base es una llamada;
; las demás, una más las de sus dos llamadas.
; firma: entero (lista-de natural) -> natural
(define (llamadas-de-maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 1)
        (else (+ 1
                 (llamadas-de-maneras-de-cambiar monto (cdr monedas))
                 (llamadas-de-maneras-de-cambiar (- monto (car monedas)) monedas)))))
;;; alternativa dando-vuelta-la-lista
; firma: entero (lista-de natural) -> natural
(define (maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 0)
        (else (+ (maneras-de-cambiar monto (cdr monedas))
                 (maneras-de-cambiar (- monto (car monedas)) monedas)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: (lista-de a) -> (lista-de a)
(define (invertida l)
  (invertida-sobre l '()))

; La otra manera de cambiar el orden: no se toca la función, se le da
; la lista al revés.
; firma: entero (lista-de natural) -> natural
(define (maneras-de-cambiar-desde-la-ultima monto monedas)
  (maneras-de-cambiar monto (invertida monedas)))

; firma: entero (lista-de natural) -> natural
(define (llamadas-de-maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 1)
        (else (+ 1
                 (llamadas-de-maneras-de-cambiar monto (cdr monedas))
                 (llamadas-de-maneras-de-cambiar (- monto (car monedas)) monedas)))))
;;; pruebas
(probar "desde la última, 10 con 5 y 1" (maneras-de-cambiar-desde-la-ultima 10 '(5 1)) 3)
(probar "desde la última, monto 0" (maneras-de-cambiar-desde-la-ultima 0 '(5 1)) 1)
(probar "desde la última, sin monedas" (maneras-de-cambiar-desde-la-ultima 7 '()) 0)
(probar "desde la última, un peso"
        (maneras-de-cambiar-desde-la-ultima 100 '(50 25 10 5 1))
        292)
(probar "desde la última, otro orden"
        (maneras-de-cambiar-desde-la-ultima 30 '(1 10 5 25))
        (maneras-de-cambiar 30 '(25 10 5 1)))
(probar "llamadas, monto 0" (llamadas-de-maneras-de-cambiar 0 '(5 1)) 1)
(probar "llamadas, 4 con 5 y 1" (llamadas-de-maneras-de-cambiar 4 '(5 1)) 11)
(probar "llamadas, 4 con 1 y 5" (llamadas-de-maneras-de-cambiar 4 '(1 5)) 17)
(probar "llamadas con 5 y 1: 5q² + 7q + 1"
        (map (lambda (q) (llamadas-de-maneras-de-cambiar (* 5 q) '(5 1))) '(0 1 2 4 10 20))
        (map (lambda (q) (+ (* 5 q q) (* 7 q) 1)) '(0 1 2 4 10 20)))
(probar "llamadas, 100 con 1 y 5" (llamadas-de-maneras-de-cambiar 100 '(1 5)) 2301)
(probar "llamadas, un peso de la mayor a la menor"
        (llamadas-de-maneras-de-cambiar 100 '(50 25 10 5 1))
        15499)
(probar "llamadas, un peso de la menor a la mayor"
        (llamadas-de-maneras-de-cambiar 100 '(1 5 10 25 50))
        38901)
;;; contexto
(define (maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 0)
        (else (+ (maneras-de-cambiar monto (cdr monedas))
                 (maneras-de-cambiar (- monto (car monedas)) monedas)))))

(define (maneras-con-casos-invertidos monto monedas)
  (cond ((or (< monto 0) (null? monedas)) 0)
        ((= monto 0) 1)
        (else (+ (maneras-con-casos-invertidos monto (cdr monedas))
                 (maneras-con-casos-invertidos (- monto (car monedas)) monedas)))))
;;; predecir
(maneras-de-cambiar 10 '(5 1))                 ; ⇒ 3
; 5 + 5, 5 + 1 + 1 + 1 + 1 + 1 y diez de 1.
(maneras-con-casos-invertidos 10 '(5 1))       ; ⇒ 3
; Ninguna llamada del árbol llega con el monto 0 y la lista vacía: el resultado no cambia.
(maneras-de-cambiar 0 '(5 1))                  ; ⇒ 1
; Monto 0: la combinación vacía.
(maneras-con-casos-invertidos 0 '(5 1))        ; ⇒ 1
; La lista no está vacía y el monto no es negativo: la primera pregunta da falso, y la segunda, verdadero.
(maneras-de-cambiar 0 '())                     ; ⇒ 1
; La primera pregunta es por el monto 0: no hace falta ninguna moneda.
(maneras-con-casos-invertidos 0 '())           ; ⇒ 0
; La primera pregunta ve la lista vacía y responde 0 antes de mirar el monto. Es el único caso que cambia.
(maneras-con-casos-invertidos 7 '())           ; ⇒ 0
; Sin monedas no hay manera de dar 7, en los dos órdenes.
(maneras-con-casos-invertidos -2 '(1))         ; ⇒ 0
; Un monto negativo vale 0 en los dos órdenes.
