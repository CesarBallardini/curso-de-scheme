; fuentes: ML-6.145, ML-6.146, ML-6.147, ML-6.148
;;; propuesto
; A. mientras: recibe un predicado p, una función f y un valor x. Si x
;    no cumple p, devuelve x; si lo cumple, sigue con (f x). Escribirla
;    con condicional: la función que se aplica a x es una construcción
;    condicional.
;    (mientras (lambda (n) (< n 100)) (lambda (n) (* 3 n)) 2)
;                                              ; ⇒ 162
; B. Con mientras, sin que ninguna se llame a sí misma: mapeo, filtrar,
;    plegar-izquierda (f recibe lo acumulado y el elemento) e iterados
;    (del ejercicio 5-8-07: la lista x, (f x), (f (f x)), … de largo n).
;    El estado que pasa de vuelta en vuelta es un par
;    (pendientes . hechos), o una lista si hace falta más.
; C. aplicada-por-cada: recibe f, un valor x y una lista l, y aplica f a
;    x una vez por cada elemento de l (los elementos no se usan).
;    (aplicada-por-cada (lambda (n) (* 2 n)) 1 '(a b c)) ; ⇒ 8
;    Y largo, el de la sección 3.1, con aplicada-por-cada.

; De la sección 5.7.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> a) a -> a
(define (mientras p f x)
  ...)

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  ...)

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  ...)

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  ...)

; firma: (a -> a) a (lista-de b) -> a
(define (aplicada-por-cada f x l)
  ...)

; firma: (lista-de a) -> natural
(define (largo l)
  ...)
;;; solucion
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> a
(define (identidad x)
  x)

; A. Si cumple p, mientras sigue con (f x); si no, identidad. La lambda
; que nombra y espera la llamada de cola evita armar la función de la
; vuelta siguiente antes de saber si hace falta.
; firma: (a -> booleano) (a -> a) a -> a
(define (mientras p f x)
  ((condicional p
                (lambda (y) (mientras p f (f y)))
                identidad)
   x))

; B. El estado es (pendientes . hechos): mientras queden pendientes, el
; primero pasa a los hechos, transformado. Los hechos quedan al revés.
; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (cons (cdr (car estado))
                          (cons (f (car (car estado))) (cdr estado))))
                  (cons l '())))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (let ((x (car (car estado))))
                      (cons (cdr (car estado))
                            (if (p x) (cons x (cdr estado)) (cdr estado)))))
                  (cons l '())))))

; El estado es (pendientes . acumulado).
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (cdr (mientras (lambda (estado) (pair? (car estado)))
                 (lambda (estado)
                   (cons (cdr (car estado))
                         (f (cdr estado) (car (car estado)))))
                 (cons l inicial))))

