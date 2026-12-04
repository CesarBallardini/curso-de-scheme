; fuentes: FRSF-rkt01-repaso

; Todo es una expresión, y el operador va primero.
(* 2 (+ 5 6))                    ; ⇒ 22

; define le da nombre a un valor.
(define e-aprox 2.718)
e-aprox                          ; ⇒ 2.718

; lambda crea un procedimiento; con define, el procedimiento tiene nombre.
(define doble (lambda (n) (* 2 n)))
(doble 21)                       ; ⇒ 42

; Un lambda sin nombre, aplicado en el acto.
((lambda (a b) (- a b)) 10 3)    ; ⇒ 7

; Listas: '() es la lista vacía; cons agrega adelante;
; car da el primer elemento y cdr el resto.
(cons 0 '(1 2))                  ; ⇒ (0 1 2)
(car '(a b c))                   ; ⇒ a
(cdr '(a b c))                   ; ⇒ (b c)
(null? '())                      ; ⇒ #t
(null? '(a))                     ; ⇒ #f
