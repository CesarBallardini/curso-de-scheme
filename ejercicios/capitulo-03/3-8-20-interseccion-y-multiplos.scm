; fuentes: FRBA08-G4-2.1..2.4
;;; propuesto
; multiplo-de-alguno?: si n es múltiplo de alguno de los números de ds.
; multiplo-de-todos?: si n es múltiplo de todos los números de ds.
; sin-multiplos: los números de l que no son múltiplos de ninguno de ds:
; la diferencia entre l y el conjunto de los múltiplos de ds.
; (multiplo-de-alguno? 21 '(2 7)) ; ⇒ #t
; (sin-multiplos '(2 3 4 5 6 7 8 9 10 11 12) '(2 3)) ; ⇒ (5 7 11)

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n ds)
  ...)

; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-todos? n ds)
  ...)

; firma: (lista-de entero) (lista-de entero) -> (lista-de entero)
(define (sin-multiplos l ds)
  ...)
;;; solucion
; El molde «buscar»: el primer divisor que divide a n responde #t.
; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-alguno? n ds)
  (cond ((null? ds) #f)
        ((= (remainder n (car ds)) 0) #t)
        (else (multiplo-de-alguno? n (cdr ds)))))

; El mismo molde buscando un contraejemplo: el primero que no divide a n
; responde #f.
; firma: entero (lista-de entero) -> booleano
(define (multiplo-de-todos? n ds)
  (cond ((null? ds) #t)
        ((= (remainder n (car ds)) 0) (multiplo-de-todos? n (cdr ds)))
        (else #f)))

; El molde «filtrar», con la pregunta anterior negada.
; firma: (lista-de entero) (lista-de entero) -> (lista-de entero)
(define (sin-multiplos l ds)
  (cond ((null? l) '())
        ((multiplo-de-alguno? (car l) ds) (sin-multiplos (cdr l) ds))
        (else (cons (car l) (sin-multiplos (cdr l) ds)))))
;;; pruebas
(probar "de alguno" (multiplo-de-alguno? 21 '(2 7)) #t)
(probar "de ninguno" (multiplo-de-alguno? 25 '(2 3 7)) #f)
(probar "de ninguno, sin divisores" (multiplo-de-alguno? 8 '()) #f)
(probar "de todos" (multiplo-de-todos? 30 '(2 3 5)) #t)
(probar "no de todos" (multiplo-de-todos? 20 '(2 3 5)) #f)
(probar "de todos, sin divisores" (multiplo-de-todos? 8 '()) #t)
(probar "sin múltiplos de 2 y 3" (sin-multiplos '(2 3 4 5 6 7 8 9 10 11 12) '(2 3)) '(5 7 11))
(probar "sin divisores no quita nada" (sin-multiplos '(4 6) '()) '(4 6))
(probar "quita todos" (sin-multiplos '(10 20 30) '(5)) '())
