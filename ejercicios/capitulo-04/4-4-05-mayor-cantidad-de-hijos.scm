; fuentes: 61A-MT2-1.P3, CS3-sp94-f-P6, CS2500-F17-Ex2-3, UA06-C6-E1b/E2
;;; propuesto
; Escribir, cada una con su función para el bosque:
; A. mayor-ramificacion, la mayor cantidad de hijos de un nodo del
;    árbol (una hoja tiene 0 hijos);
; B. total-de-hijos, la suma de las cantidades de hijos de todos los
;    nodos;
; C. mayor-etiqueta, el mayor valor de un árbol de números;
;    mayor-etiqueta-bosque recibe un bosque NO vacío.
; D. Un arbusto es un número (una hoja, con su tamaño) o una lista de
;    arbustos (una horquilla, de la que salen sus ramas). Escribir
;    mayor-ramificacion-arbusto, la mayor cantidad de ramas que salen de
;    una horquilla, con mayor-ramificacion-ramas para una lista de
;    arbustos.
; (mayor-ramificacion
;   (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
;                                         (crea-nodo 2 '())))
;                      (crea-nodo 8 '())
;                      (crea-nodo 6 (list (crea-nodo 7 '()))))))  ; ⇒ 3
; (mayor-ramificacion-arbusto (list 4 (list 1 2 3 5) 6))       ; ⇒ 4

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

; firma: (arbol-nario-de a) -> natural
(define (mayor-ramificacion a)
  ...)

; firma: (bosque-de a) -> natural
(define (mayor-ramificacion-bosque b)
  ...)

; firma: (arbol-nario-de a) -> natural
(define (total-de-hijos a)
  ...)

; firma: (bosque-de a) -> natural
(define (total-de-hijos-bosque b)
  ...)

; firma: (arbol-nario-de numero) -> numero
(define (mayor-etiqueta a)
  ...)

; firma: (bosque-de numero) -> numero
(define (mayor-etiqueta-bosque b)
  ...)

; firma: arbusto -> natural
(define (mayor-ramificacion-arbusto r)
  ...)

; firma: (lista-de arbusto) -> natural
(define (mayor-ramificacion-ramas l)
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

; Los hijos de la raíz, o lo que tenga el nodo más ramificado de abajo.
; firma: (arbol-nario-de a) -> natural
(define (mayor-ramificacion a)
  (max (length (nodo-hijos a))
       (mayor-ramificacion-bosque (nodo-hijos a))))

; Un bosque vacío no tiene nodos: 0 sirve de neutro, porque ninguna
; cantidad de hijos es negativa.
; firma: (bosque-de a) -> natural
(define (mayor-ramificacion-bosque b)
  (if (null? b)
      0
      (max (mayor-ramificacion (car b))
           (mayor-ramificacion-bosque (cdr b)))))

; Los hijos de la raíz, más los hijos de los nodos de su bosque.
; firma: (arbol-nario-de a) -> natural
(define (total-de-hijos a)
  (+ (length (nodo-hijos a))
     (total-de-hijos-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (total-de-hijos-bosque b)
  (if (null? b)
      0
      (+ (total-de-hijos (car b))
         (total-de-hijos-bosque (cdr b)))))

; Una hoja es su propio máximo; un nodo con hijos compara su valor con
; el mayor de su bosque, que no está vacío.
; firma: (arbol-nario-de numero) -> numero
(define (mayor-etiqueta a)
  (if (nodo-hoja? a)
      (nodo-valor a)
      (max (nodo-valor a)
           (mayor-etiqueta-bosque (nodo-hijos a)))))

; El bosque no está vacío: el caso base es el bosque de un solo árbol.
; firma: (bosque-de numero) -> numero
(define (mayor-etiqueta-bosque b)
  (if (null? (cdr b))
      (mayor-etiqueta (car b))
      (max (mayor-etiqueta (car b))
           (mayor-etiqueta-bosque (cdr b)))))

; Una hoja del arbusto es un número: no salen ramas. Una horquilla es
; una lista: salen tantas ramas como su largo, y hay que mirar también
; dentro de cada rama.
; firma: arbusto -> natural
(define (mayor-ramificacion-arbusto r)
  (if (number? r)
      0
      (max (length r)
           (mayor-ramificacion-ramas r))))

; firma: (lista-de arbusto) -> natural
(define (mayor-ramificacion-ramas l)
  (if (null? l)
      0
      (max (mayor-ramificacion-arbusto (car l))
           (mayor-ramificacion-ramas (cdr l)))))
;;; alternativa contando-nodos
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

; firma: (arbol-nario-de a) -> natural
(define (cantidad-nodos-nario a)
  (+ 1 (cantidad-nodos-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (cantidad-nodos-bosque b)
  (if (null? b)
      0
      (+ (cantidad-nodos-nario (car b))
         (cantidad-nodos-bosque (cdr b)))))

; firma: (arbol-nario-de a) -> natural
(define (mayor-ramificacion a)
  (max (length (nodo-hijos a))
       (mayor-ramificacion-bosque (nodo-hijos a))))

; firma: (bosque-de a) -> natural
(define (mayor-ramificacion-bosque b)
  (if (null? b)
      0
      (max (mayor-ramificacion (car b))
           (mayor-ramificacion-bosque (cdr b)))))

; Cada nodo, salvo la raíz, es hijo de exactamente un nodo: hay un hijo
; por cada nodo que no es la raíz.
; firma: (arbol-nario-de a) -> natural
(define (total-de-hijos a)
  (- (cantidad-nodos-nario a) 1))

; En un bosque, cada árbol tiene una raíz que no es hija de nadie.
; firma: (bosque-de a) -> natural
(define (total-de-hijos-bosque b)
  (- (cantidad-nodos-bosque b) (length b)))

; Con un candidato: el mayor visto hasta ahora baja por el árbol.
; firma: (arbol-nario-de numero) numero -> numero
(define (mayor-etiqueta-desde a m)
  (mayor-etiqueta-bosque-desde (nodo-hijos a) (max m (nodo-valor a))))

; firma: (bosque-de numero) numero -> numero
(define (mayor-etiqueta-bosque-desde b m)
  (if (null? b)
      m
      (mayor-etiqueta-bosque-desde (cdr b) (mayor-etiqueta-desde (car b) m))))

; firma: (arbol-nario-de numero) -> numero
(define (mayor-etiqueta a)
  (mayor-etiqueta-desde a (nodo-valor a)))

; El primer árbol da el candidato inicial.
; firma: (bosque-de numero) -> numero
(define (mayor-etiqueta-bosque b)
  (mayor-etiqueta-bosque-desde (cdr b) (mayor-etiqueta (car b))))

; firma: arbusto -> natural
(define (mayor-ramificacion-arbusto r)
  (if (number? r)
      0
      (max (length r)
           (mayor-ramificacion-ramas r))))

; firma: (lista-de arbusto) -> natural
(define (mayor-ramificacion-ramas l)
  (if (null? l)
      0
      (max (mayor-ramificacion-arbusto (car l))
           (mayor-ramificacion-ramas (cdr l)))))
;;; pruebas
(probar "mayor-ramificacion de una hoja"
        (mayor-ramificacion (crea-nodo 4 '()))
        0)
(probar "mayor-ramificacion: la raíz tiene tres hijos, el 3 también"
        (mayor-ramificacion
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        3)
(probar "mayor-ramificacion: el nodo más ramificado está abajo"
        (mayor-ramificacion
         (crea-nodo 1 (list (crea-nodo 2 '())
                            (crea-nodo 3 (list (crea-nodo 4 '()) (crea-nodo 5 '())
                                               (crea-nodo 6 '()) (crea-nodo 7 '()))))))
        4)
(probar "mayor-ramificacion de una cadena"
        (mayor-ramificacion
         (crea-nodo 1 (list (crea-nodo 2 (list (crea-nodo 3 '()))))))
        1)
(probar "mayor-ramificacion-bosque del bosque vacío"
        (mayor-ramificacion-bosque '())
        0)
(probar "mayor-ramificacion-bosque de dos árboles"
        (mayor-ramificacion-bosque
         (list (crea-nodo 'x (list (crea-nodo 'y '()) (crea-nodo 'z '())))
               (crea-nodo 'w '())))
        2)
(probar "total-de-hijos de una hoja"
        (total-de-hijos (crea-nodo 4 '()))
        0)
(probar "total-de-hijos de numeros"
        (total-de-hijos
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        7)
(probar "total-de-hijos del árbol de L-99"
        (total-de-hijos
         (crea-nodo 'a (list (crea-nodo 'f (list (crea-nodo 'g '())))
                             (crea-nodo 'c '())
                             (crea-nodo 'b (list (crea-nodo 'd '())
                                                 (crea-nodo 'e '()))))))
        6)
(probar "total-de-hijos-bosque del bosque vacío"
        (total-de-hijos-bosque '())
        0)
(probar "total-de-hijos-bosque de dos árboles"
        (total-de-hijos-bosque
         (list (crea-nodo 'x (list (crea-nodo 'y '()) (crea-nodo 'z '())))
               (crea-nodo 'w (list (crea-nodo 'v '())))))
        3)
(probar "mayor-etiqueta de una hoja"
        (mayor-etiqueta (crea-nodo 4 '()))
        4)
(probar "mayor-etiqueta de numeros: el 8 está en una hoja"
        (mayor-etiqueta
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        8)
(probar "mayor-etiqueta en la raíz"
        (mayor-etiqueta
         (crea-nodo 9 (list (crea-nodo 3 '()) (crea-nodo 7 (list (crea-nodo 2 '()))))))
        9)
(probar "mayor-etiqueta con negativos: no hay un 0 que se cuele"
        (mayor-etiqueta
         (crea-nodo -5 (list (crea-nodo -3 '()) (crea-nodo -8 (list (crea-nodo -4 '()))))))
        -3)
(probar "mayor-etiqueta-bosque de un solo árbol"
        (mayor-etiqueta-bosque (list (crea-nodo -2 '())))
        -2)
(probar "mayor-etiqueta-bosque de tres árboles"
        (mayor-etiqueta-bosque
         (list (crea-nodo 1 '()) (crea-nodo 2 (list (crea-nodo 10 '()))) (crea-nodo 3 '())))
        10)
(probar "mayor-ramificacion-arbusto de una hoja"
        (mayor-ramificacion-arbusto 7)
        0)
(probar "mayor-ramificacion-arbusto de una horquilla sin ramas"
        (mayor-ramificacion-arbusto '())
        0)
(probar "mayor-ramificacion-arbusto: la horquilla de adentro tiene cuatro"
        (mayor-ramificacion-arbusto (list 4 (list 1 2 3 5) 6))
        4)
(probar "mayor-ramificacion-arbusto: la de afuera tiene más"
        (mayor-ramificacion-arbusto (list 1 (list 2 (list 3 4)) 5 6 7))
        5)
(probar "mayor-ramificacion-arbusto muy anidado"
        (mayor-ramificacion-arbusto (list (list (list (list 1 2 3)))))
        3)
(probar "mayor-ramificacion-ramas de una lista vacía"
        (mayor-ramificacion-ramas '())
        0)
(define (crea-nodo v hijos)
  (list v hijos))
(define (nodo-valor a)
  (car a))
(define (nodo-hijos a)
  (cadr a))
(probar "con otra representación: mayor-ramificacion"
        (mayor-ramificacion
         (crea-nodo 1 (list (crea-nodo 2 '())
                            (crea-nodo 3 (list (crea-nodo 4 '()) (crea-nodo 5 '())
                                               (crea-nodo 6 '()) (crea-nodo 7 '()))))))
        4)
(probar "con otra representación: total-de-hijos"
        (total-de-hijos
         (crea-nodo 5 (list (crea-nodo 3 (list (crea-nodo 1 '()) (crea-nodo 4 '())
                                               (crea-nodo 2 '())))
                            (crea-nodo 8 '())
                            (crea-nodo 6 (list (crea-nodo 7 '()))))))
        7)
(probar "con otra representación: mayor-etiqueta"
        (mayor-etiqueta
         (crea-nodo -5 (list (crea-nodo -3 '()) (crea-nodo -8 (list (crea-nodo -4 '()))))))
        -3)
