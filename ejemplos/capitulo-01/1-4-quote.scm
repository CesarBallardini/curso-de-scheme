; fuentes: TSPL-2.2-ej3, TYS-2.1.4-ej3, L9-ej7, UA-T2-2.3/2.5, CA-ej-list-quote
; La misma lista, como combinación y como dato.
(* 6 7)                      ; ⇒ 42
(quote (* 6 7))              ; ⇒ (* 6 7)
'(* 6 7)                     ; ⇒ (* 6 7)

; El dato es una lista de tres elementos: un símbolo y dos números.
(length '(* 6 7))            ; ⇒ 3
(car '(* 6 7))               ; ⇒ *
(symbol? (car '(* 6 7)))     ; ⇒ #t
(cdr '(* 6 7))               ; ⇒ (6 7)

; Lo que arma el lector con un símbolo, un número y una lista citados.
'mate                        ; ⇒ mate
(symbol? 'mate)              ; ⇒ #t
'16                          ; ⇒ 16
(number? '16)                ; ⇒ #t
'(mate amargo 16)            ; ⇒ (mate amargo 16)
(list? '(mate amargo 16))    ; ⇒ #t

; Adentro de una cita no se evalúa nada, a ninguna profundidad.
'(mate (+ 1 2) "con azúcar") ; ⇒ (mate (+ 1 2) "con azúcar")
(cadr '(mate (+ 1 2)))       ; ⇒ (+ 1 2)

; 'E abrevia (quote E): el lector arma la misma lista.
(equal? '(quote mate) (list 'quote 'mate))   ; ⇒ #t
'(a 'b)                      ; ⇒ (a (quote b))
(length '(a 'b))             ; ⇒ 2

; Lo que se escribe es el dato, no la expresión que lo armó.
(list 'mate (+ 1 2))         ; ⇒ (mate 3)
'(mate 3)                    ; ⇒ (mate 3)
(equal? (list 'mate (+ 1 2)) '(mate 3))      ; ⇒ #t

; Sin la cita, una lista de datos se toma como combinación.
(1 2 3)                      ; ⇒ error
