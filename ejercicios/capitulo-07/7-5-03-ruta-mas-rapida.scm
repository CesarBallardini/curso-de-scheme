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

; Del ejercicio 7-2-03, dadas: las velocidades, en km/h, y las horas que
; lleva un tramo.
; firma: numero
(define velocidad-en-asfalto 90)

; firma: numero
(define velocidad-en-tierra 30)

; firma: tramo -> racional
(define (horas-del-tramo t)
  (+ (/ (- (tramo-km t) (tramo-tierra t)) velocidad-en-asfalto)
     (/ (tramo-tierra t) velocidad-en-tierra)))

; A. costo-del-recorrido: la suma del costo de cada tramo del recorrido,
;    con costo, una función que recibe un tramo y da un número.
;    (costo-del-recorrido tramo-km '(arad sibiu fagaras bucharest) rumania)
;    ; ⇒ 450
;    (costo-del-recorrido horas-del-tramo '(arad sibiu fagaras bucharest) rumania)
;    ; ⇒ 20/3
; firma: (tramo -> numero) recorrido mapa -> numero
(define (costo-del-recorrido costo recorrido mapa)
  ...)

; B. ruta-de-menor-costo: recibe la función de costo de un tramo y
;    devuelve la búsqueda de la ruta de menor costo: una función que
;    recibe el origen, el destino y el mapa, y da la ruta, o #f si no
;    hay ninguna. Usar busqueda, sin tocarla, con una combinación que
;    ordene la agenda por costo.
;    ((ruta-de-menor-costo tramo-km) 'arad 'bucharest rumania)
;    ; ⇒ (arad sibiu rimnicu-vilcea pitesti bucharest)
; firma: (tramo -> numero) -> (ciudad ciudad mapa -> (o-falso recorrido))
(define (ruta-de-menor-costo costo)
  ...)

; C. ruta-mas-rapida: la ruta que lleva menos horas, con las velocidades
;    de arriba.
;    (ruta-mas-rapida 'arad 'bucharest rumania)
;    ; ⇒ (arad sibiu fagaras bucharest)
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-mas-rapida origen destino mapa)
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

; firma: numero
(define velocidad-en-asfalto 90)

; firma: numero
(define velocidad-en-tierra 30)

; firma: tramo -> racional
(define (horas-del-tramo t)
  (+ (/ (- (tramo-km t) (tramo-tierra t)) velocidad-en-asfalto)
     (/ (tramo-tierra t) velocidad-en-tierra)))

; A. longitud-del-recorrido, con el costo como argumento.
; firma: (tramo -> numero) recorrido mapa -> numero
(define (costo-del-recorrido costo recorrido mapa)
  (plegar-derecha (lambda (t suma) (+ (costo t) suma))
                  0
                  (tramos-del-recorrido recorrido mapa)))

; por-costo: por-longitud, con el costo en lugar de los kilómetros.
; firma: (tramo -> numero) mapa -> (agenda agenda -> agenda)
(define (por-costo costo mapa)
  (lambda (nuevos agenda)
    (sort (append agenda nuevos)
          (lambda (a b)
            (< (costo-del-recorrido costo a mapa)
               (costo-del-recorrido costo b mapa))))))

; B. La búsqueda queda adentro de una lambda que espera el origen, el
; destino y el mapa; el costo ya lo tiene.
; firma: (tramo -> numero) -> (ciudad ciudad mapa -> (o-falso recorrido))
(define (ruta-de-menor-costo costo)
  (lambda (origen destino mapa)
    (busqueda origen
              (lambda (ciudad) (eq? ciudad destino))
              (por-costo costo mapa)
              mapa)))

; C. La búsqueda con las horas como costo.
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-mas-rapida origen destino mapa)
  ((ruta-de-menor-costo horas-del-tramo) origen destino mapa))
;;; alternativa mezclando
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

; firma: numero
(define velocidad-en-asfalto 90)

; firma: numero
(define velocidad-en-tierra 30)

; firma: tramo -> racional
(define (horas-del-tramo t)
  (+ (/ (- (tramo-km t) (tramo-tierra t)) velocidad-en-asfalto)
     (/ (tramo-tierra t) velocidad-en-tierra)))

