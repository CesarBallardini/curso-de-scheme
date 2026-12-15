; fuentes: ML-6.14, ML-8.18
;;; escribir
; comparar: alfa
; Una abstracción aplicada a su propia variable, (λx.M x). El término que
; da un paso β, como lista.
; ? (λx.(g (g x)) x)
'(g (g x))
; [x/x](g (g x)): cada x se reemplaza por x, y el cuerpo queda como estaba.
; ? (λy.λz.(y z) y)
'(λ z (y z))
; [y/y]λz.(y z): regla 5 (z no está libre en y), y adentro, reglas 3, 1 y 2. Otra vez el cuerpo.
; ? (λx.λx.(f x) x)
'(λ x (f x))
; [x/x]λx.(f x): regla 4, la abstracción liga la misma x. El cuerpo, sin cambios.
; ? (λu.(u u) u)
'(u u)
; [u/u](u u), por las reglas 3, 1 y 1.
; ? (λx.λy.(x y) x)
'(λ y (x y))
; [x/x]λy.(x y): regla 5, porque y no está libre en x, el término que entra.
;;; escribir
; comparar: alfa
; Un par (a, b) se escribe λs.((s a) b): la función que recibe un selector y
; se lo aplica a las dos componentes (sección 6.6). Una función de un par
; se escribe λp.(p λx.λy.M): le pasa al par un selector cuyos parámetros
; son las componentes. La forma normal de cada aplicación, como lista.
; ? (λp.(p λx.λy.(y x)) λs.((s a) b))
'(b a)
; Cuatro pasos: el par recibe el selector, ((λx.λy.(y x) a) b), y el selector sus dos componentes. Da [a/x][b/y](y x) = (b a): las componentes, intercambiadas.
; ? (λp.(p λx.λy.(x (x y))) λs.((s f) c))
'(f (f c))
; El cuerpo del selector, (x (x y)), con f en lugar de x y c en lugar de y.
; ? (λp.(p λx.λy.y) λs.((s a) b))
'b
; El selector devuelve su segundo parámetro: es la función que da la segunda componente.
