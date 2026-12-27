; fuentes: HtDP2e-ej-318, FA02-Q1-22
; La profundidad de una lista: la mayor cantidad de pares de paréntesis
; que encierran a uno de sus átomos. Una lista plana tiene profundidad 1,
; y cada sublista suma un nivel a lo que tiene adentro.

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; profundidad: 1 para la lista vacía y para una plana. Un primero que es
; un átomo no agrega nada: decide el resto. Un primero que es una lista
; está un nivel más adentro: compite, con uno más, contra el resto.
; firma: (lista-de s-expresion) -> natural
(define (profundidad l)
  (cond ((null? l) 1)
        ((atomo? (car l)) (profundidad (cdr l)))
        (else (max (+ 1 (profundidad (car l)))
                   (profundidad (cdr l))))))

(profundidad '())                      ; ⇒ 1
(profundidad '(a b c))                 ; ⇒ 1
(profundidad '(a (b (c)) d))           ; ⇒ 3
(profundidad '((a b) c (d (e f))))     ; ⇒ 3
(profundidad '(((a)) b))               ; ⇒ 3
(profundidad '(a (b) ((c)) (d)))       ; ⇒ 3
(profundidad '((a)))                   ; ⇒ 2
