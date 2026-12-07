; fuentes: ML-6.19
;;; contexto
; firma: numero -> numero
(define (sucesor n)
  (+ n 1))

; firma: numero -> numero
(define (doble n)
  (* 2 n))

; firma: numero -> numero
(define (cuadrado n)
  (* n n))

; currificar, del ejemplo 5-3-currificar.
; firma: (a b -> c) -> (a -> (b -> c))
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

(define intervalo '(0 1 2 3))
(define listas '((1 2) (3) ()))
;;; predecir
(map map (list sucesor doble) '((1 2) (3 4)))  ; ⇒ ((2 3) (6 8))
; El map de afuera recibe dos listas, y en cada paso le pasa a map un elemento de cada una: primero (map sucesor '(1 2)), después (map doble '(3 4)).
(map map (list cuadrado -) '((1 2 3) (4 5)))   ; ⇒ ((1 4 9) (-4 -5))
; Cada función se aplica a todos los números de su lista: las listas de adentro pueden tener largos distintos.
(map map (list car cdr) '(((a b) (c d)) ((e f) (g))))
                                               ; ⇒ ((a c) ((f) ()))
; (map car '((a b) (c d))) da los primeros, (a c); (map cdr '((e f) (g))) da los restos, ((f) ()).
(map map (list sucesor doble) '(1 2))          ; ⇒ error
; El segundo paso de afuera es (map sucesor 1): el segundo argumento de map tiene que ser una lista.
(map map (list sucesor doble))                 ; ⇒ error
; Con una sola lista, el map de afuera llama a (map sucesor), sin ninguna lista: map necesita al menos una.
((currificar map) sucesor)                     ; ⇒ procedimiento
; Es (lambda (y) (map sucesor y)): la función que aplica sucesor a cada elemento de una lista.
(((currificar map) sucesor) '(1 2 3))          ; ⇒ (2 3 4)
; La función de la fila anterior, aplicada a una lista.
(map ((currificar map) doble) '((1 2) () (3))) ; ⇒ ((2 4) () (6))
; ((currificar map) doble) recibe una lista y la duplica: map la aplica a cada lista de la lista de listas.
(length (map (currificar map) (list sucesor doble cuadrado)))
                                               ; ⇒ 3
; map aplica (currificar map) a cada función y da una lista de tres funciones, cada una esperando su lista.
(map (lambda (m) (m '(0 1 2))) (map (currificar map) (list sucesor cuadrado -)))
                                               ; ⇒ ((1 2 3) (0 1 4) (0 -1 -2))
; Las tres funciones de la lista, aplicadas a la misma lista: una fila por función.
;;; escribir
; Las firmas, como listas citadas, con las variables de tipo a, b, c en
; el orden en que aparecen; una lista de listas de a es
; (lista-de (lista-de a)).
; ? La firma de map con una sola lista.
'((a -> b) (lista-de a) -> (lista-de b))
; La de mapeo de la sección 5.1.
; ? La firma de (currificar map), con map de una sola lista.
'((a -> b) -> ((lista-de a) -> (lista-de b)))
; currificar cambia (t u -> v) por (t -> (u -> v)), con t igual a (a -> b), u igual a (lista-de a) y v igual a (lista-de b).
; ? La firma de (lambda (fs ls) (map map fs ls)).
'((lista-de (a -> b)) (lista-de (lista-de a)) -> (lista-de (lista-de b)))
; fs es una lista de funciones, ls una lista de listas, y cada función se aplica a cada elemento de su lista: el resultado es otra lista de listas.
; ? La tabla de valores de la identidad, de sucesor y de cuadrado en cada
;   número de intervalo, una fila por función, con (currificar map).
(map (lambda (m) (m intervalo)) (map (currificar map) (list (lambda (x) x) sucesor cuadrado)))
; La identidad se escribe (lambda (x) x). El map de adentro da tres funciones de listas; el de afuera aplica cada una a intervalo: ((0 1 2 3) (1 2 3 4) (0 1 4 9)).
; ? La misma tabla con map map: una copia de intervalo por función.
(map map (list (lambda (x) x) sucesor cuadrado) (list intervalo intervalo intervalo))
; Sin currificar, map map necesita una lista para cada función, aunque sean la misma.
; ? Cada lista de listas, con cada número duplicado, sin escribir ninguna
;   lambda.
(map ((currificar map) doble) listas)
; ((currificar map) doble) es la función que duplica cada número de una lista: ((2 4) (6) ()).
