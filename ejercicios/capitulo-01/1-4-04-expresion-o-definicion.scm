; fuentes: HtDP2e-ej-120, HtDP2e-ej-116, HtDP2e-ej-117, HtDP2e-ej-118, HtDP2e-ej-119, CA-10.6
; Cada frase se escribe después de las dos definiciones, sola. Elegir
; «expresión» si el intérprete la evalúa y responde un valor,
; «definición» si es un define que el intérprete acepta, y «error» si el
; intérprete responde con un error.
;;; contexto
(define x 5)
(define y 2)
;;; clasificar
; opciones: expresión, definición, error
x                                 ; ⇒ expresión
(= y 2)                           ; ⇒ expresión
(not (= y 2))                     ; ⇒ expresión
(= (= y 2) 0)                     ; ⇒ error
(3 + 4)                           ; ⇒ error
number?                           ; ⇒ expresión
(x)                               ; ⇒ error
(+ 1 (not x))                     ; ⇒ error
(+ 1 2 3)                         ; ⇒ expresión
(define z (* x y))                ; ⇒ definición
(define "z" 3)                    ; ⇒ error
(define f (lambda (u) u))         ; ⇒ definición
(define g (lambda (u) w))         ; ⇒ definición
(define h (lambda () 10))         ; ⇒ definición
(define k (lambda ("u") u))       ; ⇒ error
(define m (lambda (u u) u))       ; ⇒ error
'(define p 3)                     ; ⇒ expresión
(if (> x y) 'mayor 'menor 'igual) ; ⇒ error
; contraejemplo
(define n (lambda (* u 2)))       ; ⇒ error
; lambda toma (* u 2) como su lista de parámetros y se queda sin
; cuerpo.
((lambda (u) u))                  ; ⇒ error
(lambda (u) (u u))                ; ⇒ expresión
