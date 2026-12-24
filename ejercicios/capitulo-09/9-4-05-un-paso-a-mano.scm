; fuentes: —
;;; escribir
; comparar: alfa
; A. El término que queda después de un paso en orden normal, como lista.
; ? (λx.(x x) (λy.y a))
'(((λ y y) a) ((λ y y) a))
; El término entero es el redex de más afuera: el argumento se copia sin reducir, dos veces.
; ? ((λx.x λy.y) (λz.z w))
'((λ y y) ((λ z z) w))
; El término entero no es un redex: su operador es una aplicación. El primero en preorden es el operador, y da λy.y.
; ? λx.(x (λy.y x))
'(λ x (x x))
; El único redex está bajo la λ, y el orden normal entra en ella: (λy.y x) da x.
; ? (λx.(λy.y x) (λz.z a))
'((λ y y) ((λ z z) a))
; De los tres redex, el término entero es el de más afuera: [(λz.z a)/x](λy.y x).
; ? (λx.(x x) λx.(x x))
'((λ x (x x)) (λ x (x x)))
; Ω: el paso da otra vez Ω.
; ? (λx.a (λx.(x x) λx.(x x)))
'a
; La función constante se reduce primero y su argumento, Ω, desaparece.
; ? ((λf.λx.(x f) x) λu.(u u))
'((λ x1 (x1 x)) (λ u (u u)))
; El redex es el operador: [x/f]λx.(x f) renombra x, que está libre en el argumento. sustituido elige x1, y cualquier otro nombre que no sea x ni f da lo mismo salvo renombre.
; ? (λx.(x (λy.y b)) λz.z)
'((λ z z) ((λ y y) b))
; El término entero: λz.z entra en lugar de x, y el redex de adentro queda sin reducir.
;;; escribir
; comparar: alfa
; B. El término que queda después de un paso en orden aplicativo.
; ? (λx.(x x) (λy.y a))
'((λ x (x x)) a)
; El operador λx.(x x) no tiene redex; el operando sí, y se reduce antes de entrar: a.
; ? ((λx.x λy.y) (λz.z w))
'((λ y y) ((λ z z) w))
; El de más adentro a la izquierda es el operador, (λx.x λy.y), que no tiene otro adentro: el mismo paso que el orden normal.
; ? λx.(x (λy.y x))
'(λ x (x x))
; Hay un solo redex: los dos órdenes lo eligen.
; ? (λx.(λy.y x) (λz.z a))
'((λ x x) ((λ z z) a))
; El operador tiene un redex en su cuerpo, (λy.y x), y va antes que el operando: queda λx.x.
; ? (λx.(x x) λx.(x x))
'((λ x (x x)) (λ x (x x)))
; Ω tiene un solo redex: el paso es el mismo en los dos órdenes.
; ? (λx.a (λx.(x x) λx.(x x)))
'((λ x a) ((λ x (x x)) (λ x (x x))))
; El operando, Ω, va antes, y su paso da Ω: el término no cambia. Repetido, no termina nunca.
; ? ((λf.λx.(x f) x) λu.(u u))
'((λ x1 (x1 x)) (λ u (u u)))
; El operador es un redex sin otro adentro: el mismo paso que en orden normal, con el mismo renombre.
; ? (λx.(x (λy.y b)) λz.z)
'((λ x (x b)) (λ z z))
; El operador tiene un redex en su cuerpo, (λy.y b), y se reduce antes de aplicar: λx.(x b).
