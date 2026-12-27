; fuentes: —
; Los caracteres que el lector usa para otra cosa también se escriben con #\.
#\(                                        ; ⇒ #\(
#\.                                        ; ⇒ #\.
(char->integer #\()                        ; ⇒ 40
(char->integer #\))                        ; ⇒ 41
(char->integer #\.)                        ; ⇒ 46
(char=? #\( (string-ref "(a)" 0))          ; ⇒ #t
(string #\( #\a #\))                       ; ⇒ "(a)"
(list #\( #\a #\))                         ; ⇒ (#\( #\a #\))
(char? #\.)                                ; ⇒ #t
(string-append "(" "a" ")")                ; ⇒ "(a)"

; También la coma, que la cuasicita usa, y la comilla y la barra dentro de una cadena.
(char->integer #\,)                        ; ⇒ 44
(string-length "a\"b")                     ; ⇒ 3
(string-length "a\\b")                    ; ⇒ 3
(string-ref "a\"b" 1)                      ; ⇒ #\"
