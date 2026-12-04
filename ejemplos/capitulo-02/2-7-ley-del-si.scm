; fuentes: ML-2-ej1
; Las dos ecuaciones del if: con #f vale la alternativa, y con cualquier
; otro valor, la consecuencia.
(if #f 'consecuencia 'alternativa)             ; ⇒ alternativa
(if #t 'consecuencia 'alternativa)             ; ⇒ consecuencia
(if 0 'consecuencia 'alternativa)              ; ⇒ consecuencia

; La ley: (f (if c a b)) = (if c (f a) (f b)), para un procedimiento f.
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

(define u 7)
(define v 4)

; Los dos lados, con c verdadero: los dos valen (cuadrado u).
(cuadrado (if (> u v) u v))                    ; ⇒ 49
(if (> u v) (cuadrado u) (cuadrado v))         ; ⇒ 49
(cuadrado u)                                   ; ⇒ 49

; Con c falso, los dos valen (cuadrado v).
(cuadrado (if (< u v) u v))                    ; ⇒ 16
(if (< u v) (cuadrado u) (cuadrado v))         ; ⇒ 16

; De derecha a izquierda, la ley saca el cuadrado afuera del if: el
; cuadrado del mayor.
(cuadrado (max u v))                           ; ⇒ 49

; La rama que el if descarta no se evalúa, de ningún lado de la ley.
(cuadrado (if (> 3 2) 5 (car '())))            ; ⇒ 25
(if (> 3 2) (cuadrado 5) (cuadrado (car '()))) ; ⇒ 25

; La misma ley con otros procedimientos: sumar 1, y car.
(+ 1 (if (> u v) 10 20))                       ; ⇒ 11
(if (> u v) (+ 1 10) (+ 1 20))                 ; ⇒ 11
(car (if (> u v) '(sol luna) '(mar rio)))      ; ⇒ sol
(if (> u v) (car '(sol luna)) (car '(mar rio))) ; ⇒ sol
