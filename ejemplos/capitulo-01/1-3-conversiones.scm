; fuentes: TYS-2.2.4-ej1, TYS-2.2.4-ej2, TYS-2.2.4-ej3, TYS-2.2.4-ej4, TYS-2.2.4-ej5, TYS-2.2.4-ej6
; Caracteres y enteros: el código de cada carácter.
(char->integer #\d)                 ; ⇒ 100
(char->integer #\D)                 ; ⇒ 68
(integer->char 50)                  ; ⇒ #\2
(integer->char (+ (char->integer #\a) 1))  ; ⇒ #\b

; Cadenas y listas de caracteres.
(string->list "mate")               ; ⇒ (#\m #\a #\t #\e)
(list->string (list #\s #\o #\l))   ; ⇒ "sol"
(list->string (cdr (string->list "mate")))  ; ⇒ "ate"

; Vectores y listas.
(vector->list '#(1 2 3))            ; ⇒ (1 2 3)
(list->vector '(a b))               ; ⇒ #(a b)

; Números y cadenas.
(number->string 16)                 ; ⇒ "16"
(number->string 2.5)                ; ⇒ "2.5"
(string->number "16")               ; ⇒ 16
(string->number "1/4")              ; ⇒ 1/4
(string->number "dieciseis")        ; ⇒ #f
(string->number "16" 8)             ; ⇒ 14
(string->number "ff" 16)            ; ⇒ 255

; Símbolos y cadenas.
(symbol->string 'simbolo)           ; ⇒ "simbolo"
(string->symbol "cadena")           ; ⇒ cadena
(eq? (string->symbol "mate") 'mate) ; ⇒ #t
(string-append (symbol->string 'yerba) "-" (symbol->string 'mate))  ; ⇒ "yerba-mate"
