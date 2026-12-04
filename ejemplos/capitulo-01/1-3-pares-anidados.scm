; fuentes: TYS-2.2.3-ej5, TYS-2.2.3-ej6, TYS-2.2.3-ej7, UA-T2-3, 61A-L4.7
; Un par cuyo car es otro par.
(define y (cons (cons 1 2) 3))
y                                   ; ⇒ ((1 . 2) . 3)
(car y)                             ; ⇒ (1 . 2)
(cdr y)                             ; ⇒ 3
(car (car y))                       ; ⇒ 1
(cdr (car y))                       ; ⇒ 2

; Las abreviaturas: caar es el car del car, cdar el cdr del car.
(caar y)                            ; ⇒ 1
(cdar y)                            ; ⇒ 2

; Una lista con una sublista.
(define z '(a (b c) d))
(cdr z)                             ; ⇒ ((b c) d)
(car (cdr z))                       ; ⇒ (b c)
(cadr z)                            ; ⇒ (b c)
(car (cadr z))                      ; ⇒ b
(caadr z)                           ; ⇒ b
(cdadr z)                           ; ⇒ (c)
(cadadr z)                          ; ⇒ c
(caddr z)                           ; ⇒ d
(cdddr z)                           ; ⇒ ()

; R5RS garantiza las abreviaturas de hasta cuatro letras entre la c y la r.
(cadddr '(1 2 3 4 5))               ; ⇒ 4
(cddddr '(1 2 3 4 5))               ; ⇒ (5)

; Un selector que no llega a ningún par da un error.
(caar z)                            ; ⇒ error
