; fuentes: FRSF-rkt01-molde1, FRSF-guia2-ej4, 6090-HW4-3, TLS-addtup, CA-ej-length-sum-listas
; suma-de-lista: el caso vacío vale 0, el neutro de +.
(define (suma-de-lista l)
  (if (null? l)
      0
      (+ (car l) (suma-de-lista (cdr l)))))
(suma-de-lista '())                           ; ⇒ 0
(suma-de-lista '(7))                          ; ⇒ 7
(suma-de-lista '(3 5 10))                     ; ⇒ 18
(suma-de-lista '(1/2 1/3 1/6))                ; ⇒ 1

; El mismo molde con * y el neutro 1: es el factorial de la sección,
; con la lista de 1 a n en lugar del número n.
(define (producto-de-lista l)
  (if (null? l)
      1
      (* (car l) (producto-de-lista (cdr l)))))
(producto-de-lista '())                       ; ⇒ 1
(producto-de-lista '(1 2 3 4 5))              ; ⇒ 120
