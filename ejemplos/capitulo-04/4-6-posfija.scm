; fuentes: ML-5-ej7, ML-5.34, CA-ej-posorden-expresion, ML-10.13, ML-5.32
; Del árbol a la notación posfija: el posorden de la sección 4.2, con
; las constantes en las hojas y el operador después de sus operandos.

; La barrera de 4-6-arboles-de-expresion.
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list op e1 e2))

; firma: expresion -> simbolo
(define (operador e)
  (car e))

; firma: expresion -> expresion
(define (primer-operando e)
  (cadr e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; posfija: una constante es la lista de un elemento; una operación es la
; posfija del primer operando, la del segundo y el operador al final.
; firma: expresion -> (lista-de atomo)
(define (posfija e)
  (if (constante? e)
      (list e)
      (append (posfija (primer-operando e))
              (posfija (segundo-operando e))
              (list (operador e)))))

(define ejemplo
  (crea-operacion '*
                  (crea-operacion '+ 2 3)
                  (crea-operacion '- 7 4)))

(posfija 7)                            ; ⇒ (7)
(posfija '(+ 2 3))                     ; ⇒ (2 3 +)
(posfija ejemplo)                      ; ⇒ (2 3 + 7 4 - *)
; El orden de los operandos importa: la resta no es conmutativa.
(posfija '(- 7 (- 4 1)))               ; ⇒ (7 4 1 - -)
(posfija '(- (- 7 4) 1))               ; ⇒ (7 4 - 1 -)

; posfija-sobre: la posfija de e, puesta delante de resto. Primero se
; pone el operador sobre resto, después el segundo operando y, al final,
; el primero, que queda al frente de la lista. Sin append.
; firma: expresion (lista-de atomo) -> (lista-de atomo)
(define (posfija-sobre e resto)
  (if (constante? e)
      (cons e resto)
      (posfija-sobre (primer-operando e)
                     (posfija-sobre (segundo-operando e)
                                    (cons (operador e) resto)))))

(posfija-sobre ejemplo '())            ; ⇒ (2 3 + 7 4 - *)
(posfija-sobre '(+ 2 3) '(fin))        ; ⇒ (2 3 + fin)
; Las dos dan lo mismo.
(equal? (posfija-sobre '(- 7 (- 4 1)) '()) (posfija '(- 7 (- 4 1)))) ; ⇒ #t
