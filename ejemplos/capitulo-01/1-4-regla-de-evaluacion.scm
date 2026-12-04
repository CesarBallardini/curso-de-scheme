; fuentes: L1-ej4, TSPL-2.3-ej1
; Una combinación: el operador y los operandos, entre paréntesis.
(+ 214 386)                  ; ⇒ 600
(- 1000 386)                 ; ⇒ 614
(* 25 4)                     ; ⇒ 100
(/ 18 12)                    ; ⇒ 3/2

; Combinaciones anidadas: cada operando puede ser otra combinación.
(+ (* 2 5) (- 9 4))          ; ⇒ 15
(* (+ 2 (* 4 6)) (+ 3 5 7))  ; ⇒ 390

; El operador también se evalúa: puede ser cualquier expresión cuyo
; valor sea un procedimiento.
((car (list max min)) 3 8)   ; ⇒ 8
((cadr (list max min)) 3 8)  ; ⇒ 3

; quote no sigue la regla: no evalúa su operando.
(quote (+ 2 3))              ; ⇒ (+ 2 3)
(car (quote (+ 2 3)))        ; ⇒ +

; Un error en un operando detiene la evaluación de toda la combinación.
(+ 1 (car '()))              ; ⇒ error
