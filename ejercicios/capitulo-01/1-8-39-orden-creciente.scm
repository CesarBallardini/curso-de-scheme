; fuentes: UCO13-P4-E20
;;; propuesto
; A. creciente? responde si los elementos de una lista de números están en
; orden estrictamente creciente. La lista vacía y la de un elemento cuentan
; como crecientes.
; (creciente? '(1 3 7)) ; ⇒ #t
(define (creciente? l)
  ...)
; B. en-orden-creciente? recibe al menos dos números como argumentos
; separados, y responde lo mismo.
; (en-orden-creciente? 1 3 3) ; ⇒ #f
(define (en-orden-creciente? a b . resto)
  ...)
;;; solucion
(define (creciente? l)
  (or (null? l)
      (null? (cdr l))
      (and (< (car l) (cadr l))
           (creciente? (cdr l)))))
(define (en-orden-creciente? a b . resto)
  (creciente? (cons a (cons b resto))))
;;; pruebas
(probar "A: (creciente? '(1 3 7))" (creciente? '(1 3 7)) #t)
(probar "A: (creciente? '(1 3 3))" (creciente? '(1 3 3)) #f)
(probar "A: (creciente? '())" (creciente? '()) #t)
(probar "A: (creciente? '(5))" (creciente? '(5)) #t)
(probar "A: (creciente? '(1 5 2 9))" (creciente? '(1 5 2 9)) #f)
(probar "B: (en-orden-creciente? 1 3 3)" (en-orden-creciente? 1 3 3) #f)
(probar "B: (en-orden-creciente? 1 2)" (en-orden-creciente? 1 2) #t)
(probar "B: (en-orden-creciente? 4 2)" (en-orden-creciente? 4 2) #f)
(probar "B: (en-orden-creciente? -1 0 1/2 7)" (en-orden-creciente? -1 0 1/2 7) #t)
