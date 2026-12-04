; fuentes: ST98-PS1-T1, FT96-PS1-E1
; Las filas son las de una sesión, en orden: cada una ve las definiciones
; de arriba y los define de las filas anteriores, que se evalúan sin
; pregunta. Predecir el valor de cada expresión, o escribir error si da
; un error.
;;; contexto
(define base 8)
(define altura (+ base 4))
(define area (/ (* base altura) 2))
;;; predecir
altura                                 ; ⇒ 12
area                                   ; ⇒ 48
(+ base altura area)                   ; ⇒ 68
(= area (* base 6))                    ; ⇒ #t
(- altura base base)                   ; ⇒ -4
(/ base altura)                        ; ⇒ 2/3
(if (> area 50) base altura)           ; ⇒ 12
(+ 1 (if (< base altura) base altura)) ; ⇒ 9
perimetro                              ; ⇒ error
(base + altura)                        ; ⇒ error
(define lado (- altura base))
(* lado lado)                          ; ⇒ 16
(* (+ base lado) (- altura lado))      ; ⇒ 96
