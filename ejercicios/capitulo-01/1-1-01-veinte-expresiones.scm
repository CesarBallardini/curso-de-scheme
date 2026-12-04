; fuentes: UA-P01-E1, P0-2, FA02-P0-2.2, CA-1.1
; Escribir el valor de cada expresión como lo escribe el intérprete:
; 7, "hola", #\z, #t. Si el valor es un procedimiento, se escribe
; procedimiento; si la expresión da un error, error.
;;; predecir
7                                        ; ⇒ 7
(+ 5 4)                                  ; ⇒ 9
(+ 2 4 6 8)                              ; ⇒ 20
"siete"                                  ; ⇒ "siete"
(* (+ 1 2) 4)                            ; ⇒ 12
(+)                                      ; ⇒ 0
(- 20 5 3)                               ; ⇒ 12
(sqrt 49)                                ; ⇒ 7.0
*                                        ; ⇒ procedimiento
#\z                                      ; ⇒ #\z
"*"                                      ; ⇒ "*"
(= (* 2 6) (+ 5 7))                      ; ⇒ #t
(> (* 2 (+ 1 3)) (+ 4 5))                ; ⇒ #f
(not (< 3 2))                            ; ⇒ #t
(remainder (+ 9 8) 5)                    ; ⇒ 2
(3 + 4)                                  ; ⇒ error
(and (odd? 7) (even? (- 7 1)))           ; ⇒ #t
(- (* 4 (+ 2 3)) (/ 12 (- 5 2)))         ; ⇒ 16
(if (> 5 2) "mayor" "menor")             ; ⇒ "mayor"
(* (+ 1 2 3)
   (- 10 (* 2 3))
   (+ (- 4 3) 1))                        ; ⇒ 48
