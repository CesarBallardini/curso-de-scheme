; fuentes: TLS-atom-to-function, UA-P10-E6
;;; propuesto
; En una expresión de la sección 4.6, como (+ 2 3), el operador es el
; símbolo +, no el procedimiento +. Escribir:
; A. operacion-de: el procedimiento que corresponde a uno de los
;    símbolos +, -, * y /, o #f si es otro símbolo. Con un case.
; B. valor, el de 4.6, sin ningún case adentro: el operador se
;    convierte en su procedimiento con operacion-de, y el procedimiento
;    se aplica al valor de los dos operandos.
; C. operacion-de-caracter: lo mismo que operacion-de, para los
;    caracteres #\+, #\-, #\* y #\/.
; ((operacion-de '*) 6 7)                  ; ⇒ 42
; (valor '(* (+ 2 3) (- 7 4)))             ; ⇒ 15
; ((operacion-de-caracter #\-) 10 4)       ; ⇒ 6

; La barrera de las expresiones de 4.6.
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

; firma: simbolo -> (numero numero -> numero)
(define (operacion-de s)
  ...)

; firma: expresion -> numero
(define (valor e)
  ...)

; firma: caracter -> (numero numero -> numero)
(define (operacion-de-caracter c)
  ...)
;;; solucion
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

; Cada cláusula devuelve el procedimiento, sin aplicarlo.
; firma: simbolo -> (numero numero -> numero)
(define (operacion-de s)
  (case s
    ((+) +)
    ((-) -)
    ((*) *)
    ((/) /)
    (else #f)))

; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      ((operacion-de (operador e))
       (valor (primer-operando e))
       (valor (segundo-operando e)))))

; case compara con eqv?, que sirve para caracteres.
; firma: caracter -> (numero numero -> numero)
(define (operacion-de-caracter c)
  (case c
    ((#\+) +)
    ((#\-) -)
    ((#\*) *)
    ((#\/) /)
    (else #f)))
;;; alternativa con-tabla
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

; Una tabla de 3.9 cuyos valores son procedimientos: agregar un
; operador es agregar una fila.
; firma: (tabla-de simbolo (numero numero -> numero))
(define operaciones
  (list (cons '+ +) (cons '- -) (cons '* *) (cons '/ /)))

; firma: simbolo -> (numero numero -> numero)
(define (operacion-de s)
  (let ((fila (assq s operaciones)))
    (and fila (cdr fila))))

; firma: expresion -> numero
(define (valor e)
  (if (constante? e)
      e
      (let ((op (operacion-de (operador e))))
        (op (valor (primer-operando e))
            (valor (segundo-operando e))))))

; El carácter pasa a ser un símbolo de un solo carácter, y se busca
; como los demás.
; firma: caracter -> (numero numero -> numero)
(define (operacion-de-caracter c)
  (operacion-de (string->symbol (string c))))
;;; pruebas
(probar "A: + da el procedimiento +" ((operacion-de '+) 6 7) 13)
(probar "A: - en el orden de los argumentos" ((operacion-de '-) 6 7) -1)
(probar "A: *" ((operacion-de '*) 6 7) 42)
(probar "A: / da racionales exactos" ((operacion-de '/) 6 8) 3/4)
(probar "A: es un procedimiento" (procedure? (operacion-de '*)) #t)
(probar "A: otro símbolo" (operacion-de 'potencia) #f)
(probar "A: aplicado a más argumentos" ((operacion-de '+) 1 2 3) 6)

(probar "B: una constante" (valor 7) 7)
(probar "B: una operación" (valor '(+ 2 3)) 5)
(probar "B: anidada" (valor '(* (+ 2 3) (- 7 4))) 15)
(probar "B: con la barrera" (valor (crea-operacion '- 2 (crea-operacion '* 3 4))) -10)
(probar "B: la división" (valor '(+ (/ 1 3) (/ 2 3))) 1)
(probar "B: un racional" (valor '(/ 7 (- 9 7))) 7/2)
(probar-error "B: un operador que no está" (valor '(^ 2 3)))

(probar "C: el menos" ((operacion-de-caracter #\-) 10 4) 6)
(probar "C: el por" ((operacion-de-caracter #\*) 5 5) 25)
(probar "C: la barra" ((operacion-de-caracter #\/) 1 4) 1/4)
(probar "C: el más" ((operacion-de-caracter #\+) 1 4) 5)
(probar "C: otro carácter" (operacion-de-caracter #\x) #f)
;;; contexto
; Una tabla de 3.9 que guarda, para cada símbolo, el procedimiento.
(define operaciones
  (list (cons '+ +) (cons '* *)))
;;; predecir
'+                                      ; ⇒ +
; Con la cita, el valor es el símbolo, que se escribe como se lee.
+                                       ; ⇒ procedimiento
; Sin la cita, el nombre + vale el procedimiento de la suma.
(symbol? '+)                            ; ⇒ #t
(procedure? '+)                         ; ⇒ #f
; Un símbolo no es un procedimiento, aunque se llame igual que uno.
(car '(+ 2 3))                          ; ⇒ +
; La lista está citada: su primer elemento es el símbolo +.
((car '(+ 2 3)) 2 3)                    ; ⇒ error
; El símbolo no se puede aplicar: es el error que hay que evitar en valor.
((car (list + 2 3)) 2 3)                ; ⇒ 5
; Con list, sin cita, el primer elemento es el procedimiento.
(cdr (assq '* operaciones))             ; ⇒ procedimiento
; La fila del símbolo * tiene el procedimiento * en el cdr.
((cdr (assq '* operaciones)) 6 7)       ; ⇒ 42
; El procedimiento buscado en la tabla, aplicado.
((cdr (assq '- operaciones)) 6 7)       ; ⇒ error
; La tabla no tiene fila para -: assq devuelve #f, y (cdr #f) es un error.
(map (lambda (fila) ((cdr fila) 3 4)) operaciones) ; ⇒ (7 12)
; Cada procedimiento de la tabla, aplicado a 3 y 4: la suma y el producto.
