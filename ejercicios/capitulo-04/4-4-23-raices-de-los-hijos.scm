; fuentes: UA-P08-E4
;;; propuesto
; En un árbol n-ario de números:
; A. suma-de-raices, la suma de los valores de las raíces de los árboles
;    de un bosque (sin bajar más), y con ella suma-de-raices-de-hijos, la
;    suma de los valores de los hijos de un nodo; una hoja da 0.
; B. supera-a-sus-hijos?, si el valor de un nodo es mayor que la suma de
;    las raíces de sus hijos (una hoja, si su valor es mayor que 0); y
;    todos-superan?, si todos los nodos del árbol lo cumplen, con
;    todos-superan-bosque?.
; C. marcas-nario, el árbol de la misma forma con un 1 en cada nodo que
;    supera a sus hijos y un 0 en cada uno que no, con marcas-bosque.
; (marcas-nario
;   (crea-nodo 30 (list (crea-nodo 4 '())
;                       (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 8 '())))
;                       (crea-nodo 10 (list (crea-nodo 9 '()))))))
; ⇒ (1 (1) (0 (1) (1)) (1 (1)))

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

; firma: (bosque-de numero) -> numero
(define (suma-de-raices b)
  ...)

; firma: (arbol-nario-de numero) -> numero
(define (suma-de-raices-de-hijos a)
  ...)

; firma: (arbol-nario-de numero) -> booleano
(define (supera-a-sus-hijos? a)
  ...)

; firma: (arbol-nario-de numero) -> booleano
(define (todos-superan? a)
  ...)

; firma: (bosque-de numero) -> booleano
(define (todos-superan-bosque? b)
  ...)

; firma: (arbol-nario-de numero) -> (arbol-nario-de natural)
(define (marcas-nario a)
  ...)

; firma: (bosque-de numero) -> (bosque-de natural)
(define (marcas-bosque b)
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

; Una recursión sobre la lista de árboles, que no baja dentro de ellos:
; de cada árbol solo importa el valor de su raíz.
; firma: (bosque-de numero) -> numero
(define (suma-de-raices b)
  (if (null? b)
      0
      (+ (nodo-valor (car b))
         (suma-de-raices (cdr b)))))

; firma: (arbol-nario-de numero) -> numero
(define (suma-de-raices-de-hijos a)
  (suma-de-raices (nodo-hijos a)))

; Una pregunta sobre un solo nodo, sin recursión sobre el árbol.
; firma: (arbol-nario-de numero) -> booleano
(define (supera-a-sus-hijos? a)
  (> (nodo-valor a) (suma-de-raices-de-hijos a)))

; firma: (arbol-nario-de numero) -> booleano
(define (todos-superan? a)
  (and (supera-a-sus-hijos? a)
       (todos-superan-bosque? (nodo-hijos a))))

; firma: (bosque-de numero) -> booleano
(define (todos-superan-bosque? b)
  (or (null? b)
      (and (todos-superan? (car b))
           (todos-superan-bosque? (cdr b)))))

; firma: (arbol-nario-de numero) -> (arbol-nario-de natural)
(define (marcas-nario a)
  (crea-nodo (if (supera-a-sus-hijos? a) 1 0)
             (marcas-bosque (nodo-hijos a))))

; firma: (bosque-de numero) -> (bosque-de natural)
(define (marcas-bosque b)
  (if (null? b)
      '()
      (cons (marcas-nario (car b))
            (marcas-bosque (cdr b)))))
;;; alternativa desde-las-marcas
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

; firma: (bosque-de numero) -> numero
(define (suma-de-raices b)
  (if (null? b)
      0
      (+ (nodo-valor (car b))
         (suma-de-raices (cdr b)))))

; firma: (arbol-nario-de numero) -> numero
(define (suma-de-raices-de-hijos a)
  (suma-de-raices (nodo-hijos a)))

; firma: (arbol-nario-de numero) -> booleano
(define (supera-a-sus-hijos? a)
  (> (nodo-valor a) (suma-de-raices-de-hijos a)))

; firma: (arbol-nario-de numero) -> (arbol-nario-de natural)
(define (marcas-nario a)
  (crea-nodo (if (supera-a-sus-hijos? a) 1 0)
             (marcas-bosque (nodo-hijos a))))

; firma: (bosque-de numero) -> (bosque-de natural)
(define (marcas-bosque b)
  (if (null? b)
      '()
      (cons (marcas-nario (car b))
            (marcas-bosque (cdr b)))))

; Todos superan si el producto de las marcas es 1: un solo 0 lo anula.
; firma: (arbol-nario-de natural) -> natural
(define (producto-nario a)
  (* (nodo-valor a) (producto-bosque (nodo-hijos a))))

; firma: (bosque-de natural) -> natural
(define (producto-bosque b)
  (if (null? b)
      1
      (* (producto-nario (car b))
         (producto-bosque (cdr b)))))

; firma: (arbol-nario-de numero) -> booleano
(define (todos-superan? a)
  (= 1 (producto-nario (marcas-nario a))))

; firma: (bosque-de numero) -> booleano
(define (todos-superan-bosque? b)
  (= 1 (producto-bosque (marcas-bosque b))))
;;; pruebas
(probar "suma-de-raices del bosque vacío"
        (suma-de-raices '())
        0)
(probar "suma-de-raices no baja dentro de los árboles"
        (suma-de-raices (list (crea-nodo 4 '())
                              (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 6 '())))
                              (crea-nodo 10 (list (crea-nodo 9 '())))))
        26)
(probar "suma-de-raices-de-hijos de una hoja"
        (suma-de-raices-de-hijos (crea-nodo 8 '()))
        0)
(probar "suma-de-raices-de-hijos de un nodo con dos hijos"
        (suma-de-raices-de-hijos (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 6 '()))))
        11)
(probar "supera-a-sus-hijos?: 12 contra 5 + 8"
        (supera-a-sus-hijos? (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 8 '()))))
        #f)
(probar "supera-a-sus-hijos?: no mira a los nietos"
        (supera-a-sus-hijos?
         (crea-nodo 10 (list (crea-nodo 9 (list (crea-nodo 100 '()))))))
        #t)
(probar "supera-a-sus-hijos?: una hoja positiva"
        (supera-a-sus-hijos? (crea-nodo 3 '()))
        #t)
(probar "supera-a-sus-hijos?: una hoja en 0"
        (supera-a-sus-hijos? (crea-nodo 0 '()))
        #f)
(probar "todos-superan? cuando todos superan"
        (todos-superan?
         (crea-nodo 30 (list (crea-nodo 4 '())
                             (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 6 '())))
                             (crea-nodo 10 (list (crea-nodo 9 '()))))))
        #t)
(probar "todos-superan?: el 12 no supera a 5 + 8"
        (todos-superan?
         (crea-nodo 30 (list (crea-nodo 4 '())
                             (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 8 '())))
                             (crea-nodo 10 (list (crea-nodo 9 '()))))))
        #f)
(probar "todos-superan?: la raíz no supera"
        (todos-superan? (crea-nodo 5 (list (crea-nodo 3 '()) (crea-nodo 2 '()))))
        #f)
(probar "todos-superan?: una hoja en 0, abajo"
        (todos-superan? (crea-nodo 5 (list (crea-nodo 1 (list (crea-nodo 0 '()))))))
        #f)
(probar "todos-superan-bosque? del bosque vacío"
        (todos-superan-bosque? '())
        #t)
(probar "marcas-nario de una hoja"
        (marcas-nario (crea-nodo 7 '()))
        '(1))
(probar "marcas-nario con todos que superan"
        (marcas-nario
         (crea-nodo 30 (list (crea-nodo 4 '())
                             (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 6 '())))
                             (crea-nodo 10 (list (crea-nodo 9 '()))))))
        '(1 (1) (1 (1) (1)) (1 (1))))
(probar "marcas-nario con un 0 en el medio"
        (marcas-nario
         (crea-nodo 30 (list (crea-nodo 4 '())
                             (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 8 '())))
                             (crea-nodo 10 (list (crea-nodo 9 '()))))))
        '(1 (1) (0 (1) (1)) (1 (1))))
(probar "marcas-nario con negativos"
        (marcas-nario (crea-nodo -1 (list (crea-nodo -3 '()) (crea-nodo -2 '()))))
        '(1 (0) (0)))
(probar "marcas-bosque del bosque vacío"
        (marcas-bosque '())
        '())
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: suma-de-raices-de-hijos"
        (suma-de-raices-de-hijos (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 6 '()))))
        11)
(probar "con otra representación: todos-superan?"
        (todos-superan?
         (crea-nodo 30 (list (crea-nodo 4 '())
                             (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 8 '())))
                             (crea-nodo 10 (list (crea-nodo 9 '()))))))
        #f)
(probar "con otra representación: marcas-nario"
        (marcas-nario
         (crea-nodo 30 (list (crea-nodo 4 '())
                             (crea-nodo 12 (list (crea-nodo 5 '()) (crea-nodo 8 '())))
                             (crea-nodo 10 (list (crea-nodo 9 '()))))))
        (crea-nodo 1 (list (crea-nodo 1 '())
                           (crea-nodo 0 (list (crea-nodo 1 '()) (crea-nodo 1 '())))
                           (crea-nodo 1 (list (crea-nodo 1 '()))))))
