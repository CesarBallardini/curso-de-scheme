; fuentes: ML-9.3, BB-2.7, PLLC-4.2
;;; clasificar
; Dos términos son convertibles si una cadena de pasos β, en cualquier
; dirección, lleva de uno al otro, salvo el nombre de las variables
; ligadas. ¿Lo son los dos términos de cada fila?
; opciones: convertibles, no
"(λx.x a)  y  a"                          ; ⇒ convertibles
; Un paso β lleva del primero al segundo.
"(λx.(x x) λy.y)  y  λz.z"               ; ⇒ convertibles
; Dos pasos dan λy.y, que es λz.z con otro nombre para la variable ligada.
"λx.(x y)  y  λx.(x z)"                   ; ⇒ no
; Los dos están en forma normal, y no son el mismo término: y y z son variables libres, y una variable libre no se puede renombrar.
"(λx.λy.x a)  y  λz.a"                    ; ⇒ convertibles
; Un paso da λy.a, la función constante que siempre da a.
"(λx.λy.(x y) y)  y  λz.(y z)"           ; ⇒ convertibles
; El paso β pide la regla 6: y está libre en el argumento, y x en el cuerpo de λy. Con el renombre, da λz.(y z).
"(λx.λy.(x y) y)  y  λy.(y y)"           ; ⇒ no
; Es la trampa de la fila anterior: λy.(y y) es lo que da la sustitución que captura. Las formas normales λz.(y z) y λy.(y y) son distintas.
"(λx.a Ω)  y  a"                          ; ⇒ convertibles
; En orden normal, un paso. Que el orden aplicativo no termine no importa: alcanza con una cadena de pasos.
"λx.λy.x  y  λx.λy.y"                     ; ⇒ no
; Son dos formas normales distintas. Por el teorema de Church-Rosser, si fueran convertibles se reducirían a un término común, y una forma normal solo se reduce a sí misma.
;;; escribir
; comparar: alfa
; Para los pares convertibles, la forma normal a la que llegan los dos
; términos, como lista.
; ? (λx.(x x) λy.y)  y  λz.z
'(λ z z)
; La identidad: (λx.(x x) λy.y) →β (λy.y λy.y) →β λy.y.
; ? (λx.λy.x a)  y  λz.a
'(λ z a)
; λy.a y λz.a son el mismo término.
; ? (λx.λy.(x y) y)  y  λz.(y z)
'(λ z (y z))
; La función que aplica la y libre a su argumento.
