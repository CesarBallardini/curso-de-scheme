; fuentes: CS3-sp94-f-P5
;;; propuesto
; seguidos?: si x e y aparecen uno inmediatamente después del otro en l.
; par-repetido?: si algún par de elementos consecutivos aparece dos veces
; en la lista; las dos apariciones pueden compartir un elemento.
; (seguidos? 'b 'c '(a b c d)) ; ⇒ #t
; (par-repetido? '(a b c a b)) ; ⇒ #t
; (par-repetido? '(a b b a)) ; ⇒ #f

; firma: a a (lista-de a) -> booleano
(define (seguidos? x y l)
  ...)

; firma: (lista-de a) -> booleano
(define (par-repetido? l)
  ...)
;;; solucion
; firma: a a (lista-de a) -> booleano
(define (seguidos? x y l)
  (cond ((or (null? l) (null? (cdr l))) #f)
        ((and (equal? (car l) x) (equal? (car (cdr l)) y)) #t)
        (else (seguidos? x y (cdr l)))))

; El par del principio se busca en el resto: si está, se repite. Si no,
; se sigue con el par siguiente.
; firma: (lista-de a) -> booleano
(define (par-repetido? l)
  (cond ((or (null? l) (null? (cdr l))) #f)
        ((seguidos? (car l) (car (cdr l)) (cdr l)) #t)
        (else (par-repetido? (cdr l)))))
;;; pruebas
(probar "seguidos" (seguidos? 'b 'c '(a b c d)) #t)
(probar "en otro orden" (seguidos? 'c 'b '(a b c d)) #f)
(probar "separados" (seguidos? 'a 'c '(a b c d)) #f)
(probar "repetido" (par-repetido? '(a b c a b)) #t)
(probar "al revés no cuenta" (par-repetido? '(a b b a)) #f)
(probar "compartiendo un elemento" (par-repetido? '(x x x)) #t)
(probar "números" (par-repetido? '(1 2 3 4 2 3)) #t)
(probar "sin repetir" (par-repetido? '(1 2 3 4)) #f)
(probar "la vacía" (par-repetido? '()) #f)
