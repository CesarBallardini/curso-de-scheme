; fuentes: CA-ej-two-part-list-viewpoint, CHI-RAM-1, CS2500-S23-Lab5-1, CS2500-S23-Lab5-mp1, C211-24-Lec12, MK-L-1..14
; Una lista es la lista vacía, '(), o un par cuyo car es el primer
; elemento y cuyo cdr es otra lista: el resto.
;
; La definición de datos, en prosa:
;   una lista de símbolos es
;   - '(), o
;   - (cons s l), donde s es un símbolo y l es una lista de símbolos.
;
; La misma definición, como gramática:
;   <lista> ::= ()
;            |  (cons <elemento> <lista>)

; Una lista de compras, que se tacha de a un ítem.
(define compras '(yerba pan queso))
compras                                        ; ⇒ (yerba pan queso)
(car compras)                                  ; ⇒ yerba
(cdr compras)                                  ; ⇒ (pan queso)
(cdr (cdr compras))                            ; ⇒ (queso)
(cdr (cdr (cdr compras)))                      ; ⇒ ()

; Lo que queda después de tachar es otra lista, hasta llegar a la vacía.
(list? (cdr compras))                          ; ⇒ #t
(list? (cdr (cdr (cdr compras))))              ; ⇒ #t
(null? (cdr (cdr (cdr compras))))              ; ⇒ #t

; La lista entera, escrita con las dos cláusulas de la definición.
(cons 'yerba (cons 'pan (cons 'queso '())))    ; ⇒ (yerba pan queso)
(equal? compras
        (cons 'yerba (cons 'pan (cons 'queso '())))) ; ⇒ #t

; Por qué hace falta: los puntajes de una tarea cuya cantidad de
; ejercicios no se conoce de antemano. Un par guarda siempre dos valores;
; una lista, los que haya.
(define puntajes-de-ana '(8 10 7))
(define puntajes-de-luis '(9 6 10 10 5))
(define puntajes-de-eva '())
(length puntajes-de-ana)                       ; ⇒ 3
(length puntajes-de-luis)                      ; ⇒ 5
(length puntajes-de-eva)                       ; ⇒ 0

(define dos-puntajes (cons 8 10))
dos-puntajes                                   ; ⇒ (8 . 10)
(list? dos-puntajes)                           ; ⇒ #f
