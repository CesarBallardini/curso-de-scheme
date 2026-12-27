; fuentes: ML-6.104, ML-6.106
; Leyes de las funciones constantes. En las afirmaciones, k, a y b son
; valores cualesquiera, f es una función de un argumento cualquiera, y
; l, una lista cualquiera. «Dan lo mismo en cada x» quiere decir que,
; aplicadas al mismo x, las dos dan el mismo valor, o las dos dan error.
;;; contexto
; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

; componer, de la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; elevada, del ejercicio 5-5-16.
; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

(define numeros '(4 9 2))
;;; predecir
((constante 7) '())                            ; ⇒ 7
; La función constante no mira su argumento: la lista vacía sirve igual que cualquier otro valor.
((componer (constante 7) car) '())             ; ⇒ error
; componer aplica primero car a la lista vacía, y eso da error antes de llegar a la constante. Del lado izquierdo de la ley de ML-6.104 hay un error donde el derecho da 7.
((constante 7) (car '()))                      ; ⇒ error
; Orden aplicativo: el argumento se evalúa antes de llamar a la función, aunque la función no lo vaya a mirar.
((componer car (constante '(1 2))) 'cualquiera) ; ⇒ 1
; car recibe siempre (1 2): la composición es la constante 1, (constante (car '(1 2))).
((componer (constante 'a) (constante 'b)) 5)   ; ⇒ a
; La constante de afuera tapa a la de adentro.
;;; clasificar
; ¿Vale siempre, a veces o nunca?
; opciones: siempre, a veces, nunca
"(componer (constante k) f) y (constante k) dan lo mismo en cada x." ; ⇒ a veces
; Valen lo mismo donde f tiene valor: allí las dos dan k. Donde f da error, como car en '(), el lado izquierdo da error y el derecho da k. El dominio de la izquierda es el de f; el de la derecha, todo.
"(componer f (constante k)) y (constante (f k)) dan lo mismo en cada x, si (f k) tiene valor." ; ⇒ siempre
; La función de adentro da siempre k, así que f recibe siempre k, y el resultado es siempre (f k): una constante. Si (f k) diera error, la derecha ni siquiera se podría armar.
"(componer identidad f) y f dan lo mismo en cada x." ; ⇒ siempre
; identidad devuelve lo que recibe: (identidad (f x)) es (f x), con valor o con error. Lo mismo pasa con (componer f identidad): identidad es el neutro de componer.
"(componer (constante k) identidad) y (constante k) dan lo mismo en cada x." ; ⇒ siempre
; Es la ley de ML-6.104 con f igual a identidad, que tiene valor en todo x.
"(componer (constante a) (constante b)) y (constante a) dan lo mismo en cada x." ; ⇒ siempre
; La de adentro da b, y la de afuera no lo mira: da a.
"(componer (constante a) (constante b)) y (constante b) dan lo mismo en cada x." ; ⇒ a veces
; Solo cuando a y b son iguales.
"(constante k) e identidad dan lo mismo en cada x." ; ⇒ nunca
; Para ningún k: las dos coinciden solo en x igual a k, y para dar lo mismo en cada x tendrían que coincidir en todos los argumentos.
"((constante 7) x) da 7, sea cual sea la expresión x." ; ⇒ a veces
; Si la expresión x da error o no termina, la llamada también: el argumento se evalúa antes de llamar a la función.
"(map (constante 0) l) tiene el mismo largo que l." ; ⇒ siempre
; map da un valor por elemento, y aquí todos son 0.
"(filtrar (constante #f) l) tiene algún elemento." ; ⇒ nunca
; El predicado dice que no a todos: queda la lista vacía.
"((componer (constante k) f) x) da k en un x donde f da error." ; ⇒ nunca
; Para llegar a la constante hay que calcular (f x) primero.
;;; escribir
; Cada pedido, con elevada y alguna función constante, aplicado a la
; lista numeros.
; ? El primero más uno: la función que en una lista da su primer elemento más 1, con (elevada +), car y una función constante.
(((elevada +) car (constante 1)) numeros)
; La función que se pide en x vale (+ (car x) ((constante 1) x)), es decir, (+ (car x) 1): el 1 se eleva a la función constante 1. Es como leer «car + 1» con el + entre funciones.
; ? El largo más diez: la función que en una lista da su largo más 10, con (elevada +), length y una función constante.
(((elevada +) length (constante 10)) numeros)
; length y la constante 10 reciben la misma lista; + junta sus valores: 3 + 10.
; ? La lista con un 0 adelante: la función que en una lista da la lista con un 0 delante, con (elevada cons), una función constante e identidad.
(((elevada cons) (constante 0) identidad) numeros)
; En x vale (cons 0 x): la constante da el car, y la identidad deja la lista como está para el cdr. Es la sección izquierda de cons con el 0.
