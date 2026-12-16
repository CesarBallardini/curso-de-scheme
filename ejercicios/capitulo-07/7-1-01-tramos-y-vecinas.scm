; fuentes: —
;;; propuesto
; Los mapas del proyecto: el noroeste de Rumania y el mapa entero, con
; las distancias de AIMA (cap. 3) y aima-python (MIT) y la tierra que
; agrega el curso. Cada fila es (ciudad tramo ...), y cada tramo,
; (destino km tierra).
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

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa, dadas).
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; A. tramo-entre: el tramo que va de a hasta b, o #f si no hay.
;    (tramo-entre 'arad 'sibiu rumania-noroeste) ; ⇒ (sibiu 140 50)
; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  ...)

; B. km-entre: los km del tramo de a hasta b, o #f si no hay.
;    (km-entre 'sibiu 'zerind rumania-noroeste) ; ⇒ #f
; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  ...)

; C. vecinas-sin-tierra: las vecinas a las que se llega por un tramo sin
;    tierra, en el orden de la fila.
;    (vecinas-sin-tierra 'arad rumania-noroeste) ; ⇒ (timisoara zerind)
; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  ...)

; D. tierra-total-desde: la suma de la tierra de los tramos que salen de
;    la ciudad, con un plegado.
;    (tierra-total-desde 'sibiu rumania-noroeste) ; ⇒ 90
; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  ...)
;;; solucion
; La barrera del tramo y la del mapa (ejemplo 7-1-mapa, dadas).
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; tramo-hacia: el primer tramo de la lista que llega a b, o #f. Es el
; molde «buscar» de la sección 3.2.
; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (if t
        (tramo-km t)
        #f)))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  (map tramo-destino
       (filtrar (lambda (t) (= (tramo-tierra t) 0))
                (tramos-desde ciudad mapa))))

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))
;;; alternativa con-filtrar
; La barrera del tramo y la del mapa (ejemplo 7-1-mapa, dadas).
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; tramo-entre con filtrar: los tramos que llegan a b son a lo sumo uno.
; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (let ((hacia-b (filtrar (lambda (t) (eq? (tramo-destino t) b))
                          (tramos-desde a mapa))))
    (if (null? hacia-b)
        #f
        (car hacia-b))))

; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (if t
        (tramo-km t)
        #f)))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  (map tramo-destino
       (filtrar (lambda (t) (= (tramo-tierra t) 0))
                (tramos-desde ciudad mapa))))

; La tierra total como tubería: los números de tierra, sumados.
; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha + 0 (map tramo-tierra (tramos-desde ciudad mapa))))
;;; alternativa sin-orden-superior
; La barrera del tramo y la del mapa (ejemplo 7-1-mapa, dadas).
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; vecinas-sin-tierra con recursión, sin filtrar ni map, y km-entre con
; and: (and t (tramo-km t)) da #f si t es #f, y los km si no.
; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (and t (tramo-km t))))

; firma: (lista-de tramo) -> (lista-de ciudad)
(define (destinos-sin-tierra tramos)
  (cond ((null? tramos) '())
        ((= (tramo-tierra (car tramos)) 0)
         (cons (tramo-destino (car tramos)) (destinos-sin-tierra (cdr tramos))))
        (else (destinos-sin-tierra (cdr tramos)))))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  (destinos-sin-tierra (tramos-desde ciudad mapa)))

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))
;;; pruebas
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
(define rumania-este
'((eforie (hirsova 86 30))
  (giurgiu)
  (hirsova (eforie 86 30) (urziceni 98 0))
  (iasi (neamt 87 40) (vaslui 92 0))
  (neamt (iasi 87 40))
  (urziceni (hirsova 98 0) (vaslui 142 25))
  (vaslui (iasi 92 0) (urziceni 142 25))))
