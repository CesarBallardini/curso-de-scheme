; fuentes: —
;;; propuesto
; Los mapas del proyecto: el noroeste de Rumania y el mapa entero, con
; las distancias de AIMA (cap. 3) y aima-python (MIT) y la tierra que
; agrega el curso. Cada fila es (ciudad tramo ...), y cada tramo,
; (destino km tierra). Un camino parcial se guarda al revés: la ciudad a
; la que llegó, su extremo, va adelante. La agenda es una lista de
; caminos parciales.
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

; De la etapa 7.1, dadas: la barrera del tramo y la del mapa (ejemplo
; 7-1-mapa) y tramo-entre (ejercicio 7-1-01).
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dados).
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

; De la etapa 7.2, dadas: pares-consecutivos (ejemplo 7-2-recorridos), y
; tramos-del-recorrido, longitud-del-recorrido y tierra-del-recorrido
; (ejercicio 7-2-01). Con un camino parcial, que va al revés, dan lo
; mismo: el mapa es no dirigido.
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

; De la etapa 7.4, dadas: extremo y extensiones (ejemplo
; 7-4-dos-busquedas), busqueda (ejercicio 7-4-01) y
; extensiones-sin-ciclos (ejercicio 7-4-05), que solo descarta las
; ciudades del propio camino.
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

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad camino)))
                (vecinas (extremo camino) mapa))))

; Del ejemplo 7-5-agenda-ordenada, dada: por-longitud, la combinación que
; ordena la agenda por kilómetros, el camino más corto primero.
; firma: mapa -> (agenda agenda -> agenda)
(define (por-longitud mapa)
  (lambda (nuevos agenda)
    (sort (append agenda nuevos)
          (lambda (a b)
            (< (longitud-del-recorrido a mapa)
               (longitud-del-recorrido b mapa))))))

; A. ruta-sin-tope: la ruta más corta de origen a destino, sin mirar la
;    tierra, o #f si no hay ninguna.
;    (ruta-sin-tope 'arad 'bucharest rumania)
;    ; ⇒ (arad sibiu rimnicu-vilcea pitesti bucharest)
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-sin-tope origen destino mapa)
  ...)

; B. ruta-con-paradas: recibe una lista no vacía de ciudades, las
;    paradas, y da el recorrido que va de la primera a la última pasando
;    por todas en orden, unidas cada una con la siguiente por la ruta más
;    corta entre las dos, o #f si alguna de esas rutas no existe. La
;    ciudad en la que se juntan dos rutas aparece una sola vez.
;    (ruta-con-paradas '(arad craiova bucharest) rumania)
;    ; ⇒ (arad sibiu rimnicu-vilcea craiova pitesti bucharest)
; firma: (lista-de ciudad) mapa -> (o-falso recorrido)
(define (ruta-con-paradas paradas mapa)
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

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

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

; A. La búsqueda de la sección 7.4 con la agenda ordenada por longitud:
; sin tope, la lista de visitadas no pierde nada.
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-sin-tope origen destino mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-longitud mapa)
            mapa))

