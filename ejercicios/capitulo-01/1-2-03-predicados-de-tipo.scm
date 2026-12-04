; fuentes: UCO-P2-E1, TLS-4.152-4.154
; La sesión empieza con las definiciones del contexto, que no se
; preguntan.
;;; contexto
(define n 7)
(define par? (lambda (k) (= 0 (remainder k 2))))
(define dato-a "q")
(define dato-b 'q)
(define dato-c #\q)
;;; predecir
; El valor de cada expresión: #t o #f.
(boolean? #f)                  ; ⇒ #t
(boolean? (< 5 2))             ; ⇒ #t
(boolean? (* 5 2))             ; ⇒ #f
(number? n)                    ; ⇒ #t
(negative? n)                  ; ⇒ #f
(odd? (+ n 1))                 ; ⇒ #f
(procedure? par?)              ; ⇒ #t
(procedure? 'par?)             ; ⇒ #f
(complex? 3)                   ; ⇒ #t
(real? (make-rectangular 1 2)) ; ⇒ #f
(rational? 0.75)               ; ⇒ #t
(integer? 4/2)                 ; ⇒ #t
(integer? 2.5)                 ; ⇒ #f
(char? dato-a)                 ; ⇒ #f
(string? dato-a)               ; ⇒ #t
(symbol? dato-b)               ; ⇒ #t
(char? dato-c)                 ; ⇒ #t
(string? #\q)                  ; ⇒ #f
(number? 'setenta)             ; ⇒ #f
;;; clasificar
; Un intérprete tiene +, -, *, /, =, < y zero?, pero ningún predicado de
; tipo: ni number?, ni symbol?, ni los demás. Elegir la respuesta.
; opciones: sí: (= x x) vale #t para un número y #f para lo demás, sí: (zero? (- x x)) vale #t para un número y #f para lo demás, no: aplicadas a algo que no es un número esas operaciones dan un error
"¿Se puede definir en él un procedimiento que haga lo mismo que number??" ; ⇒ no: aplicadas a algo que no es un número esas operaciones dan un error
