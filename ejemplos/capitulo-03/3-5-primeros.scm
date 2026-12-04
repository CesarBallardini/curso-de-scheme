; fuentes: TLS-firsts, TLS-mandamiento-3
; primeros-de-cada-una: el primer elemento de cada sublista de l. Cada
; sublista tiene que tener al menos un elemento.
; El primer elemento típico del resultado es (car (car l)), y se agrega
; con cons al resultado de la recursión natural, (primeros-de-cada-una (cdr l)).
; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

(primeros-de-cada-una '((mate cocido) (te verde) (cafe con leche))) ; ⇒ (mate te cafe)
(primeros-de-cada-una '((1 2) (3) (4 5 6)))    ; ⇒ (1 3 4)
(primeros-de-cada-una '())                     ; ⇒ ()

; Si los primeros son listas, el resultado es una lista de listas.
(primeros-de-cada-una '(((a b) c) ((d) e)))    ; ⇒ ((a b) (d))

; Una sublista vacía no cumple el contrato: no tiene primero.
(primeros-de-cada-una '((1 2) () (3)))         ; ⇒ error

; Sin el caso base, la recursión llega a la lista vacía y pide su car.
(define (primeros-sin-caso-base l)
  (cons (car (car l))
        (primeros-sin-caso-base (cdr l))))

(primeros-sin-caso-base '((1 2) (3 4)))        ; ⇒ error
