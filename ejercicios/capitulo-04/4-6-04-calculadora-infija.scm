; fuentes: TLS-value-infijo, TLS-value-selectores, MIC-7.3
;;; propuesto
; Parte B. La barrera, valor-de-operacion y valor de la sección, en la
; representación prefija. Cambiar solo crea-operacion, operador y
; primer-operando para que una operación se escriba con el operador en
; el medio, (1 + (2 * 3)), y agregar a valor-de-operacion la cláusula de
; la potencia, con el símbolo ^. valor no se toca.
; (valor (crea-operacion '^ 2 (crea-operacion '+ 1 2))) ; ⇒ 8
; (crea-operacion '^ 2 (crea-operacion '+ 1 2)) ; ⇒ (2 ^ (1 + 2))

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

; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))))

; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      (valor-de-operacion (operador e)
                          (valor (primer-operando e))
                          (valor (segundo-operando e)))))
;;; solucion
; El operador es el segundo elemento, y el primer operando, el primero.
; El segundo operando sigue siendo el tercero: segundo-operando no cambia.
; firma: simbolo expresion expresion -> expresion
(define (crea-operacion op e1 e2)
  (list e1 op e2))

; firma: expresion -> simbolo
(define (operador e)
  (cadr e))

; firma: expresion -> expresion
(define (primer-operando e)
  (car e))

; firma: expresion -> expresion
(define (segundo-operando e)
  (caddr e))

; firma: expresion -> booleano
(define (constante? e)
  (number? e))

; Una cláusula más: el símbolo ^ lleva a expt.
; firma: simbolo numero numero -> numero
(define (valor-de-operacion op x y)
  (case op
    ((+) (+ x y))
    ((-) (- x y))
    ((*) (* x y))
    ((/) (/ x y))
    ((^) (expt x y))))

; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      (valor-de-operacion (operador e)
                          (valor (primer-operando e))
                          (valor (segundo-operando e)))))
;;; pruebas
(probar "una constante" (valor 13) 13)
(probar "la operación se escribe con el operador en el medio"
        (crea-operacion '^ 2 (crea-operacion '+ 1 2))
        '(2 ^ (1 + 2)))
(probar "el operador está en el medio" (operador '(4 * 5)) '*)
(probar "el primer operando va adelante" (primer-operando '((2 * 3) + 4)) '(2 * 3))
(probar "el segundo operando va al final" (segundo-operando '((2 * 3) + 4)) 4)
(probar "una suma escrita citada" (valor '(1 + (2 * 3))) 7)
(probar "una resta con un producto adelante" (valor '((6 * 4) - 9)) 15)
(probar "una potencia" (valor '(2 ^ 10)) 1024)
(probar "una división exacta" (valor '(7 / 2)) 7/2)
(probar "la potencia de una suma"
        (valor (crea-operacion '^ 2 (crea-operacion '+ 1 2)))
        8)
(probar "las cinco operaciones"
        (valor (crea-operacion '-
                               (crea-operacion '^ 3 2)
                               (crea-operacion '/
                                               (crea-operacion '* 4 5)
                                               (crea-operacion '+ 1 1))))
        -1)
(probar-error "un símbolo no es una expresión" (valor 'galleta))
; La representación de la sección, otra vez: las mismas pruebas armadas
; con crea-operacion tienen que seguir pasando, con valor y
; valor-de-operacion tal como quedaron.
(define (crea-operacion op e1 e2)
  (list op e1 e2))
(define (operador e)
  (car e))
(define (primer-operando e)
  (cadr e))
(probar "en prefija: la operación se escribe con el operador adelante"
        (crea-operacion '^ 2 (crea-operacion '+ 1 2))
        '(^ 2 (+ 1 2)))
(probar "en prefija: la potencia de una suma"
        (valor (crea-operacion '^ 2 (crea-operacion '+ 1 2)))
        8)
(probar "en prefija: las cinco operaciones"
        (valor (crea-operacion '-
                               (crea-operacion '^ 3 2)
                               (crea-operacion '/
                                               (crea-operacion '* 4 5)
                                               (crea-operacion '+ 1 1))))
        -1)
(probar "en prefija: una suma escrita citada" (valor '(+ 1 (* 2 3))) 7)
;;; contexto
; valor-infijo: el valor de una expresión infija, escrito como la
; primera versión de The Little Schemer, sin barrera: car, cadr y caddr
; directamente, y la potencia en el else.
; firma: expresion -> numero
(define (valor-infijo e)
  (cond ((number? e) e)
        ((eq? (cadr e) '+)
         (+ (valor-infijo (car e)) (valor-infijo (caddr e))))
        ((eq? (cadr e) '*)
         (* (valor-infijo (car e)) (valor-infijo (caddr e))))
        (else
         (expt (valor-infijo (car e)) (valor-infijo (caddr e))))))
;;; predecir
; Parte A. Predecir el valor de cada fila antes de escribir nada.
(valor-infijo 9)                         ; ⇒ 9
; Un número es una expresión, y su valor es él mismo: la primera pregunta del cond.
(valor-infijo '(2 + 5))                  ; ⇒ 7
; El operador es el segundo elemento, el cadr, y los operandos, el primero y el tercero.
(valor-infijo '(2 * (3 ^ 2)))            ; ⇒ 18
; El segundo operando es otra expresión: (3 ^ 2) no es + ni *, cae en el else y vale 9; después, 2 por 9.
(valor-infijo '((1 + 1) ^ (2 + 3)))      ; ⇒ 32
; Los dos operandos son sumas: 2 elevado a 5.
(valor-infijo '(5 - 3))                  ; ⇒ 125
; Una trampa: valor-infijo no conoce la resta, pero el else no pregunta, y toma cualquier otro operador por la potencia. Da 5 elevado a 3 en lugar de 2. Con un case sin else, como valor-de-operacion, el operador desconocido no da un número equivocado.
(valor-infijo 'galleta)                  ; ⇒ error
; Un símbolo no es un número: valor-infijo lo toma por una operación y le pide (cadr 'galleta), un error. The Little Schemer responde «no answer».
(valor-infijo '(+ 2 5))                  ; ⇒ error
; Es la representación prefija de la sección. Para valor-infijo, el operador es el 2, que no es + ni *: el else eleva el valor de + al de 5, y (valor-infijo '+) pide el cadr de un símbolo.
