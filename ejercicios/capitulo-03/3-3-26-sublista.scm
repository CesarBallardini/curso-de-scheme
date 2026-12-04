; fuentes: FRSF-guia2-ej8
;;; propuesto
; sublista?: si los elementos de p aparecen seguidos, en ese orden, en l, o
; dentro de alguna lista que es elemento de l, a cualquier profundidad. La
; vacía es sublista de cualquier lista. prefijo?, del ejercicio 3-3-22, ya
; está escrita.
; (sublista? '(b c) '(a b c d)) ; ⇒ #t
; (sublista? '(b c) '(a (x b c) d)) ; ⇒ #t
; (sublista? '(b c) '(a b x c)) ; ⇒ #f

; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  (cond ((null? p) #t)
        ((null? l) #f)
        ((equal? (car p) (car l)) (prefijo? (cdr p) (cdr l)))
        (else #f)))

; firma: (lista-de a) (lista-de a) -> booleano
(define (sublista? p l)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  (cond ((null? p) #t)
        ((null? l) #f)
        ((equal? (car p) (car l)) (prefijo? (cdr p) (cdr l)))
        (else #f)))

; firma: (lista-de a) (lista-de a) -> booleano
(define (sublista? p l)
  (cond ((prefijo? p l) #t)
        ((null? l) #f)
        ((and (pair? (car l)) (sublista? p (car l))) #t)
        (else (sublista? p (cdr l)))))
;;; alternativa con-or
; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  (cond ((null? p) #t)
        ((null? l) #f)
        ((equal? (car p) (car l)) (prefijo? (cdr p) (cdr l)))
        (else #f)))

; firma: (lista-de a) (lista-de a) -> booleano
(define (sublista? p l)
  (or (prefijo? p l)
      (and (pair? l)
           (or (and (pair? (car l)) (sublista? p (car l)))
               (sublista? p (cdr l))))))
;;; pruebas
(probar "en el primer nivel" (sublista? '(b c) '(a b c d)) #t)
(probar "al principio" (sublista? '(a b) '(a b c)) #t)
(probar "al final" (sublista? '(c d) '(a b c d)) #t)
(probar "dentro de una sublista" (sublista? '(b c) '(a (x b c) d)) #t)
(probar "a dos niveles" (sublista? '(c d) '(a (b (c d)))) #t)
(probar "no seguidos" (sublista? '(b c) '(a b x c)) #f)
(probar "partida entre niveles" (sublista? '(a b) '((a) b)) #f)
(probar "una lista como elemento del patrón" (sublista? '((1 2) 3) '(0 (1 2) 3)) #t)
(probar "la vacía siempre" (sublista? '() '(a b)) #t)
(probar "en la vacía" (sublista? '(a) '()) #f)
