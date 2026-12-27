; fuentes: L99-P80, FRSF-guia2-ej41, HtDP2e-ej-471, L13-ej10, FT98-PS6-T3, CS017-F18-HW11, DP-ej-puentes
; Un grafo como lista de adyacencia: una tabla de la sección 3.9 que
; asocia a cada nodo la lista de sus vecinos. El paso desde la lista de
; aristas, en un grafo dirigido y en uno no dirigido.

; La red de la guía de la cátedra, como lista de adyacencia: cada fila
; es (nodo vecino ...), es decir, el par (nodo . vecinos).
(define red
  '((a b)
    (b c d)
    (c e)
    (d a e)
    (e a)))

; vecinos: los nodos a los que llega una arista desde n; la lista vacía
; si n no tiene fila.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(vecinos 'b red)                       ; ⇒ (c d)
(vecinos 'e red)                       ; ⇒ (a)
(vecinos 'z red)                       ; ⇒ ()

; nodos: los nodos del grafo, en el orden de sus filas.
; firma: grafo -> (lista-de nodo)
(define (nodos g)
  (if (null? g)
      '()
      (cons (car (car g)) (nodos (cdr g)))))

(nodos red)                            ; ⇒ (a b c d e)

; arista?: ¿hay una arista que va de a hasta b?
; firma: nodo nodo grafo -> booleano
(define (arista? a b g)
  (if (memq b (vecinos a g)) #t #f))

(arista? 'd 'a red)                    ; ⇒ #t
; La red es dirigida: la arista de d hasta a no va de a hasta d.
(arista? 'a 'd red)                    ; ⇒ #f

; La misma red en la forma de la guía: la lista de los nodos y la de
; las aristas, cada arista una lista (desde hasta).
(define red-en-aristas
  '((a b c d e)
    ((a b) (b c) (b d) (c e) (d a) (d e) (e a))))

; destinos: los extremos de las aristas que salen de n, en el orden en
; que aparecen.
; firma: nodo (lista-de (lista-de nodo)) -> (lista-de nodo)
(define (destinos n aristas)
  (cond ((null? aristas) '())
        ((eq? (car (car aristas)) n)
         (cons (cadr (car aristas)) (destinos n (cdr aristas))))
        (else (destinos n (cdr aristas)))))

(destinos 'd (cadr red-en-aristas))    ; ⇒ (a e)

; filas: una fila (n . destinos de n) por cada nodo n de ns.
; firma: (lista-de nodo) (lista-de (lista-de nodo)) -> grafo
(define (filas ns aristas)
  (if (null? ns)
      '()
      (cons (cons (car ns) (destinos (car ns) aristas))
            (filas (cdr ns) aristas))))

; lista-de-adyacencia: el grafo (nodos aristas) como lista de adyacencia.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> grafo
(define (lista-de-adyacencia g)
  (filas (car g) (cadr g)))

(lista-de-adyacencia red-en-aristas)   ; ⇒ ((a b) (b c d) (c e) (d a e) (e a))
(equal? (lista-de-adyacencia red-en-aristas) red) ; ⇒ #t

; Un grafo no dirigido: quién es amigo de quién. Cada amistad se escribe
; una sola vez, y vale en los dos sentidos.
(define amistades-en-aristas
  '((ana bruno carla dario eva fabio)
    ((ana bruno) (ana carla) (bruno dario) (carla dario) (eva fabio))))

; invertidas: cada arista con sus extremos cambiados de lugar.
; firma: (lista-de (lista-de nodo)) -> (lista-de (lista-de nodo))
(define (invertidas aristas)
  (if (null? aristas)
      '()
      (cons (list (cadr (car aristas)) (car (car aristas)))
            (invertidas (cdr aristas)))))

; En la lista de adyacencia de un grafo no dirigido, cada arista aparece
; dos veces: una en la fila de cada extremo.
; firma: (lista (lista-de nodo) (lista-de (lista-de nodo))) -> grafo
(define (lista-de-adyacencia-no-dirigida g)
  (filas (car g) (append (cadr g) (invertidas (cadr g)))))

(define amistades (lista-de-adyacencia-no-dirigida amistades-en-aristas))

amistades                              ; ⇒ ((ana bruno carla) (bruno dario ana) (carla dario ana) (dario bruno carla) (eva fabio) (fabio eva))
(arista? 'ana 'bruno amistades)        ; ⇒ #t
(arista? 'bruno 'ana amistades)        ; ⇒ #t
(vecinos 'eva amistades)               ; ⇒ (fabio)

; Un sitio web: cada página enlaza otras. Es dirigido y tiene ciclos,
; y una página sin enlaces tiene su fila, con la lista vacía.
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

(vecinos 'noticias paginas)            ; ⇒ ()
(nodos paginas)                        ; ⇒ (inicio cursos scheme prolog ejercicios noticias)
(arista? 'scheme 'inicio paginas)      ; ⇒ #t
