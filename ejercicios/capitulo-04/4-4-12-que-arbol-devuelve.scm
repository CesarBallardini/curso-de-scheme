; fuentes: 61A-F1.P4, 61A-F3.P5, HtDP1e-ext-15
; Predecir el árbol que devuelven dos funciones con nombres provisorios,
; misterio y enigma, y después elegir para cada una un nombre que diga
; qué devuelve.
;;; contexto
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (arbol-nario-de a) -> booleano
(define (nodo-hoja? a)
  (null? (nodo-hijos a)))

; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (misterio a)
  (misterio-desde a 0))

; firma: (arbol-nario-de numero) numero -> (arbol-nario-de numero)
(define (misterio-desde a arriba)
  (let ((nuevo (+ (nodo-valor a) arriba)))
    (crea-nodo nuevo (misterio-bosque (nodo-hijos a) nuevo))))

; firma: (bosque-de numero) numero -> (bosque-de numero)
(define (misterio-bosque b arriba)
  (if (null? b)
      '()
      (cons (misterio-desde (car b) arriba)
            (misterio-bosque (cdr b) arriba))))

; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (enigma a)
  (if (nodo-hoja? a)
      (crea-nodo (nodo-valor a) '())
      (crea-nodo (+ (nodo-valor a) 100)
                 (enigma-bosque (cdr (nodo-hijos a))))))

; firma: (bosque-de numero) -> (bosque-de numero)
(define (enigma-bosque b)
  (if (null? b)
      '()
      (cons (enigma (car b))
            (enigma-bosque (cdr b)))))

; arbol-a es (3 (2 (1) (4)) (1 (5) (0 (2)))).
(define arbol-a
  (crea-nodo 3 (list (crea-nodo 2 (list (crea-nodo 1 '()) (crea-nodo 4 '())))
                     (crea-nodo 1 (list (crea-nodo 5 '())
                                        (crea-nodo 0 (list (crea-nodo 2 '()))))))))

; arbol-b es (1 (2 (5)) (3 (6) (7 (9) (8))) (4 (8))).
(define arbol-b
  (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 5 '())))
                     (crea-nodo 3 (list (crea-nodo 6 '())
                                        (crea-nodo 7 (list (crea-nodo 9 '())
                                                           (crea-nodo 8 '())))))
                     (crea-nodo 4 (list (crea-nodo 8 '()))))))
;;; predecir
; Cada árbol, escrito como lo escribe el intérprete: (valor hijo …).
(misterio (crea-nodo 7 '()))                            ; ⇒ (7)
; Una hoja: arriba es 0, y el nodo nuevo vale 7 + 0, sin hijos. misterio-bosque del bosque vacío da ().
(misterio-desde (crea-nodo 2 (list (crea-nodo 1 '()))) 10) ; ⇒ (12 (13))
; La raíz vale 2 + 10 = 12, y su hijo recibe 12 como arriba: 1 + 12 = 13. Cada nodo nuevo pasa a sus hijos su propio valor nuevo, no el viejo.
(misterio arbol-a)                                      ; ⇒ (3 (5 (6) (9)) (4 (9) (4 (6))))
; Cada nodo queda con la suma de su valor y los de todos sus ancestros: la suma del camino que baja de la raíz hasta él. El 2 de abajo pasa por 3, 1 y 0: 3 + 1 + 0 + 2 = 6. En las hojas quedan las sumas de los caminos del ejercicio 4-4-09.
(enigma (crea-nodo 7 '()))                              ; ⇒ (7)
; Una hoja se copia tal cual: el + 100 es solo para los nodos con hijos.
(enigma (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '())))) ; ⇒ (101 (3))
; La raíz tiene hijos: vale 101, y su bosque pierde el primer árbol, el 2, con el cdr. Queda el 3, una hoja.
(enigma (crea-nodo 5 (list (crea-nodo 6 '()))))         ; ⇒ (105)
; El 5 tiene un hijo, así que suma 100; el cdr de su bosque de un árbol es la lista vacía. El resultado tiene la forma de una hoja, aunque el 5 no lo era.
(enigma arbol-b)                                        ; ⇒ (101 (103 (107 (8))) (104))
; El 1 suma 100 y pierde al 2 con todo lo que cuelga de él. El 3 suma 100 y pierde al 6; el 7 suma 100 y pierde al 9, y el 8 es una hoja que queda igual. El 4 suma 100 y pierde a su único hijo.
(enigma (enigma arbol-b))                               ; ⇒ (201 (104))
; Sobre el resultado anterior: el 101 tiene hijos, suma 100 y pierde al 103 con su rama. El 104 ya es una hoja y queda igual.
(misterio (enigma arbol-b))                             ; ⇒ (101 (204 (311 (319))) (205))
; Primero enigma, con el resultado de arriba; después misterio acumula: 101 + 103 = 204, 204 + 107 = 311, 311 + 8 = 319, y 101 + 104 = 205.
;;; clasificar
; Un nombre para cada función, que diga qué devuelve.
; opciones: con-sumas-desde-la-raiz, suma-de-ancestros, sumar-ancestros, sin-primeros-hijos, podar-primero, caminos
"misterio"                                              ; ⇒ con-sumas-desde-la-raiz
; Devuelve un árbol de la misma forma, con la suma del camino desde la raíz en cada nodo. suma-de-ancestros diría que devuelve un número, sumar-ancestros es una orden, y caminos ya nombra la lista de caminos del ejemplo 4-4-caminos.
"enigma"                                                ; ⇒ sin-primeros-hijos
; Devuelve el árbol sin el primer hijo de cada nodo que conserva, con 100 más en los nodos que tenían hijos. podar-primero es una orden. El nombre no dice lo del 100: un buen nombre dice lo principal, y el comentario de la firma, el resto.
