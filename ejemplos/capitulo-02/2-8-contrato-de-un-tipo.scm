; fuentes: ML-2-ej5, ML-4-ej4, CA-ej-data-abstraction-principle
; El contrato del tipo hora, antes de elegir cómo se guarda:
;   firma de hora:     numero numero -> hora   (0 <= h < 24, 0 <= m < 60)
;   firma de horas:    hora -> numero
;   firma de minutos:  hora -> numero
;   ecuaciones:        (horas (hora h m)) = h
;                      (minutos (hora h m)) = m

; Dos clientes, escritos solo con el contrato.
; firma: hora -> numero
; propósito: los minutos que pasaron desde la medianoche.
(define (en-minutos t)
  (+ (* 60 (horas t)) (minutos t)))

; firma: hora hora -> booleano
; propósito: si t es más temprano que u, en el mismo día.
(define (antes? t u)
  (< (en-minutos t) (en-minutos u)))

; Primera representación: un par (h . m).
(define (hora h m) (cons h m))
(define (horas t) (car t))
(define (minutos t) (cdr t))

(probar "la ecuación de horas" (horas (hora 9 30)) 9)
(probar "la ecuación de minutos" (minutos (hora 9 30)) 30)
(en-minutos (hora 9 30))                       ; ⇒ 570
(antes? (hora 9 30) (hora 10 5))               ; ⇒ #t
(antes? (hora 9 30) (hora 9 5))                ; ⇒ #f
(hora 9 30)                                    ; ⇒ (9 . 30)
(pair? (hora 9 30))                            ; ⇒ #t

; Expresiones que dependen de la representación: el contrato no dice
; nada de ellas, y con otra representación darían otro valor.
(car (hora 9 30))                              ; ⇒ 9
(+ (hora 9 30) 15)                             ; ⇒ error
