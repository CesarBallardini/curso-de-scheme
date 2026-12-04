; fuentes: CS3-fa00-f-P1h
;;; predecir
; La sesión es la de la tabla, en ese orden. Un define que el
; intérprete acepta no escribe ningún valor: se responde nada.
(define (precio-final p) (con-iva p))       ; ⇒ nada
; El cuerpo no se evalúa al definir.
precio-final                                ; ⇒ procedimiento
(precio-final 100)                          ; ⇒ error
; Al aplicarlo se evalúa (con-iva p), y con-iva no existe.
(define (con-iva p) (* p 121/100))          ; ⇒ nada
(precio-final 100)                          ; ⇒ 121
(define total (con-descuento 100))          ; ⇒ error
; La segunda parte es una combinación, y se evalúa ahora.
(define (total-con-descuento) (con-descuento 100)) ; ⇒ nada
(total-con-descuento)                       ; ⇒ error
(define (con-descuento p) (* p 9/10))       ; ⇒ nada
(total-con-descuento)                       ; ⇒ 90
