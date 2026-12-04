; fuentes: EF-inferencia, DP-ej-mejor-coincidencia
; Seis funciones sin nombre, ligadas a misterio-1 ... misterio-6. Para cada
; una: predecir el valor de una llamada, elegir en el menú el nombre que
; dice lo que devuelve, y escribir su firma como dato.
;;; contexto
(define misterio-1
  (lambda (p) (car p)))
(define misterio-2
  (lambda (p) (cdr p)))
(define misterio-3
  (lambda (x) (lambda (y) x)))
(define misterio-4
  (lambda (f) (lambda (x y) (f y x))))
(define misterio-5
  (lambda (f g) (lambda (x) (f (g x)))))
(define misterio-6
  (lambda (f) (lambda (x) (lambda (y) (f x y)))))
;;; predecir
(misterio-1 (cons 'mate 3))                    ; ⇒ mate
; Un par entra, y sale su car.
(misterio-2 (cons 'mate 3))                    ; ⇒ 3
; Un par entra, y sale su cdr.
(misterio-3 7)                                 ; ⇒ procedimiento
; misterio-3 recibe x y devuelve un lambda: un procedimiento que todavía espera su argumento.
((misterio-3 7) 'sol)                          ; ⇒ 7
; El procedimiento que devolvió (misterio-3 7) ignora su argumento y vale siempre 7.
((misterio-4 -) 2 10)                          ; ⇒ 8
; El procedimiento que devuelve misterio-4 aplica - con los argumentos al revés: (- 10 2).
((misterio-5 car cdr) '(sol luna mar))         ; ⇒ luna
; Primero se aplica g, que es cdr, y después f, que es car: (car (cdr '(sol luna mar))).
(((misterio-6 -) 10) 3)                        ; ⇒ 7
; misterio-6 recibe -, que pide dos argumentos, y devuelve una función que los recibe de a uno: (- 10 3).
;;; clasificar
; Para cada función, el nombre que dice lo que devuelve.
; opciones: primero, segundo, constante, intercambiada, componer, currificada, identidad, aplicacion
"misterio-1"                             ; ⇒ primero
; Devuelve la primera componente del par. Es car con otro nombre.
"misterio-2"                             ; ⇒ segundo
; Devuelve la segunda componente del par, el cdr.
"misterio-3"                             ; ⇒ constante
; (misterio-3 7) es la función constante 7: vale 7 para cualquier argumento.
"misterio-4"                             ; ⇒ intercambiada
; Devuelve la misma función con los dos argumentos intercambiados.
"misterio-5"                             ; ⇒ componer
; Es la composición de f y g. Las funciones conocidas llevan la traducción de su nombre en inglés, compose.
"misterio-6"                             ; ⇒ currificada
; Devuelve la misma función, pero con los argumentos de a uno: la versión currificada de f.
;;; escribir
; ? La firma de misterio-1, como dato. Un par con componentes de tipos
;   a y b se escribe (par-de a b).
'((par-de a b) -> a)
; El par puede tener cualquier cosa en cada componente: dos variables de tipo, a y b, porque pueden ser distintas. Sale la primera, de tipo a.
; ? La firma de misterio-2.
'((par-de a b) -> b)
; Ahora sale la segunda componente, de tipo b.
; ? La firma de misterio-3.
'(a -> (b -> a))
; Entra x, de un tipo a, y sale una función. Esa función recibe algo de cualquier tipo, b, y devuelve x, de tipo a.
; ? La firma de misterio-4.
'(((a b) -> c) -> ((b a) -> c))
; f recibe dos argumentos, de tipos a y b, y devuelve un c. La función que sale los recibe en el otro orden: primero el b, después el a.
; ? La firma de misterio-5.
'(((a -> b) (c -> a)) -> (c -> b))
; f va de a en b. g tiene que entregar lo que f recibe, así que va de un tipo nuevo, c, en a. La composición recibe lo que recibe g y devuelve lo que devuelve f.
; ? La firma de misterio-6.
'(((a b) -> c) -> (a -> (b -> c)))
; f recibe a y b juntos. La función que sale recibe el a, y devuelve otra que recibe el b y devuelve el c.
