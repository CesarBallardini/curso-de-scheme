; fuentes: HtDP2e-mp-4.7
; Una puerta tiene tres estados: trabada, cerrada y abierta. Cada evento
; la lleva a otro estado, o la deja como está.
(define (puerta-siguiente estado evento)
  (cond ((and (eq? estado 'trabada) (eq? evento 'destrabar)) 'cerrada)
        ((and (eq? estado 'cerrada) (eq? evento 'trabar)) 'trabada)
        ((and (eq? estado 'cerrada) (eq? evento 'empujar)) 'abierta)
        ((and (eq? estado 'abierta) (eq? evento 'esperar)) 'cerrada)
        (else estado)))
(puerta-siguiente 'trabada 'destrabar)   ; ⇒ cerrada
(puerta-siguiente 'cerrada 'empujar)     ; ⇒ abierta
(puerta-siguiente 'abierta 'esperar)     ; ⇒ cerrada
(puerta-siguiente 'cerrada 'trabar)      ; ⇒ trabada

; Un evento que no corresponde no cambia el estado.
(puerta-siguiente 'trabada 'empujar)     ; ⇒ trabada
(puerta-siguiente 'abierta 'trabar)      ; ⇒ abierta

; Una secuencia de eventos es una composición de transiciones.
(puerta-siguiente
 (puerta-siguiente
  (puerta-siguiente 'trabada 'destrabar)
  'empujar)
 'esperar)                               ; ⇒ cerrada
