; fuentes: HtDP2e-mp-11.3, UA-P04-E2bc, MIC-ej-insercion-y-orden
; insertado-en-orden: la lista ordenada l (de menor a mayor) con x en su
; lugar. Se copian los menores que x, y x va delante del primero que no
; es menor.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

(insertado-en-orden 5 '(1 3 7 9))              ; ⇒ (1 3 5 7 9)
(insertado-en-orden 0 '(1 3))                  ; ⇒ (0 1 3)
(insertado-en-orden 8 '(1 3))                  ; ⇒ (1 3 8)
(insertado-en-orden 3 '(1 3 5))                ; ⇒ (1 3 3 5)
(insertado-en-orden 4 '())                     ; ⇒ (4)

; ordenada-por-insercion: los mismos números, de menor a mayor. El
; resto se ordena con la recursión, y el primero se inserta en su lugar.
; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

(ordenada-por-insercion '(7 2 9 4 2))          ; ⇒ (2 2 4 7 9)
(ordenada-por-insercion '(1 2 3))              ; ⇒ (1 2 3)
(ordenada-por-insercion '(3 2 1))              ; ⇒ (1 2 3)
(ordenada-por-insercion '())                   ; ⇒ ()

; La traza de (ordenada-por-insercion '(3 1 2)), de abajo hacia arriba:
; el valor de cada llamada, empezando por la del resto más corto.
(ordenada-por-insercion '())                   ; ⇒ ()
(ordenada-por-insercion '(2))                  ; ⇒ (2)
(insertado-en-orden 1 '(2))                    ; ⇒ (1 2)
(ordenada-por-insercion '(1 2))                ; ⇒ (1 2)
(insertado-en-orden 3 '(1 2))                  ; ⇒ (1 2 3)
(ordenada-por-insercion '(3 1 2))              ; ⇒ (1 2 3)

; El sort de la biblioteca del curso da el mismo resultado.
(sort '(7 2 9 4 2) <)                          ; ⇒ (2 2 4 7 9)
(equal? (ordenada-por-insercion '(5 3 8 1 3)) (sort '(5 3 8 1 3) <)) ; ⇒ #t
