; fuentes: CS3-fa92-mt1-P1, CS3-fa00-f-P1d
;;; contexto
(define dia 'lunes)
;;; predecir
(cons dia '(martes))         ; ⇒ (lunes martes)
(cons 'dia '(martes))        ; ⇒ (dia martes)
(cons lunes '(martes))       ; ⇒ error
(cons 'lunes (martes))       ; ⇒ error
(list 'dia dia)              ; ⇒ (dia lunes)
(car '(dia))                 ; ⇒ dia
(car (dia))                  ; ⇒ error
(cons 'domingo ''())         ; ⇒ (domingo quote ())
(length '(cons 1 '()))       ; ⇒ 3
(+ '1 '2)                    ; ⇒ 3
('+ 1 2)                     ; ⇒ error
(equal? '(1 2) (list 1 2))   ; ⇒ #t
(equal? '(1 2) '(list 1 2))  ; ⇒ #f
(equal? '(1 2) (list (1) 2)) ; ⇒ error