; El estado es la lista (faltan actual hechos).
; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (reverse
   (car (cdr (cdr (mientras (lambda (estado) (> (car estado) 0))
                            (lambda (estado)
                              (let ((actual (car (cdr estado))))
                                (list (- (car estado) 1)
                                      (f actual)
                                      (cons actual (car (cdr (cdr estado)))))))
                            (list n x '())))))))

; C. Una aplicación de f por cada elemento: la lista solo cuenta.
; firma: (a -> a) a (lista-de b) -> a
(define (aplicada-por-cada f x l)
  (if (null? l)
      x
      (aplicada-por-cada f (f x) (cdr l))))

; firma: (lista-de a) -> natural
(define (largo l)
  (aplicada-por-cada (lambda (n) (+ n 1)) 0 l))
;;; alternativa con-if
; La versión de primer orden: la misma decisión, con if.
; firma: (a -> booleano) (a -> a) a -> a
(define (mientras p f x)
  (if (p x)
      (mientras p f (f x))
      x))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (cons (cdr (car estado))
                          (cons (f (car (car estado))) (cdr estado))))
                  (cons l '())))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (let ((x (car (car estado))))
                      (cons (cdr (car estado))
                            (if (p x) (cons x (cdr estado)) (cdr estado)))))
                  (cons l '())))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (cdr (mientras (lambda (estado) (pair? (car estado)))
                 (lambda (estado)
                   (cons (cdr (car estado))
                         (f (cdr estado) (car (car estado)))))
                 (cons l inicial))))

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (reverse
   (car (cdr (cdr (mientras (lambda (estado) (> (car estado) 0))
                            (lambda (estado)
                              (let ((actual (car (cdr estado))))
                                (list (- (car estado) 1)
                                      (f actual)
                                      (cons actual (car (cdr (cdr estado)))))))
                            (list n x '())))))))

; firma: (a -> a) a (lista-de b) -> a
(define (aplicada-por-cada f x l)
  (if (null? l)
      x
      (aplicada-por-cada f (f x) (cdr l))))

; firma: (lista-de a) -> natural
(define (largo l)
  (aplicada-por-cada (lambda (n) (+ n 1)) 0 l))
;;; alternativa con-mejorada-hasta
; mientras es mejorada-hasta, del ejemplo 5-8-metodo-de-newton, con la
; prueba negada: seguir mientras vale p es parar cuando deja de valer.
; firma: (a -> booleano) (a -> a) a -> a
(define (mejorada-hasta buena? mejora x)
  (if (buena? x)
      x
      (mejorada-hasta buena? mejora (mejora x))))

; firma: (a -> booleano) (a -> a) a -> a
(define (mientras p f x)
  (mejorada-hasta (lambda (y) (not (p y))) f x))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (cons (cdr (car estado))
                          (cons (f (car (car estado))) (cdr estado))))
                  (cons l '())))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (let ((x (car (car estado))))
                      (cons (cdr (car estado))
                            (if (p x) (cons x (cdr estado)) (cdr estado)))))
                  (cons l '())))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (cdr (mientras (lambda (estado) (pair? (car estado)))
                 (lambda (estado)
                   (cons (cdr (car estado))
                         (f (cdr estado) (car (car estado)))))
                 (cons l inicial))))

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (reverse
   (car (cdr (cdr (mientras (lambda (estado) (> (car estado) 0))
                            (lambda (estado)
                              (let ((actual (car (cdr estado))))
                                (list (- (car estado) 1)
                                      (f actual)
                                      (cons actual (car (cdr (cdr estado)))))))
                            (list n x '())))))))

; firma: (a -> a) a (lista-de b) -> a
(define (aplicada-por-cada f x l)
  (if (null? l)
      x
      (aplicada-por-cada f (f x) (cdr l))))

; firma: (lista-de a) -> natural
(define (largo l)
  (aplicada-por-cada (lambda (n) (+ n 1)) 0 l))
;;; alternativa por-cada-con-mientras
; aplicada-por-cada también es un mientras: el estado es (x . faltan),
; y cada vuelta aplica f a x y saca un elemento de los que faltan.
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: (a -> booleano) (a -> a) a -> a
(define (mientras p f x)
  ((condicional p
                (lambda (y) (mientras p f (f y)))
                identidad)
   x))

; firma: (a -> b) (lista-de a) -> (lista-de b)
(define (mapeo f l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (cons (cdr (car estado))
                          (cons (f (car (car estado))) (cdr estado))))
                  (cons l '())))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (reverse
   (cdr (mientras (lambda (estado) (pair? (car estado)))
                  (lambda (estado)
                    (let ((x (car (car estado))))
                      (cons (cdr (car estado))
                            (if (p x) (cons x (cdr estado)) (cdr estado)))))
                  (cons l '())))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (cdr (mientras (lambda (estado) (pair? (car estado)))
                 (lambda (estado)
                   (cons (cdr (car estado))
                         (f (cdr estado) (car (car estado)))))
                 (cons l inicial))))

; firma: (a -> a) a natural -> (lista-de a)
(define (iterados f x n)
  (reverse
   (car (cdr (cdr (mientras (lambda (estado) (> (car estado) 0))
                            (lambda (estado)
                              (let ((actual (car (cdr estado))))
                                (list (- (car estado) 1)
                                      (f actual)
                                      (cons actual (car (cdr (cdr estado)))))))
                            (list n x '())))))))

; firma: (a -> a) a (lista-de b) -> a
(define (aplicada-por-cada f x l)
  (car (mientras (lambda (estado) (pair? (cdr estado)))
                 (lambda (estado)
                   (cons (f (car estado)) (cdr (cdr estado))))
                 (cons x l))))

; firma: (lista-de a) -> natural
(define (largo l)
  (aplicada-por-cada (lambda (n) (+ n 1)) 0 l))
;;; pruebas
(probar "A: triplicar mientras sea menor que 100"
        (mientras (lambda (n) (< n 100)) (lambda (n) (* 3 n)) 2)
        162)
(probar "A: si no cumple, queda igual"
        (mientras (lambda (n) (< n 100)) (lambda (n) (* 3 n)) 500)
        500)
(probar "A: quitar mientras el primero sea par"
        (mientras (lambda (l) (and (pair? l) (even? (car l)))) cdr '(4 8 2 5 6))
        '(5 6))
(probar "A: hasta vaciar"
        (mientras pair? cdr '(a b c))
        '())
(probar "A: restar mientras no baje de 9"
        (mientras (lambda (n) (>= n 9)) (lambda (n) (- n 9)) 100)
        1)
(probar "A: cien mil vueltas"
        (mientras positive? (lambda (n) (- n 1)) 100000)
        0)
(probar "B: mapeo" (mapeo (lambda (n) (* n n)) '(1 2 3 4)) '(1 4 9 16))
(probar "B: mapeo de la vacía" (mapeo car '()) '())
(probar "B: mapeo con símbolos" (mapeo symbol? '(a 1 b)) '(#t #f #t))
(probar "B: filtrar" (filtrar odd? '(1 2 3 4 5)) '(1 3 5))
(probar "B: filtrar sin ninguno" (filtrar negative? '(1 2 3)) '())
(probar "B: filtrar listas" (filtrar pair? '((a) () (b c) 7)) '((a) (b c)))
(probar "B: plegar-izquierda, resta"
        (plegar-izquierda - 100 '(1 2 3))
        94)
(probar "B: plegar-izquierda da vuelta con cons"
        (plegar-izquierda (lambda (acumulado x) (cons x acumulado)) '() '(a b c))
        '(c b a))
(probar "B: plegar-izquierda de la vacía" (plegar-izquierda + 7 '()) 7)
(probar "B: plegar-izquierda arma un número"
        (plegar-izquierda (lambda (n d) (+ (* 10 n) d)) 0 '(2 0 2 6))
        2026)
(probar "B: iterados" (iterados (lambda (k) (* 3 k)) 1 5) '(1 3 9 27 81))
(probar "B: iterados de largo cero" (iterados (lambda (k) (* 3 k)) 1 0) '())
(probar "B: iterados con cdr" (iterados cdr '(a b c) 3) '((a b c) (b c) (c)))
(probar "C: el doble tres veces"
        (aplicada-por-cada (lambda (n) (* 2 n)) 1 '(a b c))
        8)
(probar "C: lista vacía, ninguna vez"
        (aplicada-por-cada (lambda (n) (* 2 n)) 5 '())
        5)
(probar "C: los elementos no importan"
        (aplicada-por-cada (lambda (s) (string-append s "o")) "" '(1 2 3 4))
        "oooo")
(probar "C: el rep de MacLennan: f aplicada tantas veces como el largo"
        (let ((l '(p q r s)))
          (aplicada-por-cada cdr l l))
        '())
(probar "C: largo" (largo '(a b c d e)) 5)
(probar "C: largo de la vacía" (largo '()) 0)
(probar "C: largo de listas" (largo '((1 2) () (3))) 3)
(probar-error "A: el paso no sirve" (mientras (lambda (x) #t) car '(1 2)))
;;; contexto
; mientras-sin-demora es mientras como ecuación entre funciones,
; currificada: (mientras-sin-demora p f) es la función de x. Su lado
; derecho llama a mientras-sin-demora sin una lambda que lo demore.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> a
(define (identidad x)
  x)

; firma: natural -> natural
(define (mitad n)
  (quotient n 2))

; firma: (a -> booleano) (a -> a) -> (a -> a)
(define (mientras-sin-demora p f)
  (condicional p
               (componer (mientras-sin-demora p f) f)
               identidad))
;;; predecir
(condicional even? (componer identidad mitad) identidad) ; ⇒ procedimiento
; Una construcción condicional devuelve una función: todavía no se aplicó a nada.
((condicional even? (componer identidad mitad) identidad) 12) ; ⇒ 6
; 12 es par: se aplica mitad y después identidad.
((condicional even? (componer (condicional even? (componer identidad mitad) identidad) mitad) identidad) 12) ; ⇒ 3
; Es la ecuación desplegada dos veces, con identidad en lugar de la tercera aparición: 12 es par y pasa a 6, 6 es par y pasa a 3, y ahí se usaría la tercera, que aquí es identidad.
((condicional even? (componer (condicional even? (componer identidad mitad) identidad) mitad) identidad) 40) ; ⇒ 10
; Desplegada dos veces divide a lo sumo dos veces: 40, 20, 10. mientras seguiría hasta 5.
(mientras-sin-demora even? mitad) ; ⇒ no-termina
; Para armar la función, Scheme evalúa los argumentos de condicional, y uno de ellos es (componer (mientras-sin-demora even? mitad) mitad): vuelve a pedir la misma función, antes de devolver nada. Cada pedido deja otro pendiente, hasta que se agota la memoria.
((mientras-sin-demora even? mitad) 7) ; ⇒ no-termina
; No llega a mirar el 7: la función que se le aplicaría no se termina de armar nunca. Aunque 7 no es par, y mientras devolvería 7 sin dar ninguna vuelta.
;;; clasificar
; ¿Es una ventaja o una desventaja de reemplazar mapeo, filtrar y los
; plegados por mientras?
; opciones: ventaja, desventaja
"Con un solo funcional se escriben mapeo, filtrar, los plegados e iterados." ; ⇒ ventaja
; Es lo que muestra la parte B: mientras es el más general de todos.
"Un lenguaje que solo trae mientras tiene menos funcionales que aprender e implementar." ; ⇒ ventaja
; Un núcleo más chico es más fácil de definir y de demostrar correcto.
"Cualquier ciclo de un lenguaje imperativo se traduce directamente a mientras." ; ⇒ ventaja
; Por eso Backus lo propuso: es el ciclo while, sin asignaciones.
"El nombre mapeo dice qué se calcula; mientras solo dice que un paso se repite." ; ⇒ desventaja
; Quien lee (mapeo f l) sabe que el resultado tiene el largo de l; con mientras tiene que descubrirlo leyendo el paso.
"Hay que inventar un estado, como (pendientes . hechos), y armarlo y desarmarlo a mano." ; ⇒ desventaja
; Los car y cdr del estado son la parte más difícil de leer, y de escribir bien, de la parte B.
"mientras puede no terminar si p nunca se hace falsa; mapeo sobre una lista siempre termina." ; ⇒ desventaja
; Con los funcionales de listas, la terminación viene garantizada por la forma de la recursión; con mientras, hay que demostrarla cada vez.
"Las leyes de mapeo, como que mapear f y después g es mapear su composición, ya no se ven en el programa." ; ⇒ desventaja
; Esas leyes sirven para razonar y para transformar programas; dentro de un mientras quedan escondidas en el paso.
"Un mapeo se puede repartir entre varios procesadores; en un mientras, cada vuelta espera a la anterior." ; ⇒ desventaja
; En mapeo, cada elemento se transforma por separado; mientras obliga a hacerlo en orden.
