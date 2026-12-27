; fuentes: 61A-MT1-3.P2, CA-4.13, HtDP2e-ej-486, HtDP2e-ej-487, HtDP2e-ej-488
; Clasificar el orden de crecimiento de cada procedimiento, y comparar
; cuentas de pasos dadas como fórmulas.
;;; contexto
; firma: natural -> natural
(define (producto-de-impares n)
  (if (<= n 1)
      1
      (* n (producto-de-impares (- n 2)))))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de numero) -> numero
(define (suma-por-largo l)
  (* (suma l) (largo l)))

; firma: (lista-de numero) -> (lista-de numero)
(define (sumas-de-colas l)
  (if (null? l)
      '()
      (cons (suma l) (sumas-de-colas (cdr l)))))

; firma: natural -> natural
(define (cantidad-de-cifras n)
  (if (< n 10)
      1
      (+ 1 (cantidad-de-cifras (quotient n 10)))))

; firma: (lista-de a) -> a
(define (segundo l)
  (car (cdr l)))

; maneras-de-cubrir, de la sección 3.10.
; firma: natural -> natural
(define (maneras-de-cubrir n)
  (if (< n 2)
      1
      (+ (maneras-de-cubrir (- n 1)) (maneras-de-cubrir (- n 2)))))

; Tres cuentas de pasos dadas como fórmulas.
; firma: natural -> natural
(define (pasos-de-t n)
  (+ (* n n) n))

; firma: natural -> natural
(define (pasos-de-a n)
  (+ 500 n))

; firma: natural -> natural
(define (pasos-de-b n)
  (* 6 n))
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las multiplicaciones de (producto-de-impares n), según n." ; ⇒ lineal
; Baja de a dos: hace unas n/2 multiplicaciones. La mitad de n sigue creciendo como n.
"Los pasos de (suma-por-largo l), según el largo de l." ; ⇒ lineal
; Recorre la lista dos veces, una para suma y otra para largo, y multiplica una vez: unos 2n pasos. El valor crece como n², pero se calcula multiplicando dos números ya hechos.
"Los pasos de (sumas-de-colas l), según el largo de l." ; ⇒ cuadrático
; En cada paso suma todo lo que queda: n + (n − 1) + ... + 1 = n(n + 1)/2 sumas.
"Los pasos de (cantidad-de-cifras n), según el número n." ; ⇒ logarítmico
; Divide n por 10 en cada paso: tantos pasos como cifras, log₁₀ n. Con n diez veces más grande, un paso más.
"Los pasos de (segundo l), según el largo de l." ; ⇒ constante
; Un cdr y un car, sea cual sea el largo.
"Las llamadas de (maneras-de-cubrir n), según n." ; ⇒ exponencial
; Es la recursión en árbol de Fibonacci: las llamadas crecen como los números de Fibonacci, algo más de 1,6 veces por cada metro.
"Los pasos de suma-grande del ejercicio 3-4-32, que suma dos enteros de n cifras dados como listas de cifras." ; ⇒ lineal
; Una llamada de suma-con-acarreo por posición y una más que cierra la lista, n + 1 en total, y cada una hace una cantidad fija de pasos.
"Los pasos de producto-grande del ejercicio 3-4-32, que multiplica dos enteros de n cifras dados como listas de cifras." ; ⇒ cuadrático
; Por cada una de las n cifras de b, un por-cifra de unas n cifras y un suma-grande de hasta 2n cifras: n veces algo lineal.
"Los pasos de pasos-de-t: n² + n." ; ⇒ cuadrático
; n² ≤ n² + n ≤ 2n² para todo n ≥ 1: las constantes son 1 y 2.
;;; predecir
; El cociente entre n² + n y n², para n cada vez más grande.
(map (lambda (n) (/ (pasos-de-t n) (* n n))) '(1 10 100 1000)) ; ⇒ (2 11/10 101/100 1001/1000)
; El cociente es 1 + 1/n: nunca menos de 1 ni más de 2. Por eso n² + n queda entre 1·n² y 2·n², y es del orden de n².
; Dos procesos lineales: ¿con qué n el b da menos pasos que el a?
(map (lambda (n) (< (pasos-de-b n) (pasos-de-a n))) '(10 50 99 100 1000)) ; ⇒ (#t #t #t #f #f)
; 6n < 500 + n cuando 5n < 500, es decir, con n < 100. En n = 100 empatan: 600 pasos cada uno.
;;; clasificar
; opciones: sí, no
"¿Hay una constante c tal que, desde algún n en adelante, n log₂ n ≤ c · n²?" ; ⇒ sí
; Con c = 1: log₂ n ≤ n para todo n ≥ 1. n log n está en el orden de n² o por debajo.
"¿Hay una constante c tal que, desde algún n en adelante, n² ≤ c · n log₂ n?" ; ⇒ no
; Haría falta n ≤ c · log₂ n, y n crece más rápido que cualquier constante por su logaritmo.
"¿Hay una constante c tal que, desde algún n en adelante, 1000 n ≤ c · n²?" ; ⇒ sí
; Con c = 1, desde n = 1000. La constante 1000 no importa.
"¿Hay una constante c tal que, desde algún n en adelante, 2ⁿ ≤ c · n¹⁰?" ; ⇒ no
; Por grande que sea c, una exponencial termina por superar a cualquier potencia de n.
