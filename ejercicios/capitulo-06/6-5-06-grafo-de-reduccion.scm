; fuentes: BB-ej-4.2, BB-ej-4.10
;;; escribir
; comparar: alfa
; El término T0 = ((λx.x λy.(y b)) (λz.z a)). Los sucesores de un nodo son
; los términos que da un paso β desde él, uno por redex: escribirlos en una
; lista, en el orden de sus redex de izquierda a derecha, aunque haya uno
; solo.
; ? Los sucesores de T0
'(((λ y (y b)) ((λ z z) a)) (((λ x x) (λ y (y b))) a))
; T0 tiene dos redex, uno al lado del otro: (λx.x λy.(y b)) a la izquierda y (λz.z a) a la derecha. El término entero no es un redex, porque su operador es una aplicación.
; ? Los sucesores de T1 = (λy.(y b) (λz.z a))
'((((λ z z) a) b) ((λ y (y b)) a))
; Dos redex: el término entero, cuya λ es la de más a la izquierda, y su operando.
; ? Los sucesores de T2 = ((λx.x λy.(y b)) a)
'(((λ y (y b)) a))
; Un solo redex, el operador: la lista tiene un solo término.
; ? Los sucesores de ((λz.z a) b)
'((a b))
; Solo el operador es un redex; el paso da la forma normal.
; ? Los sucesores de (a b)
'()
; La forma normal no tiene sucesores: la lista vacía.
;;; clasificar
; Las flechas del grafo de T0. ¿Qué estrategia da cada paso?
; opciones: solo el orden normal, solo el orden aplicativo, los dos, ninguna
"T0 → (λy.(y b) (λz.z a))"             ; ⇒ los dos
; El redex de la izquierda es a la vez el de más afuera y uno de los de más adentro.
"T0 → ((λx.x λy.(y b)) a)"             ; ⇒ ninguna
; Reducir primero el redex de la derecha es un camino del grafo, pero ninguna de las dos estrategias lo elige: las dos empiezan por la izquierda.
"(λy.(y b) (λz.z a)) → ((λz.z a) b)"   ; ⇒ solo el orden normal
; Reduce el término entero, el redex de más afuera.
"(λy.(y b) (λz.z a)) → (λy.(y b) a)"   ; ⇒ solo el orden aplicativo
; Reduce el operando, que no contiene a ningún otro redex.
"(λy.(y b) a) → (a b)"                 ; ⇒ los dos
; Hay un solo redex.
;;; clasificar
; Preguntas sobre el grafo de T0 y sobre el de U = (λx.a Ω), con
; Ω = (λx.(x x) λx.(x x)).
; opciones: sí, no
"¿Tiene el grafo de T0 algún camino infinito?"               ; ⇒ no
; El grafo tiene seis nodos y ninguna flecha vuelve a un nodo ya visitado: todos los caminos tienen tres pasos y terminan en (a b).
"¿Tiene T0 más de una forma normal?"                         ; ⇒ no
; Una sola, (a b), como asegura el teorema de Church-Rosser.
"¿Tiene el grafo de U algún camino infinito?"                ; ⇒ sí
; Reducir Ω da U otra vez: la flecha vuelve al mismo nodo, y el camino que la sigue para siempre es infinito.
"¿Tiene U forma normal?"                                     ; ⇒ sí
; a, a un paso, por el redex de afuera.
"¿Recorre el orden aplicativo, en el grafo de U, un camino que termina?" ; ⇒ no
; Reduce siempre Ω, el redex de más adentro, y da vueltas por la flecha que vuelve a U.
;;; clasificar
; ¿Qué forma tiene el grafo de cada término?
; opciones: un solo camino, un rombo, un lazo, un lazo y una salida
"(λx.(x a) λy.y)"               ; ⇒ un solo camino
; Un redex por vez: (λx.(x a) λy.y) → (λy.y a) → a.
"(λx.(x b) (λy.y a))"           ; ⇒ un rombo
; Dos redex: reducir el de afuera da ((λy.y a) b), y el de adentro, (λx.(x b) a). Los dos dan (a b) en un paso más.
"(λx.(x x) λx.(x x))"           ; ⇒ un lazo
; Ω tiene un solo nodo, con una flecha a sí mismo.
"(λx.a (λx.(x x) λx.(x x)))"    ; ⇒ un lazo y una salida
; U: una flecha vuelve al mismo nodo (reducir Ω) y otra sale hacia a (reducir el término entero).
