; fuentes: FRSF-mc-2, FRSF-mc-12
;;; clasificar
; En cada fila, una expresión de Scheme o un término y cuatro opciones:
; ¿cuál es su traducción exacta? Cada lambda de un parámetro corresponde a
; una λ, y cada llamada de un argumento, a una aplicación (M N).
; opciones: A, B, C, D
"(lambda (x) (f x)) — A: λx.f x · B: λx.(f x) · C: (λx.f x) · D: λ(x).(f x)" ; ⇒ B
; El cuerpo es la llamada (f x), que en el cálculo es la aplicación (f x), con sus paréntesis. A no es un término (una aplicación va siempre entre paréntesis), C es la aplicación de λx.f a x, y D no es un término (después de la λ va una variable sola).
"(lambda (x y) (y x)) — A: λx y.(y x) · B: λ(x y).(y x) · C: λx.λy.(y x) · D: (λx.λy.y x)" ; ⇒ C
; Una λ liga una sola variable: dos parámetros son dos abstracciones anidadas, la currificación. A y B no son términos, y D es una aplicación de λx.λy.y a x.
"(f a b) — A: (f a b) · B: (f (a b)) · C: ((f a) b) · D: λf.(a b)" ; ⇒ C
; Una aplicación tiene dos términos: f se aplica a a, y lo que da se aplica a b. A no es un término, y B es otro término, el de f aplicada a (a b).
"(let ((x a)) (g x)) — A: λx.(g x) · B: (λx.(g x) a) · C: (λa.(g a) x) · D: ((λx.g x) a)" ; ⇒ B
; Un let es una abstracción aplicada: el nombre es el parámetro, el cuerpo es el cuerpo, y la expresión del nombre es el operando. A es solo la abstracción, sin el argumento; C cambia el papel de x y a, y D no es un término (g x va sin paréntesis).
"(lambda (x) ((g x) y)) — A: λx.(g x y) · B: λx.((g x) y) · C: λx.(g (x y)) · D: (λx.(g x) y)" ; ⇒ B
; La llamada de afuera aplica (g x) a y, y la de adentro aplica g a x: las dos aplicaciones se copian como están. A no es un término; C agrupa al revés, y D aplica λx.(g x) a y.
"λf.λx.(f (f x)) — A: (lambda (f x) (f (f x))) · B: (lambda (f) (lambda (x) (f (f x)))) · C: (lambda (f) (lambda (x) f (f x))) · D: (lambda (f) ((lambda (x) f) (f x)))" ; ⇒ B
; Dos λ son dos lambda de un parámetro, una dentro de la otra. A es una lambda de dos parámetros, que se llama con los dos a la vez: hace lo mismo con otro modo de llamarla, pero no es la traducción del término. C tiene un cuerpo de dos expresiones, f y (f x), que la Parte I no usa y que devuelve (f x). D aplica una abstracción.
"(λx.(x x) λy.y) — A: ((lambda (x) (x x)) (lambda (y) y)) · B: (lambda (x) (x x) (lambda (y) y)) · C: ((lambda (x) x x) (lambda (y) y)) · D: (lambda (x) ((x x) (lambda (y) y)))" ; ⇒ A
; La aplicación de una abstracción a otra es una llamada cuyo operador es una lambda. B es una lambda cuyo cuerpo tiene dos expresiones, C tiene x x sin paréntesis (dos expresiones también) y D es una sola lambda.
"(λf.(f a) (λu.u (b b))) — A: ((lambda (f) (f a)) ((lambda (u) u) (b b))) · B: ((lambda (f a) (f a)) ((lambda (u) u) (b b))) · C: ((lambda (f) (f a)) ((lambda (u) (u)) (b b))) · D: ((lambda (f) (f a)) (lambda (u) u) (b b))" ; ⇒ A
; El operando es otra aplicación, la de λu.u a (b b). B le da a la primera lambda dos parámetros; C escribe el cuerpo de la identidad como (u), que en Scheme es llamar a u sin argumentos, y D llama a la primera lambda con dos argumentos.
"Una función de dos argumentos, en el cálculo lambda — A: no se puede escribir: una λ liga una sola variable · B: se escribe λ(x y).M · C: se escribe con una abstracción cuyo cuerpo es otra abstracción, λx.λy.M · D: se escribe con la aplicación (x y)" ; ⇒ C
; Es la currificación: una función de dos argumentos es una de uno que devuelve otra función de uno. B no es un término, y D es una aplicación, no una abstracción.
;;; escribir
; comparar: alfa
; El término que corresponde a cada expresión de Scheme, como lista: (λ x M)
; para una abstracción y (M N) para una aplicación.
; ? (lambda (x) (lambda (y) (x y)))
'(λ x (λ y (x y)))
; Cada lambda de un parámetro es una λ, y la llamada (x y) es la aplicación (x y).
; ? (h a b)
'((h a) b)
; La llamada de dos argumentos son dos aplicaciones: primero h a a, y el resultado a b.
; ? (let ((y b)) (f y))
'((λ y (f y)) b)
; El let es la abstracción λy.(f y) aplicada a b.
