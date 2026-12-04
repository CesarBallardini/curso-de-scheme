; fuentes: L99-P06, CA-ej-palindrome-listas, 6090-HW5-1
;;; propuesto
; capicua?: si la lista l se lee igual de izquierda a derecha que de derecha
; a izquierda. reversa, de la sección, ya está escrita.
; (capicua? '(n e u q u e n)) ; ⇒ #t
; (capicua? '(s a l t a)) ; ⇒ #f

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; firma: (lista-de a) -> booleano
(define (capicua? l)
  ...)
;;; solucion
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; firma: (lista-de a) -> booleano
(define (capicua? l)
  (equal? l (reversa l)))
;;; alternativa por-las-puntas
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (lista-de a) -> booleano
(define (capicua? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        (else (and (equal? (car l) (ultimo l))
                   (capicua? (sin-ultimo (cdr l)))))))
;;; pruebas
(probar "largo impar" (capicua? '(n e u q u e n)) #t)
(probar "largo par" (capicua? '(1 2 2 1)) #t)
(probar "no lo es" (capicua? '(s a l t a)) #f)
(probar "solo difiere en el medio" (capicua? '(1 2 3 4 1)) #f)
(probar "la vacía" (capicua? '()) #t)
(probar "un elemento" (capicua? '(x)) #t)
(probar "dos distintos" (capicua? '(a b)) #f)
(probar "los elementos que son listas no se dan vuelta"
        (capicua? '((1 2) 3 (1 2)))
        #t)
(probar "una lista adentro, al revés, no es la misma"
        (capicua? '((1 2) 3 (2 1)))
        #f)
