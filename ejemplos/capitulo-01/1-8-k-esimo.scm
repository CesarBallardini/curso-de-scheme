; fuentes: L99-P03, TLS-pick, CA-7.7
; k-esimo cuenta desde 1: el primero es el elemento 1.
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))
(k-esimo '(a b c d e) 1)                      ; ⇒ a
(k-esimo '(a b c d e) 3)                      ; ⇒ c
(k-esimo '(a b c d e) 5)                      ; ⇒ e

; list-ref, de R5RS, cuenta desde 0: la posición 2 es el tercer elemento.
(list-ref '(a b c d e) 2)                     ; ⇒ c
(list-ref '(a b c d e) 0)                     ; ⇒ a

; El mismo molde, contando desde 0.
(define (elemento-en l posicion)
  (if (= posicion 0)
      (car l)
      (elemento-en (cdr l) (- posicion 1))))
(elemento-en '(a b c d e) 2)                  ; ⇒ c
