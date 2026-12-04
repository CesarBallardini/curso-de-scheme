; fuentes: TYS-2.1.3-ej1, TYS-2.1.3-ej2, TYS-2.1.3-ej3, TYS-2.1.3-ej4
; Un carácter se escribe con el prefijo #\.
#\c                        ; ⇒ #\c
#\A                        ; ⇒ #\A
#\space                    ; ⇒ #\space
#\newline                  ; ⇒ #\newline

; char? pregunta si un valor es un carácter.
(char? #\c)                ; ⇒ #t
(char? #\;)                ; ⇒ #t
(char? "c")                ; ⇒ #f
(char? 1)                  ; ⇒ #f

; Comparaciones: las mayúsculas van antes que las minúsculas.
(char=? #\a #\a)           ; ⇒ #t
(char<? #\a #\b)           ; ⇒ #t
(char>=? #\a #\b)          ; ⇒ #f
(char<? #\Z #\a)           ; ⇒ #t
(char<? #\a #\B)           ; ⇒ #f

; Las mismas comparaciones, sin distinguir mayúsculas.
(char-ci=? #\a #\A)        ; ⇒ #t
(char-ci<? #\a #\B)        ; ⇒ #t

; Pasar a mayúscula y a minúscula.
(char-upcase #\a)          ; ⇒ #\A
(char-downcase #\A)        ; ⇒ #\a
(char-upcase #\7)          ; ⇒ #\7
