; fuentes: TYS-2.2.3-ej8, TYS-2.2.3-ej14, TSPL-2.2-ej6
; Pares encadenados por el cdr que no terminan en la lista vacía.
(cons 1 (cons 2 (cons 3 (cons 4 5))))  ; ⇒ (1 2 3 4 . 5)
'(1 . (2 . (3 . (4 . 5))))          ; ⇒ (1 2 3 4 . 5)
(cdr '(1 2 3 4 . 5))                ; ⇒ (2 3 4 . 5)
(cdr (cdr (cdr (cdr '(1 2 3 4 . 5)))))  ; ⇒ 5

; La notación con punto también sirve para una lista propia.
'(a . (b . ()))                     ; ⇒ (a b)
'(a . ())                           ; ⇒ (a)

; pair?, list? y null? sobre un par, una lista, una lista impropia y '().
(pair? '(1 . 2))                    ; ⇒ #t
(pair? '(1 2))                      ; ⇒ #t
(pair? '(1 2 . 3))                  ; ⇒ #t
(pair? '())                         ; ⇒ #f

(list? '(1 . 2))                    ; ⇒ #f
(list? '(1 2))                      ; ⇒ #t
(list? '(1 2 . 3))                  ; ⇒ #f
(list? '())                         ; ⇒ #t

(null? '(1 . 2))                    ; ⇒ #f
(null? '(1 2))                      ; ⇒ #f
(null? '(1 2 . 3))                  ; ⇒ #f
(null? '())                         ; ⇒ #t

; list arma siempre una lista propia, con cualquier cantidad de argumentos.
(list? (list 1 (cons 2 3)))         ; ⇒ #t
(list 1 (cons 2 3))                 ; ⇒ (1 (2 . 3))
