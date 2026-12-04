; fuentes: ML-3-ej2, PDR-RES-010, HtDP2e-ej-391, FRSF-guia2-ej6, C311-a1-8, PY-fa22-disc10.list-concat, CHI-EJ-2.7, UCO13-P4-E9, L5-ej14, TSPL-2.8.2, CS017-F17-HW4-3, C211-24-Lec21, RFSE-ej-append
; Concatenar: la recursión va sobre la primera lista. La segunda no se
; desarma nunca: queda entera al final del resultado.

; concatenada: los elementos de l1 seguidos de los de l2, como append.
; Para la vacía, l2; para un cons, el primero de l1 delante de la
; concatenación del resto de l1 con l2.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

(concatenada '(mate cafe) '(te leche))         ; ⇒ (mate cafe te leche)
(concatenada '(1) '(2 3 4))                    ; ⇒ (1 2 3 4)
(append '(mate cafe) '(te leche))              ; ⇒ (mate cafe te leche)

; La vacía es el neutro, de los dos lados.
(concatenada '() '(te leche))                  ; ⇒ (te leche)
(concatenada '(mate cafe) '())                 ; ⇒ (mate cafe)
(concatenada '() '())                          ; ⇒ ()

; Los elementos pueden ser listas: concatenada no entra en ellos.
(concatenada '((1 2) 3) '((4)))                ; ⇒ ((1 2) 3 (4))

; El orden importa: concatenar no es conmutativo.
(concatenada '(te leche) '(mate cafe))         ; ⇒ (te leche mate cafe)

; Con l2 vacía, concatenada hace lo mismo que copia, de la sección 1.8.
(define (copia l)
  (if (null? l)
      '()
      (cons (car l) (copia (cdr l)))))

(equal? (concatenada '(a b c) '()) (copia '(a b c))) ; ⇒ #t

; La segunda lista se comparte: el resultado termina en sus mismos pares.
; La primera se copia: sus elementos van en pares nuevos.
(define bebidas '(te leche))
(define todas (concatenada '(mate cafe) bebidas))
(eq? (cdr (cdr todas)) bebidas)                ; ⇒ #t
(eq? (concatenada '() bebidas) bebidas)        ; ⇒ #t
