; fuentes: FRSF-guia1-ej6, FRSF-parcial-2C2022-ej2, FRSF-parcial-1C2023-ej2, FRSF-parcial-1C2015-ej2, FRSF-parcial-2C2018-ej2, FRSF-lambda-resol-2013, FRSF-lambda-resol-2014, ML-8.8, ML-8.6, BB-ej-2.5, BB-ej-2.7, PLLC-4.1, MIC-2.2
;;; escribir
; comparar: alfa
; El término ((λf.λx.(x f) x) λu.(u u)), reducido en orden normal: el
; término que queda después de cada paso β, como lista. Si un paso tiene
; que renombrar, el nombre nuevo es w.
; ? Después del primer paso
'((λ w (w x)) (λ u (u u)))
; El redex de más afuera a la izquierda es el operador, (λf.λx.(x f) x): el término entero no es un redex, porque su operador es una aplicación. El paso calcula [x/f]λx.(x f). Por la regla 6, x está libre en el argumento, x, y f está libre en el cuerpo: copiar x adentro de λx la capturaría. Se renombra el parámetro, λw.[x/f][w/x](x f) = λw.[x/f](w f) = λw.(w x).
; ? Después del segundo paso
'((λ u (u u)) x)
; Ahora el término entero es un redex: [λu.(u u)/w](w x), por las reglas 3, 1 y 2.
; ? Después del tercer paso, la forma normal
'(x x)
; [x/u](u u), por las reglas 3, 1 y 1. No queda ningún redex: (x x) aplica una variable.
;;; escribir
; comparar: alfa
; El término (λx.(x x) (λy.y λz.z)), reducido en orden aplicativo: el
; término que queda después de cada paso.
; ? Después del primer paso
'((λ x (x x)) (λ z z))
; El orden aplicativo reduce primero el redex de más adentro a la izquierda: el operando, (λy.y λz.z), que da λz.z por la regla 1.
; ? Después del segundo paso
'((λ z z) (λ z z))
; [λz.z/x](x x), por las reglas 3, 1 y 1: la identidad aplicada a sí misma.
; ? Después del tercer paso, la forma normal
'(λ z z)
; [λz.z/z]z, por la regla 1. La forma normal es la identidad.
;;; escribir
; comparar: alfa
; El mismo término, (λx.(x x) (λy.y λz.z)), en orden normal.
; ? Después del primer paso
'(((λ y y) (λ z z)) ((λ y y) (λ z z)))
; El orden normal reduce el término entero: el argumento se copia sin calcular, dos veces, por las reglas 3, 1 y 1.
; ? Después del segundo paso
'((λ z z) ((λ y y) (λ z z)))
; El término entero ya no es un redex (su operador es una aplicación). El de más a la izquierda es la primera copia de (λy.y λz.z).
; ? Después del tercer paso
'((λ y y) (λ z z))
; Ahora el término entero es un redex, y es el de más afuera: la identidad λz.z devuelve su argumento sin mirarlo.
; ? Después del cuarto paso, la forma normal
'(λ z z)
; La misma forma normal que en orden aplicativo, con un paso más: la copia del argumento se calculó dos veces.
;;; clasificar
; ¿Qué regla de la sustitución se aplica en el primer paso de cada una?
; opciones: regla 1, regla 2, regla 3, regla 4, regla 5, regla 6
"[x/f] λx.(x f)"                ; ⇒ regla 6
; x está libre en el término que entra, y f está libre en el cuerpo. Sin renombrar, la x que entra quedaría ligada.
"[λu.(u u)/w] (w x)"            ; ⇒ regla 3
; Una aplicación: se sustituye en el operador y en el operando.
"[λz.z/z] z"                    ; ⇒ regla 1
; La variable que se sustituye: queda λz.z. Que el argumento ligue una variable con el mismo nombre no importa.
"[a/x] λy.(x y)"                ; ⇒ regla 5
; y no está libre en a: se entra en el cuerpo sin peligro, λy.(a y).
"[a/y] λy.(x y)"                ; ⇒ regla 4
; La abstracción liga la misma variable que se sustituye: queda igual.
;;; clasificar
; Los pasos de las dos reducciones de (λx.(x x) (λy.y λz.z)). ¿Qué
; estrategia da cada paso?
; opciones: solo el orden normal, solo el orden aplicativo, los dos
"(λx.(x x) (λy.y λz.z)) → ((λy.y λz.z) (λy.y λz.z))"   ; ⇒ solo el orden normal
; Reduce el término entero, el redex de más afuera.
"(λx.(x x) (λy.y λz.z)) → (λx.(x x) λz.z)"             ; ⇒ solo el orden aplicativo
; Reduce el operando, el redex de más adentro.
"((λy.y λz.z) (λy.y λz.z)) → (λz.z (λy.y λz.z))"       ; ⇒ los dos
; Los dos redex están uno al lado del otro, y ninguno contiene al otro: el de la izquierda es a la vez el de más afuera y el de más adentro a la izquierda.
"(λz.z (λy.y λz.z)) → (λy.y λz.z)"                     ; ⇒ solo el orden normal
; Reduce el término entero. El aplicativo reduciría antes el operando, y llegaría a (λz.z λz.z).
"(λz.z λz.z) → λz.z"                                   ; ⇒ los dos
; Hay un solo redex: las dos estrategias lo eligen.
