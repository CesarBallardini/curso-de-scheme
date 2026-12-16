; fuentes: —
;;; propuesto
; Las ciudades más conectadas y la tierra de todo el mapa.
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

; filtrar, de la sección 5.4, plegar-derecha, de la 5.6, y
; tierra-total-desde, del ejercicio 7-1-01 (dadas). sort está en la
; biblioteca del curso.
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

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))

; A. grado: cuántos tramos salen de la ciudad.
;    (grado 'sibiu rumania-noroeste) ; ⇒ 3
; firma: ciudad mapa -> natural
(define (grado ciudad mapa)
  ...)

; B. ciudades-por-grado: las ciudades del mapa de mayor a menor grado;
;    las de igual grado, en el orden de la tabla. Con sort y un
;    comparador.
;    (ciudades-por-grado rumania-noroeste)
;    ; ⇒ (arad sibiu oradea zerind rimnicu-vilcea timisoara)
; firma: mapa -> (lista-de ciudad)
(define (ciudades-por-grado mapa)
  ...)

; C. km-de-tierra-del-mapa: los km de tierra de todas las carreteras
;    del mapa, contando cada carretera una sola vez.
;    (km-de-tierra-del-mapa rumania-noroeste) ; ⇒ 105
; firma: mapa -> numero
(define (km-de-tierra-del-mapa mapa)
  ...)
;;; solucion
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

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))

; firma: ciudad mapa -> natural
(define (grado ciudad mapa)
  (length (tramos-desde ciudad mapa)))

; sort es estable: las de igual grado quedan en el orden de la tabla.
; firma: mapa -> (lista-de ciudad)
(define (ciudades-por-grado mapa)
  (sort (ciudades mapa)
        (lambda (a b) (> (grado a mapa) (grado b mapa)))))

; Cada carretera está en dos filas: la suma de todas las filas la cuenta
; dos veces.
; firma: mapa -> numero
(define (km-de-tierra-del-mapa mapa)
  (/ (plegar-derecha + 0 (map (lambda (c) (tierra-total-desde c mapa))
                              (ciudades mapa)))
     2))
;;; alternativa por-grados-descendentes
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

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))

; firma: ciudad mapa -> natural
(define (grado ciudad mapa)
  (length (tramos-desde ciudad mapa)))

; Sin sort: para cada grado, de n a 0, las ciudades que lo tienen, con
; filtrar, que conserva el orden de la tabla.
; firma: natural mapa -> (lista-de ciudad)
(define (con-grado-hasta-cero n mapa)
  (if (< n 0)
      '()
      (append (filtrar (lambda (c) (= (grado c mapa) n)) (ciudades mapa))
              (con-grado-hasta-cero (- n 1) mapa))))

; firma: mapa -> natural
(define (grado-maximo mapa)
  (plegar-derecha (lambda (c m) (max (grado c mapa) m)) 0 (ciudades mapa)))

; firma: mapa -> (lista-de ciudad)
(define (ciudades-por-grado mapa)
  (con-grado-hasta-cero (grado-maximo mapa) mapa))

; Cada carretera una sola vez: el tramo de a hasta b cuenta solo si a está
; antes que b en la tabla.
; firma: ciudad ciudad mapa -> booleano
(define (antes? a b mapa)
  (if (memq b (cdr (memq a (ciudades mapa)))) #t #f))

; firma: mapa -> numero
(define (km-de-tierra-del-mapa mapa)
  (plegar-derecha
   (lambda (c suma)
     (plegar-derecha (lambda (t s) (if (antes? c (tramo-destino t) mapa)
                                       (+ (tramo-tierra t) s)
                                       s))
                     suma
                     (tramos-desde c mapa)))
   0
   (ciudades mapa)))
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
(probar "grado" (grado 'sibiu rumania-noroeste) 3)
(probar "grado en el mapa entero" (grado 'sibiu rumania) 4)
(probar "grado de una ciudad aislada" (grado 'giurgiu rumania-este) 0)
(probar "grado de una ciudad que no está" (grado 'bucharest rumania-noroeste) 0)
(probar "ciudades-por-grado en el noroeste" (ciudades-por-grado rumania-noroeste) '(arad sibiu oradea zerind rimnicu-vilcea timisoara))
(probar "ciudades-por-grado en el mapa entero" (ciudades-por-grado rumania)
        '(bucharest sibiu arad craiova pitesti rimnicu-vilcea urziceni drobeta fagaras hirsova iasi lugoj mehadia oradea timisoara vaslui zerind eforie giurgiu neamt))
(probar "ciudades-por-grado en el este" (ciudades-por-grado rumania-este) '(hirsova iasi urziceni vaslui eforie neamt giurgiu))
(probar "ciudades-por-grado con otro orden de filas" (ciudades-por-grado '((b (a 1 0)) (a (b 1 0) (c 2 1)) (c (a 2 1)))) '(a b c))
(probar "ciudades-por-grado del mapa vacío" (ciudades-por-grado '()) '())
(probar "km-de-tierra-del-mapa en el noroeste" (km-de-tierra-del-mapa rumania-noroeste) 105)
(probar "km-de-tierra-del-mapa en el mapa entero" (km-de-tierra-del-mapa rumania) 330)
(probar "km-de-tierra-del-mapa en el este" (km-de-tierra-del-mapa rumania-este) 95)
(probar "km-de-tierra-del-mapa tras la lluvia" (km-de-tierra-del-mapa rumania-tras-la-lluvia) 430)
(probar "km-de-tierra-del-mapa sin tierra" (km-de-tierra-del-mapa '((arad (zerind 75 0)) (zerind (arad 75 0)))) 0)
(probar "km-de-tierra-del-mapa del mapa vacío" (km-de-tierra-del-mapa '()) 0)
