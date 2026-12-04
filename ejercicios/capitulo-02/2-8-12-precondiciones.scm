; fuentes: CS3-fa02-mt2-P3c, HtDP2e-ej-110, CA-6.6, ML-4.55
;;; propuesto
; Escribir area-de-disco-verificada: si el radio es un número positivo,
; devuelve el área del disco; si no (un número que no es positivo, o un
; valor que no es un número), devuelve #f.

(define pi 3.141592653589793)

; firma: a -> numero o #f
; propósito: el área del disco de radio r, o #f si r no es un número positivo.
(define (area-de-disco-verificada r)
  ...)
;;; solucion
(define pi 3.141592653589793)

; firma: a -> numero o #f
; propósito: el área del disco de radio r, o #f si r no es un número positivo.
(define (area-de-disco-verificada r)
  (if (and (number? r) (> r 0))
      (* pi r r)
      #f))
;;; pruebas
(probar-aprox "radio 1" (area-de-disco-verificada 1) 3.141592653589793 1e-9)
(probar-aprox "radio 2" (area-de-disco-verificada 2) 12.566370614359172 1e-9)
(probar-aprox "radio 1/2" (area-de-disco-verificada 1/2) 0.7853981633974483 1e-9)
(probar "radio 0" (area-de-disco-verificada 0) #f)
(probar "radio negativo" (area-de-disco-verificada -3) #f)
(probar "una cadena" (area-de-disco-verificada "tres") #f)
(probar "un símbolo" (area-de-disco-verificada 'radio) #f)
;;; contexto
; multiplicada-y-sumada calcula a * b + c sumando a, b veces, a c.
; firma: numero numero numero -> numero
; precondición escrita: a, b y c son naturales.
(define (multiplicada-y-sumada a b c)
  (if (= b 0)
      c
      (multiplicada-y-sumada a (- b 1) (+ c a))))
;;; predecir
(multiplicada-y-sumada 3 4 5)                  ; ⇒ 17
(multiplicada-y-sumada 2.5 2 -1)               ; ⇒ 4.0
; a y c no son naturales, y el valor es el correcto: 2.5 * 2 - 1.
(multiplicada-y-sumada 2 1/2 0)                ; ⇒ no-termina
; b baja de a uno desde 1/2: -1/2, -3/2, … y nunca llega a 0.
;;; clasificar
; Sobre la precondición escrita de multiplicada-y-sumada.
; opciones: sí, no
"La llamada (multiplicada-y-sumada 2.5 2 -1) cumple la precondición escrita."   ; ⇒ no
"La llamada (multiplicada-y-sumada 2.5 2 -1) da el valor de a * b + c."   ; ⇒ sí
"Para que la función termine, b tiene que ser natural."   ; ⇒ sí
; b es lo único que baja hasta 0; si no es natural, se pasa de largo.
"Para que el valor sea correcto, a tiene que ser natural."   ; ⇒ no
; a solo se suma: sirve cualquier número.
"La precondición escrita es más estricta de lo necesario."   ; ⇒ sí
; Alcanza con «b es natural». Una precondición más estricta deja afuera llamadas que funcionan bien.
;;; clasificar
; Tres maneras de tratar una raíz cuadrada que recibe un número negativo.
; opciones: devolver un valor especial, ajustar el dato, exigirlo en el contrato
"(if (< x 0) #f (sqrt x))"                     ; ⇒ devolver un valor especial
; El contrato dice que el resultado puede ser #f, y quien llama lo tiene que mirar.
"(sqrt (abs x))"                               ; ⇒ ajustar el dato
; Cambia el dato por otro parecido sin avisar: con -9 da 3.
"; precondición: x >= 0  y el cuerpo (sqrt x)"   ; ⇒ exigirlo en el contrato
; La función no mira el dato: quien llama se compromete a no pasar negativos.
;;; clasificar
; La ecuación (minimo (cons x l)) = (min x (minimo l)) define el mínimo de
; una lista. Para que valga también cuando l es vacía, (minimo '()) tiene
; que ser un valor tal que (min x (minimo '())) = x para todo x.
; opciones: 0, el primer elemento, un número mayor que todos, exigir en el contrato una lista no vacía
"El valor que haría valer la ecuación con l vacía."   ; ⇒ un número mayor que todos
; Con ese valor, el min siempre elige x. Es el elemento neutro de min, como el 0 de la suma.
"Lo que se hace en R5RS, que no tiene ese número."   ; ⇒ exigir en el contrato una lista no vacía
; Con 0, el mínimo de (5 8) daría 0. El primer elemento no existe en la vacía.
