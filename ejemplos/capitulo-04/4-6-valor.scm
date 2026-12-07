; fuentes: ML-5-ej8, ML-5.41, CA-ej-arbol-expresion, HtDP2e-ej-347, HtDP2e-ej-346, HtDP1e-ext-9, 61A-LIB-calc, L19-ej1, L19-ej2, L10-ej7, PRE-5.4, UA06-C6-E5, CS017-F07-HW4-7, TLS-value-prefijo, HtDP2e-ej-402, MIC-9.6
; El valor de una expresión constante: una hoja vale lo que dice, y una
; operación aplica su operador al valor de sus dos operandos.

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

; Primera versión, escrita sin la barrera: toma (cdr e) como primer
; operando y (cddr e) como segundo. Una constante sola funciona...
; firma: expresion -> numero
(define (valor-con-cdr e)
  (if (number? e)
      e
      (case (car e)
        ((+) (+ (valor-con-cdr (cdr e)) (valor-con-cdr (cddr e))))
        ((*) (* (valor-con-cdr (cdr e)) (valor-con-cdr (cddr e)))))))

(valor-con-cdr 7)                      ; ⇒ 7
; ...pero (cdr '(+ 2 3)) es (2 3), una lista que no es una expresión.
(valor-con-cdr '(+ 2 3))               ; ⇒ error

; valor-de-operacion: el número que da el operador op con x e y. Un case
; despacha por el símbolo, y cada cláusula usa la primitiva de Scheme.
; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))))

; valor: una pregunta por cada forma de la expresión. La constante va
; primero: no tiene operador ni operandos.
; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      (valor-de-operacion (operador e)
                          (valor (primer-operando e))
                          (valor (segundo-operando e)))))

(define ejemplo
  (crea-operacion '*
                  (crea-operacion '+ 2 3)
                  (crea-operacion '- 7 4)))

(valor 7)                              ; ⇒ 7
(valor ejemplo)                        ; ⇒ 15
(valor '(+ 1 (+ 2 3)))                 ; ⇒ 6
(valor '(- 2 (* 3 4)))                 ; ⇒ -10

; Con la división, el valor puede ser un racional, exacto.
(valor '(/ 7 2))                       ; ⇒ 7/2
(valor '(+ (/ 1 3) (/ 2 3)))           ; ⇒ 1
; Con una constante inexacta, el resultado es inexacto.
(valor '(* 2.5 4))                     ; ⇒ 10.0
; Dividir por cero es un error de Scheme, que valor no evita.
(valor '(/ 5 (- 3 3)))                 ; ⇒ error

; La expresión de valor-con-cdr, con la barrera.
(valor '(+ 2 3))                       ; ⇒ 5
