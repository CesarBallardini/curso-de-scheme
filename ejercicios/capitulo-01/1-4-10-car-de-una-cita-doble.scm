; fuentes: 61A-L5.2
; Escribir el valor de cada expresión como lo escribe el intérprete, sin
; comilla delante. Si la expresión da un error, se escribe error.
;;; predecir
'yacare                  ; ⇒ yacare
''yacare                 ; ⇒ (quote yacare)
(car ''yacare)           ; ⇒ quote
(cdr ''yacare)           ; ⇒ (yacare)
(cadr ''yacare)          ; ⇒ yacare
(length ''yacare)        ; ⇒ 2
(symbol? (car ''yacare)) ; ⇒ #t
(car '''yacare)          ; ⇒ quote
(cadr '''yacare)         ; ⇒ (quote yacare)
(car 'yacare)            ; ⇒ error
(car '(quote yacare))    ; ⇒ quote
(car '`yacare)           ; ⇒ quasiquote
