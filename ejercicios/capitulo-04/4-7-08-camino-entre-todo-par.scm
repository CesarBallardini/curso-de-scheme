; fuentes: HtDP2e-ej-472
;;; propuesto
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

; El camino de la sección, con definiciones internas.
; firma: nodo nodo grafo -> (lista-de nodo) o #f
(define (camino origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (list destino))
          ((memq n evitados) #f)
          (else
           (let ((resto (desde-alguno (vecinos n g) (cons n evitados))))
             (if resto
                 (cons n resto)
                 #f)))))
  (define (desde-alguno ns evitados)
    (if (null? ns)
        #f
        (or (desde (car ns) evitados)
            (desde-alguno (cdr ns) evitados))))
  (desde origen '()))

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; Parte A. Casos de prueba para camino: cada caso es una lista
; (origen destino grafo resultado), con el resultado que tiene que dar
; (camino origen destino grafo).
(define casos-de-camino
  '((... ... ... ...)))

; Parte B. ¿Hay un camino de cada nodo a cada uno de los otros?
; firma: grafo -> booleano
(define (camino-entre-todo-par? g)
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

; firma: nodo nodo grafo -> (lista-de nodo) o #f
(define (camino origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (list destino))
          ((memq n evitados) #f)
          (else
           (let ((resto (desde-alguno (vecinos n g) (cons n evitados))))
             (if resto
                 (cons n resto)
                 #f)))))
  (define (desde-alguno ns evitados)
    (if (null? ns)
        #f
        (or (desde (car ns) evitados)
            (desde-alguno (cdr ns) evitados))))
  (desde origen '()))

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; Un caso por cada cosa que puede salir mal: un vecino directo, un camino
; largo, uno que obliga a volver atrás, origen igual a destino, y dos
; sin camino (uno en un nodo sin salida).
(define casos-de-camino
  '((a b ((a b) (b c d) (c e) (d a e) (e a)) (a b))
    (c d ((a b) (b c d) (c e) (d a e) (e a)) (c e a b d))
    (prolog noticias
            ((inicio cursos noticias) (cursos scheme prolog) (scheme ejercicios inicio)
             (prolog inicio) (ejercicios scheme) (noticias))
            (prolog inicio noticias))
    (a a ((a b) (b c d) (c e) (d a e) (e a)) (a))
    (noticias inicio
              ((inicio cursos noticias) (cursos scheme prolog) (scheme ejercicios inicio)
               (prolog inicio) (ejercicios scheme) (noticias))
              #f)
    (x z ((x y) (y x) (z)) #f)))

; llega-a-todos?: ¿hay camino de n a cada nodo de ns?
; firma: nodo (lista-de nodo) grafo -> booleano
(define (llega-a-todos? n ns g)
  (or (null? ns)
      (and (if (camino n (car ns) g) #t #f)
           (llega-a-todos? n (cdr ns) g))))

; todos-llegan?: ¿llega cada nodo de origenes a todos los nodos?
; firma: (lista-de nodo) grafo -> booleano
(define (todos-llegan? origenes g)
  (or (null? origenes)
      (and (llega-a-todos? (car origenes) (nodos g) g)
           (todos-llegan? (cdr origenes) g))))

; Pedir el camino de un nodo a sí mismo no molesta: siempre lo hay.
; firma: grafo -> booleano
(define (camino-entre-todo-par? g)
  (todos-llegan? (nodos g) g))
;;; alternativa con-recorridos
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

; firma: nodo nodo grafo -> (lista-de nodo) o #f
(define (camino origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (list destino))
          ((memq n evitados) #f)
          (else
           (let ((resto (desde-alguno (vecinos n g) (cons n evitados))))
             (if resto
                 (cons n resto)
                 #f)))))
  (define (desde-alguno ns evitados)
    (if (null? ns)
        #f
        (or (desde (car ns) evitados)
            (desde-alguno (cdr ns) evitados))))
  (desde origen '()))

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

(define casos-de-camino
  '((a b ((a b) (b c d) (c e) (d a e) (e a)) (a b))
    (c d ((a b) (b c d) (c e) (d a e) (e a)) (c e a b d))
    (prolog noticias
            ((inicio cursos noticias) (cursos scheme prolog) (scheme ejercicios inicio)
             (prolog inicio) (ejercicios scheme) (noticias))
            (prolog inicio noticias))
    (a a ((a b) (b c d) (c e) (d a e) (e a)) (a))
    (noticias inicio
              ((inicio cursos noticias) (cursos scheme prolog) (scheme ejercicios inicio)
               (prolog inicio) (ejercicios scheme) (noticias))
              #f)
    (x z ((x y) (y x) (z)) #f)))

; El recorrido en profundidad de la sección: un recorrido por nodo, en
; lugar de un camino por par.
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

; Desde cada nodo se visitan todos: tantos visitados como nodos.
; firma: (lista-de nodo) grafo -> booleano
(define (todos-recorren-todo? origenes g)
  (or (null? origenes)
      (and (= (length (visitados-desde (car origenes) g '()))
              (length (nodos g)))
           (todos-recorren-todo? (cdr origenes) g))))

; firma: grafo -> booleano
(define (camino-entre-todo-par? g)
  (todos-recorren-todo? (nodos g) g))
;;; pruebas
; Una versión correcta de camino, y cinco con un error sembrado. Todas
; evitan los nodos del camino, así que terminan con cualquier caso.
(define (ref-vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))
(define (ref-camino version origen destino g)
  (define (desde n evitados)
    (cond ((eq? n destino) (if (eq? version 'sin-destino) '() (list destino)))
          ((memq n evitados) #f)
          (else
           (let ((resto (desde-alguno (ref-vecinos n g) (cons n evitados))))
             (if resto
                 (if (eq? version 'sin-origen) resto (cons n resto))
                 (if (eq? version 'lista-vacia) '() #f))))))
  (define (desde-alguno ns evitados)
    (cond ((null? ns) #f)
          ((eq? version 'sin-vuelta-atras) (desde (car ns) evitados))
          (else (or (desde (car ns) evitados)
                    (desde-alguno (cdr ns) evitados)))))
  (if (and (eq? version 'iguales) (eq? origen destino))
      #f
      (desde origen '())))
; Para no colgar Verificar con un caso mal escrito.
(define (simbolos? l)
  (or (null? l)
      (and (pair? l) (symbol? (car l)) (simbolos? (cdr l)))))
(define (filas? g)
  (or (null? g)
      (and (pair? g) (pair? (car g)) (simbolos? (car g)) (filas? (cdr g)))))
(define (caso? c)
  (and (pair? c) (symbol? (car c))
       (pair? (cdr c)) (symbol? (cadr c))
       (pair? (cddr c)) (filas? (caddr c))
       (pair? (cdddr c)) (null? (cdr (cdddr c)))))
(define (casos? cs)
  (or (null? cs)
      (and (pair? cs) (caso? (car cs)) (casos? (cdr cs)))))
(define (bien? cs version)
  (or (null? cs)
      (and (equal? (ref-camino version (car (car cs)) (cadr (car cs)) (caddr (car cs)))
                   (cadddr (car cs)))
           (bien? (cdr cs) version))))
(define (detecta? cs version)
  (and (casos? cs) (not (bien? cs version))))
(probar "A: los casos están bien escritos" (casos? casos-de-camino) #t)
(probar "A: los resultados son los de camino"
        (and (casos? casos-de-camino) (bien? casos-de-camino 'correcta))
        #t)
(probar "A: descubren la versión que no pone el destino"
        (detecta? casos-de-camino 'sin-destino)
        #t)
(probar "A: descubren la versión que no pone el origen"
        (detecta? casos-de-camino 'sin-origen)
        #t)
(probar "A: descubren la versión que no vuelve atrás"
        (detecta? casos-de-camino 'sin-vuelta-atras)
        #t)
(probar "A: descubren la versión que responde () en lugar de #f"
        (detecta? casos-de-camino 'lista-vacia)
        #t)
(probar "A: descubren la versión que falla si origen y destino son iguales"
        (detecta? casos-de-camino 'iguales)
        #t)
(probar "B: la red de la guía" (camino-entre-todo-par? '((a b) (b c d) (c e) (d a e) (e a))) #t)
(probar "B: de noticias no sale nada"
        (camino-entre-todo-par?
         '((inicio cursos noticias) (cursos scheme prolog) (scheme ejercicios inicio)
           (prolog inicio) (ejercicios scheme) (noticias)))
        #f)
(probar "B: un ciclo de tres" (camino-entre-todo-par? '((x y) (y z) (z x))) #t)
(probar "B: una fila de tres" (camino-entre-todo-par? '((x y) (y z) (z))) #f)
(probar "B: dirigido: x llega a y pero y no a x" (camino-entre-todo-par? '((x y) (y))) #f)
(probar "B: no dirigido y conexo"
        (camino-entre-todo-par? '((ana bruno) (bruno ana carla) (carla bruno)))
        #t)
(probar "B: un nodo solo" (camino-entre-todo-par? '((x))) #t)
(probar "B: sin nodos" (camino-entre-todo-par? '()) #t)
