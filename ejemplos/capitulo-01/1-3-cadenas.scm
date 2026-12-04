; fuentes: TYS-2.2.1-ej1, TYS-2.2.1-ej2, TYS-2.2.1-ej3, TYS-2.2.1-ej4, TYS-2.2.1-ej5, TYS-2.2.1-ej6
; Una cadena se evalúa a sí misma.
"Santa Fe"                          ; ⇒ "Santa Fe"
(string? "Santa Fe")                ; ⇒ #t

; Un punto y coma dentro de una cadena no empieza un comentario.
(define aviso "Hoy; mate")
aviso                               ; ⇒ "Hoy; mate"
(string-length aviso)               ; ⇒ 9

; string-ref: el carácter de una posición, contando desde 0.
(string-ref aviso 0)                ; ⇒ #\H
(string-ref aviso 3)                ; ⇒ #\;
(string-ref aviso 8)                ; ⇒ #\e

; Cadenas nuevas a partir de otras, o de caracteres.
(string-append "Para" "digmas" " de " "Programación")  ; ⇒ "Paradigmas de Programación"
(string #\s #\o #\l)                ; ⇒ "sol"
(make-string 4 #\z)                 ; ⇒ "zzzz"
(substring "paradigmas" 0 4)        ; ⇒ "para"
(substring "paradigmas" 4 10)       ; ⇒ "digmas"

; Comparar cadenas.
(string=? "mate" (string #\m #\a #\t #\e))  ; ⇒ #t
(string<? "abeja" "abrigo")         ; ⇒ #t

; Fuera de rango: la última posición de aviso es la 8.
(string-ref aviso 9)                ; ⇒ error
