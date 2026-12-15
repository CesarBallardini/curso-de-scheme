; fuentes: FRSF-lambda-estrategias, ML-8-ej4, HtDP2e-ej-284, L26-ej1, BB-4.2, BB-4.3, BB-4.6, BB-ej-4.8, TAPL-5.1-beta, TAPL-5.2-omega, PLLC-4.15, PLLC-5.1, MIC-ej-identidad, MIC-ej-autoaplicacion, MIC-ej-aplicar-funcion, MIC-ej-funciones-de-funciones, MIC-ej-forma-normal, MIC-ej-orden-normal, MIC-ej-lambda-en-lisp
; La autoaplicación con la identidad llega a una forma normal:
; (λx.(x x) λy.y) →β (λy.y λy.y) →β λy.y. Se aplica a 5 para ver el valor.
(((lambda (x) (x x)) (lambda (y) y)) 5)       ; ⇒ 5
(((lambda (y) y) (lambda (y) y)) 5)           ; ⇒ 5
((lambda (y) y) 5)                            ; ⇒ 5

; La autoaplicación aplicada a sí misma es Ω. Un paso β da otra vez Ω:
; [λx.(x x)/x](x x) es el mismo término.
'((λ x (x x)) (λ x (x x)))                    ; ⇒ ((λ x (x x)) (λ x (x x)))

; Una función constante no usa su argumento.
((lambda (x) 'a) (+ 1 2))                     ; ⇒ a

; (λx.a Ω): el orden normal reduce el redex de afuera y da a. Scheme
; calcula antes el argumento, en orden aplicativo, y no termina (el bloque
; de la sección). Con el argumento demorado en una lambda sin parámetros,
; Ω no se calcula: es el orden normal, imitado.
((lambda (x) 'a)
 (lambda () ((lambda (x) (x x)) (lambda (x) (x x)))))   ; ⇒ a

; El término y su forma normal, como datos.
'((λ x a) ((λ x (x x)) (λ x (x x))))          ; ⇒ ((λ x a) ((λ x (x x)) (λ x (x x))))
'a                                            ; ⇒ a

; Los dos órdenes con un argumento que se usa dos veces:
; (λx.((f x) x) (λy.y a)). El normal copia el redex sin calcular, y lo
; reduce dos veces; el aplicativo lo reduce una vez, antes de copiar.
; En Scheme, f es list y a es el símbolo a.
((lambda (x) (list x x)) ((lambda (y) y) 'a))           ; ⇒ (a a)
(list ((lambda (y) y) 'a) ((lambda (y) y) 'a))          ; ⇒ (a a)
((lambda (x) (list x x)) 'a)                            ; ⇒ (a a)
