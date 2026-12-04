; fuentes: TSPL-2.8-ej3, TLS-mandamiento-2
; copia desarma la lista y la vuelve a armar con cons.
(define (copia l)
  (if (null? l)
      '()
      (cons (car l) (copia (cdr l)))))
(copia '(a b c))                              ; ⇒ (a b c)
(copia '())                                   ; ⇒ ()
(copia '(1 (2 3) 4))                          ; ⇒ (1 (2 3) 4)

; Es otra lista, igual a la primera, y no la misma.
(define original '(a b c))
(equal? original (copia original))            ; ⇒ #t
(eq? original (copia original))               ; ⇒ #f

; reverse, de R5RS, da la lista al revés.
(reverse '(a b c))                            ; ⇒ (c b a)
(reverse '())                                 ; ⇒ ()
(reverse '(1 (2 3) 4))                        ; ⇒ (4 (2 3) 1)
(reverse (reverse '(a b c)))                  ; ⇒ (a b c)
