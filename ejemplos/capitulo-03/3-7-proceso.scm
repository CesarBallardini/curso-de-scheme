; fuentes: FRSF-fos-factorial-cola, FRSF-fos-fib-cola, FRSF-tailrec, EAF-1, NAV-10, L3-ej5, L4-ej3, L4-ej4, UA-T3-1/2, C311-F15-a1-D1, C311-a2-14, HtDP2e-ej-497, TSPL-3.2-ej8, CS017-F18-HW12, DP-Q5.1-6, SICP-ej-factorial-dos-procesos
; Dos procedimientos que calculan lo mismo y generan procesos distintos.

; El factorial de la sección 1.8: cada llamada espera el resultado de la
; siguiente para multiplicar.
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

(factorial 5)                                  ; ⇒ 120

; La traza por sustitución: crece hacia la derecha con multiplicaciones
; pendientes, y después se achica. Cada renglón vale lo mismo.
(factorial 4)                                  ; ⇒ 24
(* 4 (factorial 3))                            ; ⇒ 24
(* 4 (* 3 (factorial 2)))                      ; ⇒ 24
(* 4 (* 3 (* 2 (factorial 1))))                ; ⇒ 24
(* 4 (* 3 (* 2 (* 1 (factorial 0)))))          ; ⇒ 24
(* 4 (* 3 (* 2 (* 1 1))))                      ; ⇒ 24
(* 4 (* 3 (* 2 1)))                            ; ⇒ 24
(* 4 (* 3 2))                                  ; ⇒ 24
(* 4 6)                                        ; ⇒ 24

; El factorial iterativo de la sección 1.8, con un auxiliar en lugar del
; let con nombre. k es lo que falta multiplicar; acumulado, el producto
; ya hecho.
; firma: natural natural -> natural
(define (producto k acumulado)
  (if (= k 0)
      acumulado
      (producto (- k 1) (* k acumulado))))

; firma: natural -> natural
(define (factorial-iterativo n)
  (producto n 1))

(factorial-iterativo 5)                        ; ⇒ 120

; Su traza no crece: cada renglón es una sola llamada, sin nada pendiente.
(producto 4 1)                                 ; ⇒ 24
(producto 3 4)                                 ; ⇒ 24
(producto 2 12)                                ; ⇒ 24
(producto 1 24)                                ; ⇒ 24
(producto 0 24)                                ; ⇒ 24

; Las dos hacen las mismas n multiplicaciones y dan lo mismo.
(= (factorial 20) (factorial-iterativo 20))    ; ⇒ #t

; La suma de una lista (sección 3.4): el trabajo queda pospuesto.
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; La misma suma con un acumulador: s es lo que ya se sumó.
; firma: (lista-de numero) numero -> numero
(define (suma-desde l s)
  (if (null? l)
      s
      (suma-desde (cdr l) (+ s (car l)))))

; firma: (lista-de numero) -> numero
(define (suma-de-cola l)
  (suma-desde l 0))

(suma '(3 1 4 1 5))                            ; ⇒ 14
(suma-de-cola '(3 1 4 1 5))                    ; ⇒ 14

; Las dos trazas de la lista (5 2 7).
(+ 5 (suma '(2 7)))                            ; ⇒ 14
(+ 5 (+ 2 (suma '(7))))                        ; ⇒ 14
(+ 5 (+ 2 (+ 7 (suma '()))))                   ; ⇒ 14
(suma-desde '(5 2 7) 0)                        ; ⇒ 14
(suma-desde '(2 7) 5)                          ; ⇒ 14
(suma-desde '(7) 7)                            ; ⇒ 14
(suma-desde '() 14)                            ; ⇒ 14

; Fibonacci como lo define la matemática: dos llamadas pendientes.
; firma: natural -> natural
(define (fibonacci n)
  (if (< n 2)
      n
      (+ (fibonacci (- n 1)) (fibonacci (- n 2)))))

; Fibonacci de cola: lleva dos números seguidos de la sucesión, a y b, y
; cuántos pasos faltan.
; firma: natural natural natural -> natural
(define (fibonacci-desde a b faltan)
  (if (= faltan 0)
      a
      (fibonacci-desde b (+ a b) (- faltan 1))))

; firma: natural -> natural
(define (fibonacci-de-cola n)
  (fibonacci-desde 0 1 n))

(fibonacci 10)                                 ; ⇒ 55
(fibonacci-de-cola 10)                         ; ⇒ 55

; La traza de cola para n = 5: tres variables de estado por renglón.
(fibonacci-desde 0 1 5)                        ; ⇒ 5
(fibonacci-desde 1 1 4)                        ; ⇒ 5
(fibonacci-desde 1 2 3)                        ; ⇒ 5
(fibonacci-desde 2 3 2)                        ; ⇒ 5
(fibonacci-desde 3 5 1)                        ; ⇒ 5
(fibonacci-desde 5 8 0)                        ; ⇒ 5
