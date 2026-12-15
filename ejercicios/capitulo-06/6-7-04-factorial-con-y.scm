; fuentes: ML-8.26, L26-ej11, ROJ-4-suma-hasta-n, PLLC-4.12, MIC-4.1, MIC-4.2
;;; escribir
; comparar: alfa
; F es λf.λn.(si (= n 0) 1 (* n (f (- n 1)))), y Y es
; λf.(λx.(f (x x)) λx.(f (x x))). Los términos se escriben enteros, sin
; las letras F, A ni Y; si es una variable libre y los números son
; constantes.
; ? El término que queda después del primer paso β de (Y F): una autoaplicación (A A).
'((λ x ((λ f (λ n (si (= n 0) 1 (* n (f (- n 1)))))) (x x))) (λ x ((λ f (λ n (si (= n 0) 1 (* n (f (- n 1)))))) (x x))))
; F entra en lugar de f en el cuerpo de Y, en sus dos copias. Con A = λx.(F (x x)), el término es (A A).
; ? El término que queda después del segundo paso, (F (A A)): F aplicado a la misma autoaplicación.
'((λ f (λ n (si (= n 0) 1 (* n (f (- n 1)))))) ((λ x ((λ f (λ n (si (= n 0) 1 (* n (f (- n 1)))))) (x x))) (λ x ((λ f (λ n (si (= n 0) 1 (* n (f (- n 1)))))) (x x)))))
; El redex de (A A) es el término entero: la A de la derecha entra en lugar de x en (F (x x)). El argumento de F es otra vez (A A), sin calcular.
;;; clasificar
; La reducción de ((Y F) 3) en orden normal, con A = λx.(F (x x)) y la
; aritmética y si hechos a mano cuando el redex de afuera es una cuenta.
; Elegir el término que queda en cada momento.
; opciones: A, B, C, D
"Después de dos pasos β — A: ((A A) 3) · B: ((F (A A)) 3) · C: (F ((A A) 3)) · D: ((F F) 3)" ; ⇒ B
; El primer paso da ((A A) 3), y el segundo, ((F (A A)) 3). C aplica F al resultado, y no a la recursión: F recibe la función, no el número.
"Después de dos pasos β más — A: (si (= 3 0) 1 (* 3 ((A A) (- 3 1)))) · B: (si (= 3 0) 1 (* 3 (F (- 3 1)))) · C: (* 3 ((A A) 2)) · D: ((A A) (- 3 1))" ; ⇒ A
; (F (A A)) pone (A A) en lugar de f, y después el 3 entra en lugar de n. C ya hizo la aritmética y eligió la rama, que no son pasos β.
"Con la aritmética y si hechos, antes de la siguiente vuelta — A: (* 3 ((A A) 2)) · B: (* 3 2) · C: ((A A) 2) · D: (* 3 (F 2))" ; ⇒ A
; (= 3 0) es falso, y si elige la segunda rama; (- 3 1) es 2. La multiplicación espera el resultado de la llamada recursiva, ((A A) 2).
"Cuando la recursión llega a 0 — A: (* 3 (* 2 (* 1 ((A A) 0)))) · B: (* 3 (* 2 (* 1 0))) · C: ((A A) 0) · D: (* 3 (* 2 1))" ; ⇒ A
; Cada vuelta deja una multiplicación pendiente. ((A A) 0) da (F (A A)) aplicado a 0, y si elige el 1 sin tocar la rama recursiva: el orden normal no la calcula.
"El resultado final — A: 6 · B: 0 · C: no termina · D: 3" ; ⇒ A
; (* 3 (* 2 (* 1 1))) = 6. En orden aplicativo, en cambio, la reducción no terminaría: el argumento (A A) se calcularía antes de entrar en F, una y otra vez.
;;; clasificar
; Decidir si cada frase es verdadera o falsa, para cualquier término F.
; opciones: verdadera, falsa
"(Y F) = (F (Y F))"                                            ; ⇒ verdadera
; Los dos términos se reducen a (F (A A)): son iguales en el sentido de la sección 6.5. Es la identidad del punto fijo.
"(Y F) se reduce en un paso β a (F (Y F))"                     ; ⇒ falsa
; Un paso da (A A), y dos dan (F (A A)). (Y F) no aparece en ninguno: la igualdad es por una reducción común, no una reducción de uno al otro. Θ, el combinador de Turing, sí se reduce a (F (Θ F)).
"(Y F) = (F (F (Y F)))"                                        ; ⇒ verdadera
; Se aplica la identidad dos veces: (Y F) = (F (Y F)), y adentro (Y F) = (F (Y F)) otra vez.
"(Y F) tiene forma normal cuando F es el funcional del factorial" ; ⇒ falsa
; En orden normal, (Y F) da (F (A A)), después λn.(si … ((A A) (- n 1)) …), y el redex (A A) adentro de la abstracción se sigue desenrollando para siempre. ((Y F) 3) sí llega a 6: el 3 hace que si descarte la rama recursiva a tiempo.
"(Y K) = (K (Y K)), con K = λx.λy.x"                          ; ⇒ verdadera
; La identidad vale para cualquier término, también para K: (Y K) es un término que, aplicado a cualquier cosa, devuelve (Y K).
"En orden aplicativo, ((Y F) 3) da 6"                          ; ⇒ falsa
; El orden aplicativo reduce el argumento (A A) antes de aplicar F, y (A A) da (F (A A)), con el mismo argumento: no termina. Por eso Scheme usa Z.
