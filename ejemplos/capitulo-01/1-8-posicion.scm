; fuentes: TYS-6.3-ej1
; posicion: el índice, desde 0, de la primera aparición, o #f.
(define (posicion buscado l)
  (let buscar ((resto l) (indice 0))
    (cond ((null? resto) #f)
          ((equal? buscado (car resto)) indice)
          (else (buscar (cdr resto) (+ indice 1))))))
(posicion 'c '(a b c d))                      ; ⇒ 2
(posicion 'a '(a b a))                        ; ⇒ 0
(posicion 'z '(a b c))                        ; ⇒ #f
(posicion 'a '())                             ; ⇒ #f
(posicion "luna" '("sol" "luna" "mar"))       ; ⇒ 1
