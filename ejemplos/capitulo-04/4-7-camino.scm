; fuentes: HtDP2e-mp-29.1, HtDP2e-ej-474, C211-24-Lec26, DP-ej-busqueda-en-grafos
; Los nodos alcanzables desde uno, y un camino entre dos nodos con vuelta
; atrás: si por un vecino no se llega, se prueba con el siguiente.

; La barrera de 4-7-listas-de-adyacencia.
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

(define red '((a b) (b c d) (c e) (d a e) (e a)))
(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))

; El recorrido en profundidad de 4-7-profundidad.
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

; alcanzables: el conjunto de los nodos a los que se llega desde n, con
; n incluido. Es un conjunto: el orden no importa, y no hace falta
; invertirlo.
; firma: nodo grafo -> (conjunto-de nodo)
(define (alcanzables n g)
  (visitados-desde n g '()))

(alcanzables 'prolog paginas)          ; ⇒ (noticias ejercicios scheme cursos inicio prolog)
(alcanzables 'noticias paginas)        ; ⇒ (noticias)

; camino: una lista de nodos que empieza en origen, termina en destino y
; sigue las aristas; #f si no hay ninguno.
; firma: nodo nodo grafo -> (lista-de nodo) o #f
(define (camino origen destino g)
  (camino-evitando origen destino g '()))

; camino-evitando: un camino de n hasta destino que no pasa por ningún
; nodo de evitados, que son los del camino que se viene armando.
; firma: nodo nodo grafo (lista-de nodo) -> (lista-de nodo) o #f
(define (camino-evitando n destino g evitados)
  (cond ((eq? n destino) (list destino))
        ((memq n evitados) #f)
        (else
         (let ((resto (camino-desde-alguno (vecinos n g) destino g (cons n evitados))))
           (if resto
               (cons n resto)
               #f)))))

; camino-desde-alguno: el camino desde el primer nodo de ns que lleva a
; destino; si el primero no lleva, se vuelve atrás y se prueba el que
; sigue.
; firma: (lista-de nodo) nodo grafo (lista-de nodo) -> (lista-de nodo) o #f
(define (camino-desde-alguno ns destino g evitados)
  (if (null? ns)
      #f
      (or (camino-evitando (car ns) destino g evitados)
          (camino-desde-alguno (cdr ns) destino g evitados))))

(camino 'inicio 'ejercicios paginas)   ; ⇒ (inicio cursos scheme ejercicios)
; Desde scheme, ejercicios no lleva a noticias: vuelve atrás hasta inicio.
(camino 'prolog 'noticias paginas)     ; ⇒ (prolog inicio noticias)
(camino 'noticias 'inicio paginas)     ; ⇒ #f
(camino 'c 'd red)                     ; ⇒ (c e a b d)
; El primero en profundidad, de tres aristas; por d hay otro de dos,
; (b d a).
(camino 'b 'a red)                     ; ⇒ (b c e a)
(camino 'a 'a red)                     ; ⇒ (a)

; La misma función con sus dos auxiliares adentro, como definiciones
; internas: destino y g no cambian, y no hace falta pasarlos.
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

(camino 'prolog 'noticias paginas)     ; ⇒ (prolog inicio noticias)
(camino 'noticias 'inicio paginas)     ; ⇒ #f
