; fuentes: MK-INF-1..18, FRBA08-G4-1.1/1.3
; Ocho funciones más, de menor a mayor dificultad. Para cada una: predecir
; el valor de una llamada y escribir su firma como dato; para seis de ellas,
; elegir además su nombre en el menú. sin-los-que-cumplen ya tiene nombre:
; enigma-5 la usa.
;;; contexto
(define enigma-1
  (lambda (f x) (f x)))
(define enigma-2
  (lambda (p x y) (or (p x) (p y))))
(define enigma-3
  (lambda (p f g x) (if (p x) (f x) (g x))))
(define (enigma-4 p l)
  (if (p (car l))
      (car l)
      (enigma-4 p (cdr l))))
(define (sin-los-que-cumplen p l)
  (cond ((null? l) '())
        ((p (car l)) (sin-los-que-cumplen p (cdr l)))
        (else (cons (car l) (sin-los-que-cumplen p (cdr l))))))
(define enigma-5
  (lambda (p q l) (sin-los-que-cumplen p (sin-los-que-cumplen q l))))
(define enigma-6
  (lambda (f g h) (lambda (x) (f (g (h x))))))
(define enigma-7
  (lambda (p f m)
    (cons (f (car p) (car m))
          (f (cdr p) (cdr m)))))
(define punto
  (lambda (f) (lambda (g) (lambda (x) (f (g x))))))
(define enigma-8
  ((punto punto) punto))
;;; predecir
(enigma-1 abs -7)                              ; ⇒ 7
; Aplica su primer argumento al segundo: (abs -7).
(enigma-2 odd? 4 9)                            ; ⇒ #t
; (odd? 4) es falso, pero (odd? 9) es verdadero, y or necesita uno solo.
(enigma-3 odd? (lambda (n) (+ n 1)) (lambda (n) n) 7)  ; ⇒ 8
; 7 es impar, así que se le aplica la segunda función, que suma 1: lleva los impares al par siguiente.
(enigma-4 negative? '(4 0 -3 8 -1))            ; ⇒ -3
; Recorre la lista hasta el primer elemento que cumple negative?, y lo devuelve.
(enigma-4 negative? '(4 0 8))                  ; ⇒ error
; Ninguno cumple: la lista se acaba y la llamada siguiente pide el car de '().
(enigma-5 even? negative? '(3 -4 8 -1 5 6))    ; ⇒ (3 5)
; Primero quita los negativos, (3 8 5 6), y después los pares: quedan los que no cumplen ninguno de los dos.
((enigma-6 car cdr cdr) '(sol luna mar))       ; ⇒ mar
; De derecha a izquierda: cdr, cdr y car, es decir, (car (cdr (cdr '(sol luna mar)))).
(enigma-7 (cons 2 3) * (cons 10 100))          ; ⇒ (20 . 300)
; Combina con * las primeras componentes de los dos pares, 2 y 10, y las segundas, 3 y 100.
((((enigma-8 (lambda (n) (* n 10))) (lambda (x) (lambda (y) (+ x y)))) 3) 4)  ; ⇒ 70
; enigma-8 recibe f, después g, después x y después y, y vale (f ((g x) y)): 10 veces 3 + 4.
;;; clasificar
; Para seis de las funciones, el nombre que dice lo que devuelven.
; opciones: aplicacion, alguno-cumple?, aplicacion-condicional, primero-que-cumple, sin-los-que-cumplen, componer, componer-tres, par-combinado, todos-cumplen?
"enigma-1"                               ; ⇒ aplicacion
; Devuelve la aplicación de f a x. Es lo que hace cualquier combinación de Scheme, escrito como función.
"enigma-2"                               ; ⇒ alguno-cumple?
; Es verdadero cuando p vale verdadero para x o para y.
"enigma-3"                               ; ⇒ aplicacion-condicional
; Aplica f o g a x, según lo que responda p.
"enigma-4"                               ; ⇒ primero-que-cumple
; El primer elemento de la lista que cumple p.
"enigma-6"                               ; ⇒ componer-tres
; La composición de tres funciones: h primero, después g, después f.
"enigma-7"                               ; ⇒ par-combinado
; Un par cuyas componentes son las de p y las de m, combinadas por f de a una.
;;; escribir
; ? La firma de enigma-1, como dato.
'(((a -> b) a) -> b)
; f va de a en b, x tiene que ser de tipo a para que f lo reciba, y sale lo que devuelve f.
; ? La firma de enigma-2.
'(((a -> booleano) a a) -> booleano)
; p es un predicado sobre un tipo a; x e y tienen que ser de ese tipo, porque p los recibe a los dos.
; ? La firma de enigma-3.
'(((a -> booleano) (a -> b) (a -> b) a) -> b)
; p, f y g reciben el mismo x, así que las tres empiezan en a. f y g tienen que devolver el mismo tipo, b, porque cualquiera de las dos da el resultado.
; ? La firma de enigma-4.
'(((a -> booleano) (lista-de a)) -> a)
; Los elementos de la lista son de tipo a, porque p los recibe, y sale uno de ellos.
; ? La firma de sin-los-que-cumplen.
'(((a -> booleano) (lista-de a)) -> (lista-de a))
; Como enigma-4, pero sale una lista del mismo tipo que la que entró.
; ? La firma de enigma-5.
'(((a -> booleano) (a -> booleano) (lista-de a)) -> (lista-de a))
; Los dos predicados reciben los elementos de la misma lista, así que los dos van de a en booleano.
; ? La firma de enigma-6.
'(((a -> b) (c -> a) (d -> c)) -> (d -> b))
; Cada función tiene que entregar lo que recibe la de su izquierda: h va de d en c, g de c en a y f de a en b. La composición va de d en b.
; ? La firma de enigma-7.
'(((par-de a a) ((a b) -> c) (par-de b b)) -> (par-de c c))
; Las dos componentes de p son primeros argumentos de f, así que son del mismo tipo, a; las de m, segundos, de tipo b. Las dos del resultado son valores de f, de tipo c.
; ? Desafío: la firma de enigma-8.
'((a -> b) -> ((c -> (d -> a)) -> (c -> (d -> b))))
; enigma-8 vale lo mismo que (lambda (f) (lambda (g) (lambda (x) (lambda (y) (f ((g x) y)))))). g recibe x y devuelve una función que recibe y; lo que sale de ella es lo que recibe f.
