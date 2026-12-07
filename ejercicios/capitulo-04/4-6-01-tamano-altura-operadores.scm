; fuentes: ML-5.36, ML-5.37, CA-8.16, CA-8.17, TFP-ej-tamano-arbol
;;; propuesto
; La barrera de las expresiones: usarla siempre, sin car ni cdr.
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

; Los conjuntos de la sección 3.8.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; cantidad-subexpresiones: los nodos del árbol, constantes y operadores.
; firma: expresion -> natural
(define (cantidad-subexpresiones e)
  ...)

; altura-expresion: la mayor distancia de la raíz a una hoja; una
; constante tiene altura 0.
; firma: expresion -> natural
(define (altura-expresion e)
  ...)

; cantidad-operaciones: los nodos internos del árbol.
; firma: expresion -> natural
(define (cantidad-operaciones e)
  ...)

; operadores: los operadores que aparecen, cada uno una vez, en
; cualquier orden.
; firma: expresion -> (conjunto-de simbolo)
(define (operadores e)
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

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; La plantilla de la sección en las cuatro: una constante es una hoja;
; una operación es un nodo con dos subárboles.
; firma: expresion -> natural
(define (cantidad-subexpresiones e)
  (if (constante? e)
      1
      (+ 1
         (cantidad-subexpresiones (primer-operando e))
         (cantidad-subexpresiones (segundo-operando e)))))

; firma: expresion -> natural
(define (altura-expresion e)
  (if (constante? e)
      0
      (+ 1 (max (altura-expresion (primer-operando e))
                (altura-expresion (segundo-operando e))))))

; firma: expresion -> natural
(define (cantidad-operaciones e)
  (if (constante? e)
      0
      (+ 1
         (cantidad-operaciones (primer-operando e))
         (cantidad-operaciones (segundo-operando e)))))

; firma: expresion -> (conjunto-de simbolo)
(define (operadores e)
  (if (constante? e)
      '()
      (agregado (operador e)
                (union (operadores (primer-operando e))
                       (operadores (segundo-operando e))))))
;;; alternativa con-acumulador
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

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; Como posfija-sobre: cada función recibe lo ya contado (o los operadores
; ya vistos) y lo devuelve con lo de e agregado. Sin union.
; firma: expresion natural -> natural
(define (subexpresiones-sobre e cuenta)
  (if (constante? e)
      (+ cuenta 1)
      (subexpresiones-sobre (primer-operando e)
                            (subexpresiones-sobre (segundo-operando e)
                                                  (+ cuenta 1)))))

; firma: expresion -> natural
(define (cantidad-subexpresiones e)
  (subexpresiones-sobre e 0))

; La altura no se acumula: compara dos ramas.
; firma: expresion -> natural
(define (altura-expresion e)
  (if (constante? e)
      0
      (+ 1 (max (altura-expresion (primer-operando e))
                (altura-expresion (segundo-operando e))))))

; Cada operación tiene dos operandos: con n operaciones hay n + 1
; constantes, y 2n + 1 nodos en total.
; firma: expresion -> natural
(define (cantidad-operaciones e)
  (quotient (- (cantidad-subexpresiones e) 1) 2))

; firma: expresion (conjunto-de simbolo) -> (conjunto-de simbolo)
(define (operadores-sobre e vistos)
  (if (constante? e)
      vistos
      (operadores-sobre (primer-operando e)
                        (operadores-sobre (segundo-operando e)
                                          (agregado (operador e) vistos)))))

; firma: expresion -> (conjunto-de simbolo)
(define (operadores e)
  (operadores-sobre e '()))
;;; pruebas
; Para comparar conjuntos de operadores sin depender del orden.
(define (antes? a b)
  (string<? (symbol->string a) (symbol->string b)))
(define ejemplo-de-prueba
  (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4)))
(define sumas-de-prueba
  (crea-operacion '+ 1 (crea-operacion '+ 2 (crea-operacion '+ 3 4))))
(probar "subexpresiones de una constante" (cantidad-subexpresiones 8) 1)
(probar "subexpresiones del ejemplo" (cantidad-subexpresiones ejemplo-de-prueba) 7)
(probar "subexpresiones de tres sumas" (cantidad-subexpresiones sumas-de-prueba) 7)
(probar "altura de una constante" (altura-expresion 8) 0)
(probar "altura de una operación" (altura-expresion (crea-operacion '/ 1 2)) 1)
(probar "altura del ejemplo" (altura-expresion ejemplo-de-prueba) 2)
(probar "altura de tres sumas encadenadas" (altura-expresion sumas-de-prueba) 3)
(probar "operaciones de una constante" (cantidad-operaciones 8) 0)
(probar "operaciones del ejemplo" (cantidad-operaciones ejemplo-de-prueba) 3)
(probar "operaciones de tres sumas" (cantidad-operaciones sumas-de-prueba) 3)
(probar "operadores de una constante" (operadores 8) '())
(probar "operadores del ejemplo" (sort (operadores ejemplo-de-prueba) antes?) '(* + -))
(probar "un operador repetido aparece una vez" (operadores sumas-de-prueba) '(+))
(probar "los cuatro operadores"
        (sort (operadores (crea-operacion '/
                                          (crea-operacion '- 9 (crea-operacion '* 2 2))
                                          (crea-operacion '+ 1 (crea-operacion '/ 6 3))))
              antes?)
        '(* + - /))
; Otra representación: el operador en el medio, (2 + 3). Cambian solo
; el constructor y dos selectores; las funciones tienen que seguir
; andando.
(define (crea-operacion op e1 e2)
  (list e1 op e2))
(define (operador e)
  (cadr e))
(define (primer-operando e)
  (car e))
(probar "con el operador en el medio: la expresión se escribe distinto"
        (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4))
        '((2 + 3) * (7 - 4)))
(probar "con el operador en el medio: subexpresiones"
        (cantidad-subexpresiones
         (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4)))
        7)
(probar "con el operador en el medio: altura"
        (altura-expresion
         (crea-operacion '+ 1 (crea-operacion '+ 2 (crea-operacion '+ 3 4))))
        3)
(probar "con el operador en el medio: operaciones"
        (cantidad-operaciones
         (crea-operacion '- (crea-operacion '- 9 5) 1))
        2)
(probar "con el operador en el medio: operadores"
        (sort (operadores
               (crea-operacion '* (crea-operacion '+ 2 3) (crea-operacion '- 7 4)))
              antes?)
        '(* + -))
