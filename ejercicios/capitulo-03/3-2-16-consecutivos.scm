; fuentes: FRSF-guia2-ej21, CS3-sp92-f-P5a
;;; propuesto
; consecutivos?: si en algún lugar de l aparece y justo después de x.
; antes?: si a aparece antes que b en l, una lista sin repetidos. Si alguno
; de los dos no está, la respuesta es #f.
; Las dos responden #t o #f.
; (consecutivos? 'b 'c '(a b c d)) ; ⇒ #t
; (antes? 'a 'd '(a b c d)) ; ⇒ #t

; firma: a a (lista-de a) -> booleano
(define (consecutivos? x y l)
  ...)

; firma: a a (lista-de a) -> booleano
(define (antes? a b l)
  ...)
;;; solucion
; firma: a a (lista-de a) -> booleano
(define (consecutivos? x y l)
  (cond ((null? l) #f)
        ((null? (cdr l)) #f)
        ((and (equal? (car l) x) (equal? (car (cdr l)) y)) #t)
        (else (consecutivos? x y (cdr l)))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a a (lista-de a) -> booleano
(define (antes? a b l)
  (cond ((null? l) #f)
        ((equal? (car l) a) (pertenece? b (cdr l)))
        (else (antes? a b (cdr l)))))
;;; alternativa con-member
; firma: a a (lista-de a) -> booleano
(define (consecutivos? x y l)
  (cond ((null? l) #f)
        ((null? (cdr l)) #f)
        ((and (equal? (car l) x) (equal? (car (cdr l)) y)) #t)
        (else (consecutivos? x y (cdr l)))))

; firma: a a (lista-de a) -> booleano
(define (antes? a b l)
  (let ((desde-a (member a l)))
    (if (and desde-a (member b (cdr desde-a)))
        #t
        #f)))
;;; pruebas
(probar "consecutivos: en el medio" (consecutivos? 'b 'c '(a b c d)) #t)
(probar "consecutivos: al principio" (consecutivos? 'a 'b '(a b c)) #t)
(probar "consecutivos: al revés no" (consecutivos? 'c 'b '(a b c d)) #f)
(probar "consecutivos: separados no" (consecutivos? 'a 'c '(a b c)) #f)
(probar "consecutivos: la segunda aparición de x" (consecutivos? 'a 'c '(a b a c)) #t)
(probar "consecutivos: x es el último" (consecutivos? 'c 'a '(a b c)) #f)
(probar "consecutivos: la vacía" (consecutivos? 'a 'b '()) #f)
(probar "antes: el primero y el último" (antes? 'a 'd '(a b c d)) #t)
(probar "antes: al revés" (antes? 'd 'a '(a b c d)) #f)
(probar "antes: b no está" (antes? 'a 'z '(a b c)) #f)
(probar "antes: a no está" (antes? 'z 'a '(a b c)) #f)
(probar "antes: vecinos" (antes? 2 3 '(1 2 3)) #t)
(probar "antes: el mismo elemento" (antes? 'b 'b '(a b c)) #f)
