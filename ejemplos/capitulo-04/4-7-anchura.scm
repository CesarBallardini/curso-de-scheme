; fuentes: L12-ej9, 61A-LIB-maze
; El recorrido en anchura: una cola de nodos pendientes, que entran por
; atrás y salen por adelante. Los nodos salen ordenados por su distancia
; al primero. Con una cola de caminos, el camino con menos pasos.

; La barrera de 4-7-listas-de-adyacencia.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; Una cola pura como lista: el frente es el car. Agregar al final copia
; la cola entera, y cuesta tanto como su largo.
(define cola-vacia '())

; firma: (lista-de a) -> booleano
(define (cola-vacia? c)
  (null? c))

; firma: (lista-de a) -> a
(define (frente c)
  (car c))

; firma: (lista-de a) -> (lista-de a)
(define (sin-frente c)
  (cdr c))

; encolada: la cola c con x al final.
; firma: a (lista-de a) -> (lista-de a)
(define (encolada x c)
  (append c (list x)))

; encolados: la cola c con los elementos de l al final, en su orden.
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (encolados l c)
  (append c l))

(encolada 'c (encolada 'b (encolada 'a cola-vacia))) ; ⇒ (a b c)
(frente (encolados '(b c) (encolada 'a cola-vacia))) ; ⇒ a
(sin-frente (encolados '(b c) (encolada 'a cola-vacia))) ; ⇒ (b c)

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; visitados-en-anchura: el recorrido que falta, con la cola de los
; pendientes y los ya visitados (al revés) como argumentos.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((cola-vacia? pendientes) (reverse visitados))
        ((memq (frente pendientes) visitados)
         (visitados-en-anchura (sin-frente pendientes) g visitados))
        (else
         (visitados-en-anchura (encolados (vecinos (frente pendientes) g)
                                          (sin-frente pendientes))
                               g
                               (cons (frente pendientes) visitados)))))

; recorrido-en-anchura: los nodos que se alcanzan desde n, por distancia.
; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (encolada n cola-vacia) g '()))

(recorrido-en-anchura 'a red)          ; ⇒ (a b c d e)
(recorrido-en-anchura 'inicio paginas) ; ⇒ (inicio cursos noticias scheme prolog ejercicios)
(recorrido-en-anchura 'noticias paginas) ; ⇒ (noticias)

; Un árbol escrito como grafo: la anchura lo recorre nivel por nivel.
(define mundo
  '((mundo argentina uruguay)
    (argentina santafe cordoba)
    (uruguay montevideo)
    (santafe rosario)
    (cordoba)
    (montevideo)
    (rosario)))

(recorrido-en-anchura 'mundo mundo)    ; ⇒ (mundo argentina uruguay santafe cordoba montevideo rosario)

; Un laberinto de nueve casillas: la fila (a, b o c) y la columna (1, 2
; o 3). Cada casilla tiene por vecinas aquellas a las que se pasa sin
; pared en el medio.
(define laberinto
  '((a1 b1 a2)
    (a2 a1 a3)
    (a3 a2 b3)
    (b1 a1 c1)
    (b2 c2)
    (b3 a3 c3)
    (c1 b1 c2)
    (c2 c1 b2 c3)
    (c3 c2 b3)))

; Un camino se guarda al revés: el último nodo adelante, para agregar el
; siguiente con cons.
; extendidos: el camino con cada nodo de ns adelante, salvo los que ya
; están en él.
; firma: (lista-de nodo) (lista-de nodo) -> (lista-de (lista-de nodo))
(define (extendidos ns camino)
  (cond ((null? ns) '())
        ((memq (car ns) camino) (extendidos (cdr ns) camino))
        (else (cons (cons (car ns) camino)
                    (extendidos (cdr ns) camino)))))

; caminos-extendidos: los caminos que siguen al camino un paso más.
; firma: (lista-de nodo) grafo -> (lista-de (lista-de nodo))
(define (caminos-extendidos camino g)
  (extendidos (vecinos (car camino) g) camino))

(caminos-extendidos '(c2 c1) laberinto) ; ⇒ ((b2 c2 c1) (c3 c2 c1))

; mas-corto-desde: la cola tiene los caminos por probar, de menos pasos a
; más; el primero que termina en destino es el más corto.
; firma: (lista-de (lista-de nodo)) nodo grafo -> (lista-de nodo) o #f
(define (mas-corto-desde pendientes destino g)
  (cond ((cola-vacia? pendientes) #f)
        ((eq? (car (frente pendientes)) destino) (reverse (frente pendientes)))
        (else
         (mas-corto-desde (encolados (caminos-extendidos (frente pendientes) g)
                                     (sin-frente pendientes))
                          destino
                          g))))

; camino-mas-corto: un camino de origen a destino con la menor cantidad
; de pasos; #f si no hay ninguno.
; firma: nodo nodo grafo -> (lista-de nodo) o #f
(define (camino-mas-corto origen destino g)
  (mas-corto-desde (encolada (list origen) cola-vacia) destino g))

(camino-mas-corto 'a1 'b3 laberinto)   ; ⇒ (a1 a2 a3 b3)
(camino-mas-corto 'a1 'b2 laberinto)   ; ⇒ (a1 b1 c1 c2 b2)
(camino-mas-corto 'prolog 'ejercicios paginas) ; ⇒ (prolog inicio cursos scheme ejercicios)
(camino-mas-corto 'noticias 'inicio paginas) ; ⇒ #f
