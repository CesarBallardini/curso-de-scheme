; fuentes: TYS-2.1.1-ej1, TYS-2.1.1-ej2
; Los dos booleanos se evalúan a sí mismos.
#t                         ; ⇒ #t
#f                         ; ⇒ #f

; boolean? pregunta si un valor es un booleano.
(boolean? #f)              ; ⇒ #t
(boolean? (< 2 3))         ; ⇒ #t
(boolean? "falso")         ; ⇒ #f

; not niega su argumento.
(not #f)                   ; ⇒ #t
(not #t)                   ; ⇒ #f

; Todo lo que no es #f cuenta como verdadero.
(not "falso")              ; ⇒ #f
(not 0)                    ; ⇒ #f
(not '())                  ; ⇒ #f
