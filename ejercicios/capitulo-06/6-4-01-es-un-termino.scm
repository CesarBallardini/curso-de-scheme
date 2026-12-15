; fuentes: FRSF-guia1-ej1, FRSF-guia1-ej3, ML-8.3, ML-8.4, ML-10.15, BB-ej-2.1, PLLC-ej-conjuntos-por-gramatica, PLLC-1.1, PLLC-ej-convenciones-de-parentesis, MIC-2.1
;;; clasificar
; ¿Cada cadena es un término de la gramática de la cátedra?
; opciones: término, no es un término
"x"                             ; ⇒ término
; Una variable sola es un término: el primer caso de la gramática.
"λx.(x y)"                      ; ⇒ término
; Una abstracción: λ, una variable, un punto y un término, la aplicación (x y).
"(λx.x λy.y)"                   ; ⇒ término
; Una aplicación entre paréntesis, de dos términos: las abstracciones λx.x y λy.y.
"(x y z)"                       ; ⇒ no es un término
; Una aplicación tiene exactamente dos términos. Con tres hay que elegir cómo se agrupan: ((x y) z) o (x (y z)), que son términos distintos.
"((a b) (c d))"                 ; ⇒ término
; Una aplicación cuyos dos términos son aplicaciones.
"λx.y.(x y)"                    ; ⇒ no es un término
; Después del punto tiene que venir un término, y y.(x y) no lo es: falta la λ. Con dos parámetros se escribe λx.λy.(x y).
"λ(x y).x"                      ; ⇒ no es un término
; Después de la λ va una sola variable, no una aplicación ni una lista.
"λx.x x"                        ; ⇒ no es un término
; La aplicación de x a x va siempre entre paréntesis. λx.(x x) es un término, y (λx.x x) también, pero son distintos: el primero es una abstracción y el segundo una aplicación.
"(λx.(x x))"                    ; ⇒ no es un término
; Los paréntesis marcan solo las aplicaciones, y aquí encierran un término solo: una abstracción no lleva paréntesis propios.
"λf.λx.(f (f x))"               ; ⇒ término
; Dos abstracciones anidadas, cuyo cuerpo es la aplicación de f a (f x).
;;; clasificar
; ¿Qué tipo de término es cada uno?
; opciones: variable, abstracción, aplicación
"w"                             ; ⇒ variable
; Un nombre solo.
"λx.(x y)"                      ; ⇒ abstracción
; Empieza con λ: la abstracción llega hasta el final, y su cuerpo es (x y).
"(λx.x y)"                      ; ⇒ aplicación
; Los paréntesis encierran dos términos, λx.x e y: es la aplicación de la identidad a y.
"((λx.x λy.y) z)"               ; ⇒ aplicación
; Una aplicación cuyo operador es otra aplicación.
"λf.(f f)"                      ; ⇒ abstracción
; El cuerpo es una aplicación, pero el término entero empieza con λ.
"(f λx.x)"                      ; ⇒ aplicación
; El operando es una abstracción, pero el término es la aplicación de f.
;;; escribir
; comparar: alfa
; Cada término, como lista de Scheme: (λ x M) para λx.M, y (M N) para
; (M N).
; ? λx.(x y)
'(λ x (x y))
; Una abstracción es una lista de tres elementos: el símbolo λ, la variable y el cuerpo.
; ? (λx.x λy.y)
'((λ x x) (λ y y))
; Una aplicación es una lista de dos elementos. Los paréntesis de la notación de la cátedra coinciden con los de la lista; las abstracciones agregan los suyos.
; ? λf.λx.(f (f x))
'(λ f (λ x (f (f x))))
; La abstracción de adentro es el cuerpo de la de afuera: el tercer elemento.
; ? ((a b) (c d))
'((a b) (c d))
; Las aplicaciones se escriben igual en las dos notaciones.
; ? (λx.(x x) λx.(x x))
'((λ x (x x)) (λ x (x x)))
; Una aplicación de una abstracción a otra igual: el término Ω de la sección 6.5.
