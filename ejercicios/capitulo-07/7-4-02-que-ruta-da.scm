; fuentes: —
;;; contexto
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

(define rumania-centro
  '((arad (sibiu 140 50) (zerind 75 0))
    (bucharest (fagaras 211 25) (pitesti 101 0))
    (fagaras (bucharest 211 25) (sibiu 99 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (pitesti (bucharest 101 0) (rimnicu-vilcea 97 20))
    (rimnicu-vilcea (pitesti 97 20) (sibiu 80 30))
    (sibiu (arad 140 50) (fagaras 99 0) (oradea 151 10) (rimnicu-vilcea 80 30))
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

; firma: mapa -> (lista-de ciudad)
(define (ciudades mapa)
  (map car mapa))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas ciudad mapa)
  (map tramo-destino (tramos-desde ciudad mapa)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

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

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))
;;; predecir
(orden-de-visita 'arad en-profundidad rumania-noroeste) ; ⇒ (arad sibiu oradea zerind rimnicu-vilcea timisoara)
; De arad sale primero sibiu, la primera vecina, y de sibiu, oradea (arad ya está visitada). De oradea se pasa a zerind, que no tiene adónde seguir. Recién entonces sale el otro camino que dejó sibiu, el de rimnicu-vilcea, y al final timisoara, que esperaba desde el primer paso.
(orden-de-visita 'arad en-anchura rumania-noroeste) ; ⇒ (arad sibiu timisoara zerind oradea rimnicu-vilcea)
; Primero las tres vecinas de arad, en el orden de su fila; después las ciudades que están a dos tramos, oradea y rimnicu-vilcea, que entraron a la agenda cuando salió sibiu.
(busqueda 'timisoara (lambda (ciudad) (eq? ciudad 'zerind)) en-profundidad rumania-noroeste) ; ⇒ (timisoara arad sibiu oradea zerind)
; Desde arad, la profundidad sigue por sibiu antes de mirar zerind, que está al lado. Llega a zerind por oradea: cuatro tramos y 480 km.
(busqueda 'timisoara (lambda (ciudad) (eq? ciudad 'zerind)) en-anchura rumania-noroeste) ; ⇒ (timisoara arad zerind)
; El camino (zerind arad timisoara) entra a la agenda en el segundo paso, y sale antes que cualquiera de tres tramos: 193 km.
(busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania-noroeste) ; ⇒ #f
; bucharest no está en el noroeste. La búsqueda visita las seis ciudades, la agenda se vacía y la respuesta es #f, no un error.
(busqueda 'sibiu (lambda (ciudad) (eq? ciudad 'sibiu)) en-profundidad rumania-noroeste) ; ⇒ (sibiu)
; El primer camino que sale de la agenda es (sibiu), y su extremo ya cumple el objetivo.
(orden-de-visita 'arad en-profundidad rumania-centro) ; ⇒ (arad sibiu fagaras bucharest pitesti rimnicu-vilcea oradea zerind)
; De sibiu sale fagaras, la primera vecina no visitada, y de fagaras se da toda la vuelta al ciclo: bucharest, pitesti y rimnicu-vilcea. Después sale (oradea sibiu arad), que esperaba en la agenda, y desde oradea, zerind. Los caminos (rimnicu-vilcea sibiu arad) y (zerind arad), que seguían esperando, salen al final y se descartan: sus extremos ya están visitados.
(orden-de-visita 'arad en-anchura rumania-centro) ; ⇒ (arad sibiu zerind fagaras oradea rimnicu-vilcea bucharest pitesti)
; Por distancia en tramos: a uno, sibiu y zerind; a dos, fagaras, oradea y rimnicu-vilcea; a tres, bucharest y pitesti.
(busqueda 'arad (lambda (ciudad) (eq? ciudad 'pitesti)) en-profundidad rumania-centro) ; ⇒ (arad sibiu fagaras bucharest pitesti)
; La profundidad llega a pitesti dando la vuelta por fagaras y bucharest: cuatro tramos y 551 km.
(busqueda 'arad (lambda (ciudad) (eq? ciudad 'pitesti)) en-anchura rumania-centro) ; ⇒ (arad sibiu rimnicu-vilcea pitesti)
; Hay un camino de tres tramos, por rimnicu-vilcea, y la anchura lo encuentra antes que los de cuatro: 317 km.
(busqueda 'rimnicu-vilcea (lambda (ciudad) (memq ciudad '(oradea timisoara))) en-anchura rumania) ; ⇒ (rimnicu-vilcea sibiu oradea)
; El objetivo es un predicado, y lo pueden cumplir varias ciudades: la búsqueda se detiene en la primera que sale de la agenda. oradea está a dos tramos, y timisoara, a tres.
(length (orden-de-visita 'arad en-anchura rumania)) ; ⇒ 20
; Con ciclos o sin ellos, cada ciudad se visita una sola vez: desde arad se alcanzan las veinte.
(busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-profundidad rumania) ; ⇒ (arad sibiu fagaras bucharest)
; sibiu es la primera vecina de arad, fagaras la primera de sibiu que no está visitada, y bucharest la primera de fagaras: la profundidad llega sin volver atrás. La ruta mide 450 km; la más corta, 418.
(busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania) ; ⇒ (arad sibiu fagaras bucharest)
; No hay camino de menos de tres tramos, y de tres hay uno solo, por fagaras. La ruta de 418 km tiene cuatro tramos: la anchura cuenta tramos, no kilómetros.
;;; clasificar
; opciones: verdadera, falsa
"La búsqueda en anchura da siempre una ruta con la menor cantidad de tramos." ; ⇒ verdadera
; La cola entrega los caminos parciales por cantidad de tramos: todos los de un tramo salen antes que los de dos, y así. El primero que llega al objetivo no puede tener más tramos que otro.
"La búsqueda en anchura da siempre la ruta más corta en kilómetros." ; ⇒ falsa
; De arad a bucharest da la de 450 km, de tres tramos, y hay una de 418 km con cuatro. Para los kilómetros hace falta otra agenda, la de la sección 7.5.
"La búsqueda en profundidad da siempre la ruta con más tramos." ; ⇒ falsa
; Da la primera que encuentra siguiendo la primera vecina de cada ciudad. De arad a bucharest da una de tres tramos, la misma que la anchura. Depende del orden de las filas del mapa.
"Si hay algún camino del inicio a una ciudad que cumple el objetivo, las dos búsquedas devuelven una ruta." ; ⇒ verdadera
; El mapa es finito y cada ciudad se visita una sola vez, así que la búsqueda termina, y solo deja de visitar una ciudad alcanzable si antes encontró el objetivo.
"Con un objetivo que ninguna ciudad cumple, las dos búsquedas visitan las mismas ciudades." ; ⇒ verdadera
; Las dos visitan todas las ciudades que se alcanzan desde el inicio. Cambia el orden, no el conjunto.
"En un mapa con ciclos, una ciudad puede aparecer dos veces en el orden de visita." ; ⇒ falsa
; Una ciudad puede estar en la agenda varias veces, como extremo de caminos distintos, pero solo la primera vez que sale se visita: las otras, el camino se descarta.
"Con la misma agenda y las mismas visitadas, las dos búsquedas sacan en el paso siguiente el mismo camino." ; ⇒ verdadera
; Las dos sacan siempre el primero de la agenda. Lo que cambia es dónde ponen las extensiones, y eso se nota recién en los pasos que siguen.
