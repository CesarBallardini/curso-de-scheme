; fuentes: TYS-2.2.2-ej1, TYS-2.2.2-ej2, TYS-2.2.2-ej3
; Un vector se arma con vector, y se escribe con #( ... ).
(vector 0 1 2 3 4)                  ; ⇒ #(0 1 2 3 4)
(vector 'a "b" #\c 1.5)             ; ⇒ #(a "b" #\c 1.5)
'#(10 20 30)                        ; ⇒ #(10 20 30)

; make-vector: un largo y un valor de relleno.
(make-vector 3 0)                   ; ⇒ #(0 0 0)

; Leer un vector: vector-ref (desde 0), vector-length, vector?.
(define dias (vector 'lunes 'martes 'miercoles))
(vector-ref dias 0)                 ; ⇒ lunes
(vector-ref dias 2)                 ; ⇒ miercoles
(vector-length dias)                ; ⇒ 3
(vector? dias)                      ; ⇒ #t
(vector? "lunes")                   ; ⇒ #f

; Un vector de vectores: una tabla de dos filas.
(define tabla (vector (vector 1 2 3) (vector 4 5 6)))
tabla                               ; ⇒ #(#(1 2 3) #(4 5 6))
(vector-ref tabla 1)                ; ⇒ #(4 5 6)
(vector-ref (vector-ref tabla 1) 0) ; ⇒ 4

; Fuera de rango: dias tiene las posiciones 0, 1 y 2.
(vector-ref dias 3)                 ; ⇒ error
