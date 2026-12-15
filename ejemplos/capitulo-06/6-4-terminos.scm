; fuentes: ML-8-ej2, ML-10-ej3, ROJ-1-gramatica, BB-2.1, BB-2.3, TAPL-5.1-sintaxis, PLLC-1.5, MIC-ej-expresiones-lambda, MIC-ej-def-y-trazas, MIC-ej-notaciones-simplificadas
; Los tres tipos de término, como listas citadas: una variable es un
; símbolo, una abstracción es (λ x M) y una aplicación es (M N).
'x                                            ; ⇒ x
'(λ x x)                                      ; ⇒ (λ x x)
'(f y)                                        ; ⇒ (f y)
'(λ f (λ x (f (f x))))                        ; ⇒ (λ f (λ x (f (f x))))
'((λ x (x x)) (λ y y))                        ; ⇒ ((λ x (x x)) (λ y y))

; Las partes de un término se sacan con car, cadr y caddr.
(define dos-veces '(λ f (λ x (f (f x)))))
(car dos-veces)                               ; ⇒ λ
(cadr dos-veces)                              ; ⇒ f
(caddr dos-veces)                             ; ⇒ (λ x (f (f x)))
(caddr (caddr dos-veces))                     ; ⇒ (f (f x))

; Una aplicación tiene dos partes: el operador y el operando.
(define autoaplicada '((λ x (x x)) (λ y y)))
(car autoaplicada)                            ; ⇒ (λ x (x x))
(cadr autoaplicada)                           ; ⇒ (λ y y)

; El texto de un término en la notación de la cátedra: λx.M para una
; abstracción, (M N) para una aplicación. Un caso por tipo de término.
(define (texto-del-termino t)
  (cond ((symbol? t) (symbol->string t))
        ((eq? (car t) 'λ)
         (string-append "λ" (symbol->string (cadr t))
                        "." (texto-del-termino (caddr t))))
        (else
         (string-append "(" (texto-del-termino (car t))
                        " " (texto-del-termino (cadr t)) ")"))))
(texto-del-termino 'x)                        ; ⇒ "x"
(texto-del-termino '(λ x x))                  ; ⇒ "λx.x"
(texto-del-termino '(f y))                    ; ⇒ "(f y)"
(texto-del-termino dos-veces)                 ; ⇒ "λf.λx.(f (f x))"
(texto-del-termino autoaplicada)              ; ⇒ "(λx.(x x) λy.y)"
