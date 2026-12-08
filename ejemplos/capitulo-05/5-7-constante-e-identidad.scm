; fuentes: ML-6-ej11, WFM-ej-largo-plegar, PLLC-ej-polimorfismo
; constante recibe un valor k y devuelve la función que da k, reciba lo
; que reciba. identidad devuelve su argumento tal como llegó.

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: a -> a
(define (identidad x)
  x)

((constante 7) 3)                              ; ⇒ 7
((constante 7) 'sol)                           ; ⇒ 7
((constante 'nada) '(1 2 3))                   ; ⇒ nada
(map (constante 0) '(5 8 13))                  ; ⇒ (0 0 0)
(identidad 5)                                  ; ⇒ 5
(identidad '(a b))                             ; ⇒ (a b)
(map identidad '(5 8 13))                      ; ⇒ (5 8 13)

; La función constante no mira su argumento, pero Scheme lo evalúa
; antes de llamarla (sección 2.2): si el argumento da error, la llamada
; también.
((constante 7) (car '()))                      ; ⇒ error

; El largo de una lista como suma de unos: cada elemento cuenta uno.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(map (constante 1) '(pan queso vino))          ; ⇒ (1 1 1)

; firma: (lista-de a) -> natural
(define (largo l)
  (plegar-derecha + 0 (map (constante 1) l)))

(largo '(pan queso vino))                      ; ⇒ 3
(largo '())                                    ; ⇒ 0

; El mismo largo a nivel de funciones, sin nombrar la lista: la suma
; después de cambiar cada elemento por 1. componer es el de la sección
; 5.5 y seccion-izquierda, el de la 5.3.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (lista-de numero) -> numero
(define (suma l)
  (plegar-derecha + 0 l))

; firma: (lista-de a) -> natural
(define largo-sin-nombrar-la-lista
  (componer suma (seccion-izquierda map (constante 1))))

(largo-sin-nombrar-la-lista '(a b c d e))      ; ⇒ 5

; La identidad es el neutro de componer, como el 0 de la suma: componer
; una lista de funciones empieza por ella.
; firma: (lista-de (a -> a)) -> (a -> a)
(define (compuesta fs)
  (plegar-derecha componer identidad fs))

((compuesta (list abs -)) 8)                   ; ⇒ 8
((compuesta '()) 8)                            ; ⇒ 8
((componer car identidad) '(x y))              ; ⇒ x
((componer identidad car) '(x y))              ; ⇒ x

; Una lista de funciones que se suman empieza por la función constante
; 0. elevada es la del ejercicio 5-5-16.
; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (lista-de (a -> numero)) -> (a -> numero)
(define (suma-de-funciones fs)
  (plegar-derecha (elevada +) (constante 0) fs))

((suma-de-funciones (list abs - identidad)) -3) ; ⇒ 3
((suma-de-funciones (list abs (constante 10))) -3)
                                               ; ⇒ 13
((suma-de-funciones '()) -3)                   ; ⇒ 0

; Un predicado constante también es útil: (constante #t) deja pasar a
; todos, y (constante #f), a ninguno. filtrar es el de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(filtrar (constante #t) '(3 1 4))              ; ⇒ (3 1 4)
(filtrar (constante #f) '(3 1 4))              ; ⇒ ()

; Una lista de respuestas ya es una lista de booleanos: la pregunta
; que se les hace es la identidad.
(filtrar identidad '(#t #f #t))                ; ⇒ (#t #t)

; Componer con una constante: si la constante va a la derecha, la otra
; función recibe siempre lo mismo, y el resultado también es constante.
; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

((componer (constante 3) sucesor) 10)          ; ⇒ 3
((componer sucesor (constante 3)) 10)          ; ⇒ 4
((componer sucesor (constante 3)) 'cualquiera) ; ⇒ 4
