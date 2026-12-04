; fuentes: TYS-2.1.2-ej1, TSPL-2.2-ej1
; Números que se evalúan a sí mismos.
123456789987654321         ; ⇒ 123456789987654321
22/7                       ; ⇒ 22/7
6/4                        ; ⇒ 3/2
3.1416                     ; ⇒ 3.1416

; Un complejo, escrito con su parte real y su parte imaginaria.
(define z 2+3i)
z                          ; ⇒ 2.0+3.0i

; Cada clase de la torre tiene su predicado.
(number? 42)               ; ⇒ #t
(number? #t)               ; ⇒ #f
(complex? z)               ; ⇒ #t
(complex? 42)              ; ⇒ #t
(real? z)                  ; ⇒ #f
(real? 3.1416)             ; ⇒ #t
(real? 22/7)               ; ⇒ #t
(rational? 22/7)           ; ⇒ #t
(rational? 3.1416)         ; ⇒ #t
(rational? z)              ; ⇒ #f
(integer? 22/7)            ; ⇒ #f
(integer? 42)              ; ⇒ #t
(integer? 42.0)            ; ⇒ #t

; La exactitud es otra pregunta, independiente de la clase.
(exact? 22/7)              ; ⇒ #t
(exact? 3.1416)            ; ⇒ #f
(exact? 42.0)              ; ⇒ #f
(inexact? z)               ; ⇒ #t
