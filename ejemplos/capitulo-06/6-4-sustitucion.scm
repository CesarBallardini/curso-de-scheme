; fuentes: ML-8-ej3, FRSF-lambda-sust, ROJ-1.2-sustitucion, BB-2.8, TAPL-5.3-sustitucion, PLLC-ej-gramatica-y-sustitucion, MIC-ej-conversion-alfa
; Sustituir es lo que hace una aplicación: ((λx.M) N) vale [N/x]M.
; M = λy.(x (x y)) y N = el doble. A mano, por las reglas 5, 3, 1 y 2:
; [N/x]M = λy.(N (N y)).
(define doble (lambda (w) (* 2 w)))
(((lambda (x) (lambda (y) (x (x y)))) doble) 5)   ; ⇒ 20
((lambda (y) (doble (doble y))) 5)                ; ⇒ 20

; Los mismos términos como datos, antes y después de sustituir, con N
; escrito con su nombre, doble.
'(λ y (x (x y)))                              ; ⇒ (λ y (x (x y)))
'(λ y (doble (doble y)))                      ; ⇒ (λ y (doble (doble y)))

; La captura. M = λy.(list x y), con x libre, y N = y, una variable
; libre que afuera vale afuera.
(define y 'afuera)
; Scheme aplica sin capturar: la y que llega sigue siendo la de afuera.
(((lambda (x) (lambda (y) (list x y))) y) 1)      ; ⇒ (afuera 1)
; Copiar N dentro del cuerpo sin cuidado la deja ligada: otro valor.
((lambda (y) (list y y)) 1)                       ; ⇒ (1 1)
; Con el parámetro renombrado antes de copiar (regla 6), da lo mismo
; que la aplicación.
((lambda (z) (list y z)) 1)                       ; ⇒ (afuera 1)

; Los tres términos como datos: M, la sustitución que captura y la
; correcta.
'(λ y (x y))                                  ; ⇒ (λ y (x y))
'(λ y (y y))                                  ; ⇒ (λ y (y y))
'(λ z (y z))                                  ; ⇒ (λ z (y z))
