; fuentes: ML-5-ej6, ML-5-ej5, ML-5.31, HtDP2e-ej-345, CA-8.15, TLS-6.1-6.16, TLS-mandamiento-8, DP-Q3.1-1, SICP-ej-derivacion-simbolica
; Una expresión aritmética es un árbol: los operadores en los nodos
; internos y los números en las hojas. Se representa con la lista prefija
; de Scheme, escondida detrás de un constructor, tres selectores y un
; predicado.

; Una operación con su operador (un símbolo) y sus dos operandos.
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

; Las hojas del árbol son los números.
; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; (2 + 3) × (7 − 4), armada sin escribir ningún paréntesis de la
; representación.
(define ejemplo
  (crea-operacion '*
                  (crea-operacion '+ 2 3)
                  (crea-operacion '- 7 4)))

ejemplo                                ; ⇒ (* (+ 2 3) (- 7 4))
(operador ejemplo)                     ; ⇒ *
(primer-operando ejemplo)              ; ⇒ (+ 2 3)
(segundo-operando ejemplo)             ; ⇒ (- 7 4)
(operador (segundo-operando ejemplo))  ; ⇒ -
(segundo-operando (primer-operando ejemplo)) ; ⇒ 3
(constante? (segundo-operando (primer-operando ejemplo))) ; ⇒ #t
(constante? ejemplo)                   ; ⇒ #f

; Es la misma lista que se escribe citada.
(equal? ejemplo '(* (+ 2 3) (- 7 4)))  ; ⇒ #t

; Sin la cita, Scheme la evalúa: es la expresión, no su representación.
(* (+ 2 3) (- 7 4))                    ; ⇒ 15

; El operador guardado es un símbolo, no el procedimiento que multiplica.
(symbol? (operador ejemplo))           ; ⇒ #t
(procedure? (operador ejemplo))        ; ⇒ #f
(procedure? *)                         ; ⇒ #t

; Una constante sola también es una expresión: un árbol de un nodo.
(constante? 42)                        ; ⇒ #t
