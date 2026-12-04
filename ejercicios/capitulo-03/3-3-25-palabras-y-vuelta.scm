; fuentes: CS017-F17-HW3-5
;;; propuesto
; Una lista de enteros usa el 0 como separador: cada tramo entre ceros es una
; «palabra». palabras: la lista de las palabras, sin los ceros. Dos ceros
; seguidos encierran una palabra vacía, y un cero al principio o al final
; también deja una vacía de ese lado: n ceros dan n + 1 palabras.
; unidas: lo contrario, las palabras de una lista no vacía de palabras,
; juntas, con un 0 entre cada dos. concatenada ya está escrita.
; Para cualquier lista l de enteros, (unidas (palabras l)) es l.
; (palabras '(3 1 0 4 0 0 5)) ; ⇒ ((3 1) (4) () (5))
; (palabras '()) ; ⇒ (())
; (unidas '((3 1) (4) () (5))) ; ⇒ (3 1 0 4 0 0 5)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de numero) -> (lista-de (lista-de numero))
(define (palabras l)
  ...)

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (unidas ps)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de numero) -> (lista-de (lista-de numero))
(define (palabras l)
  (cond ((null? l) (list '()))
        ((= (car l) 0) (cons '() (palabras (cdr l))))
        (else (let ((resto (palabras (cdr l))))
                (cons (cons (car l) (car resto)) (cdr resto))))))

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (unidas ps)
  (if (null? (cdr ps))
      (car ps)
      (concatenada (car ps) (cons 0 (unidas (cdr ps))))))
;;; pruebas
(probar "tres palabras y una vacía" (palabras '(3 1 0 4 0 0 5)) '((3 1) (4) () (5)))
(probar "sin ceros, una sola palabra" (palabras '(7 8 9)) '((7 8 9)))
(probar "la vacía es una palabra vacía" (palabras '()) '(()))
(probar "un cero solo, dos vacías" (palabras '(0)) '(() ()))
(probar "ceros en las puntas" (palabras '(0 2 0)) '(() (2) ()))
(probar "unir" (unidas '((3 1) (4) () (5))) '(3 1 0 4 0 0 5))
(probar "unir una sola palabra" (unidas '((7 8))) '(7 8))
(probar "ida y vuelta" (unidas (palabras '(3 1 0 4 0 0 5))) '(3 1 0 4 0 0 5))
(probar "ida y vuelta con ceros en las puntas"
        (unidas (palabras '(0 0 6 0)))
        '(0 0 6 0))
(probar "ida y vuelta de la vacía" (unidas (palabras '())) '())
(probar "vuelta e ida" (palabras (unidas '((1 2) () (3)))) '((1 2) () (3)))
