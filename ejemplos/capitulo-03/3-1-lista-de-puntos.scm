; fuentes: CS2500-S23-Lab5-7, CS2500-S23-Lab5-8, CS2500-S23-HW5-1a
; Una pelota sobre una mesa de 200 por 100: su posición y su color.
; Definición de datos:
;   una pelota es (list x y color), con x e y números y color un símbolo;
;   una lista de pelotas es '(), o (cons p l), con p una pelota y l una
;   lista de pelotas.

; El constructor y los selectores: el resto del programa no usa cadr.
; firma: numero numero simbolo -> pelota
(define (pelota x y color)
  (list x y color))

; firma: pelota -> numero
(define (pelota-x p)
  (car p))

; firma: pelota -> numero
(define (pelota-y p)
  (car (cdr p)))

; firma: pelota -> simbolo
(define (pelota-color p)
  (car (cdr (cdr p))))

(define ancho-de-la-mesa 200)
(define alto-de-la-mesa 100)

; La plantilla de una pelota: un caso, tres selectores.
; firma: pelota -> booleano
(define (en-la-mesa? p)
  (and (<= 0 (pelota-x p) ancho-de-la-mesa)
       (<= 0 (pelota-y p) alto-de-la-mesa)))

; La plantilla de la lista llama a la de la pelota con el car.
; firma: (lista-de pelota) -> booleano
(define (todas-en-la-mesa? l)
  (cond ((null? l) #t)
        (else (and (en-la-mesa? (car l))
                   (todas-en-la-mesa? (cdr l))))))

(define roja (pelota 30 40 'roja))
(define azul (pelota 150 90 'azul))
(define perdida (pelota 230 10 'verde))

(pelota-color azul)                            ; ⇒ azul
(en-la-mesa? azul)                             ; ⇒ #t
(en-la-mesa? perdida)                          ; ⇒ #f

(list roja azul)                               ; ⇒ ((30 40 roja) (150 90 azul))
(todas-en-la-mesa? (list roja azul))           ; ⇒ #t
(todas-en-la-mesa? (list roja perdida azul))   ; ⇒ #f
(todas-en-la-mesa? '())                        ; ⇒ #t
