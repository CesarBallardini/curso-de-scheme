; fuentes: L13-ej11, P3-2d
;;; contexto
; firma: nodo grafo -> (lista-de nodo)
(define (vecinos n g)
  (let ((fila (assq n g)))
    (if fila
        (cdr fila)
        '())))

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

; La cola de pendientes, escrita directamente con car, cdr y append.
; firma: (lista-de nodo) grafo (lista-de nodo) -> (lista-de nodo)
(define (visitados-en-anchura pendientes g visitados)
  (cond ((null? pendientes) (reverse visitados))
        ((memq (car pendientes) visitados)
         (visitados-en-anchura (cdr pendientes) g visitados))
        (else
         (visitados-en-anchura (append (cdr pendientes) (vecinos (car pendientes) g))
                               g
                               (cons (car pendientes) visitados)))))

; firma: nodo grafo -> (lista-de nodo)
(define (recorrido-en-anchura n g)
  (visitados-en-anchura (list n) g '()))

(define dibujado '((s t u) (t v) (u v w) (v x) (w x) (x s)))

(define paginas
  '((inicio cursos noticias)
    (cursos scheme prolog)
    (scheme ejercicios inicio)
    (prolog inicio)
    (ejercicios scheme)
    (noticias)))
;;; predecir
(recorrido-en-profundidad 's dibujado) ; ⇒ (s t v x u w)
; Desde s se baja por el primer vecino, t, hasta donde se puede: t, v, x.
; El vecino de x es s, que ya está. Se vuelve atrás hasta s, cuyo segundo
; vecino es u; de u, v ya está, y queda w, cuyo vecino x ya está.
(recorrido-en-anchura 's dibujado) ; ⇒ (s t u v w x)
; Por distancia: s (0); t y u (1); v y w (2); x (3). Dentro de una misma
; distancia, en el orden en que entraron a la cola.
(recorrido-en-profundidad 'u dibujado) ; ⇒ (u v x s t w)
; De u a v y a x; de x se vuelve a s, que todavía no está, y de s a t
; (su vecino u ya está). Recién al final, de vuelta en u, se visita w.
; Un grafo con ciclos se recorre entero desde nodos distintos, en
; órdenes distintos.
(recorrido-en-anchura 'u dibujado) ; ⇒ (u v w x s t)
; u (0); v y w (1); x (2); s (3); t (4). La cola pasa por (v w), (w x),
; (x x), (x s), (s), (t u) y (u v): los repetidos salen sin visitarse.
(recorrido-en-anchura 'x dibujado) ; ⇒ (x s t u v w)
; x (0); s (1); t y u (2); v y w (3). v entra dos veces a la cola, por t y
; por u, y se visita una sola.
(recorrido-en-profundidad 'cursos paginas) ; ⇒ (cursos scheme ejercicios inicio noticias prolog)
; De cursos a scheme y a ejercicios, que vuelve a scheme. El segundo
; vecino de scheme es inicio, que lleva a noticias (cursos ya está).
; prolog, el segundo vecino de cursos, sale último.
(recorrido-en-anchura 'cursos paginas) ; ⇒ (cursos scheme prolog ejercicios inicio noticias)
; cursos (0); scheme y prolog (1); ejercicios e inicio (2); noticias (3).
; prolog sale mucho antes que en profundidad: está a un solo enlace.
(recorrido-en-profundidad 'z dibujado) ; ⇒ (z)
; z no es un nodo de dibujado, pero vecinos responde () y el recorrido lo
; visita igual. Para rechazarlo habría que preguntar antes si está en
; (nodos g).
