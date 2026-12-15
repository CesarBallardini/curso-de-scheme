; fuentes: FRSF-guia1-ej4, ML-8.7, TFP-regla-2, BB-ej-2.6, PLLC-1.4
;;; clasificar
; ¿Está cada término en forma normal?
; opciones: en forma normal, no
"(x λy.(y y))"                  ; ⇒ en forma normal
; El operador es una variable, no una abstracción: la aplicación no es un redex. Adentro de λy.(y y) tampoco hay ninguno: (y y) aplica una variable.
"(λx.(x a) b)"                  ; ⇒ no
; Es un redex: una abstracción aplicada a un argumento. Un paso β da (b a).
"λx.(f (λy.y x))"               ; ⇒ no
; El redex está adentro del cuerpo de la abstracción: (λy.y x). Una forma normal no tiene ningún redex, en ningún lugar, tampoco bajo una λ.
"((f λx.x) b)"                  ; ⇒ en forma normal
; Hay dos aplicaciones, y ninguna tiene una abstracción como operador: la de afuera aplica (f λx.x), y la de adentro aplica f.
"(a (b (λz.z c)))"              ; ⇒ no
; El redex (λz.z c) está en el fondo del término.
"λf.λx.(f (f x))"               ; ⇒ en forma normal
; Las dos aplicaciones tienen a f como operador.
"((λx.x λy.y) z)"               ; ⇒ no
; La aplicación de afuera no es un redex, porque su operador es una aplicación; pero ese operador, (λx.x λy.y), sí lo es.
"(z λu.(u λv.v))"               ; ⇒ en forma normal
; Hay abstracciones, pero ninguna es el operador de una aplicación: λu.(u λv.v) es el operando de z, y λv.v el de u.
;;; clasificar
; ¿Cuántos redex tiene cada término?
; opciones: 0, 1, 2, 3
"(λx.(λy.(x y) a) b)"           ; ⇒ 2
; El término entero, cuyo operador es λx.(λy.(x y) a), y adentro del cuerpo, (λy.(x y) a).
"((λx.x λy.y) (λz.z w))"        ; ⇒ 2
; (λx.x λy.y) y (λz.z w). El término entero no es un redex: su operador es una aplicación.
"λx.(x (λy.y x))"               ; ⇒ 1
; Solo (λy.y x). La abstracción de afuera no está aplicada a nada.
"(f (g h))"                     ; ⇒ 0
; Ninguna abstracción: está en forma normal.
"(λx.(x x) (λy.y a))"           ; ⇒ 2
; El término entero y su operando, (λy.y a).
"(λx.(λy.y x) (λz.z a))"        ; ⇒ 3
; El término entero, (λy.y x) en el cuerpo del operador, y (λz.z a) en el operando.
;;; escribir
; comparar: alfa
; El redex de más afuera a la izquierda de cada término, como lista. Es el
; que reduce el orden normal.
; ? (λx.(λy.(x y) a) b)
'((λ x ((λ y (x y)) a)) b)
; El término entero: su λ es la primera de la izquierda, y contiene al otro redex.
; ? ((λx.x λy.y) (λz.z w))
'((λ x x) (λ y y))
; El operador. Los dos redex están uno al lado del otro, y ninguno contiene al otro: se elige el de la izquierda.
; ? λx.(x (λy.y x))
'((λ y y) x)
; El único que hay. No cambia nada que esté adentro de una abstracción.
; ? (λx.(x x) (λy.y a))
'((λ x (x x)) ((λ y y) a))
; El término entero, que contiene al otro.
; ? (λx.(λy.y x) (λz.z a))
'((λ x ((λ y y) x)) ((λ z z) a))
; El término entero. De los otros dos, el de más adentro a la izquierda, (λy.y x), es el que elige el orden aplicativo.
