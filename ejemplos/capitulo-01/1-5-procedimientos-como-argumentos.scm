; fuentes: TSPL-2.5-ej2
; Dos procedimientos de un parámetro.
(define (doble x) (+ x x))
(doble 7)                           ; ⇒ 14
(doble 2.5)                         ; ⇒ 5.0
(define (par-repetido x) (cons x x))
(par-repetido 'a)                   ; ⇒ (a . a)

; Los dos hacen lo mismo con otro operador: el operador pasa a ser un
; parámetro, f, que se aplica en el cuerpo.
(define (doble-con f x) (f x x))
(doble-con + 7)                     ; ⇒ 14
(doble-con cons 'a)                 ; ⇒ (a . a)
(doble-con * 5)                     ; ⇒ 25
(doble-con list "eco")              ; ⇒ ("eco" "eco")
(doble-con (lambda (a b) (- a b)) 9)   ; ⇒ 0

; Un procedimiento es un valor: se guarda en una lista y se saca de ella.
(define operaciones (list + - *))
operaciones                         ; ⇒ (#<procedure> #<procedure> #<procedure>)
((car operaciones) 6 3)             ; ⇒ 9
((cadr operaciones) 6 3)            ; ⇒ 3
((caddr operaciones) 6 3)           ; ⇒ 18

; Una tabla: cada operación con su nombre, en un par.
(define tabla (list (cons 'suma +) (cons 'producto *)))
(car (cadr tabla))                  ; ⇒ producto
((cdr (car tabla)) 6 3)             ; ⇒ 9
((cdr (cadr tabla)) 6 3)            ; ⇒ 18

; Citada, la lista guarda símbolos, no procedimientos.
((car '(+ -)) 6 3)                  ; ⇒ error
