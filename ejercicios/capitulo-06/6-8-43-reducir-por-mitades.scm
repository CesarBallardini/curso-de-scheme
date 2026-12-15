; fuentes: ML-6.86
; Demostrar que, si f es asociativa, para toda lista no vacía l
;   (reduccion-por-mitades f l) = ((reduccion-derecha f) l),
; y que por eso, para todas las listas no vacías a y b,
;   (reduccion-por-mitades f (concatenada a b))
;     = (f (reduccion-por-mitades f a) (reduccion-por-mitades f b)).
; Dos lemas: la reducción por la derecha distribuye sobre la
; concatenación (lema A), y los primeros k y el resto rearman la lista
; (lema B).
;;; contexto
; concatenada, de la sección 3.3.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; reduccion-derecha, del ejercicio 5-6-03.
; firma: (a a -> a) -> ((lista-no-vacia-de a) -> a)
(define (reduccion-derecha f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-derecha f) (cdr l))))))

; primeros, sin-los-primeros, partida-al-medio y reduccion-por-mitades,
; del ejercicio 5-6-34.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; firma: (a a -> a) (lista-no-vacia-de a) -> a
(define (reduccion-por-mitades f l)
  (if (null? (cdr l))
      (car l)
      (let ((mitades (partida-al-medio l)))
        (f (reduccion-por-mitades f (car mitades))
           (reduccion-por-mitades f (cdr mitades))))))