; B. Recursión sobre las paradas. Con una sola, el recorrido es esa
; ciudad. Si no, la ruta a la segunda parada y el recorrido desde la
; segunda, que empieza con ella: se le saca esa primera ciudad para no
; repetirla.
; firma: (lista-de ciudad) mapa -> (o-falso recorrido)
(define (ruta-con-paradas paradas mapa)
  (if (null? (cdr paradas))
      (list (car paradas))
      (let ((primera (ruta-sin-tope (car paradas) (cadr paradas) mapa))
            (resto (ruta-con-paradas (cdr paradas) mapa)))
        (if (and primera resto)
            (append primera (cdr resto))
            #f))))
;;; alternativa con-tope-enorme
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

; firma: numero mapa -> (agenda agenda -> agenda)
(define (por-longitud-con-tope tope mapa)
  (lambda (nuevos agenda)
    ((por-longitud mapa)
     (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
              nuevos)
     agenda)))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (sin-ciclos-con-agenda agenda objetivo? combinacion mapa)
  (cond ((null? agenda) #f)
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (sin-ciclos-con-agenda
          (combinacion (extensiones-sin-ciclos (car agenda) mapa) (cdr agenda))
          objetivo?
          combinacion
          mapa))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda-sin-ciclos inicio objetivo? combinacion mapa)
  (sin-ciclos-con-agenda (list (list inicio)) objetivo? combinacion mapa))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  (busqueda-sin-ciclos origen
                       (lambda (ciudad) (eq? ciudad destino))
                       (por-longitud-con-tope tope mapa)
                       mapa))

; firma: ciudad ciudad numero mapa -> (o-falso (lista-de valor))
(define (informe-de-ruta origen destino tope mapa)
  (let ((ruta (ruta-mas-corta origen destino tope mapa)))
    (if ruta
        (list ruta
              (longitud-del-recorrido ruta mapa)
              (tierra-del-recorrido ruta mapa))
        #f)))

; tierra-del-mapa: la tierra de todos los tramos del mapa, cada carretera
; dos veces. Ninguna ruta sin ciclos puede llevar más.
; firma: mapa -> numero
(define (tierra-del-mapa mapa)
  (plegar-derecha (lambda (fila suma)
                    (plegar-derecha (lambda (t s) (+ (tramo-tierra t) s))
                                    suma
                                    (cdr fila)))
                  0
                  mapa))

; A, con ruta-mas-corta de la etapa y un tope que no limita.
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-sin-tope origen destino mapa)
  (ruta-mas-corta origen destino (tierra-del-mapa mapa) mapa))

; firma: (lista-de ciudad) mapa -> (o-falso recorrido)
(define (ruta-con-paradas paradas mapa)
  (if (null? (cdr paradas))
      (list (car paradas))
      (let ((primera (ruta-sin-tope (car paradas) (cadr paradas) mapa))
            (resto (ruta-con-paradas (cdr paradas) mapa)))
        (if (and primera resto)
            (append primera (cdr resto))
            #f))))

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
(define (prueba-tramo a b mapa)
  (let ((fila (assq a mapa)))
    (and fila (assq b (cdr fila)))))
(define (prueba-valido? r mapa)
  (or (null? (cdr r))
      (and (prueba-tramo (car r) (cadr r) mapa) (prueba-valido? (cdr r) mapa))))
(define (prueba-km r mapa)
  (if (null? (cdr r)) 0 (+ (cadr (prueba-tramo (car r) (cadr r) mapa)) (prueba-km (cdr r) mapa))))
(define (prueba-tierra r mapa)
  (if (null? (cdr r)) 0 (+ (caddr (prueba-tramo (car r) (cadr r) mapa)) (prueba-tierra (cdr r) mapa))))
(define (prueba-sin-repetidas? l)
  (or (null? l) (and (not (memq (car l) (cdr l))) (prueba-sin-repetidas? (cdr l)))))
(define (prueba-ultimo l)
  (if (null? (cdr l)) (car l) (prueba-ultimo (cdr l))))
(define (prueba-vecinas ciudad mapa)
  (let ((fila (assq ciudad mapa)))
    (if fila (map car (cdr fila)) '())))
; La fuerza bruta de 7.3: todos los caminos sin ciclos, los que no pasan
; el tope, y el más corto.
(define (prueba-caminos ciudad destino mapa recorrido)
  (cond ((memq ciudad recorrido) '())
        ((eq? ciudad destino) (list (reverse (cons ciudad recorrido))))
        (else (prueba-caminos-lista (prueba-vecinas ciudad mapa) destino mapa (cons ciudad recorrido)))))
(define (prueba-caminos-lista cs destino mapa recorrido)
  (if (null? cs)
      '()
      (append (prueba-caminos (car cs) destino mapa recorrido)
              (prueba-caminos-lista (cdr cs) destino mapa recorrido))))
(define (prueba-fuerza-bruta origen destino tope mapa)
  (let loop ((cs (prueba-caminos origen destino mapa '())) (mejor #f))
    (cond ((null? cs) mejor)
          ((> (prueba-tierra (car cs) mapa) tope) (loop (cdr cs) mejor))
          ((or (not mejor) (< (prueba-km (car cs) mapa) (prueba-km mejor mapa))) (loop (cdr cs) (car cs)))
          (else (loop (cdr cs) mejor)))))
; La propiedad: #f exactamente cuando km es #f; si no, un recorrido
; válido, sin ciclos, del origen al destino, dentro del tope y de km
; kilómetros. En los mapas grandes, km es la longitud de la ruta de la
; fuerza bruta, calculada antes y escrita aquí.
(define (prueba-de-largo? ruta origen destino tope mapa km)
  (if (not km)
      (not ruta)
      (and (pair? ruta)
           (eq? (car ruta) origen)
           (eq? (prueba-ultimo ruta) destino)
           (prueba-valido? ruta mapa)
           (prueba-sin-repetidas? ruta)
           (<= (prueba-tierra ruta mapa) tope)
           (= (prueba-km ruta mapa) km))))
; En los mapas chicos, contra la fuerza bruta misma.
(define (prueba-buena-ruta? ruta origen destino tope mapa)
  (let ((referencia (prueba-fuerza-bruta origen destino tope mapa)))
    (prueba-de-largo? ruta origen destino tope mapa
                      (and referencia (prueba-km referencia mapa)))))
; Si las paradas aparecen en orden en el recorrido.
(define (prueba-en-orden? paradas r)
  (cond ((null? paradas) #t)
        ((null? r) #f)
        ((eq? (car paradas) (car r)) (prueba-en-orden? (cdr paradas) r))
        (else (prueba-en-orden? paradas (cdr r)))))
; La suma de las longitudes de las rutas más cortas entre paradas
; consecutivas, o #f si alguna no existe.
(define (prueba-suma paradas mapa)
  (if (null? (cdr paradas))
      0
      (let ((ruta (prueba-fuerza-bruta (car paradas) (cadr paradas) 1000000 mapa))
            (resto (prueba-suma (cdr paradas) mapa)))
        (and ruta resto (+ (prueba-km ruta mapa) resto)))))
; En los mapas grandes, la suma se calculó antes y se escribe aquí.
(define (prueba-paradas-de-largo? r paradas mapa suma)
  (if (not suma)
      (not r)
      (and (pair? r)
           (eq? (car r) (car paradas))
           (eq? (prueba-ultimo r) (prueba-ultimo paradas))
           (prueba-valido? r mapa)
           (prueba-en-orden? paradas r)
           (= (prueba-km r mapa) suma))))
(define (prueba-paradas? r paradas mapa)
  (prueba-paradas-de-largo? r paradas mapa (prueba-suma paradas mapa)))
(probar "A: de arad a bucharest en rumania" (ruta-sin-tope 'arad 'bucharest rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "A: de arad a rimnicu-vilcea en rumania-noroeste" (ruta-sin-tope 'arad 'rimnicu-vilcea rumania-noroeste) '(arad sibiu rimnicu-vilcea))
(probar "A: de neamt a eforie en rumania-este" (ruta-sin-tope 'neamt 'eforie rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "A: de eforie a giurgiu en rumania-este" (ruta-sin-tope 'eforie 'giurgiu rumania-este) #f)
(probar "A: de lugoj a lugoj en rumania" (ruta-sin-tope 'lugoj 'lugoj rumania) '(lugoj))
(probar "A: de lugoj a hirsova en rumania, tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-sin-tope 'lugoj 'hirsova rumania) 'lugoj 'hirsova 1000000 rumania 687) #t)
(probar "A: de oradea a giurgiu en rumania, tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-sin-tope 'oradea 'giurgiu rumania) 'oradea 'giurgiu 1000000 rumania 519) #t)
(probar "A: de mehadia a fagaras en rumania-tras-la-lluvia, tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-sin-tope 'mehadia 'fagaras rumania-tras-la-lluvia) 'mehadia 'fagaras 1000000 rumania-tras-la-lluvia 520) #t)
(probar "A: de timisoara a oradea en rumania-noroeste, tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-sin-tope 'timisoara 'oradea rumania-noroeste) 'timisoara 'oradea 1000000 rumania-noroeste) #t)
(probar "A: de iasi a eforie en rumania-este, tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-sin-tope 'iasi 'eforie rumania-este) 'iasi 'eforie 1000000 rumania-este) #t)
(probar "B: una sola parada" (ruta-con-paradas '(arad) rumania) '(arad))
(probar "B: dos paradas, la ruta más corta" (ruta-con-paradas '(arad bucharest) rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "B: por craiova" (ruta-con-paradas '(arad craiova bucharest) rumania) '(arad sibiu rimnicu-vilcea craiova pitesti bucharest))
(probar "B: por fagaras" (ruta-con-paradas '(arad fagaras bucharest) rumania) '(arad sibiu fagaras bucharest))
(probar "B: ida y vuelta" (ruta-con-paradas '(oradea sibiu oradea) rumania) '(oradea sibiu oradea))
(probar "B: dos paradas iguales seguidas" (ruta-con-paradas '(arad arad zerind) rumania-noroeste) '(arad zerind))
(probar "B: cuatro paradas" (ruta-con-paradas '(timisoara oradea rimnicu-vilcea arad) rumania-noroeste) '(timisoara arad zerind oradea sibiu rimnicu-vilcea sibiu arad))
(probar "B: en el este" (ruta-con-paradas '(neamt urziceni eforie) rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "B: hasta la ciudad aislada no hay ruta" (ruta-con-paradas '(neamt urziceni giurgiu) rumania-este) #f)
(probar "B: desde la ciudad aislada no hay ruta" (ruta-con-paradas '(giurgiu urziceni) rumania-este) #f)
(probar "B: si el último tramo no existe, #f" (ruta-con-paradas '(arad rimnicu-vilcea bucharest) rumania-noroeste) #f)
(probar "B: por lugoj hirsova giurgiu en rumania, con las rutas más cortas" (prueba-paradas-de-largo? (ruta-con-paradas '(lugoj hirsova giurgiu) rumania) '(lugoj hirsova giurgiu) rumania 960) #t)
(probar "B: por eforie drobeta oradea bucharest en rumania, con las rutas más cortas" (prueba-paradas-de-largo? (ruta-con-paradas '(eforie drobeta oradea bucharest) rumania) '(eforie drobeta oradea bucharest) rumania 1554) #t)
(probar "B: por arad craiova iasi en rumania-tras-la-lluvia, con las rutas más cortas" (prueba-paradas-de-largo? (ruta-con-paradas '(arad craiova iasi) rumania-tras-la-lluvia) '(arad craiova iasi) rumania-tras-la-lluvia 924) #t)
(probar "B: por zerind mehadia zerind en rumania-tras-la-lluvia, con las rutas más cortas" (prueba-paradas-de-largo? (ruta-con-paradas '(zerind mehadia zerind) rumania-tras-la-lluvia) '(zerind mehadia zerind) rumania-tras-la-lluvia 748) #t)
(probar "B: por iasi hirsova neamt en rumania-este, con las rutas más cortas" (prueba-paradas? (ruta-con-paradas '(iasi hirsova neamt) rumania-este) '(iasi hirsova neamt) rumania-este) #t)
(probar "B: por zerind rimnicu-vilcea timisoara en rumania-noroeste, con las rutas más cortas" (prueba-paradas? (ruta-con-paradas '(zerind rimnicu-vilcea timisoara) rumania-noroeste) '(zerind rimnicu-vilcea timisoara) rumania-noroeste) #t)
