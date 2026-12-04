; fuentes: 61A-MT1-3.P3a, 61A-MT1-3.P3b, CA-3.2, CA-3.14
;;; propuesto
; logaritmo-entero: para n natural mayor que 0, cuántas veces se puede
; dividir n por 2 (con quotient) antes de llegar a 1. Es la parte entera
; del logaritmo en base 2. Escribirla con un proceso recursivo.
; logaritmo-entero-de-cola: lo mismo, con un proceso iterativo, usando
; logaritmo-entero-desde, que lleva en c las divisiones ya hechas.
; Invariante: (logaritmo-entero-desde n c) = c + (logaritmo-entero n)
; exponente-de-dos: cuántas veces aparece el 2 en la factorización de un
; natural n mayor que 0, con un proceso iterativo (exponente-de-dos-desde).
; Invariante: (exponente-de-dos-desde n e) = e + (exponente-de-dos n)
; mayor-potencia-hasta, dada, es la mayor potencia de b (mayor que 1) que
; no supera n (mayor que 0). mayor-potencia-de-cola: lo mismo, iterativa,
; con mayor-potencia-desde, que lleva una potencia p que no supera n.
; Invariante: p es una potencia de b, p <= n, y el resultado es la mayor
; potencia de b que no supera n.
; (logaritmo-entero 20) ; ⇒ 4
; (exponente-de-dos 40) ; ⇒ 3
; (mayor-potencia-de-cola 3 100) ; ⇒ 81

; firma: natural -> natural
(define (logaritmo-entero n)
  ...)

; firma: natural natural -> natural
(define (logaritmo-entero-desde n c)
  ...)

; firma: natural -> natural
(define (logaritmo-entero-de-cola n)
  ...)

; firma: natural natural -> natural
(define (exponente-de-dos-desde n e)
  ...)

; firma: natural -> natural
(define (exponente-de-dos n)
  ...)

; firma: natural natural -> natural
(define (mayor-potencia-hasta b n)
  (if (< n b)
      1
      (* b (mayor-potencia-hasta b (quotient n b)))))

; firma: natural natural natural -> natural
(define (mayor-potencia-desde b n p)
  ...)

; firma: natural natural -> natural
(define (mayor-potencia-de-cola b n)
  ...)
;;; solucion
; firma: natural -> natural
(define (logaritmo-entero n)
  (if (= n 1)
      0
      (+ 1 (logaritmo-entero (quotient n 2)))))

; Invariante: (logaritmo-entero-desde n c) = c + (logaritmo-entero n)
; firma: natural natural -> natural
(define (logaritmo-entero-desde n c)
  (if (= n 1)
      c
      (logaritmo-entero-desde (quotient n 2) (+ c 1))))

; firma: natural -> natural
(define (logaritmo-entero-de-cola n)
  (logaritmo-entero-desde n 0))

; Invariante: (exponente-de-dos-desde n e) = e + (exponente-de-dos n)
; firma: natural natural -> natural
(define (exponente-de-dos-desde n e)
  (if (odd? n)
      e
      (exponente-de-dos-desde (quotient n 2) (+ e 1))))

; firma: natural -> natural
(define (exponente-de-dos n)
  (exponente-de-dos-desde n 0))

; firma: natural natural -> natural
(define (mayor-potencia-hasta b n)
  (if (< n b)
      1
      (* b (mayor-potencia-hasta b (quotient n b)))))

; Invariante: p es una potencia de b y p <= n.
; firma: natural natural natural -> natural
(define (mayor-potencia-desde b n p)
  (if (> (* p b) n)
      p
      (mayor-potencia-desde b n (* p b))))

; firma: natural natural -> natural
(define (mayor-potencia-de-cola b n)
  (mayor-potencia-desde b n 1))
;;; pruebas
(probar "logaritmo de 20" (logaritmo-entero 20) 4)
(probar "logaritmo de 1" (logaritmo-entero 1) 0)
(probar "logaritmo de una potencia de 2" (logaritmo-entero 1024) 10)
(probar "de cola, 20" (logaritmo-entero-de-cola 20) 4)
(probar "de cola, 1023" (logaritmo-entero-de-cola 1023) 9)
(probar "desde c" (logaritmo-entero-desde 8 5) 8)
(probar "exponente de dos en 40" (exponente-de-dos 40) 3)
(probar "un impar" (exponente-de-dos 45) 0)
(probar "una potencia de 2" (exponente-de-dos 64) 6)
(probar "mayor potencia de 3 hasta 100" (mayor-potencia-de-cola 3 100) 81)
(probar "justo una potencia" (mayor-potencia-de-cola 10 1000) 1000)
(probar "n menor que b" (mayor-potencia-de-cola 7 5) 1)
(probar "igual a la dada" (mayor-potencia-de-cola 2 1000) (mayor-potencia-hasta 2 1000))
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera mayor-potencia-hasta?"    ; ⇒ recursivo
; La llamada es el segundo argumento de *: cada capa espera para multiplicar por b.
