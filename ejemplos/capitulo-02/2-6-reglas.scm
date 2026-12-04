; fuentes: UA-T2-1.4, L4-ej1, L3-ej1, L3-ej2, V-1B, FRSF-lambda-regla-beta, 61A-L8.4, DP-Q5.1-9, SICP-ej-sustitucion-dos-ordenes
; Las definiciones del programa: una constante y tres procedimientos.
(define lado 5)

(define (cuadrado x)
  (* x x))

(define (promedio a b)
  (/ (+ a b) 2))

(define (absoluto x)
  (if (< x 0)
      (- x)
      x))

; Cada paso de una traza vale lo mismo que la expresión de partida.
; Primera traza, con cada regla por separado.
(cuadrado (- 7 3))                             ; ⇒ 16
(cuadrado 4)                                   ; ⇒ 16
((lambda (x) (* x x)) 4)                       ; ⇒ 16
(* 4 4)                                        ; ⇒ 16
16                                             ; ⇒ 16

; Un nombre que no es un procedimiento: regla 2.
(cuadrado lado)                                ; ⇒ 25
(cuadrado 5)                                   ; ⇒ 25

; El promedio de 7 y el cuadrado de 3, en orden aplicativo:
; los operandos primero.
(promedio 7 (cuadrado 3))                      ; ⇒ 8
(promedio 7 (* 3 3))                           ; ⇒ 8
(promedio 7 9)                                 ; ⇒ 8
(/ (+ 7 9) 2)                                  ; ⇒ 8
(/ 16 2)                                       ; ⇒ 8

; La misma expresión, en orden normal: los operandos sin evaluar.
(/ (+ 7 (cuadrado 3)) 2)                       ; ⇒ 8
(/ (+ 7 (* 3 3)) 2)                            ; ⇒ 8
(/ (+ 7 9) 2)                                  ; ⇒ 8

; En orden normal, el cuadrado copia su operando sin evaluar.
(* (- 7 3) (- 7 3))                            ; ⇒ 16
(* 4 (- 7 3))                                  ; ⇒ 16

; La regla del if: primero la condición, y después una sola rama.
(absoluto -6)                                  ; ⇒ 6
(if (< -6 0) (- -6) -6)                        ; ⇒ 6
(if #t (- -6) -6)                              ; ⇒ 6
(- -6)                                         ; ⇒ 6

; La rama que no se elige no se evalúa: no hay división por cero.
(if (> 3 2) 'si (/ 1 0))                       ; ⇒ si
