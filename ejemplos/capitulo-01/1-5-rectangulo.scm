; fuentes: TYS-3.1.1-ej1, TYS-3.1.1-ej2, L1-ej7, FRSF-ejemplos-perimetro
; Un procedimiento de dos parámetros: los argumentos se ligan en orden.
(define (area largo ancho) (* largo ancho))
(area 5 3)                          ; ⇒ 15
(area 2.5 4)                        ; ⇒ 10.0

(define (perimetro largo ancho) (* 2 (+ largo ancho)))
(perimetro 5 3)                     ; ⇒ 16
(perimetro 7/2 1)                   ; ⇒ 9

; El área es el producto: el nombre se puede ligar directamente a *.
(define area-rectangulo *)
(area-rectangulo 5 3)               ; ⇒ 15
area-rectangulo                     ; ⇒ #<procedure>
(eq? area-rectangulo *)             ; ⇒ #t

; Un nombre nuevo para la suma.
(define suma +)
(suma 3 4)                          ; ⇒ 7
(suma 1 2 3 4)                      ; ⇒ 10

; * acepta cualquier cantidad de argumentos; area, exactamente dos.
(area-rectangulo 5 3 2)             ; ⇒ 30
(area 5 3 2)                        ; ⇒ error
