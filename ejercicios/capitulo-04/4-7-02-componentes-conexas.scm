; fuentes: L99-P88, USM-T4-8, FRSF-guia2-ej39
;;; propuesto
; La barrera del grafo: usar vecinos y nodos, sin assq ni car sobre el
; grafo.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; El recorrido en profundidad de la sección.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

(define amistades
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))

; componentes: las componentes conexas de un grafo no dirigido. Cada una
; es el recorrido en profundidad desde su primer nodo, y van en el orden
; de nodos.
; firma: grafo -> (lista-de (lista-de nodo))
(define (componentes g)
  ...)

; firma: grafo -> natural
(define (cantidad-componentes g)
  ...)

; conexo?: ¿hay un camino entre cada par de nodos?
; firma: grafo -> booleano
(define (conexo? g)
  ...)
;;; solucion
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

(define amistades
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))

; componentes-desde: las componentes de los nodos de ns que no están en
; vistos, que son los nodos de las componentes ya armadas.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (componentes-desde ns g vistos)
  (cond ((null? ns) '())
        ((memq (car ns) vistos) (componentes-desde (cdr ns) g vistos))
        (else
         (let ((componente (recorrido-en-profundidad (car ns) g)))
           (cons componente
                 (componentes-desde (cdr ns) g (append componente vistos)))))))

; firma: grafo -> (lista-de (lista-de nodo))
(define (componentes g)
  (componentes-desde (nodos g) g '()))

; firma: grafo -> natural
(define (cantidad-componentes g)
  (length (componentes g)))

; Un grafo vacío no tiene ningún par de nodos sin camino: es conexo.
; firma: grafo -> booleano
(define (conexo? g)
  (<= (cantidad-componentes g) 1))
;;; alternativa un-solo-recorrido
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

(define amistades
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))

; primeros: los primeros k elementos de l.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeros k l)
  (if (= k 0)
      '()
      (cons (car l) (primeros (- k 1) (cdr l)))))

; Los visitados de todas las componentes van en una sola lista. Al
; recorrer desde un nodo nuevo, los nodos de su componente quedan
; adelante de los que ya estaban: son los primeros de la lista nueva.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de (lista-de nodo))
(define (componentes-desde ns g visitados)
  (cond ((null? ns) '())
        ((memq (car ns) visitados) (componentes-desde (cdr ns) g visitados))
        (else
         (let ((todos (visitados-desde (car ns) g visitados)))
           (cons (reverse (primeros (- (length todos) (length visitados)) todos))
                 (componentes-desde (cdr ns) g todos))))))

; firma: grafo -> (lista-de (lista-de nodo))
(define (componentes g)
  (componentes-desde (nodos g) g '()))

; firma: grafo -> natural
(define (cantidad-componentes g)
  (length (componentes g)))

; Conexo, sin armar las componentes: el recorrido desde el primer nodo
; los visita a todos (la pregunta de la guía de la cátedra).
; firma: grafo -> booleano
(define (conexo? g)
  (or (null? (nodos g))
      (= (length (recorrido-en-profundidad (car (nodos g)) g))
         (length (nodos g)))))
;;; pruebas
(define amistades-de-prueba
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))
(define islas-de-prueba '((a b) (b a c) (c b) (d) (e f) (f e)))
(define triangulo-de-prueba '((a b c) (b a c) (c a b)))
(probar "dos grupos de amigos" (componentes amistades-de-prueba)
        '((ana bruno dario carla) (eva fabio)))
(probar "un nodo aislado es una componente" (componentes islas-de-prueba)
        '((a b c) (d) (e f)))
(probar "un triángulo" (componentes triangulo-de-prueba) '((a b c)))
(probar "un grafo vacío" (componentes '()) '())
(probar "un solo nodo" (componentes '((x))) '((x)))
(probar "cantidad: dos grupos" (cantidad-componentes amistades-de-prueba) 2)
(probar "cantidad: tres islas" (cantidad-componentes islas-de-prueba) 3)
(probar "cantidad: el vacío" (cantidad-componentes '()) 0)
(probar "los amigos no son conexos" (conexo? amistades-de-prueba) #f)
(probar "el triángulo es conexo" (conexo? triangulo-de-prueba) #t)
(probar "un nodo solo es conexo" (conexo? '((x))) #t)
(probar "el vacío es conexo" (conexo? '()) #t)
(probar "dos nodos sin arista" (conexo? '((x) (y))) #f)
; Otra representación: (nodos aristas), con cada arista escrita una sola
; vez. Cambian vecinos y nodos; las tres funciones tienen que seguir
; andando.
(define (destinos-de-prueba n aristas)
  (cond ((null? aristas) '())
        ((eq? (car (car aristas)) n)
         (cons (cadr (car aristas)) (destinos-de-prueba n (cdr aristas))))
        (else (destinos-de-prueba n (cdr aristas)))))
(define (invertidas-de-prueba aristas)
  (if (null? aristas)
      '()
      (cons (list (cadr (car aristas)) (car (car aristas)))
            (invertidas-de-prueba (cdr aristas)))))
(define (vecinos n g)
  (destinos-de-prueba n (append (cadr g) (invertidas-de-prueba (cadr g)))))
(define (nodos g)
  (car g))
(define amistades-en-aristas
  '((ana bruno carla dario eva fabio)
    ((ana bruno) (ana carla) (bruno dario) (carla dario) (eva fabio))))
(probar "con la lista de aristas: dos grupos" (componentes amistades-en-aristas)
        '((ana bruno dario carla) (eva fabio)))
(probar "con la lista de aristas: un camino largo"
        (cantidad-componentes '((a b c d) ((c d) (a b) (b c))))
        1)
(probar "con la lista de aristas: sin aristas"
        (componentes '((a b c) ()))
        '((a) (b) (c)))
(probar "con la lista de aristas: conexo" (conexo? '((a b c d) ((c d) (a b) (b c)))) #t)
(probar "con la lista de aristas: no conexo" (conexo? amistades-en-aristas) #f)