; firma: (tramo -> numero) recorrido mapa -> numero
(define (costo-del-recorrido costo recorrido mapa)
  (plegar-derecha (lambda (t suma) (+ (costo t) suma))
                  0
                  (tramos-del-recorrido recorrido mapa)))

; mezcla: dos listas ordenadas por menor?, en una sola ordenada. Con un
; empate va primero el de a.
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a)) (cons (car b) (mezcla menor? a (cdr b))))
        (else (cons (car a) (mezcla menor? (cdr a) b)))))

; La agenda ya está ordenada: se ordenan solo los caminos nuevos, que son
; pocos, y se mezclan con ella.
; firma: (tramo -> numero) mapa -> (agenda agenda -> agenda)
(define (por-costo costo mapa)
  (let ((menor? (lambda (a b)
                  (< (costo-del-recorrido costo a mapa)
                     (costo-del-recorrido costo b mapa)))))
    (lambda (nuevos agenda)
      (mezcla menor? agenda (sort nuevos menor?)))))

; firma: (tramo -> numero) -> (ciudad ciudad mapa -> (o-falso recorrido))
(define (ruta-de-menor-costo costo)
  (lambda (origen destino mapa)
    (busqueda origen
              (lambda (ciudad) (eq? ciudad destino))
              (por-costo costo mapa)
              mapa)))

; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-mas-rapida origen destino mapa)
  ((ruta-de-menor-costo horas-del-tramo) origen destino mapa))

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
; La propiedad: #f exactamente cuando la fuerza bruta da #f; si no, un
; recorrido válido, sin ciclos, del origen al destino, dentro del tope y
; tan corto como el de la fuerza bruta.
(define (prueba-buena-ruta? ruta origen destino tope mapa)
  (let ((referencia (prueba-fuerza-bruta origen destino tope mapa)))
    (if (not referencia)
        (not ruta)
        (and (pair? ruta)
             (eq? (car ruta) origen)
             (eq? (prueba-ultimo ruta) destino)
             (prueba-valido? ruta mapa)
             (prueba-sin-repetidas? ruta)
             (<= (prueba-tierra ruta mapa) tope)
             (= (prueba-km ruta mapa) (prueba-km referencia mapa))))))
(define (prueba-costo costo r mapa)
  (if (null? (cdr r)) 0 (+ (costo (prueba-tramo (car r) (cadr r) mapa)) (prueba-costo costo (cdr r) mapa))))
(define (prueba-menor-costo costo caminos mapa)
  (if (null? (cdr caminos))
      (prueba-costo costo (car caminos) mapa)
      (min (prueba-costo costo (car caminos) mapa) (prueba-menor-costo costo (cdr caminos) mapa))))
