; fuentes: FRSF-carcdr-ej6, TLS-1.48-1.51
; Para cada expresión, responder #t si es verdadera y #f si es falsa.
;;; predecir
; En las cuatro primeras, l y x se definen antes de cada pregunta.
(define l '((mate) con bizcochos))
(list? (car l))                          ; ⇒ #t
(define l '((mate)))
(null? (cdr l))                          ; ⇒ #t
(define l '(mate mate))
(eq? (car l) (car (cdr l)))              ; ⇒ #t
(define l '(scheme))
(define x 'dr)
(not (list? (cons x l)))                 ; ⇒ #f
(list? (cons 'a 'b))                     ; ⇒ #f
(null? (car '(())))                      ; ⇒ #t
(pair? '())                              ; ⇒ #f
(list? (cdr '(a . (b))))                 ; ⇒ #t
(null? (cddr '(a b)))                    ; ⇒ #t
(pair? (cdr '(a b)))                     ; ⇒ #t
(null? (quote ()))                       ; ⇒ #t
(null? 'nada)                            ; ⇒ #f
(null? '(()))                            ; ⇒ #f
