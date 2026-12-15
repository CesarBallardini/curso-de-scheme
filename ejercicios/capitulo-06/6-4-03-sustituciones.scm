; fuentes: FRSF-guia1-ej5, ML-9.1, ML-9.2, ML-8.5, FRSF-mc-13, CBN-2-reglas, MIC-2.6
;;; escribir
; comparar: alfa
; El resultado de cada sustitución, como lista de Scheme. Cuando la regla
; 6 pide un nombre nuevo, el enunciado dice cuál usar.
; ? [y/x] λz.(z x)
'(λ z (z y))
; Regla 5: z no aparece libre en y, así que se entra en el cuerpo, λz.[y/x](z x). Regla 3, y en cada lado la 2 (z no es x) y la 1 (x se reemplaza por y): λz.(z y).
; ? [λu.u/x] (x x)
'((λ u u) (λ u u))
; Regla 3: se sustituye en los dos lados de la aplicación, y en cada uno la regla 1.
; ? [w/y] λy.(x y)
'(λ y (x y))
; Regla 4: la abstracción liga y, la variable que se sustituye. Adentro, y es otra variable, la del parámetro, y no se toca nada.
; ? [(f a)/x] λy.(x (y x))
'(λ y ((f a) (y (f a))))
; Regla 5 (y no está libre en (f a)), y después la 3 dos veces, la 1 en cada x y la 2 en y.
; ? [y/x] λy.(x y), con z como nombre nuevo
'(λ z (y z))
; Regla 6: y está libre en el término que entra, y x está libre en el cuerpo. Copiar y sin más daría λy.(y y), donde la y que llega queda capturada por la λ. Se renombra primero el parámetro, [z/y](x y) = (x z), y después se sustituye: λz.(y z).
; ? [(y w)/x] λy.λw.(x y), con z en lugar de y y v en lugar de w
'(λ z (λ v ((y w) z)))
; Regla 6 en λy (y está libre en (y w)): λz.[(y w)/x]λw.(x z). Otra vez la regla 6, en λw, porque w también está libre en (y w): λz.λv.[(y w)/x](x z) = λz.λv.((y w) z).
;;; clasificar
; ¿Qué regla corresponde a cada sustitución, en su primer paso?
; opciones: regla 1, regla 2, regla 3, regla 4, regla 5, regla 6
"[(f a)/x] x"                   ; ⇒ regla 1
; El término es la variable que se sustituye: se reemplaza por (f a).
"[(f a)/x] y"                   ; ⇒ regla 2
; Otra variable: queda igual.
"[(f a)/x] (x y)"               ; ⇒ regla 3
; Una aplicación: se sustituye en el operador y en el operando.
"[(f a)/x] λx.(x y)"            ; ⇒ regla 4
; La abstracción liga x: adentro no hay ninguna x libre que reemplazar.
"[(f a)/x] λz.(x z)"            ; ⇒ regla 5
; z no está libre en (f a): se entra en el cuerpo sin peligro.
"[(f a)/x] λf.(x f)"            ; ⇒ regla 6
; f está libre en (f a), y x está libre en el cuerpo: copiar (f a) adentro de λf la capturaría. Hay que renombrar f.
"[(f a)/x] λf.(f a)"            ; ⇒ regla 5
; f está libre en (f a), pero x no aparece en el cuerpo: no hay nada que copiar y nada que capturar. Es la segunda condición de la regla 5.
;;; clasificar
; ¿El renombre de cada fila deja el término con el mismo significado?
; opciones: válido, cambia el significado
"Renombrar x como z en λx.(x y)" ; ⇒ válido
; Da λz.(z y): z es un nombre nuevo, y y sigue libre.
"Renombrar x como y en λx.(x y)" ; ⇒ cambia el significado
; Da λy.(y y): la y libre queda capturada por la λ, y el término pasa a aplicar su argumento a sí mismo.
"Renombrar y como x en λy.λx.(y x)" ; ⇒ cambia el significado
; Da λx.λx.(x x): las dos x del cuerpo las liga la λ de adentro, y el término ya no devuelve su primer argumento aplicado al segundo.
"Renombrar x como w en (λx.x x)" ; ⇒ válido
; Da (λw.w x). El renombre cambia solo el parámetro y las apariciones que liga; la x de la derecha es libre, y se queda como está.
