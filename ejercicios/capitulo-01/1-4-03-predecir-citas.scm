; fuentes: TSPL-2.2.3, ST98-PS4-T2, L9-ej8, 61A-L5.1, CA-7.1
; Escribir el valor de cada expresión como lo escribe el intérprete: un
; símbolo o una lista van sin comilla delante, (a b). Si el valor es un
; procedimiento, se escribe procedimiento; si la expresión da un error,
; error.
;;; predecir
; Parte A. Citas, listas y pares.
(cons 'cabeza 'cola)             ; ⇒ (cabeza . cola)
(list 'esto '(es raro))          ; ⇒ (esto (es raro))
(cons 'es '(raro esto?))         ; ⇒ (es raro esto?)
(quote (* 6 7))                  ; ⇒ (* 6 7)
(cons '* '(6 7))                 ; ⇒ (* 6 7)
(car '(* 6 7))                   ; ⇒ *
(cdr '(* 6 7))                   ; ⇒ (6 7)
list                             ; ⇒ procedimiento
(quote list)                     ; ⇒ list
(* '6 '7)                        ; ⇒ 42
(* (car '(6 7)) (cadr '(6 7)))   ; ⇒ 42
((car (list * +)) 6 7)           ; ⇒ 42
((car '(* +)) 6 7)               ; ⇒ error
(list (list 'gaucho))            ; ⇒ ((gaucho))
(cadr '((sol luna) (dia noche))) ; ⇒ (dia noche)
(pair? (car '(una lista corta))) ; ⇒ #f
;;; predecir
; Parte B. Con n ligado a 9.
(define n 9)
(list 'n n)                      ; ⇒ (n 9)
'(n n)                           ; ⇒ (n n)
(list n '(n))                    ; ⇒ (9 (n))
(car '(list n))                  ; ⇒ list
(list 'list n)                   ; ⇒ (list 9)
;;; predecir
; Parte C. El procedimiento + y el símbolo +.
(car (list + 2 3))               ; ⇒ procedimiento
(car (list '+ 2 3))              ; ⇒ +
(cdr (list + 2 3))               ; ⇒ (2 3)
(list '+ (* 2 3) '(* 2 3))       ; ⇒ (+ 6 (* 2 3))
