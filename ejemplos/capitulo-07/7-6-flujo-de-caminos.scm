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

; De la sección 7.1: la barrera del tramo y la del mapa, y tramo-entre.
; firma: ciudad numero numero -> tramo
(define (crea-tramo destino km tierra)
  (list destino km tierra))

; firma: tramo -> ciudad
(define (tramo-destino t)
  (car t))

; firma: tramo -> numero
(define (tramo-km t)
  (cadr t))

; firma: tramo -> numero
(define (tramo-tierra t)
  (caddr t))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: ciudad mapa -> (lista-de tramo)
(define (tramos-desde ciudad mapa)
  (valor-de ciudad mapa '()))

; firma: mapa -> (lista-de ciudad)
(define (ciudades mapa)
  (map car mapa))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas ciudad mapa)
  (map tramo-destino (tramos-desde ciudad mapa)))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; De la sección 7.2: los tramos, la longitud y la tierra de un recorrido.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; firma: recorrido mapa -> (lista-de tramo)
(define (tramos-del-recorrido recorrido mapa)
  (map (lambda (par) (tramo-entre (car par) (cadr par) mapa))
       (pares-consecutivos recorrido)))

; firma: recorrido mapa -> numero
(define (longitud-del-recorrido recorrido mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-km t) suma))
                  0
                  (tramos-del-recorrido recorrido mapa)))

; firma: recorrido mapa -> numero
(define (tierra-del-recorrido recorrido mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-del-recorrido recorrido mapa)))

; De las secciones 7.4 y 7.5: extremo, extensiones-sin-ciclos y
; por-longitud, sin cambios.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad camino)))
                (vecinas (extremo camino) mapa))))

; firma: mapa -> (agenda agenda -> agenda)
(define (por-longitud mapa)
  (lambda (nuevos agenda)
    (sort (append agenda nuevos)
          (lambda (a b)
            (< (longitud-del-recorrido a mapa)
               (longitud-del-recorrido b mapa))))))

; ultimo, del ejercicio 3-2-10: el último elemento de una lista no vacía.
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; Los selectores de los flujos, del ejemplo 6-3-flujos.
; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; primeros, del ejemplo 6-3-flujos, con dos cambios. Un flujo que se
; acaba termina en la lista vacía, como una lista común: si el flujo se
; acaba antes de dar n elementos, primeros da los que hay. Y con el
; último elemento pedido no fuerza la cola: el de 6-3-flujos armaba un par
; de más, y aquí cada par cuesta una parte de la búsqueda.
; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros (- n 1) (cola s))))))

; El flujo de caminos. caminos-de-la-agenda entrega el primer camino de
; la agenda, dado vuelta para que empiece en el origen, y promete el flujo
; de la agenda que sigue: la de la búsqueda de la sección 7.5, con las
; extensiones del primero ordenadas junto con el resto. No pregunta por
; ningún destino: entrega todos los caminos. Cuando la agenda se vacía,
; el flujo se acaba.
; firma: agenda mapa -> (flujo-de recorrido)
(define (caminos-de-la-agenda agenda mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (delay (caminos-de-la-agenda
                    ((por-longitud mapa)
                     (extensiones-sin-ciclos (car agenda) mapa)
                     (cdr agenda))
                    mapa)))))

; firma: ciudad mapa -> (flujo-de recorrido)
(define (caminos-por-longitud origen mapa)
  (caminos-de-la-agenda (list (list origen)) mapa))

(cabeza (caminos-por-longitud 'arad rumania-noroeste))
; ⇒ (arad)
(cabeza (cola (caminos-por-longitud 'arad rumania-noroeste)))
; ⇒ (arad zerind)
(primeros 5 (caminos-por-longitud 'arad rumania-noroeste))
; ⇒ ((arad) (arad zerind) (arad timisoara) (arad sibiu) (arad zerind oradea))

; Las longitudes no bajan nunca: es el orden de la agenda.
(map (lambda (camino) (longitud-del-recorrido camino rumania-noroeste))
     (primeros 10 (caminos-por-longitud 'arad rumania-noroeste)))
; ⇒ (0 75 118 140 146 220 291 297 362 377)

; Desde arad hay diez caminos sin ciclos en el noroeste. Se piden cien, y
; llegan diez: el flujo se acaba.
(length (primeros 100 (caminos-por-longitud 'arad rumania-noroeste)))
; ⇒ 10

; filtrar-flujo, del ejercicio 6-3-07: los elementos que cumplen p, en
; el mismo orden. Supone que infinitos elementos cumplen p.
; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; Elegir es filtrar. El primer camino que llega a rimnicu-vilcea sin pasar
; 60 km de tierra es la ruta de la sección 7.5.
(cabeza (filtrar-flujo (lambda (camino)
                         (and (eq? (ultimo camino) 'rimnicu-vilcea)
                              (<= (tierra-del-recorrido camino rumania-noroeste) 60)))
                       (caminos-por-longitud 'arad rumania-noroeste)))
; ⇒ (arad zerind oradea sibiu rimnicu-vilcea)

; En el mapa entero, las tres rutas más cortas de arad a bucharest, en
; orden: 418, 450 y 575 km.
(primeros 3 (filtrar-flujo (lambda (camino) (eq? (ultimo camino) 'bucharest))
                           (caminos-por-longitud 'arad rumania)))
; ⇒ ((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))

; Con un flujo que se acaba, el filtrar-flujo de 6-3-07 no alcanza. De
; arad a oradea no hay ninguna ruta con 10 km de tierra o menos: el
; filtro recorre los diez caminos, llega al final y le pide la cabeza a
; la lista vacía.
(cabeza (filtrar-flujo (lambda (camino)
                         (and (eq? (ultimo camino) 'oradea)
                              (<= (tierra-del-recorrido camino rumania-noroeste) 10)))
                       (caminos-por-longitud 'arad rumania-noroeste)))
; ⇒ error
