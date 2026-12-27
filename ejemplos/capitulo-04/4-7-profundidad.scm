; fuentes: L99-P87, HtDP2e-mp-31.2
; El recorrido en profundidad de un grafo. La versión ingenua es el
; preorden de un árbol n-ario: funciona en un árbol, repite nodos en un grafo
; sin ciclos y no termina en uno con ciclos. La correcta lleva la lista
; de los visitados como argumento, y la devuelve como resultado.

; La barrera de 4-7-listas-de-adyacencia.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

; Un grafo con forma de árbol, otro sin ciclos en el que se llega a d
; por dos lados, la red de la guía y el sitio web, los dos con ciclos.
(define arbol '((a b c) (b d e) (c) (d) (e)))
(define diamante '((a b c) (b d) (c d) (d)))
(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; La versión ingenua: el nodo, y después lo que se recorre desde cada
; vecino. Es el preorden de la sección 4.4, con vecinos en lugar de hijos.
; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-ingenuo n g)
  (cons n (recorrido-ingenuo-lista (vecinos n g) g)))

; firma: (lista-de nodo) grafo -> (lista-de nodo)
(define (recorrido-ingenuo-lista ns g)
  (if (null? ns)
      '()
      (append (recorrido-ingenuo (car ns) g)
              (recorrido-ingenuo-lista (cdr ns) g))))

(recorrido-ingenuo 'a arbol)           ; ⇒ (a b d e c)
; Sin ciclos termina, pero d aparece dos veces: se llega por b y por c.
(recorrido-ingenuo 'a diamante)        ; ⇒ (a b d c d)
; (recorrido-ingenuo 'a red) no termina: a, b, c, e, a, b, c, e, ...

; visitados-desde: los visitados después de recorrer desde n, si antes
; ya se había visitado visitados. La lista está al revés: el último
; visitado va adelante.
; firma: nodo grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde n g visitados)
  (if (memq n visitados)
      visitados
      (visitados-desde-lista (vecinos n g) g (cons n visitados))))

; visitados-desde-lista: lo mismo, desde cada nodo de ns, en orden: los
; visitados que deja uno son los que recibe el siguiente.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))

; recorrido-en-profundidad: los nodos que se alcanzan desde n, en el
; orden en que se visitan.
; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-profundidad n g)
  (reverse (visitados-desde n g '())))

(visitados-desde 'a diamante '())      ; ⇒ (c d b a)
(recorrido-en-profundidad 'a diamante) ; ⇒ (a b d c)
(recorrido-en-profundidad 'a arbol)    ; ⇒ (a b d e c)
(recorrido-en-profundidad 'a red)      ; ⇒ (a b c e d)
(recorrido-en-profundidad 'e red)      ; ⇒ (e a b c d)
(recorrido-en-profundidad 'inicio paginas) ; ⇒ (inicio cursos scheme ejercicios prolog noticias)
; Desde noticias no sale ningún enlace.
(recorrido-en-profundidad 'noticias paginas) ; ⇒ (noticias)

; conectados?: ¿hay un camino de a hasta b? Sí, cuando el recorrido desde
; a visita b.
; firma: nodo nodo grafo -> booleano
(define (conectados? a b g)
  (if (memq b (recorrido-en-profundidad a g)) #t #f))

(conectados? 'ejercicios 'noticias paginas) ; ⇒ #t
(conectados? 'noticias 'inicio paginas) ; ⇒ #f
(conectados? 'c 'd diamante)           ; ⇒ #t
(conectados? 'd 'c diamante)           ; ⇒ #f
