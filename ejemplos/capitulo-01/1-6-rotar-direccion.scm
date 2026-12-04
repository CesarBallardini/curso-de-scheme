; fuentes: CS2500-S23-Lab10-2
; La dirección que queda después de girar 90° a la izquierda.
(define (girada-a-la-izquierda direccion)
  (case direccion
    ((norte) 'oeste)
    ((oeste) 'sur)
    ((sur) 'este)
    ((este) 'norte)
    (else 'desconocida)))
(girada-a-la-izquierda 'norte)   ; ⇒ oeste
(girada-a-la-izquierda 'este)    ; ⇒ norte
(girada-a-la-izquierda 'arriba)  ; ⇒ desconocida

; Dos giros a la izquierda dan media vuelta.
(girada-a-la-izquierda (girada-a-la-izquierda 'norte))      ; ⇒ sur

; Tres giros a la izquierda son uno a la derecha.
(define (girada-a-la-derecha direccion)
  (girada-a-la-izquierda
   (girada-a-la-izquierda
    (girada-a-la-izquierda direccion))))
(girada-a-la-derecha 'norte)     ; ⇒ este
(girada-a-la-derecha 'oeste)     ; ⇒ norte

; Cuatro giros vuelven al principio.
(girada-a-la-izquierda (girada-a-la-derecha 'sur))          ; ⇒ sur
