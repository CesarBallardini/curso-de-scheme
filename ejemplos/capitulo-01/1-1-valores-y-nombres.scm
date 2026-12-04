; fuentes: L1-ej3, TSPL-2.1-ej1, L1-ej6, TYS-2.3-ej1, V-1A, CA-ej-diccionario

; Valores que se evalúan a sí mismos
1024                ; ⇒ 1024
3/4                 ; ⇒ 3/4
2.5                 ; ⇒ 2.5
"Scheme"            ; ⇒ "Scheme"
#t                  ; ⇒ #t

; Combinaciones: el operador va primero
(+ 7 8)             ; ⇒ 15
(* 6 7)             ; ⇒ 42
(+ 1 2 3 4)         ; ⇒ 10

; Una lista citada es un dato
'(1 2 3)            ; ⇒ (1 2 3)

; Un nombre vale lo que tiene ligado
+                   ; ⇒ #<procedure>
cons                ; ⇒ #<procedure>
(define lado 12)
lado                ; ⇒ 12
(* lado lado)       ; ⇒ 144
(lado 2)            ; ⇒ error
