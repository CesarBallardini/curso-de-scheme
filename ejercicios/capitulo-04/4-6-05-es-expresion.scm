; fuentes: TLS-numbered?, L9-ej10, ML-5.29
;;; propuesto
; La representación infija de The Little Schemer, (e1 op e2), con el
; operador en el medio y tres operadores: + (suma), * (producto) y ^
; (potencia). operacion? dice si un dato tiene la forma de una operación,
; una lista de tres elementos, antes de usar los selectores.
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

; firma: s-expresion -> booleano
(define (constante? e)
  (number? e))

; firma: s-expresion -> booleano
(define (variable? e)
  (symbol? e))

; firma: s-expresion -> booleano
(define (operacion? s)
  (and (list? s) (= (length s) 3)))

; A. operador?: ¿es uno de los tres operadores?
; firma: s-expresion -> booleano
(define (operador? x)
  ...)

; A. expresion?: ¿es una expresión infija con solo números en las hojas?
; (expresion? '(3 + (4 * 5)))        ; ⇒ #t
; (expresion? '(2 * manzanas))       ; ⇒ #f
; firma: s-expresion -> booleano
(define (expresion? s)
  ...)

; B. sin-variables?: recibe una expresión que ya se sabe bien formada,
; con números y variables en las hojas: ¿son todas las hojas números?
; (sin-variables? '(x + (4 * 5)))    ; ⇒ #f
; firma: expresion -> booleano
(define (sin-variables? e)
  ...)

; C. prefijas-seguidas?: ¿es la secuencia, exactamente, n expresiones
; prefijas sin paréntesis, una detrás de otra?
; (prefijas-seguidas? '(1 * 2 3) 2)  ; ⇒ #t
; firma: (lista-de atomo) natural -> booleano
(define (prefijas-seguidas? secuencia n)
  ...)

; C. prefija-completa?: ¿es la secuencia una expresión prefija completa?
; (prefija-completa? '(+ 1 * 2 3))   ; ⇒ #t
; (prefija-completa? '(+ 1 *))       ; ⇒ #f
; firma: (lista-de atomo) -> booleano
(define (prefija-completa? secuencia)
  ...)
;;; solucion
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

; firma: s-expresion -> booleano
(define (constante? e)
  (number? e))

; firma: s-expresion -> booleano
(define (variable? e)
  (symbol? e))

; firma: s-expresion -> booleano
(define (operacion? s)
  (and (list? s) (= (length s) 3)))

; firma: s-expresion -> booleano
(define (operador? x)
  (or (eq? x '+) (eq? x '*) (eq? x '^)))

; Una pregunta por cada forma de la gramática. operacion? va antes que
; los selectores: un dato cualquiera puede no tener tres elementos.
; firma: s-expresion -> booleano
(define (expresion? s)
  (cond ((constante? s) #t)
        ((operacion? s)
         (and (operador? (operador s))
              (expresion? (primer-operando s))
              (expresion? (segundo-operando s))))
        (else #f)))

; El dato ya es una expresión: no hace falta preguntar por el operador
; ni por la forma, solo por las hojas.
; firma: expresion -> booleano
(define (sin-variables? e)
  (cond ((constante? e) #t)
        ((variable? e) #f)
        (else (and (sin-variables? (primer-operando e))
                   (sin-variables? (segundo-operando e))))))

; n cuenta las expresiones que faltan leer. Un número completa una; un
; operador completa una pero pide dos: falta una más que antes.
; firma: (lista-de atomo) natural -> booleano
(define (prefijas-seguidas? secuencia n)
  (cond ((null? secuencia) (= n 0))
        ((= n 0) #f)
        ((constante? (car secuencia))
         (prefijas-seguidas? (cdr secuencia) (- n 1)))
        ((operador? (car secuencia))
         (prefijas-seguidas? (cdr secuencia) (+ n 1)))
        (else #f)))

; firma: (lista-de atomo) -> booleano
(define (prefija-completa? secuencia)
  (prefijas-seguidas? secuencia 1))
;;; alternativa por-descenso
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

; firma: s-expresion -> booleano
(define (constante? e)
  (number? e))

; firma: s-expresion -> booleano
(define (variable? e)
  (symbol? e))

; firma: s-expresion -> booleano
(define (operacion? s)
  (and (list? s) (= (length s) 3)))

; firma: s-expresion -> booleano
(define (operador? x)
  (or (eq? x '+) (eq? x '*) (eq? x '^)))

; firma: s-expresion -> booleano
(define (expresion? s)
  (cond ((constante? s) #t)
        ((operacion? s)
         (and (operador? (operador s))
              (expresion? (primer-operando s))
              (expresion? (segundo-operando s))))
        (else #f)))

; firma: expresion -> booleano
(define (sin-variables? e)
  (cond ((constante? e) #t)
        ((variable? e) #f)
        (else (and (sin-variables? (primer-operando e))
                   (sin-variables? (segundo-operando e))))))

; Una función por la categoría prefija de la gramática: lee una
; expresión prefija del principio de la secuencia y devuelve lo que
; sobra, o #f si la secuencia no empieza con una. Un operador lee dos
; expresiones seguidas, una por cada prefija de su producción.
; firma: (lista-de atomo) -> (lista-de atomo) o booleano
(define (resto-tras-prefija secuencia)
  (cond ((null? secuencia) #f)
        ((constante? (car secuencia)) (cdr secuencia))
        ((operador? (car secuencia))
         (let ((tras-la-primera (resto-tras-prefija (cdr secuencia))))
           (if tras-la-primera
               (resto-tras-prefija tras-la-primera)
               #f)))
        (else #f)))

; firma: (lista-de atomo) natural -> booleano
(define (prefijas-seguidas? secuencia n)
  (if (= n 0)
      (null? secuencia)
      (let ((resto (resto-tras-prefija secuencia)))
        (if resto
            (prefijas-seguidas? resto (- n 1))
            #f))))

; firma: (lista-de atomo) -> booleano
(define (prefija-completa? secuencia)
  (prefijas-seguidas? secuencia 1))
;;; pruebas
(probar "A: los tres operadores" (list (operador? '+) (operador? '*) (operador? '^)) '(#t #t #t))
(probar "A: la resta no es un operador de este lenguaje" (operador? '-) #f)
(probar "A: un número no es un operador" (operador? 3) #f)
(probar "A: una constante" (expresion? 5) #t)
(probar "A: una suma" (expresion? '(1 + 3)) #t)
(probar "A: anidada a la derecha" (expresion? '(3 + (4 * 5))) #t)
(probar "A: anidada a los dos lados" (expresion? '((2 ^ 3) * (1 + 1))) #t)
(probar "A: armada con el constructor"
        (expresion? (crea-operacion '^ (crea-operacion '* 2 3) 2))
        #t)
(probar "A: una hoja que no es un número" (expresion? '(2 * manzanas)) #f)
(probar "A: un símbolo solo" (expresion? 'x) #f)
(probar "A: un operador que no es del lenguaje" (expresion? '(3 - 4)) #f)
(probar "A: la notación prefija no es infija" (expresion? '(+ 3 4)) #f)
(probar "A: sin paréntesis interiores" (expresion? '(1 + 2 + 3)) #f)
(probar "A: un número entre paréntesis" (expresion? '(7)) #f)
(probar "A: la lista vacía" (expresion? '()) #f)
(probar "A: un error en lo profundo" (expresion? '((1 + 2) * (3 ^ (4 + y)))) #f)
(probar "A: un operando que es una lista de un elemento" (expresion? '((5) + 1)) #f)
(probar "B: una constante" (sin-variables? 8) #t)
(probar "B: una variable" (sin-variables? 'x) #f)
(probar "B: solo números" (sin-variables? '((2 ^ 3) * (1 + 1))) #t)
(probar "B: una variable en lo profundo" (sin-variables? '(1 + (2 * (y ^ 2)))) #f)
(probar "B: una variable a la izquierda" (sin-variables? '(x + (4 * 5))) #f)
(probar "B: con una expresión, coincide con expresion?"
        (list (sin-variables? '((1 + 2) * 3)) (expresion? '((1 + 2) * 3)))
        '(#t #t))
(probar "C: una constante es una prefija completa" (prefija-completa? '(7)) #t)
(probar "C: la secuencia del enunciado" (prefija-completa? '(+ 1 * 2 3)) #t)
(probar "C: el ejemplo de la sección" (prefija-completa? '(* + 2 3 ^ 7 4)) #t)
(probar "C: le faltan dos operandos" (prefija-completa? '(+ 1 *)) #f)
(probar "C: le sobra un número" (prefija-completa? '(+ 1 2 3)) #f)
(probar "C: completa antes del final" (prefija-completa? '(1 +)) #f)
(probar "C: la secuencia vacía" (prefija-completa? '()) #f)
(probar "C: un operador que no es del lenguaje" (prefija-completa? '(+ 1 - 2 3)) #f)
(probar "C: una lista dentro de la secuencia" (prefija-completa? '(+ 1 (2))) #f)
(probar "C: dos expresiones seguidas" (prefijas-seguidas? '(1 * 2 3) 2) #t)
(probar "C: cero expresiones" (prefijas-seguidas? '() 0) #t)
(probar "C: una expresión no son dos" (prefijas-seguidas? '(* 2 3) 2) #f)
(probar "C: tres números son tres expresiones" (prefijas-seguidas? '(4 5 6) 3) #t)
(probar "C: una suma incompleta" (prefijas-seguidas? '(+ 1) 1) #f)
;;; clasificar
; Clasificar cada dato: si es una expresión infija del lenguaje, la
; respuesta es expresión; si no, qué falla primero mirando de afuera
; hacia adentro: el operador, la forma (no es un número ni una lista de
; tres elementos) o una hoja (no es un número).
; opciones: expresión, mal-operador, mala-forma, mala-hoja
'(3 + (4 * 5)) ; ⇒ expresión
; Es 3 + 4 × 5 con el producto adentro: una suma de un número y un producto de dos números.
'((2 ^ 3) * (1 + 1)) ; ⇒ expresión
; Los dos operandos del producto son operaciones bien formadas.
42 ; ⇒ expresión
; Un número solo es una expresión: la primera producción de la gramática.
'(3 - 4) ; ⇒ mal-operador
; Tiene la forma de una operación, pero la resta no es uno de los tres operadores del lenguaje.
'(+ 3 4) ; ⇒ mal-operador
; Es una expresión en notación prefija. Leída como infija, el operador es el elemento del medio, el 3, que no es un operador.
'(2 * manzanas) ; ⇒ mala-hoja
; La forma y el operador están bien, pero manzanas no es un número. Es el ejemplo de The Little Schemer, (2 × sausage), con otra hoja.
'(1 + 2 + 3) ; ⇒ mala-forma
; Es una lista de cinco elementos. Cada operación lleva sus paréntesis: ((1 + 2) + 3) o (1 + (2 + 3)).
'(7) ; ⇒ mala-forma
; Un número entre paréntesis es una lista de un elemento: ni un número ni una operación de tres elementos.
'((1 + 2) * (3 ^ y)) ; ⇒ mala-hoja
; Todo está bien salvo la y, una hoja en lo profundo. El reconocedor tiene que bajar hasta ella.
