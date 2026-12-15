; fuentes: —
;;; contexto
(define i (lambda (x) x))
(define k (lambda (x) (lambda (y) x)))
(define s (lambda (x) (lambda (y) (lambda (z) ((x z) (y z))))))
(define c (lambda (f) (lambda (x) (lambda (y) ((f y) x)))))
(define w (lambda (f) (lambda (x) ((f x) x))))
(define omega (lambda (x) (x x)))
;;; escribir
; comparar: alfa
; La forma normal de cada término, como lista, con I = λx.x,
; K = λx.λy.x, S = λx.λy.λz.((x z) (y z)), B = λf.λg.λx.(f (g x)),
; C = λf.λx.λy.((f y) x), W = λf.λx.((f x) x) y ω = λx.(x x). Las demás
; letras minúsculas son variables libres.
; ? (((S K) K) x)
'x
; S reparte x: ((K x) (K x)). El primer K se queda con x y descarta el segundo (K x) sin mirarlo.
; ? ((S K) K)
'(λ z z)
; Sin el argumento, la reducción entra en el cuerpo: λz.((K z) (K z)) da λz.z. Es I, con otro nombre para su variable.
; ? (((B f) g) x)
'(f (g x))
; B aplica primero g y después f: la composición.
; ? (C K)
'(λ x (λ y y))
; λx.λy.((K y) x), y (K y) aplicado a x da y. Es FALSO: K elige el primero, y con los argumentos al revés, el segundo.
; ? (K I)
'(λ y (λ x x))
; K descarta su segundo argumento: lo que queda es λy.I. Salvo el nombre de las variables, es FALSO otra vez, y el CERO de la sección 6.6.
; ? (W K)
'(λ x x)
; λx.((K x) x): K se queda con la primera x. Duplicar el argumento de una función que descarta el segundo no cambia nada: la identidad.
; ? (ω I)
'(λ x x)
; (I I), y la identidad aplicada a sí misma da la identidad.
; ? (((S I) I) x)
'(x x)
; S reparte x: ((I x) (I x)), que da (x x). ((S I) I) es la autoaplicación ω.
; ? ((S (K S)) K)
'(λ z (λ y (λ w (z (y w)))))
; λz.(((K S) z) (K z)) da λz.(S (K z)), y S aplicado a (K z) da λy.λw.(((K z) w) (y w)), que es λy.λw.(z (y w)). Es B: la composición, escrita solo con S y K.
;;; escribir
; comparar: beta
; Un término que se comporte como el pedido, armado solo con los
; combinadores que dice cada fila, escritos enteros: vale cualquiera con
; la misma forma normal.
; ? Como I, solo con S y K.
'(((λ x (λ y (λ z ((x z) (y z))))) (λ x (λ y x))) (λ x (λ y x)))
; ((S K) K): su forma normal es λz.z. Verificar compara formas normales, así que también acepta λx.x escrito directamente: la restricción de usar solo S y K no la ve.
; ? Como ω, solo con S e I.
'(((λ x (λ y (λ z ((x z) (y z))))) (λ x x)) (λ x x))
; ((S I) I) reparte su argumento en dos copias y aplica una a la otra.
; ? Como B, solo con S y K.
'(((λ x (λ y (λ z ((x z) (y z))))) ((λ x (λ y x)) (λ x (λ y (λ z ((x z) (y z))))))) (λ x (λ y x)))
; ((S (K S)) K), de la tabla anterior.
; ? Como FALSO, solo con C y K.
'((λ f (λ x (λ y ((f y) x)))) (λ x (λ y x)))
; (C K): elige al revés que K. También vale (K I), con K e I.
; ? Como W, solo con S, K e I.
'(((λ x (λ y (λ z ((x z) (y z))))) (λ x (λ y (λ z ((x z) (y z)))))) ((λ x (λ y x)) (λ x x)))
; ((S S) (K I)): aplicado a f y x, da ((S f) ((K I) f)) x, que es ((f x) (I x)), y eso es ((f x) x).
;;; predecir
(((s k) k) 'hola)                                ; ⇒ hola
; S K K es la identidad también en Scheme.
(((c k) 'lluvia) 'sol)                           ; ⇒ sol
; C K es FALSO: se queda con el segundo.
((w (lambda (m) (lambda (n) (+ m n)))) 21)       ; ⇒ 42
; W le da el 21 dos veces a la suma currificada.
(omega i)                                        ; ⇒ procedimiento
; (i i) es i: un procedimiento.
((k 'a) (omega omega))                           ; ⇒ no-termina
; Scheme calcula el argumento antes de llamar, en orden aplicativo, y (omega omega) es Ω: K no llega a descartarlo.
((k 'a) (lambda () (omega omega)))               ; ⇒ a
; Demorado en una lambda sin parámetros, Ω ya es un valor, y K lo descarta sin llamarlo: el orden normal, imitado.
((((s (k s)) k) (lambda (n) (* n 10))) 5)        ; ⇒ procedimiento
; S (K S) K es B, y le falta un argumento: con f y 5 todavía espera el x de B f g x. 5 hace de g, y g tiene que ser una función para cuando llegue x.
(((((s (k s)) k) (lambda (n) (* n 10))) (lambda (n) (+ n 1))) 4)   ; ⇒ 50
; Con los tres argumentos, B f g 4 es f(g(4)): (4 + 1) · 10.
