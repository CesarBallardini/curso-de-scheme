; fuentes: FRSF-rkt01-molde3, RFSE-ej-factorial-traza
; El molde «transformar»: la lista de los cuadrados de los elementos.
; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (cond ((null? l) '())
        (else (cons (* (car l) (car l))
                    (cuadrados (cdr l))))))

(cuadrados '(2 5 3))                           ; ⇒ (4 25 9)

; Los pasos de la primera llamada. Una lista que es un valor se escribe
; citada, para que el paso siga siendo una expresión.
(cond ((null? '(2 5 3)) '()) (else (cons (* (car '(2 5 3)) (car '(2 5 3))) (cuadrados (cdr '(2 5 3)))))) ; ⇒ (4 25 9)
(cond (#f '()) (else (cons (* (car '(2 5 3)) (car '(2 5 3))) (cuadrados (cdr '(2 5 3)))))) ; ⇒ (4 25 9)
(cons (* (car '(2 5 3)) (car '(2 5 3))) (cuadrados (cdr '(2 5 3)))) ; ⇒ (4 25 9)
(cons (* 2 2) (cuadrados (cdr '(2 5 3))))      ; ⇒ (4 25 9)
(cons 4 (cuadrados (cdr '(2 5 3))))            ; ⇒ (4 25 9)
(cons 4 (cuadrados '(5 3)))                    ; ⇒ (4 25 9)

; La traza entera, de a una llamada a cuadrados por línea: los cons
; pendientes crecen, y después se resuelven de adentro hacia afuera.
(cons 4 (cons 25 (cuadrados '(3))))            ; ⇒ (4 25 9)
(cons 4 (cons 25 (cons 9 (cuadrados '()))))    ; ⇒ (4 25 9)
(cons 4 (cons 25 (cons 9 '())))                ; ⇒ (4 25 9)
(cons 4 (cons 25 '(9)))                        ; ⇒ (4 25 9)
(cons 4 '(25 9))                               ; ⇒ (4 25 9)
'(4 25 9)                                      ; ⇒ (4 25 9)
