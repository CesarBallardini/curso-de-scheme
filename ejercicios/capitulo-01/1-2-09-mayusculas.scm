; fuentes: P0-5.7
;;; predecir
; Parte A. El valor que da el intérprete del sitio: #t o #f.
(eq? 'hola 'hola)                  ; ⇒ #t
(eq? 'Hola 'hola)                  ; ⇒ #f
(eq? 'HOLA 'HOLA)                  ; ⇒ #t
(eq? 'abc 'aBc)                    ; ⇒ #f
(symbol? 'Hola)                    ; ⇒ #t
(equal? '(Ana Luis) '(ana luis))   ; ⇒ #f
(char=? #\H #\h)                   ; ⇒ #f
(char-ci=? #\H #\h)                ; ⇒ #t
;;; clasificar
; Parte B. Otro intérprete, que no se puede probar en el sitio.
; opciones: #t, #f
"¿Qué valor da (eq? 'Hola 'hola) en un intérprete que sigue al pie de la letra el informe R5RS?" ; ⇒ #t
