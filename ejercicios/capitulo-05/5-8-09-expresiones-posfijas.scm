; fuentes: ML-6.143
;;; propuesto
; Una expresión posfija es una lista de números y de los símbolos +, -,
; * y /, cada operador después de sus dos operandos: (2 3 + 4 *) es
; (2 + 3) · 4. Se evalúa de izquierda a derecha con una pila, una lista
; con la cima adelante: un número se apila, y un operador desapila dos
; y apila el resultado. Una pila que ya falló es #f.
; A. operacion: el procedimiento del símbolo, o #f si no es uno de los
;    cuatro. Con case.
; B. pila-despues: la pila después de procesar un elemento; #f si la
;    pila ya era #f, o si el elemento es un operador y la pila no tiene
;    dos números, o si es un símbolo que no es un operador.
; C. valor-posfijo: el valor de la expresión, con plegar-izquierda y
;    pila-despues, sin recursión propia. Si al final la pila no tiene
;    exactamente un número, el símbolo mal-formada.
; ((operacion '-) 10 4)                        ; ⇒ 6
; (pila-despues '(3 2) '-)                     ; ⇒ (-1)
; (valor-posfijo '(2 3 + 4 *))                 ; ⇒ 20
; (valor-posfijo '(2 +))                       ; ⇒ mal-formada

; De la sección 5.6.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: simbolo -> (o-falso (numero numero -> numero))
(define (operacion simbolo)
  ...)

; firma: (o-falso (lista-de numero)) (o numero simbolo) -> (o-falso (lista-de numero))
(define (pila-despues pila elemento)
  ...)

; firma: (lista-de (o numero simbolo)) -> (o numero simbolo)
(define (valor-posfijo expresion)
  ...)
;;; solucion
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; A. Un caso por símbolo; el valor es el procedimiento, sin aplicarlo.
; firma: simbolo -> (o-falso (numero numero -> numero))
(define (operacion simbolo)
  (case simbolo
    ((+) +)
    ((-) -)
    ((*) *)
    ((/) /)
    (else #f)))

; B. La cima es el segundo operando: (3 2) con - da 2 - 3.
; firma: (o-falso (lista-de numero)) (o numero simbolo) -> (o-falso (lista-de numero))
(define (pila-despues pila elemento)
  (cond ((not pila) #f)
        ((number? elemento) (cons elemento pila))
        ((and (operacion elemento) (pair? pila) (pair? (cdr pila)))
         (cons ((operacion elemento) (cadr pila) (car pila))
               (cddr pila)))
        (else #f)))

; C. El plegado empieza con la pila vacía.
; firma: (lista-de (o numero simbolo)) -> (o numero simbolo)
(define (valor-posfijo expresion)
  (let ((pila (plegar-izquierda pila-despues '() expresion)))
    (if (and pila (pair? pila) (null? (cdr pila)))
        (car pila)
        'mal-formada)))
;;; alternativa pila-como-acumulador
; La versión recursiva de primer orden: un let con nombre lleva lo que
; falta leer y la pila, y para en cuanto la pila falla.
; firma: simbolo -> (o-falso (numero numero -> numero))
(define (operacion simbolo)
  (case simbolo
    ((+) +)
    ((-) -)
    ((*) *)
    ((/) /)
    (else #f)))

; firma: (o-falso (lista-de numero)) (o numero simbolo) -> (o-falso (lista-de numero))
(define (pila-despues pila elemento)
  (cond ((not pila) #f)
        ((number? elemento) (cons elemento pila))
        ((and (operacion elemento) (pair? pila) (pair? (cdr pila)))
         (cons ((operacion elemento) (cadr pila) (car pila))
               (cddr pila)))
        (else #f)))

; firma: (lista-de (o numero simbolo)) -> (o numero simbolo)
(define (valor-posfijo expresion)
  (let evaluada ((resto expresion) (pila '()))
    (cond ((not pila) 'mal-formada)
          ((null? resto)
           (if (and (pair? pila) (null? (cdr pila)))
               (car pila)
               'mal-formada))
          (else (evaluada (cdr resto) (pila-despues pila (car resto)))))))
;;; alternativa con-condicional
; pila-despues como una condicional por cada pregunta, sobre el par
; (pila . elemento): cada rama es una función del par.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: simbolo -> (o-falso (numero numero -> numero))
(define (operacion simbolo)
  (case simbolo
    ((+) +)
    ((-) -)
    ((*) *)
    ((/) /)
    (else #f)))

; firma: (par (o-falso (lista-de numero)) (o numero simbolo)) -> booleano
(define (falla? par)
  (or (not (car par))
      (and (not (number? (cdr par)))
           (not (and (operacion (cdr par))
                     (pair? (car par))
                     (pair? (cdar par)))))))

; firma: (par (lista-de numero) (o numero simbolo)) -> (lista-de numero)
(define (apilado par)
  (cons (cdr par) (car par)))

; firma: (par (lista-de numero) simbolo) -> (lista-de numero)
(define (operado par)
  (let ((pila (car par)))
    (cons ((operacion (cdr par)) (cadr pila) (car pila))
          (cddr pila))))

; firma: (o-falso (lista-de numero)) (o numero simbolo) -> (o-falso (lista-de numero))
(define (pila-despues pila elemento)
  ((condicional falla?
                (constante #f)
                (condicional (lambda (par) (number? (cdr par)))
                             apilado
                             operado))
   (cons pila elemento)))

; firma: (lista-de (o numero simbolo)) -> (o numero simbolo)
(define (valor-posfijo expresion)
  (let ((pila (plegar-izquierda pila-despues '() expresion)))
    (if (and pila (pair? pila) (null? (cdr pila)))
        (car pila)
        'mal-formada)))
;;; pruebas
(probar "A: la resta" ((operacion '-) 10 4) 6)
(probar "A: la división, exacta" ((operacion '/) 1 4) 1/4)
(probar "A: el producto" ((operacion '*) 6 7) 42)
(probar "A: un símbolo que no es operador" (operacion 'x) #f)
(probar "B: un número se apila" (pila-despues '(3 2) 8) '(8 3 2))
(probar "B: la cima es el segundo operando" (pila-despues '(3 2) '-) '(-1))
(probar "B: lo de abajo queda" (pila-despues '(4 12 1) '/) '(3 1))
(probar "B: en la pila vacía" (pila-despues '() 4) '(4))
(probar "B: faltan operandos" (pila-despues '(3) '+) #f)
(probar "B: una pila que ya falló" (pila-despues #f 5) #f)
(probar "B: un símbolo desconocido" (pila-despues '(1 2) 'mod) #f)
(probar "C: el ejemplo" (valor-posfijo '(2 3 + 4 *)) 20)
(probar "C: el orden de la resta" (valor-posfijo '(10 4 -)) 6)
(probar "C: el orden de la división" (valor-posfijo '(1 2 /)) 1/2)
(probar "C: dos divisiones seguidas" (valor-posfijo '(20 5 / 2 /)) 2)
(probar "C: dos restas seguidas" (valor-posfijo '(9 3 - 2 -)) 4)
(probar "C: más larga" (valor-posfijo '(5 1 2 + 4 * + 3 -)) 14)
(probar "C: un solo número" (valor-posfijo '(7)) 7)
(probar "C: con map" (map valor-posfijo '((1 1 +) (3 3 *) (2 8 -))) '(2 9 -6))
(probar "C: falta un operando" (valor-posfijo '(2 +)) 'mal-formada)
(probar "C: sobra un número" (valor-posfijo '(2 3 4 +)) 'mal-formada)
(probar "C: la vacía" (valor-posfijo '()) 'mal-formada)
(probar "C: el operador adelante" (valor-posfijo '(+ 2 3)) 'mal-formada)
(probar "C: un símbolo desconocido" (valor-posfijo '(2 3 mod)) 'mal-formada)
(probar-error "C: dividir por cero es un error" (valor-posfijo '(4 2 2 - /)))
