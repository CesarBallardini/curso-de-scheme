; fuentes: L5-ej10, L5-ej9, TYS-2.2.3-ej9, TYS-2.2.3-ej10, TYS-2.2.3-ej11, TYS-2.2.3-ej12, TYS-2.2.3-ej13, TSPL-2.2-ej5
; Cuatro notas agrupadas con pares: hay más de una manera de anidarlos.
(cons (cons 7 9) (cons 4 10))       ; ⇒ ((7 . 9) 4 . 10)
(cons 7 (cons 9 (cons 4 10)))       ; ⇒ (7 9 4 . 10)

; La convención: encadenar por el cdr y terminar con la lista vacía.
'()                                 ; ⇒ ()
(null? '())                         ; ⇒ #t
(cons 7 (cons 9 (cons 4 (cons 10 '()))))  ; ⇒ (7 9 4 10)
'(7 . (9 . (4 . (10 . ()))))        ; ⇒ (7 9 4 10)

; Una lista igual, con list y citada.
(list 7 9 4 10)                     ; ⇒ (7 9 4 10)
'(7 9 4 10)                         ; ⇒ (7 9 4 10)
(list)                              ; ⇒ ()

; car es el primer elemento; cdr, la lista del resto.
(define notas (list 7 9 4 10))
(car notas)                         ; ⇒ 7
(cdr notas)                         ; ⇒ (9 4 10)
(car (cdr notas))                   ; ⇒ 9

; list-ref y list-tail cuentan desde 0.
(list-ref notas 0)                  ; ⇒ 7
(list-ref notas 3)                  ; ⇒ 10
(list-tail notas 1)                 ; ⇒ (9 4 10)
(list-tail notas 4)                 ; ⇒ ()

; cons agrega un elemento al frente; notas no cambia.
(cons 8 notas)                      ; ⇒ (8 7 9 4 10)
notas                               ; ⇒ (7 9 4 10)

; Los elementos pueden ser de cualquier tipo, también listas.
(list 'a "b" #\c (list 1 2) '())    ; ⇒ (a "b" #\c (1 2) ())
(cons '(a b) '(c d))                ; ⇒ ((a b) c d)
(car '((a b) c d))                  ; ⇒ (a b)

; length y append.
(length notas)                      ; ⇒ 4
(length '())                        ; ⇒ 0
(length '((a b) c d))               ; ⇒ 3
(append notas '(6 5))               ; ⇒ (7 9 4 10 6 5)
(append '(1) '() '(2 3))            ; ⇒ (1 2 3)

; La lista vacía no tiene car.
(car '())                           ; ⇒ error
