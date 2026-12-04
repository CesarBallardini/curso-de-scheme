; fuentes: L22-ej1, L22-ej2
; El sumador de la sección 1.7: recibe n y devuelve el procedimiento que
; suma n.
(define (sumador n)
  (lambda (m) (+ n m)))

; Dos sumadores hechos con la misma llamada.
(define mas-tres (sumador 3))
(define otro-mas-tres (sumador 3))

(mas-tres 10)                                  ; ⇒ 13
(otro-mas-tres 10)                             ; ⇒ 13

; Uno en lugar del otro, o la llamada que los hizo: el mismo valor.
(* (mas-tres 4) (otro-mas-tres 5))             ; ⇒ 56
(* (mas-tres 4) (mas-tres 5))                  ; ⇒ 56
(* ((sumador 3) 4) ((sumador 3) 5))            ; ⇒ 56
(mas-tres (otro-mas-tres 1))                   ; ⇒ 7
(otro-mas-tres (mas-tres 1))                   ; ⇒ 7

; eq? pregunta si son el mismo objeto. Entre dos procedimientos hechos
; por separado, R5RS no fija la respuesta; Hoot dice que no.
(eq? mas-tres mas-tres)                        ; ⇒ #t
(eq? mas-tres otro-mas-tres)                   ; ⇒ #f
