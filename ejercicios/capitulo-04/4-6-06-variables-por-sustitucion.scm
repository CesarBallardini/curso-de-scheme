; fuentes: HtDP2e-ej-352, HtDP2e-ej-353, FRSF-guia2-ej36
;;; propuesto
; La barrera de la sección, con una pregunta más: una hoja puede ser una
; constante (un número) o una variable (un símbolo).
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

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

; valor-de-operacion y valor de la sección, con la potencia: ^.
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

; Parte A. expresion-sustituida: e con cada aparición de la variable x
; reemplazada por el número n.
; (expresion-sustituida 3 'x '(+ x (* x y))) ; ⇒ (+ 3 (* 3 y))
; firma: numero simbolo expresion -> expresion
(define (expresion-sustituida n x e)
  ...)

; Parte B. numerica?: si e no tiene ninguna variable.
; firma: expresion -> booleano
(define (numerica? e)
  ...)

; Parte C. valor-en: el valor del polinomio p, en la variable x, en el
; punto a.
; (valor-en '(- (^ x 3) x) 2) ; ⇒ 6
; firma: expresion numero -> numero
(define (valor-en p a)
  ...)

; impar-en?: si, para cada a de puntos, el valor de p en -a es el
; opuesto del valor en a.
; firma: expresion (lista-de numero) -> booleano
(define (impar-en? p puntos)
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

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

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

; Tres formas, tres casos. Una constante queda igual; una variable se
; reemplaza si es x; una operación se vuelve a armar con el mismo
; operador y los operandos sustituidos.
; firma: numero simbolo expresion -> expresion
(define (expresion-sustituida n x e)
  (cond ((constante? e) e)
        ((variable? e) (if (eq? e x) n e))
        (else (crea-operacion (operador e)
                              (expresion-sustituida n x (primer-operando e))
                              (expresion-sustituida n x (segundo-operando e))))))

; Una constante es numérica, una variable no, y una operación lo es si
; lo son sus dos operandos.
; firma: expresion -> booleano
(define (numerica? e)
  (cond ((constante? e) #t)
        ((variable? e) #f)
        (else (and (numerica? (primer-operando e))
                   (numerica? (segundo-operando e))))))

; Primero se sustituye x por a, y la expresión que queda es constante.
; firma: expresion numero -> numero
(define (valor-en p a)
  (valor (expresion-sustituida a 'x p)))

; Una pregunta por cada forma de la lista de puntos.
; firma: expresion (lista-de numero) -> booleano
(define (impar-en? p puntos)
  (cond ((null? puntos) #t)
        ((= (valor-en p (- (car puntos)))
            (- (valor-en p (car puntos))))
         (impar-en? p (cdr puntos)))
        (else #f)))
;;; alternativa con-and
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

; firma: expresion -> booleano
(define (variable? e)
  (symbol? e))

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

; firma: numero simbolo expresion -> expresion
(define (expresion-sustituida n x e)
  (cond ((constante? e) e)
        ((variable? e) (if (eq? e x) n e))
        (else (crea-operacion (operador e)
                              (expresion-sustituida n x (primer-operando e))
                              (expresion-sustituida n x (segundo-operando e))))))

; Las dos preguntas por sí o por no, con or y and: una constante es
; numérica; si no, tiene que ser una operación con operandos numéricos.
; firma: expresion -> booleano
(define (numerica? e)
  (or (constante? e)
      (and (not (variable? e))
           (numerica? (primer-operando e))
           (numerica? (segundo-operando e)))))

; firma: expresion numero -> numero
(define (valor-en p a)
  (valor (expresion-sustituida a 'x p)))

; La lista vacía cumple; si no, el primer punto y todos los demás.
; firma: expresion (lista-de numero) -> booleano
(define (impar-en? p puntos)
  (or (null? puntos)
      (and (= (valor-en p (- (car puntos)))
              (- (valor-en p (car puntos))))
           (impar-en? p (cdr puntos)))))
;;; pruebas
(probar "sustituir: la variable sola" (expresion-sustituida 5 'x 'x) 5)
(probar "sustituir: otra variable queda" (expresion-sustituida 5 'x 'y) 'y)
(probar "sustituir: una constante queda" (expresion-sustituida 5 'x 7) 7)
(probar "sustituir: todas las apariciones"
        (expresion-sustituida 3 'x (crea-operacion '+ 'x (crea-operacion '* 'x 'y)))
        '(+ 3 (* 3 y)))
(probar "sustituir: sin la variable, la misma expresión"
        (expresion-sustituida 3 'z '(- (* 2 y) 1))
        '(- (* 2 y) 1))
(probar "sustituir: un operador no es una variable"
        (expresion-sustituida 2 '* '(* x 3))
        '(* x 3))
(probar "numérica: una constante" (numerica? 7) #t)
(probar "numérica: una variable" (numerica? 'x) #f)
(probar "numérica: sin variables" (numerica? '(+ 1 (* 2 3))) #t)
(probar "numérica: una variable bien adentro" (numerica? '(+ 1 (* 2 (- 4 x)))) #f)
(probar "numérica: después de sustituir todas"
        (numerica? (expresion-sustituida 4 'y (expresion-sustituida 3 'x '(+ x (* x y)))))
        #t)
(probar "valor en un punto" (valor-en '(- (^ x 3) x) 2) 6)
(probar "valor en un punto negativo" (valor-en '(- (+ (^ x 2) x) 3) -1) -3)
(probar "valor de una constante" (valor-en 9 4) 9)
(probar "valor con división" (valor-en '(/ (^ x 3) 4) 3) 27/4)
(probar "impar: x³ − x" (impar-en? '(- (^ x 3) x) '(1 2 3)) #t)
(probar "impar: x³/4, con racionales" (impar-en? '(/ (^ x 3) 4) '(1 3 5)) #t)
(probar "impar: x² + x no lo es" (impar-en? '(+ (^ x 2) x) '(1 2)) #f)
(probar "impar: una expresión que vale lo mismo que x"
        (impar-en? '(+ (* x x) (- x (* x x))) '(1 2))
        #t)
(probar "impar: x² en 0 sí, en 1 no" (impar-en? '(* x x) '(0 1)) #f)
(probar "impar: x² en 0 solamente" (impar-en? '(* x x) '(0)) #t)
(probar "impar: sin puntos" (impar-en? '(+ x 4) '()) #t)
; Otra representación: el operador en el medio, (x + 1). Cambian solo
; el constructor y dos selectores; las funciones tienen que seguir
; andando.
(define (crea-operacion op e1 e2)
  (list e1 op e2))
(define (operador e)
  (cadr e))
(define (primer-operando e)
  (car e))
(probar "con el operador en el medio: sustituir"
        (expresion-sustituida 3 'x (crea-operacion '+ 'x (crea-operacion '* 'x 'y)))
        '(3 + (3 * y)))
(probar "con el operador en el medio: numérica"
        (numerica? (crea-operacion '+ 1 (crea-operacion '* 2 'x)))
        #f)
(probar "con el operador en el medio: valor en un punto"
        (valor-en (crea-operacion '- (crea-operacion '^ 'x 3) 'x) 2)
        6)
(probar "con el operador en el medio: impar"
        (impar-en? (crea-operacion '- (crea-operacion '^ 'x 3) 'x) '(1 2 3))
        #t)
