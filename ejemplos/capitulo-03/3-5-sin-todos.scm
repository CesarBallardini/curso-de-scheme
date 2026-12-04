; fuentes: TLS-multirember, PY-sp21-lab10.remove, TSPL-2.8-ej5
; sin-todos: la lista l sin ninguna aparición de x. Es el molde
; «filtrar»: el que es igual a x se saltea.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

(sin-todos 'pan '(pan yerba pan queso pan))    ; ⇒ (yerba queso)
(sin-todos 'leche '(pan yerba queso))          ; ⇒ (pan yerba queso)
(sin-todos 'pan '(pan pan))                    ; ⇒ ()
(sin-todos "dos" '("uno" "dos" "tres" "dos"))  ; ⇒ ("uno" "tres")
(sin-todos '(1 2) '((1 2) 3 (2 1) (1 2)))      ; ⇒ (3 (2 1))

; sin-primero, de la sección 3.2: solo cambia la segunda cláusula.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(sin-primero 'pan '(pan yerba pan queso pan))  ; ⇒ (yerba pan queso pan)

; La traza de (sin-todos 'b '(a b c b)): cada paso vale lo mismo.
(sin-todos 'b '(a b c b))                      ; ⇒ (a c)
(cons 'a (sin-todos 'b '(b c b)))              ; ⇒ (a c)
(cons 'a (sin-todos 'b '(c b)))                ; ⇒ (a c)
(cons 'a (cons 'c (sin-todos 'b '(b))))        ; ⇒ (a c)
(cons 'a (cons 'c (sin-todos 'b '())))         ; ⇒ (a c)
(cons 'a (cons 'c '()))                        ; ⇒ (a c)
