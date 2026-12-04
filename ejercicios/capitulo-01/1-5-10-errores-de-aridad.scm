; fuentes: CS3-fa05-mt1-P1.6, CS2500-S23-Lab1-11
;;; propuesto
(define (cuadrado x) (* x x))
(define (distancia-1d a b) (abs (- a b)))

; Parte A. Cada argumentos-N es una lista de números. Elegirla para que
; la aplicación dé un error de cantidad de argumentos.
; 1. (apply cuadrado argumentos-1)
(define argumentos-1 ...)
; 2. (apply distancia-1d argumentos-2), con menos argumentos de los que
;    pide.
(define argumentos-2 ...)
; 3. (apply distancia-1d argumentos-3), con más argumentos de los que
;    pide.
(define argumentos-3 ...)
;;; solucion
(define (cuadrado x) (* x x))
(define (distancia-1d a b) (abs (- a b)))
(define argumentos-1 '())
(define argumentos-2 '(4))
(define argumentos-3 '(4 1 7))
;;; pruebas
(probar "1: es una lista" (list? argumentos-1) #t)
(probar "1: cuadrado no recibe un argumento" (= (length argumentos-1) 1) #f)
(probar-error "1: da error" (apply cuadrado argumentos-1))
(probar "2: menos de dos argumentos" (< (length argumentos-2) 2) #t)
(probar-error "2: da error" (apply distancia-1d argumentos-2))
(probar "3: más de dos argumentos" (> (length argumentos-3) 2) #t)
(probar-error "3: da error" (apply distancia-1d argumentos-3))
;;; contexto
(define (cuadrado x) (* x x))
(define (distancia-1d a b) (abs (- a b)))
;;; predecir
; Parte B. El valor de cada expresión, o error.
(cuadrado "3")                       ; ⇒ error
(string-length 'hola)                ; ⇒ error
(string-append "a" 5)                ; ⇒ error
(cuadrado 3 4)                       ; ⇒ error
(+ 1 #t)                             ; ⇒ error
(string-length (number->string 345)) ; ⇒ 3
(distancia-1d 3 "3")                 ; ⇒ error
(car "lista")                        ; ⇒ error
(substring "lista" 1 3)              ; ⇒ "is"
