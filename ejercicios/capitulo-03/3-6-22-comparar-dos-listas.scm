; fuentes: CA-7.9, TSPL-2.8.5, UNAM-P2-E5
;;; propuesto
; menores-uno-a-uno?: si cada número de a es menor que el de la misma
; posición en b. Si los largos difieren, #f.
; la-de-menor-largo: la lista más corta de las dos; si tienen el mismo
; largo, la primera. Sin length.
; comparacion-de-largos: el símbolo menor, igual o mayor, según el largo
; de a comparado con el de b. Sin length.
; (menores-uno-a-uno? '(1 2 3) '(2 3 4)) ; ⇒ #t
; (la-de-menor-largo '(a b c) '(x y)) ; ⇒ (x y)
; (comparacion-de-largos '(a b) '(x y z)) ; ⇒ menor

; firma: (lista-de numero) (lista-de numero) -> booleano
(define (menores-uno-a-uno? a b)
  ...)

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (la-de-menor-largo a b)
  ...)

; firma: (lista-de a) (lista-de b) -> simbolo
(define (comparacion-de-largos a b)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> booleano
(define (menores-uno-a-uno? a b)
  (cond ((and (null? a) (null? b)) #t)
        ((or (null? a) (null? b)) #f)
        (else (and (< (car a) (car b))
                   (menores-uno-a-uno? (cdr a) (cdr b))))))

; comparacion-de-largos recorre las dos a la vez: la que se termina
; primero es la más corta.
; firma: (lista-de a) (lista-de b) -> simbolo
(define (comparacion-de-largos a b)
  (cond ((and (null? a) (null? b)) 'igual)
        ((null? a) 'menor)
        ((null? b) 'mayor)
        (else (comparacion-de-largos (cdr a) (cdr b)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (la-de-menor-largo a b)
  (if (eq? (comparacion-de-largos a b) 'mayor)
      b
      a))
;;; alternativa con-auxiliar
; la-de-menor-largo con su propio recorrido: recorre copias de las dos
; listas, y devuelve la original de la que se termina primero.
; firma: (lista-de numero) (lista-de numero) -> booleano
(define (menores-uno-a-uno? a b)
  (cond ((and (null? a) (null? b)) #t)
        ((or (null? a) (null? b)) #f)
        (else (and (< (car a) (car b))
                   (menores-uno-a-uno? (cdr a) (cdr b))))))

; firma: (lista-de a) (lista-de b) -> simbolo
(define (comparacion-de-largos a b)
  (cond ((and (null? a) (null? b)) 'igual)
        ((null? a) 'menor)
        ((null? b) 'mayor)
        (else (comparacion-de-largos (cdr a) (cdr b)))))

; firma: (lista-de a) (lista-de a) (lista-de a) (lista-de a) -> (lista-de a)
(define (la-que-termina-primero a b resto-a resto-b)
  (cond ((null? resto-a) a)
        ((null? resto-b) b)
        (else (la-que-termina-primero a b (cdr resto-a) (cdr resto-b)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (la-de-menor-largo a b)
  (la-que-termina-primero a b a b))
;;; pruebas
(probar "menores" (menores-uno-a-uno? '(1 2 3) '(2 3 4)) #t)
(probar "un empate" (menores-uno-a-uno? '(1 3) '(2 3)) #f)
(probar "largos distintos" (menores-uno-a-uno? '(1 2) '(5 6 7)) #f)
(probar "las dos vacías" (menores-uno-a-uno? '() '()) #t)
(probar "la segunda más corta" (la-de-menor-largo '(a b c) '(x y)) '(x y))
(probar "la primera más corta" (la-de-menor-largo '(a) '(x y)) '(a))
(probar "mismo largo" (la-de-menor-largo '(a b) '(x y)) '(a b))
(probar "menor" (comparacion-de-largos '(a b) '(x y z)) 'menor)
(probar "igual" (comparacion-de-largos '(a b) '(1 2)) 'igual)
(probar "mayor" (comparacion-de-largos '(a b) '()) 'mayor)
