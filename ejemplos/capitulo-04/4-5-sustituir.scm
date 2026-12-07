; fuentes: TLS-subst-star, 61A-H4.5, PY-sp15-hw8.substitute, HtDP2e-ej-319, UCO13-P4-E13, RFSE-ej-subst, RFSE-ej-sublis
; Sustituir a cualquier profundidad: la lista con cada aparición del átomo
; viejo cambiada por nuevo, en todos los niveles. El resultado tiene la
; misma forma que l.

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; sustituida: l con cada aparición de viejo, a cualquier profundidad,
; cambiada por nuevo. La pregunta del átomo se parte en dos, como en
; apariciones-profundas; una sublista se sustituye entera y vuelve a su
; lugar con cons.
; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((equal? (car l) viejo)
                (cons nuevo (sustituida nuevo viejo (cdr l))))
               (else (cons (car l) (sustituida nuevo viejo (cdr l))))))
        (else (cons (sustituida nuevo viejo (car l))
                    (sustituida nuevo viejo (cdr l))))))

(define pedido '((mate cocido) (te (mate)) mate))

(sustituida 'cafe 'mate pedido)        ; ⇒ ((cafe cocido) (te (cafe)) cafe)
(sustituida 'cafe 'yerba pedido)       ; ⇒ ((mate cocido) (te (mate)) mate)
(sustituida 'cafe 'mate '())           ; ⇒ ()
; La lista original no cambia: sustituida arma una nueva.
pedido                                 ; ⇒ ((mate cocido) (te (mate)) mate)

; nuevo puede ser una lista: cada x pasa a ser la expresión entera.
(sustituida '(+ 1 2) 'x '(* x (- x 3))) ; ⇒ (* (+ 1 2) (- (+ 1 2) 3))
; Con un número en lugar de una variable, queda una expresión que se
; puede evaluar: es lo que hace la sección 4.6.
(sustituida 5 'x '(* x (- x 3)))       ; ⇒ (* 5 (- 5 3))
