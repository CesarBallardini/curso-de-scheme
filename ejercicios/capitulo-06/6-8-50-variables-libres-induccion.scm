; fuentes: TAPL-5.3.3
; Demostrar, por inducción sobre el término t, que la cantidad de
; variables libres de t, sin repetidos, no supera su cantidad de nodos:
;   (largo (variables-libres t)) ≤ (cantidad-de-nodos t).
; Tres casos, uno por tipo de término, y dos lemas sobre listas.
;;; contexto
; La interfaz de los términos, del ejercicio 6-4-06 (la parte que hace
; falta).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))

; firma: valor -> booleano
(define (abstraccion? dato)
  (and (list? dato)
       (= (length dato) 3)
       (eq? (car dato) 'λ)))

; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)

; firma: termino -> simbolo
(define (parametro-de abstraccion)
  (cadr abstraccion))

; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))

; firma: termino -> termino
(define (operador-de t)
  (car t))

; firma: termino -> termino
(define (operando-de t)
  (cadr t))

; largo, de la sección 3.1; sin-todos, del ejercicio 3-8-01; pertenece? y
; union, de la sección 3.8.
; firma: (lista-de a) -> natural
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; variables-libres: las variables libres de t, sin repetidos. La de una
; abstracción son las de su cuerpo, sin el parámetro.
; firma: termino -> (conjunto-de simbolo)
(define (variables-libres t)
  (cond ((variable? t) (list (nombre-de-variable t)))
        ((abstraccion? t)
         (sin-todos (parametro-de t) (variables-libres (cuerpo-de t))))
        (else (union (variables-libres (operador-de t))
                     (variables-libres (operando-de t))))))

; cantidad-de-nodos: el tamaño del término, uno por cada variable,
; abstracción y aplicación.
; firma: termino -> natural
(define (cantidad-de-nodos t)
  (cond ((variable? t) 1)
        ((abstraccion? t) (+ 1 (cantidad-de-nodos (cuerpo-de t))))
        (else (+ 1
                 (cantidad-de-nodos (operador-de t))
                 (cantidad-de-nodos (operando-de t))))))

