; fuentes: HtDP2e-ej-414, TYS-2.1.2-ej3
; Un número exacto o inexacto.
(exact? 1/3)               ; ⇒ #t
(inexact? 0.5)             ; ⇒ #t
(+ 1/2 0.5)                ; ⇒ 1.0

; eqv? distingue la exactitud; = compara el valor.
(eqv? 2 2)                 ; ⇒ #t
(eqv? 2 2.0)               ; ⇒ #f
(= 2 2.0)                  ; ⇒ #t
(eqv? 42 #f)               ; ⇒ #f

; Diez veces un décimo.
(+ 1/10 1/10 1/10 1/10 1/10 1/10 1/10 1/10 1/10 1/10)  ; ⇒ 1
(+ 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1)            ; ⇒ 0.9999999999999999
(= (+ 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1) 1.0)    ; ⇒ #f

; El décimo inexacto no es exactamente un décimo.
(inexact->exact 0.5)       ; ⇒ 1/2
(inexact->exact 0.1)       ; ⇒ 3602879701896397/36028797018963968
(exact->inexact 1/3)       ; ⇒ 0.3333333333333333

; Una raíz cuadrada: el sitio la da inexacta.
(sqrt 16)                  ; ⇒ 4.0
(inexact->exact (sqrt 16)) ; ⇒ 4
(sqrt 2)                   ; ⇒ 1.4142135623730951
