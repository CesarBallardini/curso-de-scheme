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

(define rumania-centro-sur
  '((arad (sibiu 140 50) (zerind 75 0))
    (bucharest (fagaras 211 25) (pitesti 101 0))
    (craiova (pitesti 138 10) (rimnicu-vilcea 146 40))
    (fagaras (bucharest 211 25) (sibiu 99 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (pitesti (bucharest 101 0) (craiova 138 10) (rimnicu-vilcea 97 20))
    (rimnicu-vilcea (craiova 146 40) (pitesti 97 20) (sibiu 80 30))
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

; firma: ciudad ciudad mapa recorrido -> (lista-de recorrido)
(define (caminos-con-recorrido ciudad destino mapa recorrido)
  (cond ((memq ciudad recorrido) '())
        ((eq? ciudad destino) (list (reverse (cons ciudad recorrido))))
        (else (caminos-desde-lista (vecinas ciudad mapa)
                                   destino
                                   mapa
                                   (cons ciudad recorrido)))))

; firma: (lista-de ciudad) ciudad mapa recorrido -> (lista-de recorrido)
(define (caminos-desde-lista cs destino mapa recorrido)
  (if (null? cs)
      '()
      (append (caminos-con-recorrido (car cs) destino mapa recorrido)
              (caminos-desde-lista (cdr cs) destino mapa recorrido))))

; firma: ciudad ciudad mapa -> (lista-de recorrido)
(define (caminos-sin-ciclos origen destino mapa)
  (caminos-con-recorrido origen destino mapa '()))
;;; predecir
(caminos-sin-ciclos 'arad 'timisoara rumania-noroeste) ; ⇒ ((arad timisoara))
; timisoara solo está unida a arad: hay un camino, el directo. Por sibiu y por zerind no se llega a timisoara sin volver a pasar por arad.
(caminos-sin-ciclos 'zerind 'sibiu rumania-noroeste) ; ⇒ ((zerind arad sibiu) (zerind oradea sibiu))
; Dos caminos, uno por cada lado del ciclo. El orden es el de las vecinas de zerind en la tabla, (arad oradea): primero los que siguen por arad.
(length (caminos-sin-ciclos 'timisoara 'rimnicu-vilcea rumania-noroeste)) ; ⇒ 2
; De timisoara solo se sale hacia arad, y de arad a sibiu hay dos maneras de ir: directo o por zerind y oradea. De sibiu a rimnicu-vilcea, una sola.
(caminos-sin-ciclos 'oradea 'oradea rumania-noroeste) ; ⇒ ((oradea))
; De una ciudad a ella misma hay un camino, el de una sola ciudad: la ciudad es el destino antes de mirar ninguna vecina. Dar la vuelta al ciclo y volver repetiría oradea.
(length (caminos-sin-ciclos 'arad 'bucharest rumania-noroeste)) ; ⇒ 0
; bucharest no está en el noroeste. La búsqueda recorre todo lo que se alcanza desde arad sin encontrarla, y devuelve la lista vacía: no es un error.
(length (caminos-sin-ciclos 'arad 'bucharest rumania-centro)) ; ⇒ 4
; Hay que pasar por sibiu. De arad a sibiu hay 2 maneras (el ciclo del noroeste), y de sibiu a bucharest otras 2 (por fagaras, o por rimnicu-vilcea y pitesti): 2 × 2.
(length (caminos-sin-ciclos 'fagaras 'pitesti rumania-centro)) ; ⇒ 2
; Por bucharest, o por sibiu y rimnicu-vilcea: los dos lados del segundo ciclo. El ciclo del noroeste no suma nada: entrar a él desde sibiu obliga a volver a sibiu.
(length (caminos-sin-ciclos 'arad 'bucharest rumania-centro-sur)) ; ⇒ 6
; craiova agrega una manera de ir de rimnicu-vilcea a pitesti. De sibiu a bucharest ahora hay 3 (por fagaras, por rimnicu-vilcea y pitesti, y por rimnicu-vilcea, craiova y pitesti), y de arad a sibiu siguen siendo 2: 2 × 3.
(length (caminos-sin-ciclos 'oradea 'craiova rumania-centro-sur)) ; ⇒ 8
; De oradea a sibiu, 2. De sibiu a craiova, 4: por rimnicu-vilcea directo; por rimnicu-vilcea y pitesti; por fagaras, bucharest y pitesti directo; y por fagaras, bucharest, pitesti y rimnicu-vilcea. 2 × 4.
(length (caminos-sin-ciclos 'arad 'bucharest rumania)) ; ⇒ 10
; A los 6 del centro y sur se suman 4 que salen por timisoara y dan la vuelta por el sur hasta craiova: desde craiova a bucharest, por pitesti, por rimnicu-vilcea y pitesti, por rimnicu-vilcea, sibiu y fagaras, y por pitesti, rimnicu-vilcea, sibiu y fagaras.
(length (caminos-sin-ciclos 'arad 'neamt rumania)) ; ⇒ 10
; Los mismos 10 que hasta bucharest: de bucharest a neamt hay un solo camino, por urziceni, vaslui e iasi. Las ciudades unidas al resto por una sola carretera no agregan caminos.
(length (caminos-sin-ciclos 'giurgiu 'eforie rumania)) ; ⇒ 1
; Por bucharest, urziceni e hirsova. Todos los ciclos del mapa quedan del otro lado de bucharest, y entrar a ellos obliga a volver a pasar por bucharest.
;;; clasificar
; opciones: verdadera, falsa
"Agregar al mapa una ciudad unida a bucharest por una sola carretera cambia la cantidad de caminos de arad a bucharest." ; ⇒ falsa
; Un camino que entra a esa ciudad solo puede salir por donde entró, y repetiría bucharest. Los caminos de arad a bucharest son los mismos.
"Una carretera nueva que cierra un ciclo puede duplicar la cantidad de caminos entre dos ciudades." ; ⇒ verdadera
; Es lo que pasa en el centro: con la carretera de fagaras a bucharest, cada camino de arad a sibiu se puede terminar de dos maneras. Los ciclos que se atraviesan uno después del otro multiplican sus maneras.
"La fuerza bruta deja de servir en un mapa grande porque ordenar o recorrer la lista de caminos es lento." ; ⇒ falsa
; Recorrer una lista lleva un paso por elemento. Lo caro es el largo de la lista: hay que generar todos los caminos antes de elegir, y su cantidad se multiplica con cada ciclo.
"Con diez ciclos que se atraviesan uno después del otro, entre dos ciudades puede haber más de mil caminos." ; ⇒ verdadera
; Si cada ciclo se puede pasar por dos lados, son 2 × 2 × … × 2, diez veces: 1024.
