; fuentes: —
; El noroeste del mapa de Rumania y el mapa entero (AIMA, cap. 3;
; distancias de aima-python, licencia MIT; la tierra es dato del curso),
; como en el ejemplo 7-1-mapa: una fila (ciudad tramo ...) por ciudad, y
; cada tramo, (destino km tierra).
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

(define rumania
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (bucharest (fagaras 211 25) (giurgiu 90 20) (pitesti 101 0) (urziceni 85 0))
    (craiova (drobeta 120 0) (pitesti 138 10) (rimnicu-vilcea 146 40))
    (drobeta (craiova 120 0) (mehadia 75 15))
    (eforie (hirsova 86 30))
    (fagaras (bucharest 211 25) (sibiu 99 0))
    (giurgiu (bucharest 90 20))
    (hirsova (eforie 86 30) (urziceni 98 0))
    (iasi (neamt 87 40) (vaslui 92 0))
    (lugoj (mehadia 70 0) (timisoara 111 0))
    (mehadia (drobeta 75 15) (lugoj 70 0))
    (neamt (iasi 87 40))
    (oradea (sibiu 151 10) (zerind 71 15))
    (pitesti (bucharest 101 0) (craiova 138 10) (rimnicu-vilcea 97 20))
    (rimnicu-vilcea (craiova 146 40) (pitesti 97 20) (sibiu 80 30))
    (sibiu (arad 140 50) (fagaras 99 0) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0) (lugoj 111 0))
    (urziceni (bucharest 85 0) (hirsova 98 0) (vaslui 142 25))
    (vaslui (iasi 92 0) (urziceni 142 25))
    (zerind (arad 75 0) (oradea 71 15))))

; Lo que hace falta de la barrera del tramo y del mapa (ejemplo
; 7-1-mapa).
; firma: tramo -> ciudad
(define (tramo-destino t)
  (car t))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: ciudad mapa -> (lista-de tramo)
(define (tramos-desde ciudad mapa)
  (valor-de ciudad mapa '()))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas ciudad mapa)
  (map tramo-destino (tramos-desde ciudad mapa)))

; Un camino es un recorrido sin ciclos: ninguna ciudad aparece dos veces.

; caminos-con-recorrido: los caminos que llegan a destino después de
; pasar por las ciudades de recorrido y seguir por ciudad. recorrido está
; al revés: la última ciudad visitada va adelante.
; firma: ciudad ciudad mapa (lista-de ciudad) -> (lista-de recorrido)
(define (caminos-con-recorrido ciudad destino mapa recorrido)
  (cond ((memq ciudad recorrido) '())
        ((eq? ciudad destino) (list (reverse (cons ciudad recorrido))))
        (else (caminos-desde-lista (vecinas ciudad mapa)
                                   destino
                                   mapa
                                   (cons ciudad recorrido)))))

; caminos-desde-lista: los caminos que siguen por cada ciudad de cs, uno
; después del otro.
; firma: (lista-de ciudad) ciudad mapa (lista-de ciudad) -> (lista-de recorrido)
(define (caminos-desde-lista cs destino mapa recorrido)
  (if (null? cs)
      '()
      (append (caminos-con-recorrido (car cs) destino mapa recorrido)
              (caminos-desde-lista (cdr cs) destino mapa recorrido))))

; caminos-sin-ciclos: todos los caminos de origen a destino, en el orden
; de la búsqueda en profundidad: primero los que siguen por la primera
; vecina.
; firma: ciudad ciudad mapa -> (lista-de recorrido)
(define (caminos-sin-ciclos origen destino mapa)
  (caminos-con-recorrido origen destino mapa '()))

(vecinas 'arad rumania-noroeste)           ; ⇒ (sibiu timisoara zerind)
(caminos-sin-ciclos 'arad 'rimnicu-vilcea rumania-noroeste)
; ⇒ ((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea))

; La traza. Desde arad se sigue por cada vecina, con arad en el
; recorrido.
(caminos-desde-lista '(sibiu timisoara zerind) 'rimnicu-vilcea rumania-noroeste '(arad))
; ⇒ ((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea))

; Desde sibiu, con (sibiu arad) recorrido, las vecinas son arad, oradea
; y rimnicu-vilcea. arad ya está en el recorrido: por ahí no hay caminos.
(caminos-con-recorrido 'arad 'rimnicu-vilcea rumania-noroeste '(sibiu arad))
; ⇒ ()

; Por oradea se llega a zerind, y de zerind solo se vuelve a ciudades ya
; recorridas: tampoco hay caminos.
(caminos-con-recorrido 'oradea 'rimnicu-vilcea rumania-noroeste '(sibiu arad))
; ⇒ ()

; rimnicu-vilcea es el destino: un camino, el recorrido dado vuelta.
(caminos-con-recorrido 'rimnicu-vilcea 'rimnicu-vilcea rumania-noroeste '(sibiu arad))
; ⇒ ((arad sibiu rimnicu-vilcea))

; timisoara no lleva a ninguna parte, y por zerind sale el otro camino.
(caminos-con-recorrido 'timisoara 'rimnicu-vilcea rumania-noroeste '(arad))
; ⇒ ()
(caminos-con-recorrido 'zerind 'rimnicu-vilcea rumania-noroeste '(arad))
; ⇒ ((arad zerind oradea sibiu rimnicu-vilcea))

; Los casos del borde: de una ciudad a ella misma hay un camino, el de
; una sola ciudad; hacia una ciudad que no está en el mapa, ninguno.
(caminos-sin-ciclos 'arad 'arad rumania-noroeste)      ; ⇒ ((arad))
(caminos-sin-ciclos 'arad 'bucharest rumania-noroeste) ; ⇒ ()

; En el mapa entero, de arad a bucharest.
(length (caminos-sin-ciclos 'arad 'bucharest rumania)) ; ⇒ 10
(car (caminos-sin-ciclos 'arad 'bucharest rumania))
; ⇒ (arad sibiu fagaras bucharest)
(map length (caminos-sin-ciclos 'arad 'bucharest rumania))
; ⇒ (4 6 5 8 11 9 10 6 8 7)