; Los testigos: f es string-append, asociativa y no conmutativa. En el
; paso del lema A, a es (cons x r); l es (concatenada (cons x r) b), y
; izq y der son sus dos mitades.
(define f string-append)
(define x "lu")
(define r '("na" "re"))
(define b '("sa" "co"))
(define l '("lu" "na" "re" "sa" "co"))
(define izq (car (partida-al-medio l)))
(define der (cdr (partida-al-medio l)))

; listas-al-azar, del ejemplo 6-8-listas, para la última tabla.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (numeros-al-azar n tope semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((sorteo (aleatorio semilla tope))
             (resto (numeros-al-azar (- n 1) tope (cdr sorteo))))
        (cons (cons (car sorteo) (car resto)) (cdr resto)))))

; firma: natural semilla -> (lista-de (lista-de natural))
(define (listas-al-azar cantidad semilla)
  (if (= cantidad 0)
      '()
      (let* ((sorteo (aleatorio semilla 8))
             (lista (numeros-al-azar (car sorteo) 100 (cdr sorteo))))
        (cons (car lista)
              (listas-al-azar (- cantidad 1) (cdr lista))))))
;;; clasificar
; Lema A, caso base: a es (list x), una lista de un elemento, y b no es
; vacía. Se demuestra
;   ((reduccion-derecha f) (concatenada (list x) b))
;     = (f ((reduccion-derecha f) (list x)) ((reduccion-derecha f) b)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de concatenada, definición de reduccion-derecha, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"((reduccion-derecha f) (concatenada (list x) b)) = ((reduccion-derecha f) (cons x b))" ; ⇒ definición de concatenada
; Dos veces: (concatenada (cons x '()) b) es (cons x (concatenada '() b)), que es (cons x b).
"((reduccion-derecha f) (cons x b)) = (f x ((reduccion-derecha f) b))"   ; ⇒ definición de reduccion-derecha
; La segunda rama del if: el cdr de (cons x b) es b, que no es vacía.
"((reduccion-derecha f) (cons x b)) = x"                                  ; ⇒ no vale
; Sería la primera rama, que solo vale cuando el cdr es vacío; aquí el cdr es b, que tiene elementos.
"(f x ((reduccion-derecha f) b)) = (f ((reduccion-derecha f) (list x)) ((reduccion-derecha f) b))" ; ⇒ definición de reduccion-derecha
; La primera rama, leída de derecha a izquierda: la reducción de una lista de un elemento es ese elemento.
;;; clasificar
; Lema A, paso: a es (cons x r), con r no vacía, y la hipótesis
; inductiva, para r, es
;   ((reduccion-derecha f) (concatenada r b))
;     = (f ((reduccion-derecha f) r) ((reduccion-derecha f) b)).
; «propiedad ya probada» incluye la asociatividad de f, que el
; enunciado supone. Elegir lo que justifica cada igualdad, o «no vale».
; opciones: definición de concatenada, definición de reduccion-derecha, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"((reduccion-derecha f) (concatenada (cons x r) b)) = ((reduccion-derecha f) (cons x (concatenada r b)))" ; ⇒ definición de concatenada
; La segunda rama del if de concatenada.
"((reduccion-derecha f) (cons x (concatenada r b))) = (f x ((reduccion-derecha f) (concatenada r b)))" ; ⇒ definición de reduccion-derecha
; La segunda rama: (concatenada r b) no es vacía, porque r no lo es.
"(f x ((reduccion-derecha f) (concatenada r b))) = (f x (f ((reduccion-derecha f) r) ((reduccion-derecha f) b)))" ; ⇒ hipótesis inductiva
; La reducción de la concatenación del resto, reemplazada por lo que la hipótesis dice que vale.
"(f x (f ((reduccion-derecha f) r) ((reduccion-derecha f) b))) = (f (f ((reduccion-derecha f) r) x) ((reduccion-derecha f) b))" ; ⇒ no vale
; Cambia de lugar x y la reducción de r: eso pide que f sea conmutativa, y string-append no lo es ("lu" antes de "nare" no es "nare" antes de "lu").
"(f x (f ((reduccion-derecha f) r) ((reduccion-derecha f) b))) = (f (f x ((reduccion-derecha f) r)) ((reduccion-derecha f) b))" ; ⇒ propiedad ya probada
; La asociatividad de f: agrupar distinto, sin cambiar el orden, da lo mismo. Es la única vez que la demostración la usa.
"(f (f x ((reduccion-derecha f) r)) ((reduccion-derecha f) b)) = (f ((reduccion-derecha f) (cons x r)) ((reduccion-derecha f) b))" ; ⇒ definición de reduccion-derecha
; La segunda rama, de derecha a izquierda: r no es vacía.
;;; clasificar
; Lema B: para todo natural k y toda lista l,
;   (concatenada (primeros k l) (sin-los-primeros k l)) = l,
; por inducción sobre k, para todas las listas a la vez. Primero los dos
; casos sin llamada recursiva (k es 0, o l es vacía) y después el paso,
; con k mayor que 0 y l igual a (cons y s). Elegir lo que justifica cada
; igualdad, o «no vale».
; opciones: definición de concatenada, definición de primeros, definición de sin-los-primeros, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(primeros 0 l) = '()"                                                    ; ⇒ definición de primeros
; La primera rama: k es 0. Con l vacía pasa lo mismo, por el (null? l) de la misma rama.
"(sin-los-primeros 0 l) = l"                                              ; ⇒ definición de sin-los-primeros
; También la primera rama: no se descarta nada.
"(concatenada '() l) = l"                                                 ; ⇒ definición de concatenada
; La primera rama de concatenada: con los dos renglones anteriores, el caso k = 0 queda demostrado. Con l vacía, los dos lados son '().
"(primeros k (cons y s)) = (cons y (primeros (- k 1) s))"                ; ⇒ definición de primeros
; La segunda rama: k no es 0 y la lista no es vacía.
"(sin-los-primeros k (cons y s)) = (cons y (sin-los-primeros (- k 1) s))" ; ⇒ no vale
; sin-los-primeros descarta y, no lo conserva: el cons es de primeros.
"(sin-los-primeros k (cons y s)) = (sin-los-primeros (- k 1) s)"          ; ⇒ definición de sin-los-primeros
; La segunda rama: descarta y, y sigue con s.
"(concatenada (cons y (primeros (- k 1) s)) (sin-los-primeros (- k 1) s)) = (cons y (concatenada (primeros (- k 1) s) (sin-los-primeros (- k 1) s)))" ; ⇒ definición de concatenada
; La segunda rama de concatenada.
"(cons y (concatenada (primeros (- k 1) s) (sin-los-primeros (- k 1) s))) = (cons y s)" ; ⇒ hipótesis inductiva
; La hipótesis para k - 1, usada con la lista s: por eso se demuestra para todas las listas a la vez.
;;; clasificar
; El teorema, caso base: l es (list x).
; Elegir lo que justifica cada igualdad, o «no vale».
; opciones: definición de reduccion-por-mitades, definición de reduccion-derecha, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(reduccion-por-mitades f (list x)) = x"                                  ; ⇒ definición de reduccion-por-mitades
; La primera rama: el cdr de (list x) es vacío.
"x = ((reduccion-derecha f) (list x))"                                    ; ⇒ definición de reduccion-derecha
; También la primera rama, de derecha a izquierda.
"((reduccion-derecha f) (list x)) = (f x ((reduccion-derecha f) '()))"     ; ⇒ no vale
; reduccion-derecha no tiene caso para la vacía: se detiene en la lista de un elemento. (reduccion-derecha f) aplicada a '() es un error, porque pide su cdr.
;;; clasificar
; El teorema, paso: l tiene dos o más elementos, m es la mitad de su
; largo, (quotient (length l) 2), izq es (primeros m l) y der es
; (sin-los-primeros m l). Las dos mitades no son vacías y son más cortas
; que l. La hipótesis inductiva es completa: el teorema vale para toda
; lista no vacía más corta que l, y en particular para izq y para der.
; Elegir lo que justifica cada igualdad, o «no vale».
; opciones: definición de partida-al-medio, definición de reduccion-por-mitades, definición de reduccion-derecha, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(partida-al-medio l) = (cons izq der)"                                   ; ⇒ definición de partida-al-medio
; El let de partida-al-medio calcula m y arma el par de los primeros m y del resto.
"(reduccion-por-mitades f l) = (f (reduccion-por-mitades f izq) (reduccion-por-mitades f der))" ; ⇒ definición de reduccion-por-mitades
; La segunda rama: l tiene más de un elemento, y sus mitades son el car y el cdr de (partida-al-medio l).
"(reduccion-por-mitades f l) = ((reduccion-derecha f) l)"                 ; ⇒ no vale
; Como paso, es circular: es lo que se quiere demostrar para l. La hipótesis da el teorema para las listas más cortas, no para l.
"(f (reduccion-por-mitades f izq) (reduccion-por-mitades f der)) = (f ((reduccion-derecha f) izq) ((reduccion-derecha f) der))" ; ⇒ hipótesis inductiva
; Dos veces, una por mitad: las dos son más cortas que l. Una hipótesis solo para la lista de largo uno menos no alcanzaría, porque las mitades son mucho más cortas.
"(f ((reduccion-derecha f) izq) ((reduccion-derecha f) der)) = ((reduccion-derecha f) (concatenada der izq))" ; ⇒ no vale
; El orden de las mitades importa: f no es conmutativa. Con los testigos, "lunaresaco" no es "resacoluna".
"(f ((reduccion-derecha f) izq) ((reduccion-derecha f) der)) = ((reduccion-derecha f) (concatenada izq der))" ; ⇒ propiedad ya probada
; El lema A, de derecha a izquierda, con a igual a izq y b igual a der: las dos no son vacías.
"((reduccion-derecha f) (concatenada izq der)) = ((reduccion-derecha f) l)" ; ⇒ propiedad ya probada
; El lema B, con k igual a m: los primeros m y el resto rearman l.
;;; clasificar
; El corolario: para a y b no vacías,
;   (reduccion-por-mitades f (concatenada a b))
;     = (f (reduccion-por-mitades f a) (reduccion-por-mitades f b)).
; Sin inducción: con el teorema y el lema A. Elegir lo que justifica
; cada igualdad, o «no vale».
; opciones: definición de concatenada, definición de reduccion-por-mitades, definición de reduccion-derecha, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(reduccion-por-mitades f (concatenada a b)) = (f (reduccion-por-mitades f a) (reduccion-por-mitades f b))" ; ⇒ no vale
; Como primer paso, no sale de la definición: partida-al-medio corta la concatenación por la mitad de su largo, que es el límite entre a y b solo cuando las dos tienen casi el mismo largo. Con a de un elemento y b de cuatro, las mitades son de dos y de tres.
"(reduccion-por-mitades f (concatenada a b)) = ((reduccion-derecha f) (concatenada a b))" ; ⇒ propiedad ya probada
; El teorema, con la lista (concatenada a b), que no es vacía.
"((reduccion-derecha f) (concatenada a b)) = (f ((reduccion-derecha f) a) ((reduccion-derecha f) b))" ; ⇒ propiedad ya probada
; El lema A.
"(f ((reduccion-derecha f) a) ((reduccion-derecha f) b)) = (f (reduccion-por-mitades f a) (reduccion-por-mitades f b))" ; ⇒ propiedad ya probada
; El teorema dos veces, de derecha a izquierda, con a y con b.
;;; escribir
; Con los testigos del contexto: f es string-append, x es "lu", r es
; ("na" "re"), b es ("sa" "co"), y l es ("lu" "na" "re" "sa" "co").
; ? Lo que queda de (f x ((reduccion-derecha f) (concatenada r b))) después
;   de aplicar la hipótesis inductiva del lema A.
(f x (f ((reduccion-derecha f) r) ((reduccion-derecha f) b)))
; Con los testigos, "lu" seguido de "nare" y de "saco": "lunaresaco". Una respuesta que olvida b da "lunare", y una que pone la reducción de r antes de x, "narelusaco".
; ? La mitad izquierda de l, escrita con primeros.
(primeros 2 l)
; l tiene cinco elementos, y (quotient 5 2) es 2: ("lu" "na"). La mitad derecha tiene los tres que quedan; con (primeros 3 l) se obtiene la mitad equivocada.
; ? La cuenta que hace (reduccion-por-mitades list l), escrita con list y
;   los elementos de l.
(list (list "lu" "na") (list "re" (list "sa" "co")))
; Con list en lugar de f, el resultado muestra cómo se agruparon las cuentas: (("lu" "na") ("re" ("sa" "co"))). La mitad derecha, de tres elementos, se parte otra vez en uno y dos. reduccion-derecha agruparía todo hacia la derecha: ("lu" ("na" ("re" ("sa" "co")))). Con una f asociativa, las dos cuentas dan lo mismo.
;;; predecir
; El teorema en 200 listas no vacías al azar: primero con +, que es
; asociativa, y después con -, que no lo es.
(define listas (map (lambda (u) (cons 50 u)) (listas-al-azar 200 43)))
(equal? (map (lambda (u) (reduccion-por-mitades + u)) listas)
        (map (lambda (u) ((reduccion-derecha +) u)) listas)) ; ⇒ #t
; Coinciden en las 200 listas, pero eso no demuestra nada sobre la lista 201: lo demuestran las tablas, para toda f asociativa. A cada lista se le agrega 50 al principio para que ninguna sea vacía.
(equal? (map (lambda (u) (reduccion-por-mitades - u)) listas)
        (map (lambda (u) ((reduccion-derecha -) u)) listas)) ; ⇒ #f
; Aquí la respuesta es #f, la excepción de esta sección: la resta no es asociativa, y el paso del lema A que usa la asociatividad no vale. Con (50 4 3 2), por mitades da (- (- 50 4) (- 3 2)), que es 45, y por la derecha (- 50 (- 4 (- 3 2))), que es 47. Sin la hipótesis, el teorema es falso.
