; fuentes: CS3-fa05-mt1-P5a, ML-4.3
;;; propuesto
; monedas: el conjunto de los valores de las monedas en curso, en centavos.
; moneda-valida?: si el número es el valor de una moneda en curso.
; todas-validas?: si cada número de una lista es una moneda válida.
; pertenece? (3.2) ya está escrita.
; (moneda-valida? 25) ; ⇒ #t
; (todas-validas? '(10 5 3)) ; ⇒ #f

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define monedas '(1 5 10 25 50 100))

; firma: natural -> booleano
(define (moneda-valida? n)
  ...)

; firma: (lista-de natural) -> booleano
(define (todas-validas? l)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define monedas '(1 5 10 25 50 100))

; firma: natural -> booleano
(define (moneda-valida? n)
  (pertenece? n monedas))

; firma: (lista-de natural) -> booleano
(define (todas-validas? l)
  (cond ((null? l) #t)
        ((moneda-valida? (car l)) (todas-validas? (cdr l)))
        (else #f)))
;;; pruebas
(probar "una moneda" (moneda-valida? 25) #t)
(probar "la más chica" (moneda-valida? 1) #t)
(probar "la más grande" (moneda-valida? 100) #t)
(probar "no es moneda" (moneda-valida? 3) #f)
(probar "un billete" (moneda-valida? 200) #f)
(probar "todas válidas" (todas-validas? '(10 5 100 5)) #t)
(probar "una inválida" (todas-validas? '(10 5 3)) #f)
(probar "ninguna" (todas-validas? '()) #t)
;;; contexto
; La pertenencia sobre un conjunto escrito literalmente, paso a paso.
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))
;;; predecir
(null? '(2 5 9))                               ; ⇒ #f
; Primera pregunta de (pertenece? 5 '(2 5 9)): la lista no es vacía.
(equal? (car '(2 5 9)) 5)                      ; ⇒ #f
; El primero es 2, no 5: la tercera cláusula pasa al resto.
(cdr '(2 5 9))                                 ; ⇒ (5 9)
; La llamada siguiente es (pertenece? 5 '(5 9)).
(equal? (car '(5 9)) 5)                        ; ⇒ #t
; Ahora el primero es 5: la segunda cláusula responde #t, sin mirar el 9.
(pertenece? 5 '(2 5 9))                        ; ⇒ #t
; Todas las llamadas valen lo mismo: (pertenece? 5 '(2 5 9)) = (pertenece? 5 '(5 9)) = #t.
(pertenece? 4 '(2 5 9))                        ; ⇒ #f
; Con 4, ninguna cláusula del medio se cumple: la recursión llega a la vacía, (pertenece? 4 '()), que vale #f.
