; fuentes: 6090-Q1-16
; Para cada expresión, el tipo de su valor (primera tabla) y el valor
; (segunda tabla). Las dos tablas tienen las mismas trece expresiones.
;;; contexto
(define (triple x) (* 3 x))
(define cinco 5)
;;; clasificar
; El tipo del valor de cada expresión, o error si la expresión da un error.
; opciones: número, booleano, símbolo, cadena, lista, par, procedimiento, error
(triple cinco)                           ; ⇒ número
triple                                   ; ⇒ procedimiento
(lambda (x) (triple x))                  ; ⇒ procedimiento
((lambda (x) (triple x)) 2)              ; ⇒ número
(procedure? triple)                      ; ⇒ booleano
((lambda (f) (f cinco)) triple)          ; ⇒ número
((lambda (x) 'x) cinco)                  ; ⇒ símbolo
((lambda (a b) (cons a b)) 'a cinco)     ; ⇒ par
; El cdr es un número: un par con punto, no una lista.
((lambda (a b) (list b a)) "uno" 2)      ; ⇒ lista
(triple "tres")                          ; ⇒ error
((lambda (x) (lambda (y) (+ x y))) 1)    ; ⇒ procedimiento
(triple (triple cinco))                  ; ⇒ número
((lambda (s) (string-append s s)) "ja")  ; ⇒ cadena
;;; predecir
; El valor de cada expresión, como lo escribe el intérprete, o
; procedimiento, o error.
(triple cinco)                           ; ⇒ 15
triple                                   ; ⇒ procedimiento
(lambda (x) (triple x))                  ; ⇒ procedimiento
((lambda (x) (triple x)) 2)              ; ⇒ 6
(procedure? triple)                      ; ⇒ #t
((lambda (f) (f cinco)) triple)          ; ⇒ 15
((lambda (x) 'x) cinco)                  ; ⇒ x
((lambda (a b) (cons a b)) 'a cinco)     ; ⇒ (a . 5)
((lambda (a b) (list b a)) "uno" 2)      ; ⇒ (2 "uno")
(triple "tres")                          ; ⇒ error
((lambda (x) (lambda (y) (+ x y))) 1)    ; ⇒ procedimiento
(triple (triple cinco))                  ; ⇒ 45
((lambda (s) (string-append s s)) "ja") ; ⇒ "jaja"
