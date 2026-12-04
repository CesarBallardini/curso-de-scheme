; fuentes: FRSF-clase2511-formas
; if evalúa la condición, y después una sola de las dos ramas.
(if (> 4 7) 'mayor 'menor)           ; ⇒ menor
(if 0 1 2)                           ; ⇒ 1
(if (null? '()) 'vacia (car '()))    ; ⇒ vacia

; and y or evalúan sus operandos de izquierda a derecha, y se detienen
; en cuanto conocen la respuesta.
(and)                                ; ⇒ #t
(or)                                 ; ⇒ #f
(and (> 5 1) (< 2 9) (> 1 30))       ; ⇒ #f
(and 1 2 3)                          ; ⇒ 3
(or (< 3 2) 'yerba (> 100 20))       ; ⇒ yerba
(and #f (car '()))                   ; ⇒ #f
(or #t (car '()))                    ; ⇒ #t

; lambda no evalúa su cuerpo: arma un procedimiento.
(lambda (x) (* x x))                 ; ⇒ #<procedure>
((lambda (x) (* x x)) 9)             ; ⇒ 81
(lambda () (car '()))                ; ⇒ #<procedure>

; quote: la misma lambda, citada, es una lista de tres elementos.
'(lambda (x) (* x x))                ; ⇒ (lambda (x) (* x x))
(length '(lambda (x) (* x x)))       ; ⇒ 3

; Un procedimiento evalúa todos sus argumentos antes de empezar.
((lambda (c a b) (if c a b)) #t 'vacia (car '()))   ; ⇒ error