(define rumania-tras-la-lluvia
'((arad (sibiu 140 0) (timisoara 118 40) (zerind 75 30))
  (bucharest (fagaras 211 0) (giurgiu 90 0) (pitesti 101 35) (urziceni 85 10))
  (craiova (drobeta 120 50) (pitesti 138 0) (rimnicu-vilcea 146 0))
  (drobeta (craiova 120 50) (mehadia 75 0))
  (eforie (hirsova 86 0))
  (fagaras (bucharest 211 0) (sibiu 99 45))
  (giurgiu (bucharest 90 0))
  (hirsova (eforie 86 0) (urziceni 98 20))
  (iasi (neamt 87 0) (vaslui 92 30))
  (lugoj (mehadia 70 70) (timisoara 111 25))
  (mehadia (drobeta 75 0) (lugoj 70 70))
  (neamt (iasi 87 0))
  (oradea (sibiu 151 60) (zerind 71 0))
  (pitesti (bucharest 101 35) (craiova 138 0) (rimnicu-vilcea 97 0))
  (rimnicu-vilcea (craiova 146 0) (pitesti 97 0) (sibiu 80 15))
  (sibiu (arad 140 0) (fagaras 99 45) (oradea 151 60) (rimnicu-vilcea 80 15))
  (timisoara (arad 118 40) (lugoj 111 25))
  (urziceni (bucharest 85 10) (hirsova 98 20) (vaslui 142 0))
  (vaslui (iasi 92 30) (urziceni 142 0))
  (zerind (arad 75 30) (oradea 71 0))))
(probar "tramo-entre en el noroeste" (tramo-entre 'arad 'sibiu rumania-noroeste) '(sibiu 140 50))
(probar "tramo-entre de vuelta" (tramo-entre 'rimnicu-vilcea 'sibiu rumania-noroeste) '(sibiu 80 30))
(probar "tramo-entre que no son vecinas" (tramo-entre 'arad 'oradea rumania-noroeste) #f)
(probar "tramo-entre desde una ciudad que no está" (tramo-entre 'bucharest 'pitesti rumania-noroeste) #f)
(probar "tramo-entre en el mapa entero" (tramo-entre 'bucharest 'giurgiu rumania) '(giurgiu 90 20))
(probar "tramo-entre en el último tramo de la fila" (tramo-entre 'sibiu 'rimnicu-vilcea rumania) '(rimnicu-vilcea 80 30))
(probar "tramo-entre desde una ciudad aislada" (tramo-entre 'giurgiu 'bucharest rumania-este) #f)
(probar "tramo-entre todo de tierra" (tramo-entre 'lugoj 'mehadia rumania-tras-la-lluvia) '(mehadia 70 70))
(probar "km-entre" (km-entre 'craiova 'pitesti rumania) 138)
(probar "km-entre de ida y de vuelta" (list (km-entre 'iasi 'neamt rumania-este) (km-entre 'neamt 'iasi rumania-este)) '(87 87))
(probar "km-entre sin tramo" (km-entre 'arad 'bucharest rumania) #f)
(probar "km-entre en el noroeste" (km-entre 'oradea 'zerind rumania-noroeste) 71)
(probar "km-entre desde una ciudad que no está" (km-entre 'cluj 'arad rumania) #f)
(probar "vecinas-sin-tierra" (vecinas-sin-tierra 'arad rumania-noroeste) '(timisoara zerind))
(probar "vecinas-sin-tierra sin ninguna" (vecinas-sin-tierra 'sibiu rumania-noroeste) '())
(probar "vecinas-sin-tierra en el mapa entero" (vecinas-sin-tierra 'bucharest rumania) '(pitesti urziceni))
(probar "vecinas-sin-tierra en el este" (vecinas-sin-tierra 'urziceni rumania-este) '(hirsova))
(probar "vecinas-sin-tierra tras la lluvia" (vecinas-sin-tierra 'arad rumania-tras-la-lluvia) '(sibiu))
(probar "vecinas-sin-tierra de una ciudad que no está" (vecinas-sin-tierra 'bucharest rumania-noroeste) '())
(probar "tierra-total-desde" (tierra-total-desde 'sibiu rumania-noroeste) 90)
(probar "tierra-total-desde en el mapa entero" (tierra-total-desde 'bucharest rumania) 45)
(probar "tierra-total-desde sin tierra" (tierra-total-desde 'timisoara rumania) 0)
(probar "tierra-total-desde de una ciudad aislada" (tierra-total-desde 'giurgiu rumania-este) 0)
(probar "tierra-total-desde tras la lluvia" (tierra-total-desde 'lugoj rumania-tras-la-lluvia) 95)
(probar "tierra-total-desde de una ciudad que no está" (tierra-total-desde 'bucharest rumania-noroeste) 0)