; #f exactamente cuando no hay caminos; si no, un recorrido válido, sin
; ciclos, del origen al destino, que cuesta lo mismo que el más barato.
(define (prueba-de-menor-costo? costo ruta origen destino mapa)
  (let ((caminos (prueba-caminos origen destino mapa '())))
    (if (null? caminos)
        (not ruta)
        (and (pair? ruta)
             (eq? (car ruta) origen)
             (eq? (prueba-ultimo ruta) destino)
             (prueba-valido? ruta mapa)
             (prueba-sin-repetidas? ruta)
             (= (prueba-costo costo ruta mapa) (prueba-menor-costo costo caminos mapa))))))
(probar "A: con el largo, la longitud" (costo-del-recorrido tramo-km '(arad sibiu fagaras bucharest) rumania) 450)
(probar "A: con las horas" (costo-del-recorrido horas-del-tramo '(arad sibiu fagaras bucharest) rumania) 20/3)
(probar "A: con las horas, la ruta de 418 km" (costo-del-recorrido horas-del-tramo '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania) 103/15)
(probar "A: con un costo de 1 por tramo, los tramos" (costo-del-recorrido (lambda (t) 1) '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania) 4)
(probar "A: con la tierra" (costo-del-recorrido tramo-tierra '(arad zerind oradea sibiu) rumania-noroeste) 25)
(probar "A: un camino al revés cuesta lo mismo" (costo-del-recorrido horas-del-tramo '(bucharest fagaras sibiu arad) rumania) 20/3)
(probar "A: una sola ciudad no cuesta nada" (costo-del-recorrido horas-del-tramo '(arad) rumania) 0)
(probar "B: ruta-de-menor-costo devuelve un procedimiento" (procedure? (ruta-de-menor-costo tramo-km)) #t)
(probar "B: con el largo, la más corta de arad a bucharest" ((ruta-de-menor-costo tramo-km) 'arad 'bucharest rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "B: con las horas, la más rápida de arad a bucharest" ((ruta-de-menor-costo horas-del-tramo) 'arad 'bucharest rumania) '(arad sibiu fagaras bucharest))
(probar "B: con el largo, en el noroeste" ((ruta-de-menor-costo tramo-km) 'timisoara 'rimnicu-vilcea rumania-noroeste) '(timisoara arad sibiu rimnicu-vilcea))
(probar "B: hasta la ciudad aislada no hay ruta" ((ruta-de-menor-costo tramo-km) 'neamt 'giurgiu rumania-este) #f)
(probar "B: de una ciudad a ella misma" ((ruta-de-menor-costo horas-del-tramo) 'craiova 'craiova rumania) '(craiova))
(probar "C: de arad a bucharest, la de fagaras" (ruta-mas-rapida 'arad 'bucharest rumania) '(arad sibiu fagaras bucharest))
(probar "C: de rimnicu-vilcea a bucharest" (ruta-mas-rapida 'rimnicu-vilcea 'bucharest rumania) '(rimnicu-vilcea pitesti bucharest))
(probar "C: de arad a craiova" (ruta-mas-rapida 'arad 'craiova rumania) '(arad timisoara lugoj mehadia drobeta craiova))
(probar "C: de oradea a pitesti" (ruta-mas-rapida 'oradea 'pitesti rumania) '(oradea sibiu rimnicu-vilcea pitesti))
(probar "C: la más rápida de arad a bucharest es más larga que la más corta" (> (longitud-del-recorrido (ruta-mas-rapida 'arad 'bucharest rumania) rumania) (longitud-del-recorrido ((ruta-de-menor-costo tramo-km) 'arad 'bucharest rumania) rumania)) #t)
(probar "B: con el largo, de timisoara a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'timisoara 'rimnicu-vilcea rumania-noroeste) 'timisoara 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con las horas, de timisoara a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'timisoara 'rimnicu-vilcea rumania-noroeste) 'timisoara 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con la tierra, de timisoara a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'timisoara 'rimnicu-vilcea rumania-noroeste) 'timisoara 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con los tramos, de timisoara a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'timisoara 'rimnicu-vilcea rumania-noroeste) 'timisoara 'rimnicu-vilcea rumania-noroeste) #t)
(probar "C: de timisoara a rimnicu-vilcea en rumania-noroeste, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'timisoara 'rimnicu-vilcea rumania-noroeste) 'timisoara 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con el largo, de zerind a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'zerind 'rimnicu-vilcea rumania-noroeste) 'zerind 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con las horas, de zerind a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'zerind 'rimnicu-vilcea rumania-noroeste) 'zerind 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con la tierra, de zerind a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'zerind 'rimnicu-vilcea rumania-noroeste) 'zerind 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con los tramos, de zerind a rimnicu-vilcea en rumania-noroeste, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'zerind 'rimnicu-vilcea rumania-noroeste) 'zerind 'rimnicu-vilcea rumania-noroeste) #t)
(probar "C: de zerind a rimnicu-vilcea en rumania-noroeste, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'zerind 'rimnicu-vilcea rumania-noroeste) 'zerind 'rimnicu-vilcea rumania-noroeste) #t)
(probar "B: con el largo, de arad a bucharest en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'arad 'bucharest rumania) 'arad 'bucharest rumania) #t)
(probar "B: con las horas, de arad a bucharest en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'arad 'bucharest rumania) 'arad 'bucharest rumania) #t)
(probar "B: con la tierra, de arad a bucharest en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'arad 'bucharest rumania) 'arad 'bucharest rumania) #t)
(probar "B: con los tramos, de arad a bucharest en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'arad 'bucharest rumania) 'arad 'bucharest rumania) #t)
(probar "C: de arad a bucharest en rumania, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'arad 'bucharest rumania) 'arad 'bucharest rumania) #t)
(probar "B: con el largo, de timisoara a neamt en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'timisoara 'neamt rumania) 'timisoara 'neamt rumania) #t)
(probar "B: con las horas, de timisoara a neamt en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'timisoara 'neamt rumania) 'timisoara 'neamt rumania) #t)
(probar "B: con la tierra, de timisoara a neamt en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'timisoara 'neamt rumania) 'timisoara 'neamt rumania) #t)
(probar "B: con los tramos, de timisoara a neamt en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'timisoara 'neamt rumania) 'timisoara 'neamt rumania) #t)
(probar "C: de timisoara a neamt en rumania, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'timisoara 'neamt rumania) 'timisoara 'neamt rumania) #t)
(probar "B: con el largo, de oradea a giurgiu en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'oradea 'giurgiu rumania) 'oradea 'giurgiu rumania) #t)
(probar "B: con las horas, de oradea a giurgiu en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'oradea 'giurgiu rumania) 'oradea 'giurgiu rumania) #t)
(probar "B: con la tierra, de oradea a giurgiu en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'oradea 'giurgiu rumania) 'oradea 'giurgiu rumania) #t)
(probar "B: con los tramos, de oradea a giurgiu en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'oradea 'giurgiu rumania) 'oradea 'giurgiu rumania) #t)
(probar "C: de oradea a giurgiu en rumania, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'oradea 'giurgiu rumania) 'oradea 'giurgiu rumania) #t)
(probar "B: con el largo, de lugoj a fagaras en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'lugoj 'fagaras rumania) 'lugoj 'fagaras rumania) #t)
(probar "B: con las horas, de lugoj a fagaras en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'lugoj 'fagaras rumania) 'lugoj 'fagaras rumania) #t)
(probar "B: con la tierra, de lugoj a fagaras en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'lugoj 'fagaras rumania) 'lugoj 'fagaras rumania) #t)
(probar "B: con los tramos, de lugoj a fagaras en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'lugoj 'fagaras rumania) 'lugoj 'fagaras rumania) #t)
(probar "C: de lugoj a fagaras en rumania, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'lugoj 'fagaras rumania) 'lugoj 'fagaras rumania) #t)
(probar "B: con el largo, de eforie a drobeta en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'eforie 'drobeta rumania) 'eforie 'drobeta rumania) #t)
(probar "B: con las horas, de eforie a drobeta en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'eforie 'drobeta rumania) 'eforie 'drobeta rumania) #t)
(probar "B: con la tierra, de eforie a drobeta en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'eforie 'drobeta rumania) 'eforie 'drobeta rumania) #t)
(probar "B: con los tramos, de eforie a drobeta en rumania, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'eforie 'drobeta rumania) 'eforie 'drobeta rumania) #t)
(probar "C: de eforie a drobeta en rumania, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'eforie 'drobeta rumania) 'eforie 'drobeta rumania) #t)
(probar "B: con el largo, de neamt a hirsova en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'neamt 'hirsova rumania-este) 'neamt 'hirsova rumania-este) #t)
(probar "B: con las horas, de neamt a hirsova en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'neamt 'hirsova rumania-este) 'neamt 'hirsova rumania-este) #t)
(probar "B: con la tierra, de neamt a hirsova en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'neamt 'hirsova rumania-este) 'neamt 'hirsova rumania-este) #t)
(probar "B: con los tramos, de neamt a hirsova en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'neamt 'hirsova rumania-este) 'neamt 'hirsova rumania-este) #t)
(probar "C: de neamt a hirsova en rumania-este, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'neamt 'hirsova rumania-este) 'neamt 'hirsova rumania-este) #t)
(probar "B: con el largo, de urziceni a giurgiu en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'urziceni 'giurgiu rumania-este) 'urziceni 'giurgiu rumania-este) #t)
(probar "B: con las horas, de urziceni a giurgiu en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'urziceni 'giurgiu rumania-este) 'urziceni 'giurgiu rumania-este) #t)
(probar "B: con la tierra, de urziceni a giurgiu en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'urziceni 'giurgiu rumania-este) 'urziceni 'giurgiu rumania-este) #t)
(probar "B: con los tramos, de urziceni a giurgiu en rumania-este, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'urziceni 'giurgiu rumania-este) 'urziceni 'giurgiu rumania-este) #t)
(probar "C: de urziceni a giurgiu en rumania-este, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'urziceni 'giurgiu rumania-este) 'urziceni 'giurgiu rumania-este) #t)
(probar "B: con el largo, de arad a bucharest en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'arad 'bucharest rumania-tras-la-lluvia) 'arad 'bucharest rumania-tras-la-lluvia) #t)
(probar "B: con las horas, de arad a bucharest en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'arad 'bucharest rumania-tras-la-lluvia) 'arad 'bucharest rumania-tras-la-lluvia) #t)
(probar "B: con la tierra, de arad a bucharest en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'arad 'bucharest rumania-tras-la-lluvia) 'arad 'bucharest rumania-tras-la-lluvia) #t)
(probar "B: con los tramos, de arad a bucharest en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'arad 'bucharest rumania-tras-la-lluvia) 'arad 'bucharest rumania-tras-la-lluvia) #t)
(probar "C: de arad a bucharest en rumania-tras-la-lluvia, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'arad 'bucharest rumania-tras-la-lluvia) 'arad 'bucharest rumania-tras-la-lluvia) #t)
(probar "B: con el largo, de mehadia a fagaras en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'mehadia 'fagaras rumania-tras-la-lluvia) 'mehadia 'fagaras rumania-tras-la-lluvia) #t)
(probar "B: con las horas, de mehadia a fagaras en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'mehadia 'fagaras rumania-tras-la-lluvia) 'mehadia 'fagaras rumania-tras-la-lluvia) #t)
(probar "B: con la tierra, de mehadia a fagaras en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'mehadia 'fagaras rumania-tras-la-lluvia) 'mehadia 'fagaras rumania-tras-la-lluvia) #t)
(probar "B: con los tramos, de mehadia a fagaras en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'mehadia 'fagaras rumania-tras-la-lluvia) 'mehadia 'fagaras rumania-tras-la-lluvia) #t)
(probar "C: de mehadia a fagaras en rumania-tras-la-lluvia, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'mehadia 'fagaras rumania-tras-la-lluvia) 'mehadia 'fagaras rumania-tras-la-lluvia) #t)
(probar "B: con el largo, de neamt a timisoara en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-km ((ruta-de-menor-costo tramo-km) 'neamt 'timisoara rumania-tras-la-lluvia) 'neamt 'timisoara rumania-tras-la-lluvia) #t)
(probar "B: con las horas, de neamt a timisoara en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? horas-del-tramo ((ruta-de-menor-costo horas-del-tramo) 'neamt 'timisoara rumania-tras-la-lluvia) 'neamt 'timisoara rumania-tras-la-lluvia) #t)
(probar "B: con la tierra, de neamt a timisoara en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? tramo-tierra ((ruta-de-menor-costo tramo-tierra) 'neamt 'timisoara rumania-tras-la-lluvia) 'neamt 'timisoara rumania-tras-la-lluvia) #t)
(probar "B: con los tramos, de neamt a timisoara en rumania-tras-la-lluvia, ninguna ruta cuesta menos" (prueba-de-menor-costo? (lambda (t) 1) ((ruta-de-menor-costo (lambda (t) 1)) 'neamt 'timisoara rumania-tras-la-lluvia) 'neamt 'timisoara rumania-tras-la-lluvia) #t)
(probar "C: de neamt a timisoara en rumania-tras-la-lluvia, ninguna ruta es más rápida" (prueba-de-menor-costo? horas-del-tramo (ruta-mas-rapida 'neamt 'timisoara rumania-tras-la-lluvia) 'neamt 'timisoara rumania-tras-la-lluvia) #t)
