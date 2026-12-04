; fuentes: CHI-EJ-4.1
;;; propuesto
; Una secuencia se define por esta gramática:
;   <secuencia> ::= (vacia) | (nodo <elemento> <secuencia>)
; Su contrato:
;   vacia:                    la secuencia sin elementos
;   firma de vacia?:          secuencia -> booleano
;   firma de antepuesta:      a secuencia -> secuencia
;   firma de primero y resto: secuencia -> a, secuencia -> secuencia
;                             (precondición: la secuencia no es vacía)
;   ecuaciones: (vacia? vacia) = #t     (vacia? (antepuesta x s)) = #f
;               (primero (antepuesta x s)) = x
;               (resto (antepuesta x s)) = s
; 1. Escribir las cinco operaciones con la representación de la gramática:
;    vacia es la lista (vacia), y (antepuesta 1 vacia) es (nodo 1 (vacia)).
; 2. Escribir todos-cumplen?, todos-numeros? y todos-simbolos? usando solo
;    las cinco operaciones. Verificar las prueba con esta representación y
;    con otra: las listas de Scheme.

(define vacia
  ...)

(define (vacia? s)
  ...)

(define (antepuesta x s)
  ...)

(define (primero s)
  ...)

(define (resto s)
  ...)

; firma: (a -> booleano) secuencia -> booleano
(define (todos-cumplen? p s)
  ...)

; firma: secuencia -> booleano
(define (todos-numeros? s)
  ...)

; firma: secuencia -> booleano
(define (todos-simbolos? s)
  ...)
;;; solucion
(define vacia
  '(vacia))

(define (vacia? s)
  (eq? (car s) 'vacia))

(define (antepuesta x s)
  (list 'nodo x s))

(define (primero s)
  (cadr s))

(define (resto s)
  (caddr s))

; firma: (a -> booleano) secuencia -> booleano
(define (todos-cumplen? p s)
  (or (vacia? s)
      (and (p (primero s)) (todos-cumplen? p (resto s)))))

; firma: secuencia -> booleano
(define (todos-numeros? s)
  (todos-cumplen? number? s))

; firma: secuencia -> booleano
(define (todos-simbolos? s)
  (todos-cumplen? symbol? s))
;;; alternativa cada-una-con-su-recursion
(define vacia
  '(vacia))

(define (vacia? s)
  (eq? (car s) 'vacia))

(define (antepuesta x s)
  (list 'nodo x s))

(define (primero s)
  (cadr s))

(define (resto s)
  (caddr s))

(define (todos-cumplen? p s)
  (cond ((vacia? s) #t)
        ((p (primero s)) (todos-cumplen? p (resto s)))
        (else #f)))

(define (todos-numeros? s)
  (cond ((vacia? s) #t)
        ((number? (primero s)) (todos-numeros? (resto s)))
        (else #f)))

(define (todos-simbolos? s)
  (cond ((vacia? s) #t)
        ((symbol? (primero s)) (todos-simbolos? (resto s)))
        (else #f)))
;;; pruebas
(define (secuencia-de lista)
  (if (null? lista)
      vacia
      (antepuesta (car lista) (secuencia-de (cdr lista)))))

(probar "vacia es la lista (vacia)" vacia '(vacia))
(probar "(antepuesta 1 vacia) es (nodo 1 (vacia))" (antepuesta 1 vacia) '(nodo 1 (vacia)))
(probar "(vacia? vacia)" (vacia? vacia) #t)
(probar "(vacia? (antepuesta 'x vacia))" (vacia? (antepuesta 'x vacia)) #f)
(probar "(primero (antepuesta 'x s))" (primero (antepuesta 'x (secuencia-de '(y z)))) 'x)
(probar "(resto (antepuesta 'x s))" (resto (antepuesta 'x (secuencia-de '(y z)))) (secuencia-de '(y z)))
(probar "todos números" (todos-numeros? (secuencia-de '(1 2 3))) #t)
(probar "no todos números" (todos-numeros? (secuencia-de '(1 dos 3))) #f)
(probar "todos símbolos" (todos-simbolos? (secuencia-de '(sol luna))) #t)
(probar "la vacía: todos son números" (todos-numeros? vacia) #t)
(probar "todos pares" (todos-cumplen? even? (secuencia-de '(2 4 8))) #t)
(probar "no todos pares" (todos-cumplen? even? (secuencia-de '(2 5 8))) #f)

; La otra representación: las listas de Scheme. Las mismas funciones,
; escritas con el contrato, tienen que seguir andando.
(define vacia '())
(define (vacia? s) (null? s))
(define (antepuesta x s) (cons x s))
(define (primero s) (car s))
(define (resto s) (cdr s))

(probar "con listas de Scheme: todos números" (todos-numeros? '(1 2 3)) #t)
(probar "con listas de Scheme: no todos números" (todos-numeros? '(1 dos 3)) #f)
(probar "con listas de Scheme: todos símbolos" (todos-simbolos? '(sol luna)) #t)
(probar "con listas de Scheme: no todos símbolos" (todos-simbolos? '(sol 7)) #f)
(probar "con listas de Scheme: la vacía" (todos-simbolos? '()) #t)
(probar "con listas de Scheme: todos pares" (todos-cumplen? even? '(2 4 8)) #t)
