; fuentes: TLS-equal?, TLS-eqlist?, HtDP2e-ej-401, C311-a1-11, COMP210-S03-HW6-4
;;; propuesto
; iguales?: si dos S-expresiones son iguales. Dos átomos son iguales si
; eqv? lo dice; dos listas, si tienen elementos iguales, uno a uno, en el
; mismo orden; un átomo y una lista nunca son iguales. Sin usar equal?.
; (iguales? '(a (b c)) '(a (b c))) ; ⇒ #t
; (iguales? '((a b) c) '(a (b c))) ; ⇒ #f

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: s-expresion s-expresion -> booleano
(define (iguales? s1 s2)
  ...)
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Dos S-expresiones: cuatro combinaciones en tres preguntas (las dos
; mixtas juntas, con or), la última delegada en listas-iguales?.
; firma: s-expresion s-expresion -> booleano
(define (iguales? s1 s2)
  (cond ((and (atomo? s1) (atomo? s2)) (eqv? s1 s2))
        ((or (atomo? s1) (atomo? s2)) #f)
        (else (listas-iguales? s1 s2))))

; Dos listas: las dos vacías, una sola vacía, o las dos con un primero.
; Los primeros son S-expresiones y se comparan con iguales?.
; firma: (lista-de s-expresion) (lista-de s-expresion) -> booleano
(define (listas-iguales? l1 l2)
  (cond ((and (null? l1) (null? l2)) #t)
        ((or (null? l1) (null? l2)) #f)
        (else (and (iguales? (car l1) (car l2))
                   (listas-iguales? (cdr l1) (cdr l2))))))
;;; alternativa una-sola-funcion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; Como '() es un átomo para atomo?, el cdr de una lista también es una
; S-expresión: iguales? se puede llamar con los car y con los cdr.
; firma: s-expresion s-expresion -> booleano
(define (iguales? s1 s2)
  (cond ((and (atomo? s1) (atomo? s2)) (eqv? s1 s2))
        ((or (atomo? s1) (atomo? s2)) #f)
        (else (and (iguales? (car s1) (car s2))
                   (iguales? (cdr s1) (cdr s2))))))
;;; pruebas
(probar "dos átomos iguales" (iguales? 'mate 'mate) #t)
(probar "dos números iguales" (iguales? 7 7) #t)
(probar "dos átomos distintos" (iguales? 'mate 'te) #f)
(probar "un átomo y una lista" (iguales? 'a '(a)) #f)
(probar "una lista y un átomo" (iguales? '(a) 'a) #f)
(probar "dos listas vacías" (iguales? '() '()) #t)
(probar "una vacía y otra no" (iguales? '() '(a)) #f)
(probar "dos listas planas iguales" (iguales? '(sol luna mar) '(sol luna mar)) #t)
(probar "anidadas e iguales"
        (iguales? '((a b) c (d (e f))) '((a b) c (d (e f))))
        #t)
(probar "distintas en lo más hondo"
        (iguales? '(a (b (c))) '(a (b (d))))
        #f)
(probar "los mismos átomos con otra forma" (iguales? '((a b) c) '(a (b c))) #f)
(probar "la segunda más larga" (iguales? '(a (b c)) '(a (b c) d)) #f)
(probar "la primera más larga adentro" (iguales? '(a (b c d)) '(a (b c))) #f)
(probar "con una lista vacía adentro" (iguales? '(1 (2 3) ()) '(1 (2 3) ())) #t)
(probar "como equal?"
        (iguales? '((1) 2 ((3 4))) '((1) 2 ((3 4))))
        (equal? '((1) 2 ((3 4))) '((1) 2 ((3 4)))))
;;; predecir
; Parte A. Antes de escribir iguales?, predecir lo que responde equal?,
; de la sección 3.6, que ya compara a cualquier profundidad.
(equal? '(mate con leche) '(mate con leche))         ; ⇒ #t
; Los mismos tres símbolos en el mismo orden.
(equal? '(mate (con leche)) '((mate con) leche))     ; ⇒ #f
; Los mismos átomos, en el mismo orden, pero con otra forma: el primer elemento de una es un símbolo y el de la otra, una lista.
(equal? '(a ((b)) (c (d))) '(a ((b)) (c (d))))       ; ⇒ #t
; Iguales en todos los niveles.
(equal? '(a ((b)) (c (d))) '(a ((x)) (c (d))))       ; ⇒ #f
; Difieren en un solo átomo, dos niveles adentro: equal? lo encuentra.
(equal? '(a () b) '(a b))                            ; ⇒ #f
; La primera tiene tres elementos, uno de ellos la lista vacía; la segunda, dos.
