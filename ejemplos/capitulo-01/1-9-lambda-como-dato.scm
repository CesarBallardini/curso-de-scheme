; fuentes: —
; λ es un símbolo corriente: dentro de una cita, solo un dato.
'λ                                         ; ⇒ λ
(symbol? 'λ)                               ; ⇒ #t
'(λ x x)                                   ; ⇒ (λ x x)
(length '(λ x x))                          ; ⇒ 3
(car '(λ x (x x)))                         ; ⇒ λ
(eq? (car '(λ x x)) 'λ)                    ; ⇒ #t
(caddr '(λ x (x x)))                       ; ⇒ (x x)

; El carácter λ, con la sintaxis de los caracteres.
(char=? #\λ (string-ref "λx" 0))           ; ⇒ #t
(char->integer #\λ)                        ; ⇒ 955
(string #\λ #\x)                           ; ⇒ "λx"
