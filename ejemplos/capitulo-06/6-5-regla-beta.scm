; fuentes: FRC-U4-b, CA-ej-sustitucion-de-libres, 61A-L6.1a
; La regla β: (λx.M N) →β [N/x]M. Es la regla de aplicación de la
; sección 2.6: el argumento efectivo reemplaza al nominal en el cuerpo.
; Con números: (λx.(+ x 5) 3) →β (+ 3 5).
((lambda (x) (+ x 5)) 3)                      ; ⇒ 8
(+ 3 5)                                       ; ⇒ 8

; El redex y su reducido, como datos.
'((λ x (+ x 5)) 3)                            ; ⇒ ((λ x (+ x 5)) 3)
'(+ 3 5)                                      ; ⇒ (+ 3 5)

; Una abstracción que devuelve otra: dos pasos β, uno por argumento.
; ((λx.λy.(- x y) 10) 4) →β (λy.(- 10 y) 4) →β (- 10 4).
(((lambda (x) (lambda (y) (- x y))) 10) 4)    ; ⇒ 6
((lambda (y) (- 10 y)) 4)                     ; ⇒ 6
(- 10 4)                                      ; ⇒ 6

; La sustitución cambia solo las apariciones libres del parámetro. La
; lambda de adentro liga su propia x (regla 4 de la sustitución), y el 12
; no entra en ella.
((lambda (x) (+ x ((lambda (x) (* x x)) 4))) 12)   ; ⇒ 28
(+ 12 ((lambda (x) (* x x)) 4))               ; ⇒ 28
(+ 12 (* 4 4))                                ; ⇒ 28
(+ 12 16)                                     ; ⇒ 28

; Un reemplazo ingenuo, que cambia también la x de la lambda de adentro,
; da otro valor.
(+ 12 ((lambda (x) (* 12 12)) 4))             ; ⇒ 156
