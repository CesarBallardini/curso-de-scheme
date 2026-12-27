; fuentes: TLS-lat?, TLS-mandamiento-1a, TLS-mandamiento-4a
; atomo? es el predicado del ejercicio 1-6-14: todo lo que no es un par, '() incluida.
(define (atomo? x)
  (not (pair? x)))

; lista-de-atomos? responde si ningún elemento de la lista es un par.
(define (lista-de-atomos? l)
  (cond ((null? l) #t)
        ((atomo? (car l)) (lista-de-atomos? (cdr l)))
        (else #f)))
(lista-de-atomos? '(ceibo tala ombu))         ; ⇒ #t
(lista-de-atomos? '())                        ; ⇒ #t
(lista-de-atomos? '(ceibo (tala) ombu))       ; ⇒ #f
(lista-de-atomos? '((ceibo)))                 ; ⇒ #f
(lista-de-atomos? '(1 "dos" #\3 ()))          ; ⇒ #t
