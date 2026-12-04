; fuentes: UA-P03-E5
;;; propuesto
; Una carta es un par (valor . palo): el valor va de 1 a 13, y el palo es
; uno de los símbolos picas, corazones, diamantes o treboles. Una mano es
; una lista de cinco cartas.
; palo: el palo de una carta.
; cantidad-del-palo: cuántas cartas de la mano son del palo p.
; escalera?: si los valores de la mano, en el orden en que están, son
; consecutivos y crecientes, como 4, 5, 6, 7, 8.
; (cantidad-del-palo 'corazones mano-1) ; ⇒ 3
; (escalera? mano-1) ; ⇒ #t

(define mano-1
  '((4 . corazones) (5 . picas) (6 . corazones) (7 . corazones) (8 . treboles)))
(define mano-2
  '((2 . diamantes) (9 . diamantes) (9 . picas) (10 . diamantes) (13 . diamantes)))

; firma: carta -> numero
(define (valor c)
  (car c))

; firma: carta -> simbolo
(define (palo c)
  ...)

; firma: simbolo (lista-de carta) -> numero
(define (cantidad-del-palo p mano)
  ...)

; firma: (lista-de carta) -> booleano
(define (escalera? mano)
  ...)
;;; solucion
(define mano-1
  '((4 . corazones) (5 . picas) (6 . corazones) (7 . corazones) (8 . treboles)))
(define mano-2
  '((2 . diamantes) (9 . diamantes) (9 . picas) (10 . diamantes) (13 . diamantes)))

; firma: carta -> numero
(define (valor c)
  (car c))

; firma: carta -> simbolo
(define (palo c)
  (cdr c))

; firma: simbolo (lista-de carta) -> numero
(define (cantidad-del-palo p mano)
  (cond ((null? mano) 0)
        ((eq? (palo (car mano)) p) (+ 1 (cantidad-del-palo p (cdr mano))))
        (else (cantidad-del-palo p (cdr mano)))))

; Se comparan las cartas de a dos: la primera con la segunda, la segunda
; con la tercera, y así. Una mano de una carta, o vacía, no tiene ningún
; par que falle.
; firma: (lista-de carta) -> booleano
(define (escalera? mano)
  (cond ((null? mano) #t)
        ((null? (cdr mano)) #t)
        (else (and (= (+ (valor (car mano)) 1) (valor (car (cdr mano))))
                   (escalera? (cdr mano))))))
;;; pruebas
(probar "palo" (palo '(12 . picas)) 'picas)
(probar "tres corazones" (cantidad-del-palo 'corazones mano-1) 3)
(probar "cuatro diamantes" (cantidad-del-palo 'diamantes mano-2) 4)
(probar "ningún diamante" (cantidad-del-palo 'diamantes mano-1) 0)
(probar "escalera" (escalera? mano-1) #t)
(probar "no es escalera" (escalera? mano-2) #f)
(probar "falla la última"
        (escalera? '((9 . picas) (10 . picas) (11 . picas) (12 . picas) (1 . picas)))
        #f)
(probar "decreciente no es escalera"
        (escalera? '((8 . picas) (7 . picas) (6 . picas) (5 . picas) (4 . picas)))
        #f)
(probar "una carta" (escalera? '((3 . picas))) #t)