; Los testigos de las filas «escribir»: t es la aplicación (m n).
(define m '(λ x (x y)))
(define n '(z y))
(define t (list m n))

; todos?, de la sección 5.4, para la última tabla.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))
;;; clasificar
; Lema S: (largo (sin-todos x l)) ≤ (largo l), por inducción sobre l. La
; primera fila es el caso base; después, el paso con l = (cons x s) (el
; primero se descarta) y con l = (cons y s), y distinto de x. Elegir lo
; que justifica cada fila, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de largo, definición de sin-todos, definición de union, definición de variables-libres, definición de cantidad-de-nodos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(sin-todos x '()) = '()"                                                 ; ⇒ definición de sin-todos
; La primera cláusula: los dos lados del lema valen 0.
"(sin-todos x (cons x s)) = (sin-todos x s)"                             ; ⇒ definición de sin-todos
; La segunda cláusula: el primero es x, y se descarta.
"(largo (sin-todos x s)) ≤ (largo s)"                                    ; ⇒ hipótesis inductiva
; El lema para el resto s.
"(largo s) ≤ (+ 1 (largo s))"                                            ; ⇒ aritmética
; Y (+ 1 (largo s)) es (largo (cons x s)): sobra uno.
"(sin-todos x (cons y s)) = (cons y (sin-todos x s))"                    ; ⇒ definición de sin-todos
; La tercera cláusula: y no es x, y se conserva.
"(largo (sin-todos x l)) = (- (largo l) 1)"                              ; ⇒ no vale
; sin-todos saca todas las apariciones de x, que pueden ser ninguna o varias: con l = (y y), queda (y y); con l = (x x), queda ().
;;; clasificar
; Lema U: (largo (union a b)) ≤ (+ (largo a) (largo b)), por inducción
; sobre a. Las dos primeras filas son el caso base; después, el paso con
; a = (cons y s), primero cuando y pertenece a b y después cuando no.
; Elegir lo que justifica cada fila, o «no vale».
; opciones: definición de largo, definición de sin-todos, definición de union, definición de variables-libres, definición de cantidad-de-nodos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(union '() b) = b"                                                       ; ⇒ definición de union
; La primera cláusula.
"(largo b) = (+ (largo '()) (largo b))"                                   ; ⇒ definición de largo
; El largo de la vacía es 0.
"(union (cons y s) b) = (union s b)"                                      ; ⇒ definición de union
; La segunda cláusula: y ya está en b, y no se agrega.
"(largo (union s b)) ≤ (+ (largo s) (largo b))"                          ; ⇒ hipótesis inductiva
; El lema para s; y el lado derecho es menor que (+ (largo (cons y s)) (largo b)).
"(union (cons y s) b) = (cons y (union s b))"                             ; ⇒ definición de union
; La tercera cláusula: y no está en b.
"(largo (cons y (union s b))) = (+ 1 (largo (union s b)))"               ; ⇒ definición de largo
; La segunda rama de largo.
"(+ 1 (largo (union s b))) ≤ (+ 1 (+ (largo s) (largo b)))"              ; ⇒ hipótesis inductiva
; Y (+ 1 (largo s)) es (largo (cons y s)).
"(largo (union a b)) = (+ (largo a) (largo b))"                           ; ⇒ no vale
; Un elemento que está en las dos aparece una sola vez en la unión: con a = (y) y b = (z y), la unión tiene 2, no 3.
;;; clasificar
; El teorema, caso de una variable: t es un símbolo x. Elegir lo que
; justifica cada fila, o «no vale».
; opciones: definición de largo, definición de sin-todos, definición de union, definición de variables-libres, definición de cantidad-de-nodos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(variables-libres x) = (list x)"                                         ; ⇒ definición de variables-libres
; La primera cláusula: una variable sola es libre.
"(variables-libres x) = '()"                                              ; ⇒ no vale
; En el término x no hay ninguna λ que ligue a x: es libre.
"(largo (list x)) = 1"                                                    ; ⇒ definición de largo
; Una lista de un elemento.
"1 = (cantidad-de-nodos x)"                                               ; ⇒ definición de cantidad-de-nodos
; La primera cláusula, de derecha a izquierda: el caso vale con igualdad.
;;; clasificar
; El teorema, caso de una abstracción: t es (list 'λ x m), y la hipótesis
; inductiva, para el cuerpo, es (largo (variables-libres m)) ≤ (cantidad-de-nodos m).
; «propiedad ya probada» es uno de los dos lemas. Elegir lo que justifica
; cada fila, o «no vale».
; opciones: definición de largo, definición de sin-todos, definición de union, definición de variables-libres, definición de cantidad-de-nodos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(variables-libres (list 'λ x m)) = (sin-todos x (variables-libres m))"  ; ⇒ definición de variables-libres
; La segunda cláusula: las del cuerpo, sin el parámetro.
"(largo (sin-todos x (variables-libres m))) = (- (largo (variables-libres m)) 1)" ; ⇒ no vale
; El parámetro puede no ser libre en el cuerpo: en (λ x y), x no aparece, y no se quita nada.
"(largo (sin-todos x (variables-libres m))) ≤ (largo (variables-libres m))" ; ⇒ propiedad ya probada
; El lema S, con l igual a (variables-libres m).
"(largo (variables-libres m)) ≤ (cantidad-de-nodos m)"                    ; ⇒ hipótesis inductiva
; La hipótesis para el cuerpo.
"(cantidad-de-nodos m) ≤ (+ 1 (cantidad-de-nodos m))"                     ; ⇒ aritmética
; Sobra uno: el nodo de la abstracción.
"(+ 1 (cantidad-de-nodos m)) = (cantidad-de-nodos (list 'λ x m))"         ; ⇒ definición de cantidad-de-nodos
; La segunda cláusula, de derecha a izquierda.
;;; clasificar
; El teorema, caso de una aplicación: t es (list m n), y hay dos
; hipótesis inductivas, una para el operador m y otra para el operando n.
; Elegir lo que justifica cada fila, o «no vale».
; opciones: definición de largo, definición de sin-todos, definición de union, definición de variables-libres, definición de cantidad-de-nodos, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(variables-libres (list m n)) = (union (variables-libres m) (variables-libres n))" ; ⇒ definición de variables-libres
; La tercera cláusula: las del operador y las del operando, juntas.
"(largo (union (variables-libres m) (variables-libres n))) ≤ (+ (largo (variables-libres m)) (largo (variables-libres n)))" ; ⇒ propiedad ya probada
; El lema U.
"(+ (largo (variables-libres m)) (largo (variables-libres n))) ≤ (+ (cantidad-de-nodos m) (cantidad-de-nodos n))" ; ⇒ hipótesis inductiva
; Las dos hipótesis, una por cada parte, sumadas.
"(largo (variables-libres (list m n))) ≤ (cantidad-de-nodos m)"           ; ⇒ no vale
; Usa una sola de las dos partes: con t = (x y), hay dos variables libres, y el operador x tiene un nodo.
"(+ (cantidad-de-nodos m) (cantidad-de-nodos n)) ≤ (+ 1 (cantidad-de-nodos m) (cantidad-de-nodos n))" ; ⇒ aritmética
; Sobra uno: el nodo de la aplicación.
"(+ 1 (cantidad-de-nodos m) (cantidad-de-nodos n)) = (cantidad-de-nodos (list m n))" ; ⇒ definición de cantidad-de-nodos
; La tercera cláusula, de derecha a izquierda.
;;; escribir
; Con los testigos del contexto: m es (λ x (x y)), n es (z y) y t es (m n).
; ? La cantidad de variables libres de m, escrita con largo y variables-libres.
(largo (variables-libres m))
; Las libres del cuerpo (x y) son x e y; la λ liga a x, y queda y: 1. Una respuesta que no quita el parámetro da 2.
; ? La cota que el lema U da para la cantidad de variables libres de t,
;   escrita con largo, variables-libres, m y n.
(+ (largo (variables-libres m)) (largo (variables-libres n)))
; 1 + 2 = 3. La unión tiene 2, porque y es libre en las dos partes: la cota no es justa, pero alcanza.
; ? La cantidad de nodos de t, escrita como la suma de las de sus partes.
(+ 1 (cantidad-de-nodos m) (cantidad-de-nodos n))
; m tiene 4 nodos (la λ, la aplicación y dos variables) y n, 3: con la aplicación de arriba, 8. Una respuesta sin el 1 da 7.
;;; predecir
; El teorema en términos de las secciones 6.4 a 6.7.
(define terminos
  '(x (λ x x) (λ x y) (x y) ((λ x (x x)) (λ x (x x)))
    (λ f (λ x (f (f x)))) (λ x (λ y (λ z ((x z) (y z)))))
    ((λ x (x y)) (z y)) (λ f ((λ x (f (x x))) (λ x (f (x x)))))
    ((a b) (c (d e))) (λ a ((a b) (c a)))))
(todos? (lambda (u) (<= (largo (variables-libres u)) (cantidad-de-nodos u))) terminos) ; ⇒ #t
; Once términos, entre ellos el combinador Y de la sección 6.7, y en ninguno falla; la inducción lo demuestra para todo término.
