; fuentes: ML-6.83, ML-6.93
; Demostrar que plegar-izquierda, con su acumulador, calcula lo que
; promete: (f (… (f (f z x1) x2) …) xn). Después, que cumple la ecuación
; de la acumulación por la izquierda de MacLennan, con un elemento
; agregado al final, y que da lo mismo que el prototipo de MacLennan:
; plegar por la derecha la lista dada vuelta, con los argumentos de f
; cruzados.
;;; contexto
; plegar-izquierda y plegar-derecha, de la sección 5.6; con-ultimo y
; reversa, de la sección 3.3.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (lista-de a) a -> (lista-de a)
(define (con-ultimo l x)
  (if (null? l)
      (list x)
      (cons (car l) (con-ultimo (cdr l) x))))

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (con-ultimo (reversa (cdr l)) (car l))))

; cruzada: la función f con sus dos argumentos cruzados, el rev f de
; MacLennan.
; firma: (a b -> c) -> (b a -> c)
(define (cruzada f)
  (lambda (x y) (f y x)))

; Los testigos de las filas «escribir». La operación es -, que no es
; conmutativa ni asociativa: un error de orden cambia el valor.
(define z 100)
(define x 9)
(define r '(4 1))
(define y 3)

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
; plegar-izquierda hace lo que promete (ML-6.83): para todo natural n,
; todo valor inicial z y todos los x1 … xn,
;   (plegar-izquierda f z (list x1 … xn)) = (f (… (f (f z x1) x2) …) xn).
; Por inducción sobre n, para todo z: la hipótesis vale para las listas de
; n - 1 elementos con cualquier valor inicial.
; opciones: definición de plegar-izquierda, definición de plegar-derecha, definición de con-ultimo, definición de reversa, definición de cruzada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(plegar-izquierda f z (list)) = z"                                         ; ⇒ definición de plegar-izquierda
; La primera rama del if: con ningún elemento, la especificación es z, sin ninguna f.
"(plegar-izquierda f z (list x1 x2 … xn)) = (plegar-izquierda f (f z x1) (list x2 … xn))" ; ⇒ definición de plegar-izquierda
; La segunda rama: el primero se junta con z, y el resultado es el nuevo valor inicial.
"(plegar-izquierda f (f z x1) (list x2 … xn)) = (f (… (f (f z x1) x2) …) xn)" ; ⇒ hipótesis inductiva
; Una lista de n - 1 elementos, con (f z x1) en el lugar de z: por eso la hipótesis tiene que valer para todo valor inicial.
"(plegar-izquierda f (f z x1) (list x2 … xn)) = (f (f z x1) (plegar-izquierda f z (list x2 … xn)))" ; ⇒ no vale
; Esa es la forma de plegar-derecha. plegar-izquierda no deja nada pendiente: el resultado de la llamada es el resultado.
"(plegar-izquierda f z (list x1 x2 … xn)) = (f (… (f (f z x1) x2) …) xn)"   ; ⇒ no vale
; Como primer paso, es circular: es lo que se quiere demostrar.
;;; clasificar
; La acumulación por la izquierda de MacLennan (ML-6.93): para toda lista
; l, todo z y todo y,
;   (plegar-izquierda f z (con-ultimo l y)) = (f (plegar-izquierda f z l) y).
; Por inducción sobre l, para todo z. En el paso, l es (cons x r).
; opciones: definición de plegar-izquierda, definición de plegar-derecha, definición de con-ultimo, definición de reversa, definición de cruzada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(plegar-izquierda f z (con-ultimo '() y)) = (plegar-izquierda f z (list y))" ; ⇒ definición de con-ultimo
; La primera rama del if.
"(plegar-izquierda f z (list y)) = (plegar-izquierda f (f z y) '())"        ; ⇒ definición de plegar-izquierda
; La segunda rama: (list y) es (cons y '()).
"(plegar-izquierda f (f z y) '()) = (f z y)"                                 ; ⇒ definición de plegar-izquierda
; La primera rama.
"(f z y) = (f (plegar-izquierda f z '()) y)"                                 ; ⇒ definición de plegar-izquierda
; La primera rama, de derecha a izquierda: el lado derecho de la ecuación con l = '().
"(plegar-izquierda f z (con-ultimo (cons x r) y)) = (plegar-izquierda f z (cons x (con-ultimo r y)))" ; ⇒ definición de con-ultimo
; La segunda rama: x queda adelante.
"(plegar-izquierda f z (cons x (con-ultimo r y))) = (plegar-izquierda f (f z x) (con-ultimo r y))" ; ⇒ definición de plegar-izquierda
; La segunda rama: x se junta con z.
"(plegar-izquierda f (f z x) (con-ultimo r y)) = (f (plegar-izquierda f z r) y)" ; ⇒ no vale
; La hipótesis se aplicó con z, y el valor inicial es (f z x): se perdió x. Con -, z = 100, x = 9, r = (4 1) e y = 3, el lado izquierdo es 83 y el derecho 92.
"(plegar-izquierda f (f z x) (con-ultimo r y)) = (f (plegar-izquierda f (f z x) r) y)" ; ⇒ hipótesis inductiva
; La hipótesis sobre r, con (f z x) en el lugar de z.
"(f (plegar-izquierda f (f z x) r) y) = (f (plegar-izquierda f z (cons x r)) y)" ; ⇒ definición de plegar-izquierda
; La segunda rama, de derecha a izquierda.
;;; clasificar
; Un lema de plegar-derecha: para toda lista l, todo z y todo y,
;   (plegar-derecha g z (con-ultimo l y)) = (plegar-derecha g (g y z) l).
; Plegar por la derecha una lista con y al final es empezar con (g y z).
; Por inducción sobre l. En el paso, l es (cons x r).
; opciones: definición de plegar-izquierda, definición de plegar-derecha, definición de con-ultimo, definición de reversa, definición de cruzada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(plegar-derecha g z (con-ultimo '() y)) = (plegar-derecha g z (list y))"   ; ⇒ definición de con-ultimo
; La primera rama.
"(plegar-derecha g z (list y)) = (g y (plegar-derecha g z '()))"            ; ⇒ definición de plegar-derecha
; La segunda rama.
"(g y (plegar-derecha g z '())) = (g y z)"                                   ; ⇒ definición de plegar-derecha
; La primera rama, adentro. Y (plegar-derecha g (g y z) '()) también es (g y z).
"(plegar-derecha g z (con-ultimo (cons x r) y)) = (plegar-derecha g z (cons x (con-ultimo r y)))" ; ⇒ definición de con-ultimo
; La segunda rama.
"(plegar-derecha g z (cons x (con-ultimo r y))) = (g x (plegar-derecha g z (con-ultimo r y)))" ; ⇒ definición de plegar-derecha
; La segunda rama.
"(g x (plegar-derecha g z (con-ultimo r y))) = (g x (plegar-derecha g (g y z) r))" ; ⇒ hipótesis inductiva
; El plegado del resto con y al final.
"(g x (plegar-derecha g (g y z) r)) = (plegar-derecha g (g y z) (cons x r))" ; ⇒ definición de plegar-derecha
; La segunda rama, de derecha a izquierda.
"(plegar-derecha g z (con-ultimo l y)) = (g y (plegar-derecha g z l))"      ; ⇒ no vale
; Por la derecha, el último elemento es el primero que se junta con z, no el último: g lo recibe adentro de todo. Es la ecuación de la acumulación por la izquierda, que vale para plegar-izquierda.
;;; clasificar
; El prototipo de MacLennan: para toda lista l y todo z,
;   (plegar-izquierda f z l) = (plegar-derecha (cruzada f) z (reversa l)).
; Por inducción sobre l, para todo z. En el paso, l es (cons x r).
; «Propiedad ya probada» es el lema de la tabla anterior, con g = (cruzada f).
; opciones: definición de plegar-izquierda, definición de plegar-derecha, definición de con-ultimo, definición de reversa, definición de cruzada, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(plegar-izquierda f z '()) = z"                                            ; ⇒ definición de plegar-izquierda
; La primera rama.
"(plegar-derecha (cruzada f) z (reversa '())) = (plegar-derecha (cruzada f) z '())" ; ⇒ definición de reversa
; La primera rama de reversa.
"(plegar-derecha (cruzada f) z '()) = z"                                    ; ⇒ definición de plegar-derecha
; La primera rama: los dos lados dan z.
"(plegar-izquierda f z (cons x r)) = (plegar-izquierda f (f z x) r)"       ; ⇒ definición de plegar-izquierda
; La segunda rama.
"(plegar-izquierda f (f z x) r) = (plegar-derecha (cruzada f) (f z x) (reversa r))" ; ⇒ hipótesis inductiva
; La hipótesis sobre r, con (f z x) como valor inicial.
"(plegar-izquierda f (f z x) r) = (plegar-derecha (cruzada f) z (reversa r))" ; ⇒ no vale
; Se perdió x: la hipótesis tiene que usarse con el valor inicial que tiene la llamada, (f z x).
"(plegar-derecha (cruzada f) z (reversa (cons x r))) = (plegar-derecha (cruzada f) z (con-ultimo (reversa r) x))" ; ⇒ definición de reversa
; Ahora el lado derecho: la segunda rama de reversa.
"(plegar-derecha (cruzada f) z (con-ultimo (reversa r) x)) = (plegar-derecha (cruzada f) ((cruzada f) x z) (reversa r))" ; ⇒ propiedad ya probada
; El lema, con g = (cruzada f), la lista (reversa r) e y = x.
"((cruzada f) x z) = (f z x)"                                               ; ⇒ definición de cruzada
; Los argumentos cruzados: los dos lados llegan a (plegar-derecha (cruzada f) (f z x) (reversa r)).
;;; escribir
; Con los testigos del contexto: la operación es -, z es 100, x es 9, r es
; (4 1) e y es 3.
; ? La especificación de (plegar-izquierda - z '(7 2 5)), con tres -
;   anidados, sin plegar.
(- (- (- z 7) 2) 5)
; 86. Anidado hacia la derecha, (- 7 (- 2 (- 5 z))), da -90: es la especificación de plegar-derecha.
; ? Lo que la ecuación de la acumulación por la izquierda dice que vale
;   (plegar-izquierda - z (con-ultimo r y)), sin con-ultimo.
(- (plegar-izquierda - z r) y)
; 92: 100 - 4 - 1 - 3. Con los argumentos de - al revés, (- y (plegar-izquierda - z r)), da -92.
; ? (plegar-izquierda - z (cons x r)) según el prototipo, con plegar-derecha,
;   cruzada y reversa.
(plegar-derecha (cruzada -) z (reversa (cons x r)))
; 86: 100 - 9 - 4 - 1. Sin cruzada, (plegar-derecha - z (reversa (cons x r))) da -94.
;;; predecir
; Las ecuaciones, con -, en 200 listas al azar.
(define listas (listas-al-azar 200 32))
(equal? (map (lambda (l) (plegar-izquierda - 1000 (con-ultimo l 7))) listas)
        (map (lambda (l) (- (plegar-izquierda - 1000 l) 7)) listas)) ; ⇒ #t
; La acumulación por la izquierda, en 200 listas.
(equal? (map (lambda (l) (plegar-izquierda - 1000 l)) listas)
        (map (lambda (l) (plegar-derecha (cruzada -) 1000 (reversa l))) listas)) ; ⇒ #t
; El prototipo, en 200 listas. Las dos valen en todas; las demostraciones, en todas las listas y con toda f.
