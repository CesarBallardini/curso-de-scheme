; fuentes: CS3-fa96-mt2-P4
; Con el predicado atomo? del ejercicio 1-6-14, predecir el valor de cada
; expresión.
;;; contexto
(define (atomo? x)
  (not (pair? x)))
;;; predecir
(atomo? '())                             ; ⇒ #t
(atomo? (cons 1 '()))                    ; ⇒ #f
(if 0 'cero 'no-cero)                    ; ⇒ cero
(cond ((= 0 1) 'a) (0 'b) (else 'c))     ; ⇒ b
(and (number? 5) (atomo? 5) 'si)         ; ⇒ si
(or (number? 'cinco) (atomo? 'cinco))    ; ⇒ #t
(equal? (list 1 2) (cons 1 (cons 2 '()))) ; ⇒ #t
(min 3 1/2 2)                            ; ⇒ 1/2
(min 3 1/2 2.0)                          ; ⇒ 0.5
(and (min 3 2) (max 3 2))                ; ⇒ 3
(or (equal? "a" 'a) (min))               ; ⇒ error
