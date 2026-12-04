; fuentes: 6090-HW4-3
;;; propuesto
; con-ultimo devuelve una lista nueva: la dada, con un elemento más al
; final. No usar append.
; (con-ultimo '(1 2 3) 7) ; ⇒ (1 2 3 7)
(define (con-ultimo l x)
  ...)
;;; solucion
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))
;;; alternativa con-reverse
(define (con-ultimo l x)
  (reverse (cons x (reverse l))))
;;; pruebas
(probar "(con-ultimo '(1 2 3) 7)" (con-ultimo '(1 2 3) 7) '(1 2 3 7))
(probar "(con-ultimo '() 'a)" (con-ultimo '() 'a) '(a))
(probar "(con-ultimo '(a) 'b)" (con-ultimo '(a) 'b) '(a b))
(probar "(con-ultimo '((a) b) '(c))" (con-ultimo '((a) b) '(c)) '((a) b (c)))
