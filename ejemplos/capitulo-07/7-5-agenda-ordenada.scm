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

; De la sección 7.4: extremo, extensiones y busqueda, sin cambios.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> (o-falso recorrido)
(define (busqueda-con-agenda agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (busqueda-con-agenda (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          objetivo?
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  (busqueda-con-agenda (list (list inicio)) objetivo? combinacion mapa '()))

; Un camino parcial va al revés, pero su longitud es la misma: el mapa es
; no dirigido, y cada tramo mide lo mismo en las dos direcciones.
(longitud-del-recorrido '(sibiu arad) rumania-noroeste)         ; ⇒ 140
(longitud-del-recorrido '(oradea zerind arad) rumania-noroeste) ; ⇒ 146
(longitud-del-recorrido '(arad) rumania-noroeste)               ; ⇒ 0

; por-longitud: la combinación que junta la agenda que quedaba con los
; caminos nuevos y la ordena por longitud, el más corto primero. Necesita
; el mapa para medir, así que es una fábrica: recibe el mapa y devuelve
; la combinación. sort es el de la biblioteca del curso, que es estable:
; entre dos caminos de la misma longitud, queda primero el que ya estaba.
; firma: mapa -> (agenda agenda -> agenda)
(define (por-longitud mapa)
  (lambda (nuevos agenda)
    (sort (append agenda nuevos)
          (lambda (a b)
            (< (longitud-del-recorrido a mapa)
               (longitud-del-recorrido b mapa))))))

((por-longitud rumania-noroeste) '((sibiu arad) (timisoara arad) (zerind arad)) '())
; ⇒ ((zerind arad) (timisoara arad) (sibiu arad))
((por-longitud rumania-noroeste) '((oradea sibiu arad) (rimnicu-vilcea sibiu arad))
                                 '((oradea zerind arad)))
; ⇒ ((oradea zerind arad) (rimnicu-vilcea sibiu arad) (oradea sibiu arad))

; Con esa agenda, busqueda saca siempre el camino parcial más corto. El
; primero que sale con el destino en el extremo es la ruta más corta.
(busqueda 'arad
          (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea))
          (por-longitud rumania-noroeste)
          rumania-noroeste)
; ⇒ (arad sibiu rimnicu-vilcea)

; En el mapa entero, la de 418 km, que la anchura no encontraba.
(busqueda 'arad
          (lambda (ciudad) (eq? ciudad 'bucharest))
          (por-longitud rumania)
          rumania)
; ⇒ (arad sibiu rimnicu-vilcea pitesti bucharest)
(busqueda 'arad
          (lambda (ciudad) (eq? ciudad 'bucharest))
          (lambda (nuevos agenda) (append agenda nuevos))
          rumania)
; ⇒ (arad sibiu fagaras bucharest)
(longitud-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania)   ; ⇒ 418
(longitud-del-recorrido '(arad sibiu fagaras bucharest) rumania) ; ⇒ 450

; El tope de tierra. El primer camino que llega a sibiu es el directo,
; con 50 km de tierra; el que da la vuelta por zerind y oradea es más
; largo y tiene menos.
(busqueda 'arad
          (lambda (ciudad) (eq? ciudad 'sibiu))
          (por-longitud rumania-noroeste)
          rumania-noroeste)
; ⇒ (arad sibiu)
(tierra-del-recorrido '(arad sibiu) rumania-noroeste)                ; ⇒ 50
(tierra-del-recorrido '(arad zerind oradea sibiu) rumania-noroeste)  ; ⇒ 25

; De sibiu a rimnicu-vilcea hay 30 km más de tierra. Con un tope de 60,
; la ruta directa no sirve, y la que da la vuelta, sí.
(tierra-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste)  ; ⇒ 80
(tierra-del-recorrido '(arad zerind oradea sibiu rimnicu-vilcea) rumania-noroeste)
; ⇒ 55
(longitud-del-recorrido '(arad zerind oradea sibiu rimnicu-vilcea) rumania-noroeste)
; ⇒ 377

; Con la lista de visitadas, cuando el camino por oradea llega a sibiu,
; sibiu ya está visitada y el camino se descarta: se pierde la única
; ruta. Con tope, cada camino solo puede evitar sus propios ciclos.
; extensiones-sin-ciclos, del ejercicio 7-4-05, sigue el camino hacia
; cada vecina de su extremo que no está en el mismo camino.
; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad camino)))
                (vecinas (extremo camino) mapa))))

(extensiones-sin-ciclos '(sibiu oradea zerind arad) rumania-noroeste)
; ⇒ ((rimnicu-vilcea sibiu oradea zerind arad))
(extensiones-sin-ciclos '(sibiu arad) rumania-noroeste)
; ⇒ ((oradea sibiu arad) (rimnicu-vilcea sibiu arad))
(extensiones '(sibiu arad) rumania-noroeste '(oradea timisoara zerind arad))
; ⇒ ((rimnicu-vilcea sibiu arad))
