; fuentes: L99-P05, ML-3.82, 61A-L4.8, CHI-EJ-2.3, C311-a1-9, PDR-RES-007.1, UA-T2-4.3, ST98-PS3-T1
; La reversa de una lista, escrita con la idea más directa: dar vuelta el
; resto y poner el primero al final.

; con-ultimo, del ejercicio 1-8-11: la lista l con x agregado al final.
; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; reversa: los elementos de l en el orden contrario, como reverse.
; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

(reversa '(lunes martes miercoles))            ; ⇒ (miercoles martes lunes)
(reversa '(7))                                 ; ⇒ (7)
(reversa '())                                  ; ⇒ ()
(reverse '(lunes martes miercoles))            ; ⇒ (miercoles martes lunes)

; Solo se da vuelta el primer nivel: un elemento que es una lista queda
; como estaba.
(reversa '((1 2) 3 (4 5)))                     ; ⇒ ((4 5) 3 (1 2))

; Dar vuelta dos veces devuelve una lista igual a la original.
(reversa (reversa '(a b c d)))                 ; ⇒ (a b c d)

; La misma idea con concatenada: el primero, como lista de uno, va
; detrás de la reversa del resto.
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa-con-concatenada l)
  (if (null? l)
      '()
      (concatenada (reversa-con-concatenada (cdr l)) (list (car l)))))

(reversa-con-concatenada '(lunes martes miercoles)) ; ⇒ (miercoles martes lunes)
