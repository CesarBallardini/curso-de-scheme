; fuentes: L99-P89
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

; firma: simbolo -> simbolo
(define (otro-color c)
  (if (eq? c 'blanco) 'negro 'blanco))

(define amistades
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))

; coloreo-en-dos: una tabla que da a cada nodo de un grafo no dirigido el
; color blanco o negro, con los dos extremos de cada arista de distinto
; color; #f si no hay ninguna.
; firma: grafo -> (tabla-de nodo simbolo) o #f
(define (coloreo-en-dos g)
  ...)

; bipartito?: ¿se pueden pintar así los nodos de g?
; firma: grafo -> booleano
(define (bipartito? g)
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

; firma: simbolo -> simbolo
(define (otro-color c)
  (if (eq? c 'blanco) 'negro 'blanco))

(define amistades
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))

; coloreado-desde: la tabla de colores después de pintar n con el color
; c y, desde él, sus vecinos con el otro color, y así; #f si algún nodo
; ya tenía el otro color. La tabla hace de lista de visitados.
; firma: nodo simbolo grafo (tabla-de nodo simbolo) -> (tabla-de nodo simbolo) o #f
(define (coloreado-desde n c g colores)
  (let ((par (assq n colores)))
    (if par
        (if (eq? (cdr par) c) colores #f)
        (coloreado-lista (vecinos n g) (otro-color c) g (cons (cons n c) colores)))))

; coloreado-lista: lo mismo para cada nodo de ns, con el mismo color c.
; Un #f de cualquiera de ellos es la respuesta.
; firma: (lista-de nodo) simbolo grafo (tabla-de nodo simbolo) -> (tabla-de nodo simbolo) o #f
(define (coloreado-lista ns c g colores)
  (cond ((not colores) #f)
        ((null? ns) colores)
        (else (coloreado-lista (cdr ns) c g (coloreado-desde (car ns) c g colores)))))

; coloreado-todos: un grafo puede tener varias componentes; cada nodo
; que quedó sin color empieza una, de blanco.
; firma: (lista-de nodo) grafo (tabla-de nodo simbolo) -> (tabla-de nodo simbolo) o #f
(define (coloreado-todos ns g colores)
  (cond ((not colores) #f)
        ((null? ns) colores)
        ((assq (car ns) colores) (coloreado-todos (cdr ns) g colores))
        (else (coloreado-todos (cdr ns) g (coloreado-desde (car ns) 'blanco g colores)))))

; firma: grafo -> (tabla-de nodo simbolo) o #f
(define (coloreo-en-dos g)
  (coloreado-todos (nodos g) g '()))

; firma: grafo -> booleano
(define (bipartito? g)
  (if (coloreo-en-dos g) #t #f))
;;; alternativa en-anchura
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

; firma: simbolo -> simbolo
(define (otro-color c)
  (if (eq? c 'blanco) 'negro 'blanco))

(define amistades
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))

; con-color: cada nodo de ns en un par con el color c.
; firma: (lista-de nodo) simbolo -> (tabla-de nodo simbolo)
(define (con-color ns c)
  (if (null? ns)
      '()
      (cons (cons (car ns) c) (con-color (cdr ns) c))))

; La anchura de la sección, con una cola de pares (nodo . color): los
; nodos a distancia par quedan blancos, y los de distancia impar, negros.
; firma: (tabla-de nodo simbolo) grafo (tabla-de nodo simbolo) -> (tabla-de nodo simbolo) o #f
(define (coloreado-en-anchura pendientes g colores)
  (if (null? pendientes)
      colores
      (let* ((n (car (car pendientes)))
             (c (cdr (car pendientes)))
             (par (assq n colores)))
        (cond ((not par)
               (coloreado-en-anchura (append (cdr pendientes)
                                             (con-color (vecinos n g) (otro-color c)))
                                     g
                                     (cons (cons n c) colores)))
              ((eq? (cdr par) c) (coloreado-en-anchura (cdr pendientes) g colores))
              (else #f)))))

; firma: (lista-de nodo) grafo (tabla-de nodo simbolo) -> (tabla-de nodo simbolo) o #f
(define (coloreado-todos ns g colores)
  (cond ((not colores) #f)
        ((null? ns) colores)
        ((assq (car ns) colores) (coloreado-todos (cdr ns) g colores))
        (else (coloreado-todos (cdr ns)
                               g
                               (coloreado-en-anchura (list (cons (car ns) 'blanco)) g colores)))))

; firma: grafo -> (tabla-de nodo simbolo) o #f
(define (coloreo-en-dos g)
  (coloreado-todos (nodos g) g '()))

; firma: grafo -> booleano
(define (bipartito? g)
  (if (coloreo-en-dos g) #t #f))
;;; pruebas
; La tabla de colores puede venir en cualquier orden: se comprueba que
; pinte cada nodo de blanco o negro, y cada arista con dos colores.
(define (ref-vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))
(define (color-de n colores)
  (let ((par (assq n colores)))
    (if par (cdr par) 'ninguno)))
(define (color-valido? c)
  (or (eq? c 'blanco) (eq? c 'negro)))
(define (aristas-bien? n ns colores)
  (or (null? ns)
      (and (not (eq? (color-de n colores) (color-de (car ns) colores)))
           (aristas-bien? n (cdr ns) colores))))
(define (filas-bien? filas g colores)
  (or (null? filas)
      (and (color-valido? (color-de (car (car filas)) colores))
           (aristas-bien? (car (car filas)) (ref-vecinos (car (car filas)) g) colores)
           (filas-bien? (cdr filas) g colores))))
(define (coloreo-valido? g colores)
  (and (list? colores) (filas-bien? g g colores)))
(define amistades-de-prueba
  '((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla)
    (eva fabio) (fabio eva)))
(define triangulo-de-prueba '((a b c) (b a c) (c a b)))
(define pentagono-de-prueba '((a b e) (b a c) (c b d) (d c e) (e d a)))
(define hexagono-de-prueba '((a b f) (b a c) (c b d) (d c e) (e d f) (f e a)))
(define con-diagonal-de-prueba '((a b d c) (b a c) (c b d a) (d c a)))
(define dos-partes-de-prueba '((x y) (y x) (p q r) (q p r) (r p q)))
(probar "las amistades se pintan" (coloreo-valido? amistades-de-prueba
                                                   (coloreo-en-dos amistades-de-prueba))
        #t)
(probar "un hexágono se pinta" (coloreo-valido? hexagono-de-prueba
                                                (coloreo-en-dos hexagono-de-prueba))
        #t)
(probar "un camino se pinta" (coloreo-valido? '((a b) (b a c) (c b))
                                              (coloreo-en-dos '((a b) (b a c) (c b))))
        #t)
(probar "nodos sueltos" (coloreo-valido? '((a) (b)) (coloreo-en-dos '((a) (b)))) #t)
(probar "un triángulo no" (coloreo-en-dos triangulo-de-prueba) #f)
(probar "un pentágono no" (coloreo-en-dos pentagono-de-prueba) #f)
(probar "un cuadrado con una diagonal no" (coloreo-en-dos con-diagonal-de-prueba) #f)
(probar "una parte se puede y la otra no" (coloreo-en-dos dos-partes-de-prueba) #f)
(probar "sin nodos" (coloreo-en-dos '()) '())
(probar "bipartito? las amistades" (bipartito? amistades-de-prueba) #t)
(probar "bipartito? el hexágono" (bipartito? hexagono-de-prueba) #t)
(probar "bipartito? el pentágono" (bipartito? pentagono-de-prueba) #f)
(probar "bipartito? el triángulo" (bipartito? triangulo-de-prueba) #f)
(probar "bipartito? dos partes" (bipartito? dos-partes-de-prueba) #f)
(probar "bipartito? sin nodos" (bipartito? '()) #t)
