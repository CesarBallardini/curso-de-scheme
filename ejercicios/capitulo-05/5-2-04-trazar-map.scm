; fuentes: ML-6.22, ML-6.23
;;; predecir
(map (lambda (n) (+ n 1)) '(4 9 0))            ; ⇒ (5 10 1)
; La función que a cada n le hace corresponder n + 1, aplicada a cada elemento: (list (+ 4 1) (+ 9 1) (+ 0 1)).
(map (lambda (m) (- 1 m)) '(3 -2 1))           ; ⇒ (-2 3 0)
; Uno menos cada elemento, en ese orden: 1 − 3, 1 − (−2) y 1 − 1. No es lo mismo que cada elemento menos uno.
(list ((lambda (x) (/ x 2)) 6) ((lambda (x) (/ x 2)) 3))
                                               ; ⇒ (3 3/2)
; Es el paso del medio de la traza de (map (lambda (x) (/ x 2)) '(6 3)): la lambda escrita una vez por elemento, aplicada a cada uno. La mitad de 3 es el racional exacto 3/2.
(map (lambda (x) (/ 1 x)) '(4 -5 1/3))         ; ⇒ (1/4 -1/5 3)
; El recíproco de cada uno: el de -5 es -1/5, y el de 1/3 es 3.
(map (lambda (x) (/ 1 x)) '(2 0 8))            ; ⇒ error
; El segundo elemento es 0, y 1/0 no existe: el error interrumpe todo el map, que no devuelve una lista con un hueco.
(map (lambda (x) (= x 0)) '(0 6 0 -1))         ; ⇒ (#t #f #t #f)
; Una comparación da un booleano: el resultado es una lista de booleanos del mismo largo.
(map (lambda (a) (< a 0)) '(-7 2 0))           ; ⇒ (#t #f #f)
; 0 no es menor que 0.
(map (lambda (a) (cons a '())) '(7 8 9))       ; ⇒ ((7) (8) (9))
; Cada elemento, solo en una lista: la lista unitaria de cada uno.
(map (lambda (a) (list a)) '(x (y z)))         ; ⇒ ((x) ((y z)))
; La lista unitaria de una lista es una lista con un solo elemento, que es la lista entera.
(map (lambda (s) (cons 0 s)) '((1 2) () (5)))  ; ⇒ ((0 1 2) (0) (0 5))
; Los elementos son listas, y a cada una se le antepone un 0. La vacía da (0).
(map (lambda (x) 'listo) '(1 2 3))             ; ⇒ (listo listo listo)
; La lambda no usa su argumento: devuelve siempre el mismo símbolo, una vez por elemento.
(map (lambda (x) x) '())                       ; ⇒ ()
; Sobre la vacía, la función no se aplica nunca: el resultado es la vacía, sea cual sea la función.
(map (lambda (x y) (- x y)) '(10 20 30) '(1 2 3)) ; ⇒ (9 18 27)
; Con dos listas, la lambda recibe un elemento de cada una, en la misma posición.
(map (lambda (x y) (* x y)) '(1 2 3))          ; ⇒ error
; La lambda pide dos argumentos, y map con una sola lista le pasa uno por vez.
(map (lambda (x) (+ x 1)) '(1 dos 3))          ; ⇒ error
; map no mira los elementos: la lambda recibe el símbolo dos, y + no suma símbolos.
(map (lambda (x) (if (even? x) 'par 'impar)) '(3 8 5)) ; ⇒ (impar par impar)
; La lambda puede tener cualquier cuerpo: aquí, un if que elige entre dos símbolos.
(map (lambda (f) (f -4)) (list abs (lambda (x) (* x x)))) ; ⇒ (4 16)
; Los elementos son funciones, y la lambda aplica cada una a -4.
(define multiplicadores (map (lambda (k) (lambda (x) (* k x))) '(2 3 10)))
(length multiplicadores)                       ; ⇒ 3
; map devuelve una lista de tres elementos, uno por número; que cada elemento sea un procedimiento no cambia el largo.
(car multiplicadores)                          ; ⇒ procedimiento
; El primero es la función que multiplica por 2: (lambda (x) (* 2 x)), todavía sin aplicar.
((car multiplicadores) 7)                      ; ⇒ 14
; Ahora sí se aplica a 7.
(map (lambda (f) (f 5)) multiplicadores)       ; ⇒ (10 15 50)
; Cada multiplicador, aplicado a 5.
