; fuentes: —
; Las formas de esta sección, en expresiones cortas: promesas,
; sort, aleatorio, λ como dato y caracteres delimitadores. Los
; valores se escriben como los escribe el intérprete; si la expresión
; da un error, error.
;;; predecir
(force (delay (+ 1 2)))                  ; ⇒ 3
(car (cons 'listo (delay (car '()))))     ; ⇒ listo
(force (delay (car '())))                ; ⇒ error
(car (force (cdr (cons 1 (delay (list 2 3)))))) ; ⇒ 2
(sort '(3 1 2) >)                        ; ⇒ (3 2 1)
(sort '("sol" "luna" "mar") string<?)    ; ⇒ ("luna" "mar" "sol")
(car (aleatorio 5 1))                    ; ⇒ 0
(cdr (aleatorio 1 10))                   ; ⇒ 33614
(length '(λ x (x x)))                    ; ⇒ 3
(cadr '(λ x (x x)))                      ; ⇒ x
(eq? (car '(λ x x)) 'λ)                  ; ⇒ #t
(char->integer #\()                      ; ⇒ 40
(length (list #\( #\) #\.))              ; ⇒ 3
(string-length "(λ)")                    ; ⇒ 3
(sort '(2 1) car)                        ; ⇒ error
