; fuentes: L2-ej3, L6-ej5, TSPL-2.1-ej3, TEC-EX-06..09
; Tres productos que hacen lo mismo con números distintos.
(* 21 21)                           ; ⇒ 441
(* -3 -3)                           ; ⇒ 9
(* 2.5 2.5)                         ; ⇒ 6.25

; Lo que cambia pasa a ser un parámetro.
(define (cuadrado x) (* x x))
(cuadrado 21)                       ; ⇒ 441
(cuadrado -3)                       ; ⇒ 9
(cuadrado 2.5)                      ; ⇒ 6.25
(cuadrado 1/2)                      ; ⇒ 1/4

; El argumento puede ser otra combinación, o una aplicación del mismo
; procedimiento.
(cuadrado (+ 2 3))                  ; ⇒ 25
(cuadrado (cuadrado 3))             ; ⇒ 81
(+ (cuadrado 3) (cuadrado 4))       ; ⇒ 25

; Más procedimientos de un parámetro, y uno de dos.
(define (siguiente n) (+ n 1))
(define (anterior n) (- n 1))
(siguiente 9)                       ; ⇒ 10
(anterior (siguiente 9))            ; ⇒ 9
(define (potencia base exponente) (expt base exponente))
(potencia 2 10)                     ; ⇒ 1024
(potencia (siguiente 1) (cuadrado 3))   ; ⇒ 512
