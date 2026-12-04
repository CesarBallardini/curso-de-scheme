; fuentes: TSPL-2.7-ej6, TLS-eqan?, TLS-5.66-5.76, MIC-ej-comparar-cadenas
; Cuatro igualdades. = compara números. eqv? pregunta si dos valores son
; el mismo objeto, y con números y caracteres, si son el mismo número o el
; mismo carácter. eq? es como eqv?, salvo con números y caracteres, donde el
; informe R5RS no dice qué responde. equal? compara el contenido: dos
; listas o dos cadenas con los mismos elementos son iguales.

; Símbolos y booleanos: las tres primeras responden lo mismo.
(eq? 'mate 'mate)                              ; ⇒ #t
(eqv? 'mate 'mate)                             ; ⇒ #t
(equal? 'mate 'mate)                           ; ⇒ #t
(eq? 'mate 'cafe)                              ; ⇒ #f
(eqv? #t #t)                                   ; ⇒ #t

; Números: = mira el valor; eqv? y equal?, también la exactitud.
(= 2 2.0)                                      ; ⇒ #t
(eqv? 2 2.0)                                   ; ⇒ #f
(equal? 2 2.0)                                 ; ⇒ #f
(eqv? 3/4 6/8)                                 ; ⇒ #t
(= 1/2 0.5)                                    ; ⇒ #t
(eqv? (expt 10 30) (expt 10 30))               ; ⇒ #t
(= 1 2 1)                                      ; ⇒ #f

; Cadenas: equal? y string=? comparan los caracteres.
(equal? "mate" "mate")                         ; ⇒ #t
(string=? "mate" "mate")                       ; ⇒ #t
(equal? "mate" "Mate")                         ; ⇒ #f

; Pares: dos listas construidas por separado son dos cadenas de cajas
; distintas. eq? y eqv? responden #f; equal? mira el contenido.
(define a (list 1 2))
(define b (list 1 2))
(define c a)
(eqv? a b)                                     ; ⇒ #f
(eq? a b)                                      ; ⇒ #f
(equal? a b)                                   ; ⇒ #t
(eq? a c)                                      ; ⇒ #t
(eq? (cdr a) (cdr c))                          ; ⇒ #t
(eq? (cdr a) (cdr b))                          ; ⇒ #f
(eqv? '() '())                                 ; ⇒ #t
(equal? (list 1 (list 2 3)) (list 1 (list 2 3))) ; ⇒ #t

; La igualdad de dos átomos de The Little Schemer: con = si los dos son
; números, con eq? si ninguno lo es. Un número y algo que no lo es nunca
; son iguales.
; firma: atomo atomo -> booleano
(define (atomos-iguales? x y)
  (cond ((and (number? x) (number? y)) (= x y))
        ((or (number? x) (number? y)) #f)
        (else (eq? x y))))

(atomos-iguales? 3 3)                          ; ⇒ #t
(atomos-iguales? 'te 'te)                      ; ⇒ #t
(atomos-iguales? 3 'tres)                      ; ⇒ #f
(atomos-iguales? 2 2.0)                        ; ⇒ #t
(eqv? 2 2.0)                                   ; ⇒ #f

; pertenece? de la sección 3.2 compara con equal?. Con eq? deja de
; encontrar una lista construida por separado.
; firma: a (lista-de a) -> booleano
(define (pertenece-con-eq? x l)
  (cond ((null? l) #f)
        ((eq? (car l) x) #t)
        (else (pertenece-con-eq? x (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define puntos (list (list 0 0) (list 1 2)))
(pertenece-con-eq? 'te '(mate te cafe))        ; ⇒ #t
(pertenece-con-eq? (list 1 2) puntos)          ; ⇒ #f
(pertenece? (list 1 2) puntos)                 ; ⇒ #t
(pertenece-con-eq? (car (cdr puntos)) puntos)  ; ⇒ #t
