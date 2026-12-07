; fuentes: 61A-MT2-2.P4, CS3-sp94-mt2-P4, PY-mb-proj.tree-sums
;;; propuesto
; En un árbol n-ario de números, la suma de un camino es la suma de los
; valores del camino que baja de la raíz a una hoja. Escribir:
; A. incrementadas, la lista de números l con v sumado a cada uno;
; B. sumas-de-caminos, la lista de las sumas de los caminos, una por
;    hoja, de izquierda a derecha, con sumas-de-caminos-bosque;
; C. mayor-suma-de-camino y menor-suma-de-camino, la mayor y la menor
;    de esas sumas, sin armar la lista de B, cada una con su función
;    para un bosque NO vacío.
; (sumas-de-caminos
;   (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
;                                         (crea-nodo 2 '())))
;                      (crea-nodo 8 '())
;                      (crea-nodo 6 (list (crea-nodo 7 '()))))))  ; ⇒ (9 12 10 13 18)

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

; firma: numero (lista-de numero) -> (lista-de numero)
(define (incrementadas v l)
  ...)

; firma: (arbol-nario-de numero) -> (lista-de numero)
(define (sumas-de-caminos a)
  ...)

; firma: (bosque-de numero) -> (lista-de numero)
(define (sumas-de-caminos-bosque b)
  ...)

; firma: (arbol-nario-de numero) -> numero
(define (mayor-suma-de-camino a)
  ...)

; firma: (bosque-de numero) -> numero
(define (mayor-suma-de-camino-bosque b)
  ...)

; firma: (arbol-nario-de numero) -> numero
(define (menor-suma-de-camino a)
  ...)

; firma: (bosque-de numero) -> numero
(define (menor-suma-de-camino-bosque b)
  ...)
;;; solucion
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

; Una recursión sobre una lista, como con-raiz-adelante de 4-4-caminos.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (incrementadas v l)
  (if (null? l)
      '()
      (cons (+ v (car l))
            (incrementadas v (cdr l)))))

; Una hoja tiene un solo camino, que suma su valor. Un nodo con hijos
; tiene las sumas de su bosque, cada una con su valor sumado.
; firma: (arbol-nario-de numero) -> (lista-de numero)
(define (sumas-de-caminos a)
  (if (nodo-hoja? a)
      (list (nodo-valor a))
      (incrementadas (nodo-valor a)
                     (sumas-de-caminos-bosque (nodo-hijos a)))))

; firma: (bosque-de numero) -> (lista-de numero)
(define (sumas-de-caminos-bosque b)
  (if (null? b)
      '()
      (append (sumas-de-caminos (car b))
              (sumas-de-caminos-bosque (cdr b)))))

; El valor de la raíz, más el mejor camino de su bosque si tiene hijos.
; firma: (arbol-nario-de numero) -> numero
(define (mayor-suma-de-camino a)
  (if (nodo-hoja? a)
      (nodo-valor a)
      (+ (nodo-valor a)
         (mayor-suma-de-camino-bosque (nodo-hijos a)))))

; El bosque no está vacío: el caso base es el de un solo árbol.
; firma: (bosque-de numero) -> numero
(define (mayor-suma-de-camino-bosque b)
  (if (null? (cdr b))
      (mayor-suma-de-camino (car b))
      (max (mayor-suma-de-camino (car b))
           (mayor-suma-de-camino-bosque (cdr b)))))

; firma: (arbol-nario-de numero) -> numero
(define (menor-suma-de-camino a)
  (if (nodo-hoja? a)
      (nodo-valor a)
      (+ (nodo-valor a)
         (menor-suma-de-camino-bosque (nodo-hijos a)))))

; firma: (bosque-de numero) -> numero
(define (menor-suma-de-camino-bosque b)
  (if (null? (cdr b))
      (menor-suma-de-camino (car b))
      (min (menor-suma-de-camino (car b))
           (menor-suma-de-camino-bosque (cdr b)))))
;;; alternativa suma-hacia-abajo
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

; firma: numero (lista-de numero) -> (lista-de numero)
(define (incrementadas v l)
  (if (null? l)
      '()
      (cons (+ v (car l))
            (incrementadas v (cdr l)))))

; s es la suma del camino desde la raíz del árbol entero hasta el padre
; de a. En una hoja, el camino termina: su suma es s más su valor.
; firma: (arbol-nario-de numero) numero -> (lista-de numero)
(define (sumas-desde a s)
  (if (nodo-hoja? a)
      (list (+ s (nodo-valor a)))
      (sumas-desde-bosque (nodo-hijos a) (+ s (nodo-valor a)))))

; Todos los árboles del bosque reciben la misma suma: la de su padre.
; firma: (bosque-de numero) numero -> (lista-de numero)
(define (sumas-desde-bosque b s)
  (if (null? b)
      '()
      (append (sumas-desde (car b) s)
              (sumas-desde-bosque (cdr b) s))))

; firma: (arbol-nario-de numero) -> (lista-de numero)
(define (sumas-de-caminos a)
  (sumas-desde a 0))

; firma: (bosque-de numero) -> (lista-de numero)
(define (sumas-de-caminos-bosque b)
  (sumas-desde-bosque b 0))

; firma: (arbol-nario-de numero) numero -> numero
(define (mayor-desde a s)
  (if (nodo-hoja? a)
      (+ s (nodo-valor a))
      (mayor-desde-bosque (nodo-hijos a) (+ s (nodo-valor a)))))

; firma: (bosque-de numero) numero -> numero
(define (mayor-desde-bosque b s)
  (if (null? (cdr b))
      (mayor-desde (car b) s)
      (max (mayor-desde (car b) s)
           (mayor-desde-bosque (cdr b) s))))

; firma: (arbol-nario-de numero) numero -> numero
(define (menor-desde a s)
  (if (nodo-hoja? a)
      (+ s (nodo-valor a))
      (menor-desde-bosque (nodo-hijos a) (+ s (nodo-valor a)))))

; firma: (bosque-de numero) numero -> numero
(define (menor-desde-bosque b s)
  (if (null? (cdr b))
      (menor-desde (car b) s)
      (min (menor-desde (car b) s)
           (menor-desde-bosque (cdr b) s))))

; firma: (arbol-nario-de numero) -> numero
(define (mayor-suma-de-camino a)
  (mayor-desde a 0))

; firma: (bosque-de numero) -> numero
(define (mayor-suma-de-camino-bosque b)
  (mayor-desde-bosque b 0))

; firma: (arbol-nario-de numero) -> numero
(define (menor-suma-de-camino a)
  (menor-desde a 0))

; firma: (bosque-de numero) -> numero
(define (menor-suma-de-camino-bosque b)
  (menor-desde-bosque b 0))
;;; alternativa con-caminos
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

; firma: numero (lista-de numero) -> (lista-de numero)
(define (incrementadas v l)
  (if (null? l)
      '()
      (cons (+ v (car l))
            (incrementadas v (cdr l)))))

; Los caminos de 4-4-caminos.
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (con-raiz-adelante v caminos)
  (if (null? caminos)
      '()
      (cons (cons v (car caminos))
            (con-raiz-adelante v (cdr caminos)))))

; firma: (arbol-nario-de a) -> (lista-de (lista-de a))
(define (caminos a)
  (if (nodo-hoja? a)
      (list (list (nodo-valor a)))
      (con-raiz-adelante (nodo-valor a)
                         (caminos-bosque (nodo-hijos a)))))

; firma: (bosque-de a) -> (lista-de (lista-de a))
(define (caminos-bosque b)
  (if (null? b)
      '()
      (append (caminos (car b))
              (caminos-bosque (cdr b)))))

; Después, todo es trabajo sobre listas.
; firma: (lista-de numero) -> numero
(define (suma-de-lista l)
  (if (null? l)
      0
      (+ (car l) (suma-de-lista (cdr l)))))

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (sumas-de-cada caminos)
  (if (null? caminos)
      '()
      (cons (suma-de-lista (car caminos))
            (sumas-de-cada (cdr caminos)))))

; firma: (lista-de numero) -> numero
(define (mayor-de-lista l)
  (if (null? (cdr l))
      (car l)
      (max (car l) (mayor-de-lista (cdr l)))))

; firma: (lista-de numero) -> numero
(define (menor-de-lista l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (menor-de-lista (cdr l)))))

; firma: (arbol-nario-de numero) -> (lista-de numero)
(define (sumas-de-caminos a)
  (sumas-de-cada (caminos a)))

; firma: (bosque-de numero) -> (lista-de numero)
(define (sumas-de-caminos-bosque b)
  (sumas-de-cada (caminos-bosque b)))

; firma: (arbol-nario-de numero) -> numero
(define (mayor-suma-de-camino a)
  (mayor-de-lista (sumas-de-caminos a)))

; firma: (bosque-de numero) -> numero
(define (mayor-suma-de-camino-bosque b)
  (mayor-de-lista (sumas-de-caminos-bosque b)))

; firma: (arbol-nario-de numero) -> numero
(define (menor-suma-de-camino a)
  (menor-de-lista (sumas-de-caminos a)))

; firma: (bosque-de numero) -> numero
(define (menor-suma-de-camino-bosque b)
  (menor-de-lista (sumas-de-caminos-bosque b)))
;;; pruebas
(probar "incrementadas de la lista vacía"
        (incrementadas 5 '())
        '())
(probar "incrementadas de tres números"
        (incrementadas 5 '(4 7 -1))
        '(9 12 4))
(probar "incrementadas con 0 no cambia"
        (incrementadas 0 '(1 2))
        '(1 2))
(probar "sumas-de-caminos de una hoja"
        (sumas-de-caminos (crea-nodo 4 '()))
        '(4))
(probar "sumas-de-caminos de numeros"
        (sumas-de-caminos
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        '(9 12 10 13 18))
(probar "sumas-de-caminos de una cadena"
        (sumas-de-caminos
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()))))))
        '(6))
(probar "sumas-de-caminos con negativos y racionales"
        (sumas-de-caminos
         (crea-nodo -2 (list (crea-nodo 1/2 '()) (crea-nodo 3 (list (crea-nodo -4 '()))))))
        '(-3/2 -3))
(probar "sumas-de-caminos-bosque del bosque vacío"
        (sumas-de-caminos-bosque '())
        '())
(probar "sumas-de-caminos-bosque de dos árboles"
        (sumas-de-caminos-bosque
         (list (crea-nodo 1 (list (crea-nodo 1 '()) (crea-nodo 2 '()))) (crea-nodo 10 '())))
        '(2 3 10))
(probar "mayor-suma-de-camino de una hoja"
        (mayor-suma-de-camino (crea-nodo -7 '()))
        -7)
(probar "mayor-suma-de-camino de numeros"
        (mayor-suma-de-camino
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        18)
(probar "mayor-suma-de-camino: la hoja más grande no está en el mejor camino"
        (mayor-suma-de-camino
         (crea-nodo 0 (list (crea-nodo 1 (list (crea-nodo 9 '())))
                            (crea-nodo 20 (list (crea-nodo 2 '()) (crea-nodo -30 '()))))))
        22)
(probar "mayor-suma-de-camino: todos negativos"
        (mayor-suma-de-camino
         (crea-nodo -1 (list (crea-nodo -5 '()) (crea-nodo -2 (list (crea-nodo -1 '()))))))
        -4)
(probar "mayor-suma-de-camino-bosque de un árbol"
        (mayor-suma-de-camino-bosque (list (crea-nodo 3 (list (crea-nodo 4 '())))))
        7)
(probar "menor-suma-de-camino de una hoja"
        (menor-suma-de-camino (crea-nodo 4 '()))
        4)
(probar "menor-suma-de-camino de numeros"
        (menor-suma-de-camino
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        9)
(probar "menor-suma-de-camino: el camino más corto no es el menor"
        (menor-suma-de-camino
         (crea-nodo 10 (list (crea-nodo 1 '())
                             (crea-nodo 2 (list (crea-nodo -6 (list (crea-nodo 1 '()))))))))
        7)
(probar "menor-suma-de-camino-bosque de dos árboles"
        (menor-suma-de-camino-bosque (list (crea-nodo 3 '()) (crea-nodo 1 (list (crea-nodo 1 '())))))
        2)
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: sumas-de-caminos"
        (sumas-de-caminos
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        '(9 12 10 13 18))
(probar "con otra representación: mayor-suma-de-camino"
        (mayor-suma-de-camino
         (crea-nodo 0 (list (crea-nodo 1 (list (crea-nodo 9 '())))
                            (crea-nodo 20 (list (crea-nodo 2 '()) (crea-nodo -30 '()))))))
        22)
(probar "con otra representación: menor-suma-de-camino"
        (menor-suma-de-camino
         (crea-nodo 10 (list (crea-nodo 1 '())
                             (crea-nodo 2 (list (crea-nodo -6 (list (crea-nodo 1 '()))))))))
        7)
