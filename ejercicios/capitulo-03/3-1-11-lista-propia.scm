; fuentes: TSPL-2.9.8
;;; propuesto
; lista-propia?: si x es una lista propia, es decir, '() o un par cuyo cdr
; es una lista propia. Sin usar list?.
; (lista-propia? '(1 2 3)) ; ⇒ #t
; (lista-propia? '(1 2 . 3)) ; ⇒ #f
; (lista-propia? 'hola) ; ⇒ #f

; firma: valor -> booleano
(define (lista-propia? x)
  ...)
;;; solucion
; firma: valor -> booleano
(define (lista-propia? x)
  (cond ((null? x) #t)
        ((pair? x) (lista-propia? (cdr x)))
        (else #f)))
;;; alternativa con-or
; firma: valor -> booleano
(define (lista-propia? x)
  (or (null? x)
      (and (pair? x)
           (lista-propia? (cdr x)))))
;;; pruebas
(probar "la vacía" (lista-propia? '()) #t)
(probar "(1 2 3)" (lista-propia? '(1 2 3)) #t)
(probar "una lista de listas" (lista-propia? '((1 2) (3 . 4))) #t)
(probar "un par con punto" (lista-propia? '(1 . 2)) #f)
(probar "(1 2 . 3)" (lista-propia? '(1 2 . 3)) #f)
(probar "un símbolo" (lista-propia? 'hola) #f)
(probar "un número" (lista-propia? 7) #f)
(probar "una cadena" (lista-propia? "(1 2)") #f)
(probar "igual que list? en varios valores"
        (map lista-propia? (list '() '(a) '(a . b) 'a (cons 1 (cons 2 '()))))
        (map list? (list '() '(a) '(a . b) 'a (cons 1 (cons 2 '())))))
