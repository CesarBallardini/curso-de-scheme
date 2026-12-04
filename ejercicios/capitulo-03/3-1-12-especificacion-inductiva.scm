; fuentes: UVA-P1-1
;;; propuesto
; Las dos definiciones, como gramáticas:
;   <lista-de-simbolos> ::= ()
;                        |  (cons <simbolo> <lista-de-simbolos>)
;   <lista-de-listas-de-simbolos> ::= ()
;                        |  (cons <lista-de-simbolos> <lista-de-listas-de-simbolos>)
; Escribir un predicado para cada una, con una cláusula por regla.
; (lista-de-simbolos? '(a b c)) ; ⇒ #t
; (lista-de-listas-de-simbolos? '((a b) () (c))) ; ⇒ #t

; firma: valor -> booleano
(define (lista-de-simbolos? x)
  ...)

; firma: valor -> booleano
(define (lista-de-listas-de-simbolos? x)
  ...)
;;; solucion
; firma: valor -> booleano
(define (lista-de-simbolos? x)
  (cond ((null? x) #t)
        ((pair? x) (and (symbol? (car x))
                        (lista-de-simbolos? (cdr x))))
        (else #f)))

; firma: valor -> booleano
(define (lista-de-listas-de-simbolos? x)
  (cond ((null? x) #t)
        ((pair? x) (and (lista-de-simbolos? (car x))
                        (lista-de-listas-de-simbolos? (cdr x))))
        (else #f)))
;;; pruebas
(probar "(a b c)" (lista-de-simbolos? '(a b c)) #t)
(probar "la vacía es una lista de símbolos" (lista-de-simbolos? '()) #t)
(probar "con un número" (lista-de-simbolos? '(a 1 c)) #f)
(probar "con una lista adentro" (lista-de-simbolos? '(a (b) c)) #f)
(probar "un par con punto" (lista-de-simbolos? '(a . b)) #f)
(probar "un símbolo solo" (lista-de-simbolos? 'a) #f)
(probar "((a b) () (c))" (lista-de-listas-de-simbolos? '((a b) () (c))) #t)
(probar "la vacía es una lista de listas" (lista-de-listas-de-simbolos? '()) #t)
(probar "(()) también" (lista-de-listas-de-simbolos? '(())) #t)
(probar "un símbolo en lugar de una lista" (lista-de-listas-de-simbolos? '((a) b)) #f)
(probar "una lista de símbolos no es una lista de listas" (lista-de-listas-de-simbolos? '(a b)) #f)
(probar "un número adentro" (lista-de-listas-de-simbolos? '((a) (b 2))) #f)
