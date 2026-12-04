; fuentes: TYS-2.1.4-ej2, TYS-2.1.4-ej1, TYS-2.1.4-ej4, TYS-2.1.4-ej5, TYS-2.1.4-ej6, TYS-2.1.4-ej7, CA-ej-simbolos-equal
; Booleanos, números y caracteres se evalúan a sí mismos.
#t                         ; ⇒ #t
42                         ; ⇒ 42
#\c                        ; ⇒ #\c

; Un símbolo citado es un dato.
(quote xyz)                ; ⇒ xyz
'xyz                       ; ⇒ xyz
'esto-es-un-simbolo        ; ⇒ esto-es-un-simbolo
'i18n                      ; ⇒ i18n
'<=>                       ; ⇒ <=>
'lista->vector             ; ⇒ lista->vector

; symbol? pregunta si un valor es un símbolo.
(symbol? 'xyz)             ; ⇒ #t
(symbol? 42)               ; ⇒ #f
(symbol? "xyz")            ; ⇒ #f

; Dos símbolos con el mismo nombre son el mismo símbolo.
(eq? 'calor 'calor)        ; ⇒ #t
(eq? 'Calor 'calor)        ; ⇒ #f

; equal? también compara símbolos; = compara solo números.
(equal? 'calor 'calor)     ; ⇒ #t
(equal? 'calor 'frio)      ; ⇒ #f

; Un símbolo sin comilla es una variable.
(define xyz 42)
xyz                        ; ⇒ 42
'xyz                       ; ⇒ xyz
(symbol? xyz)              ; ⇒ #f
(symbol? 'xyz)             ; ⇒ #t

; El valor de una variable también puede ser un símbolo.
(define clima 'calor)
clima                      ; ⇒ calor
'clima                     ; ⇒ clima
(equal? clima 'calor)      ; ⇒ #t
(equal? 'clima 'calor)     ; ⇒ #f
