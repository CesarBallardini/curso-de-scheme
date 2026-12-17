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

; De la etapa 7.5 (ejercicio 7-5-01), dadas: por-longitud-con-tope,
; busqueda-sin-ciclos, ruta-mas-corta e informe-de-ruta.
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

; alguno?, de la sección 5.4, y plegar-izquierda, de la 5.6 (dados).
; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; De la etapa 7.3, dadas: caminos-sin-ciclos (ejemplo 7-3-caminos) y
; ruta-por-fuerza-bruta, con caminos-con-tope y mas-corto (ejercicio
; 7-3-01).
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

; firma: ciudad ciudad numero mapa -> (lista-de recorrido)
(define (caminos-con-tope origen destino tope mapa)
  (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
           (caminos-sin-ciclos origen destino mapa)))

; firma: (lista-de recorrido) mapa -> recorrido
(define (mas-corto caminos mapa)
  (plegar-izquierda (lambda (mejor camino)
                      (if (< (longitud-del-recorrido camino mapa)
                             (longitud-del-recorrido mejor mapa))
                          camino
                          mejor))
                    (car caminos)
                    (cdr caminos)))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (let ((candidatos (caminos-con-tope origen destino tope mapa)))
    (if (null? candidatos)
        #f
        (mas-corto candidatos mapa))))

; Un camino parcial se cuenta como generado cuando se arma. La fuerza
; bruta arma uno por cada llamada a caminos-con-recorrido con una ciudad
; que no está en el recorrido: los nodos del árbol de caminos parciales
; de la sección 7.3. La búsqueda arma el camino inicial y cada extensión
; que da extensiones-sin-ciclos, pase o no el tope.

; A. fuerza-bruta-contada: el par (ruta . generados), con la ruta de
;    ruta-por-fuerza-bruta y los caminos parciales que arma
;    caminos-sin-ciclos.
;    (fuerza-bruta-contada 'arad 'bucharest 1000 rumania)
;    ; ⇒ ((arad sibiu rimnicu-vilcea pitesti bucharest) . 62)
; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (fuerza-bruta-contada origen destino tope mapa)
  ...)

; B. ruta-mas-corta-contada: el par (ruta . generados) de la búsqueda de
;    ruta-mas-corta.
;    (ruta-mas-corta-contada 'arad 'bucharest 1000 rumania)
;    ; ⇒ ((arad sibiu rimnicu-vilcea pitesti bucharest) . 26)
; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (ruta-mas-corta-contada origen destino tope mapa)
  ...)

; C. ruta-mas-corta-podada: como B, pero un camino que sale de la agenda
;    se descarta, sin extenderlo, si ya se extendió antes otro camino con
;    el mismo extremo, con kilómetros y tierra menores o iguales.
;    (ruta-mas-corta-podada 'arad 'bucharest 1000 rumania)
;    ; ⇒ ((arad sibiu rimnicu-vilcea pitesti bucharest) . 25)
; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (ruta-mas-corta-podada origen destino tope mapa)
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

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

; firma: ciudad ciudad numero mapa -> (lista-de recorrido)
(define (caminos-con-tope origen destino tope mapa)
  (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
           (caminos-sin-ciclos origen destino mapa)))

; firma: (lista-de recorrido) mapa -> recorrido
(define (mas-corto caminos mapa)
  (plegar-izquierda (lambda (mejor camino)
                      (if (< (longitud-del-recorrido camino mapa)
                             (longitud-del-recorrido mejor mapa))
                          camino
                          mejor))
                    (car caminos)
                    (cdr caminos)))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (let ((candidatos (caminos-con-tope origen destino tope mapa)))
    (if (null? candidatos)
        #f
        (mas-corto candidatos mapa))))

; A. Los nodos del árbol se cuentan con la misma recursión que los arma:
; una ciudad del recorrido no cuenta, el destino cuenta uno, y cualquier
; otra cuenta uno más los de sus vecinas.
; firma: ciudad ciudad mapa recorrido -> numero
(define (parciales-con-recorrido ciudad destino mapa recorrido)
  (cond ((memq ciudad recorrido) 0)
        ((eq? ciudad destino) 1)
        (else (+ 1 (parciales-desde-lista (vecinas ciudad mapa)
                                          destino
                                          mapa
                                          (cons ciudad recorrido))))))

; firma: (lista-de ciudad) ciudad mapa recorrido -> numero
(define (parciales-desde-lista cs destino mapa recorrido)
  (if (null? cs)
      0
      (+ (parciales-con-recorrido (car cs) destino mapa recorrido)
         (parciales-desde-lista (cdr cs) destino mapa recorrido))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (fuerza-bruta-contada origen destino tope mapa)
  (cons (ruta-por-fuerza-bruta origen destino tope mapa)
        (parciales-con-recorrido origen destino mapa '())))

; B. busqueda-sin-ciclos con el destino, la combinación de ruta-mas-corta
; y un argumento más, los generados, que crece con cada extensión.
; firma: agenda ciudad (agenda agenda -> agenda) mapa numero -> (par-de (o-falso recorrido) numero)
(define (contada-con-agenda agenda destino combinacion mapa generados)
  (cond ((null? agenda) (cons #f generados))
        ((eq? (extremo (car agenda)) destino)
         (cons (reverse (car agenda)) generados))
        (else
         (let ((nuevos (extensiones-sin-ciclos (car agenda) mapa)))
           (contada-con-agenda (combinacion nuevos (cdr agenda))
                               destino
                               combinacion
                               mapa
                               (+ generados (length nuevos)))))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (ruta-mas-corta-contada origen destino tope mapa)
  (contada-con-agenda (list (list origen))
                      destino
                      (por-longitud-con-tope tope mapa)
                      mapa
                      1))

; C. Una llegada es la lista (ciudad km tierra) de un camino extendido.
; firma: (lista-de ciudad) mapa -> (lista-de valor)
(define (llegada camino mapa)
  (list (extremo camino)
        (longitud-del-recorrido camino mapa)
        (tierra-del-recorrido camino mapa)))

; dominado?: si alguna llegada anterior es a la misma ciudad, con menos o
; igual km y menos o igual tierra.
; firma: (lista-de ciudad) (lista-de (lista-de valor)) mapa -> booleano
(define (dominado? camino llegadas mapa)
  (let ((esta (llegada camino mapa)))
    (alguno? (lambda (otra)
               (and (eq? (car otra) (car esta))
                    (<= (cadr otra) (cadr esta))
                    (<= (caddr otra) (caddr esta))))
             llegadas)))

; La búsqueda contada, con las llegadas como un argumento más.
; firma: agenda ciudad (agenda agenda -> agenda) mapa (lista-de (lista-de valor)) numero -> (par-de (o-falso recorrido) numero)
(define (podada-con-agenda agenda destino combinacion mapa llegadas generados)
  (cond ((null? agenda) (cons #f generados))
        ((dominado? (car agenda) llegadas mapa)
         (podada-con-agenda (cdr agenda) destino combinacion mapa llegadas generados))
        ((eq? (extremo (car agenda)) destino)
         (cons (reverse (car agenda)) generados))
        (else
         (let ((nuevos (extensiones-sin-ciclos (car agenda) mapa)))
           (podada-con-agenda (combinacion nuevos (cdr agenda))
                              destino
                              combinacion
                              mapa
                              (cons (llegada (car agenda) mapa) llegadas)
                              (+ generados (length nuevos)))))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (ruta-mas-corta-podada origen destino tope mapa)
  (podada-con-agenda (list (list origen))
                     destino
                     (por-longitud-con-tope tope mapa)
                     mapa
                     '()
                     1))
;;; alternativa en-una-sola-pasada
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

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

; firma: ciudad ciudad numero mapa -> (lista-de recorrido)
(define (caminos-con-tope origen destino tope mapa)
  (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
           (caminos-sin-ciclos origen destino mapa)))

; firma: (lista-de recorrido) mapa -> recorrido
(define (mas-corto caminos mapa)
  (plegar-izquierda (lambda (mejor camino)
                      (if (< (longitud-del-recorrido camino mapa)
                             (longitud-del-recorrido mejor mapa))
                          camino
                          mejor))
                    (car caminos)
                    (cdr caminos)))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (let ((candidatos (caminos-con-tope origen destino tope mapa)))
    (if (null? candidatos)
        #f
        (mas-corto candidatos mapa))))

; A, en una sola pasada: la recursión de caminos-sin-ciclos devuelve el
; par (caminos . generados), y la fuerza bruta usa los caminos.
; firma: ciudad ciudad mapa recorrido -> (par-de (lista-de recorrido) numero)
(define (contados-con-recorrido ciudad destino mapa recorrido)
  (cond ((memq ciudad recorrido) (cons '() 0))
        ((eq? ciudad destino)
         (cons (list (reverse (cons ciudad recorrido))) 1))
        (else
         (let ((debajo (contados-desde-lista (vecinas ciudad mapa)
                                             destino
                                             mapa
                                             (cons ciudad recorrido))))
           (cons (car debajo) (+ 1 (cdr debajo)))))))

; firma: (lista-de ciudad) ciudad mapa recorrido -> (par-de (lista-de recorrido) numero)
(define (contados-desde-lista cs destino mapa recorrido)
  (if (null? cs)
      (cons '() 0)
      (let ((primero (contados-con-recorrido (car cs) destino mapa recorrido))
            (resto (contados-desde-lista (cdr cs) destino mapa recorrido)))
        (cons (append (car primero) (car resto))
              (+ (cdr primero) (cdr resto))))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (fuerza-bruta-contada origen destino tope mapa)
  (let* ((todos (contados-con-recorrido origen destino mapa '()))
         (candidatos (filtrar (lambda (camino)
                                (<= (tierra-del-recorrido camino mapa) tope))
                              (car todos))))
    (cons (if (null? candidatos) #f (mas-corto candidatos mapa))
          (cdr todos))))

; B. busqueda-sin-ciclos con el destino, la combinación de ruta-mas-corta
; y un argumento más, los generados, que crece con cada extensión.
; firma: agenda ciudad (agenda agenda -> agenda) mapa numero -> (par-de (o-falso recorrido) numero)
(define (contada-con-agenda agenda destino combinacion mapa generados)
  (cond ((null? agenda) (cons #f generados))
        ((eq? (extremo (car agenda)) destino)
         (cons (reverse (car agenda)) generados))
        (else
         (let ((nuevos (extensiones-sin-ciclos (car agenda) mapa)))
           (contada-con-agenda (combinacion nuevos (cdr agenda))
                               destino
                               combinacion
                               mapa
                               (+ generados (length nuevos)))))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (ruta-mas-corta-contada origen destino tope mapa)
  (contada-con-agenda (list (list origen))
                      destino
                      (por-longitud-con-tope tope mapa)
                      mapa
                      1))

; C. Una llegada es la lista (ciudad km tierra) de un camino extendido.
; firma: (lista-de ciudad) mapa -> (lista-de valor)
(define (llegada camino mapa)
  (list (extremo camino)
        (longitud-del-recorrido camino mapa)
        (tierra-del-recorrido camino mapa)))

; dominado?: si alguna llegada anterior es a la misma ciudad, con menos o
; igual km y menos o igual tierra.
; firma: (lista-de ciudad) (lista-de (lista-de valor)) mapa -> booleano
(define (dominado? camino llegadas mapa)
  (let ((esta (llegada camino mapa)))
    (alguno? (lambda (otra)
               (and (eq? (car otra) (car esta))
                    (<= (cadr otra) (cadr esta))
                    (<= (caddr otra) (caddr esta))))
             llegadas)))

; La búsqueda contada, con las llegadas como un argumento más.
; firma: agenda ciudad (agenda agenda -> agenda) mapa (lista-de (lista-de valor)) numero -> (par-de (o-falso recorrido) numero)
(define (podada-con-agenda agenda destino combinacion mapa llegadas generados)
  (cond ((null? agenda) (cons #f generados))
        ((dominado? (car agenda) llegadas mapa)
         (podada-con-agenda (cdr agenda) destino combinacion mapa llegadas generados))
        ((eq? (extremo (car agenda)) destino)
         (cons (reverse (car agenda)) generados))
        (else
         (let ((nuevos (extensiones-sin-ciclos (car agenda) mapa)))
           (podada-con-agenda (combinacion nuevos (cdr agenda))
                              destino
                              combinacion
                              mapa
                              (cons (llegada (car agenda) mapa) llegadas)
                              (+ generados (length nuevos)))))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (ruta-mas-corta-podada origen destino tope mapa)
  (podada-con-agenda (list (list origen))
                     destino
                     (por-longitud-con-tope tope mapa)
                     mapa
                     '()
                     1))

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
(probar "A: la fuerza bruta de arad a bucharest con tope 1000 en rumania da una ruta más corta y arma 62 caminos" (let ((r (fuerza-bruta-contada 'arad 'bucharest 1000 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 1000 rumania 418) (cdr r))) '(#t 62))
(probar "B: la búsqueda de arad a bucharest con tope 1000 en rumania da una ruta más corta y arma 26 caminos" (let ((r (ruta-mas-corta-contada 'arad 'bucharest 1000 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 1000 rumania 418) (cdr r))) '(#t 26))
(probar "C: la búsqueda podada de arad a bucharest con tope 1000 en rumania da una ruta más corta y arma 25 caminos" (let ((r (ruta-mas-corta-podada 'arad 'bucharest 1000 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 1000 rumania 418) (cdr r))) '(#t 25))
(probar "A: la fuerza bruta de arad a bucharest con tope 60 en rumania da una ruta más corta y arma 62 caminos" (let ((r (fuerza-bruta-contada 'arad 'bucharest 60 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 60 rumania 607) (cdr r))) '(#t 62))
(probar "B: la búsqueda de arad a bucharest con tope 60 en rumania da una ruta más corta y arma 22 caminos" (let ((r (ruta-mas-corta-contada 'arad 'bucharest 60 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 60 rumania 607) (cdr r))) '(#t 22))
(probar "C: la búsqueda podada de arad a bucharest con tope 60 en rumania da una ruta más corta y arma 21 caminos" (let ((r (ruta-mas-corta-podada 'arad 'bucharest 60 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 60 rumania 607) (cdr r))) '(#t 21))
(probar "A: la fuerza bruta de arad a bucharest con tope 24 en rumania da una ruta más corta y arma 62 caminos" (let ((r (fuerza-bruta-contada 'arad 'bucharest 24 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 24 rumania #f) (cdr r))) '(#t 62))
(probar "B: la búsqueda de arad a bucharest con tope 24 en rumania da una ruta más corta y arma 12 caminos" (let ((r (ruta-mas-corta-contada 'arad 'bucharest 24 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 24 rumania #f) (cdr r))) '(#t 12))
(probar "C: la búsqueda podada de arad a bucharest con tope 24 en rumania da una ruta más corta y arma 12 caminos" (let ((r (ruta-mas-corta-podada 'arad 'bucharest 24 rumania))) (list (prueba-de-largo? (car r) 'arad 'bucharest 24 rumania #f) (cdr r))) '(#t 12))
(probar "A: la fuerza bruta de timisoara a neamt con tope 1000 en rumania da una ruta más corta y arma 180 caminos" (let ((r (fuerza-bruta-contada 'timisoara 'neamt 1000 rumania))) (list (prueba-de-largo? (car r) 'timisoara 'neamt 1000 rumania 942) (cdr r))) '(#t 180))
(probar "C: la búsqueda podada de timisoara a neamt con tope 1000 en rumania da una ruta más corta y arma 52 caminos" (let ((r (ruta-mas-corta-podada 'timisoara 'neamt 1000 rumania))) (list (prueba-de-largo? (car r) 'timisoara 'neamt 1000 rumania 942) (cdr r))) '(#t 52))
(probar "A: la fuerza bruta de lugoj a hirsova con tope 1000 en rumania da una ruta más corta y arma 170 caminos" (let ((r (fuerza-bruta-contada 'lugoj 'hirsova 1000 rumania))) (list (prueba-de-largo? (car r) 'lugoj 'hirsova 1000 rumania 687) (cdr r))) '(#t 170))
(probar "B: la búsqueda de lugoj a hirsova con tope 1000 en rumania da una ruta más corta y arma 60 caminos" (let ((r (ruta-mas-corta-contada 'lugoj 'hirsova 1000 rumania))) (list (prueba-de-largo? (car r) 'lugoj 'hirsova 1000 rumania 687) (cdr r))) '(#t 60))
(probar "C: la búsqueda podada de lugoj a hirsova con tope 1000 en rumania da una ruta más corta y arma 29 caminos" (let ((r (ruta-mas-corta-podada 'lugoj 'hirsova 1000 rumania))) (list (prueba-de-largo? (car r) 'lugoj 'hirsova 1000 rumania 687) (cdr r))) '(#t 29))
(probar "A: la fuerza bruta de oradea a giurgiu con tope 1000 en rumania da una ruta más corta y arma 199 caminos" (let ((r (fuerza-bruta-contada 'oradea 'giurgiu 1000 rumania))) (list (prueba-de-largo? (car r) 'oradea 'giurgiu 1000 rumania 519) (cdr r))) '(#t 199))
(probar "B: la búsqueda de oradea a giurgiu con tope 1000 en rumania da una ruta más corta y arma 42 caminos" (let ((r (ruta-mas-corta-contada 'oradea 'giurgiu 1000 rumania))) (list (prueba-de-largo? (car r) 'oradea 'giurgiu 1000 rumania 519) (cdr r))) '(#t 42))
(probar "C: la búsqueda podada de oradea a giurgiu con tope 1000 en rumania da una ruta más corta y arma 29 caminos" (let ((r (ruta-mas-corta-podada 'oradea 'giurgiu 1000 rumania))) (list (prueba-de-largo? (car r) 'oradea 'giurgiu 1000 rumania 519) (cdr r))) '(#t 29))
(probar "A: la fuerza bruta de rimnicu-vilcea a bucharest con tope 25 en rumania da una ruta más corta y arma 60 caminos" (let ((r (fuerza-bruta-contada 'rimnicu-vilcea 'bucharest 25 rumania))) (list (prueba-de-largo? (car r) 'rimnicu-vilcea 'bucharest 25 rumania 198) (cdr r))) '(#t 60))
(probar "B: la búsqueda de rimnicu-vilcea a bucharest con tope 25 en rumania da una ruta más corta y arma 6 caminos" (let ((r (ruta-mas-corta-contada 'rimnicu-vilcea 'bucharest 25 rumania))) (list (prueba-de-largo? (car r) 'rimnicu-vilcea 'bucharest 25 rumania 198) (cdr r))) '(#t 6))
(probar "C: la búsqueda podada de rimnicu-vilcea a bucharest con tope 25 en rumania da una ruta más corta y arma 6 caminos" (let ((r (ruta-mas-corta-podada 'rimnicu-vilcea 'bucharest 25 rumania))) (list (prueba-de-largo? (car r) 'rimnicu-vilcea 'bucharest 25 rumania 198) (cdr r))) '(#t 6))
(probar "A: la fuerza bruta de arad a rimnicu-vilcea con tope 60 en rumania-noroeste da una ruta más corta y arma 10 caminos" (let ((r (fuerza-bruta-contada 'arad 'rimnicu-vilcea 60 rumania-noroeste))) (list (prueba-de-largo? (car r) 'arad 'rimnicu-vilcea 60 rumania-noroeste 377) (cdr r))) '(#t 10))
(probar "B: la búsqueda de arad a rimnicu-vilcea con tope 60 en rumania-noroeste da una ruta más corta y arma 10 caminos" (let ((r (ruta-mas-corta-contada 'arad 'rimnicu-vilcea 60 rumania-noroeste))) (list (prueba-de-largo? (car r) 'arad 'rimnicu-vilcea 60 rumania-noroeste 377) (cdr r))) '(#t 10))
(probar "C: la búsqueda podada de arad a rimnicu-vilcea con tope 60 en rumania-noroeste da una ruta más corta y arma 9 caminos" (let ((r (ruta-mas-corta-podada 'arad 'rimnicu-vilcea 60 rumania-noroeste))) (list (prueba-de-largo? (car r) 'arad 'rimnicu-vilcea 60 rumania-noroeste 377) (cdr r))) '(#t 9))
(probar "A: la fuerza bruta de arad a rimnicu-vilcea con tope 54 en rumania-noroeste da una ruta más corta y arma 10 caminos" (let ((r (fuerza-bruta-contada 'arad 'rimnicu-vilcea 54 rumania-noroeste))) (list (prueba-de-largo? (car r) 'arad 'rimnicu-vilcea 54 rumania-noroeste #f) (cdr r))) '(#t 10))
(probar "B: la búsqueda de arad a rimnicu-vilcea con tope 54 en rumania-noroeste da una ruta más corta y arma 9 caminos" (let ((r (ruta-mas-corta-contada 'arad 'rimnicu-vilcea 54 rumania-noroeste))) (list (prueba-de-largo? (car r) 'arad 'rimnicu-vilcea 54 rumania-noroeste #f) (cdr r))) '(#t 9))
(probar "C: la búsqueda podada de arad a rimnicu-vilcea con tope 54 en rumania-noroeste da una ruta más corta y arma 9 caminos" (let ((r (ruta-mas-corta-podada 'arad 'rimnicu-vilcea 54 rumania-noroeste))) (list (prueba-de-largo? (car r) 'arad 'rimnicu-vilcea 54 rumania-noroeste #f) (cdr r))) '(#t 9))
(probar "A: la fuerza bruta de neamt a eforie con tope 1000 en rumania-este da una ruta más corta y arma 6 caminos" (let ((r (fuerza-bruta-contada 'neamt 'eforie 1000 rumania-este))) (list (prueba-de-largo? (car r) 'neamt 'eforie 1000 rumania-este 505) (cdr r))) '(#t 6))
(probar "B: la búsqueda de neamt a eforie con tope 1000 en rumania-este da una ruta más corta y arma 6 caminos" (let ((r (ruta-mas-corta-contada 'neamt 'eforie 1000 rumania-este))) (list (prueba-de-largo? (car r) 'neamt 'eforie 1000 rumania-este 505) (cdr r))) '(#t 6))
(probar "C: la búsqueda podada de neamt a eforie con tope 1000 en rumania-este da una ruta más corta y arma 6 caminos" (let ((r (ruta-mas-corta-podada 'neamt 'eforie 1000 rumania-este))) (list (prueba-de-largo? (car r) 'neamt 'eforie 1000 rumania-este 505) (cdr r))) '(#t 6))
(probar "A: la fuerza bruta de iasi a giurgiu con tope 1000 en rumania-este da una ruta más corta y arma 6 caminos" (let ((r (fuerza-bruta-contada 'iasi 'giurgiu 1000 rumania-este))) (list (prueba-de-largo? (car r) 'iasi 'giurgiu 1000 rumania-este #f) (cdr r))) '(#t 6))
(probar "B: la búsqueda de iasi a giurgiu con tope 1000 en rumania-este da una ruta más corta y arma 6 caminos" (let ((r (ruta-mas-corta-contada 'iasi 'giurgiu 1000 rumania-este))) (list (prueba-de-largo? (car r) 'iasi 'giurgiu 1000 rumania-este #f) (cdr r))) '(#t 6))
(probar "C: la búsqueda podada de iasi a giurgiu con tope 1000 en rumania-este da una ruta más corta y arma 6 caminos" (let ((r (ruta-mas-corta-podada 'iasi 'giurgiu 1000 rumania-este))) (list (prueba-de-largo? (car r) 'iasi 'giurgiu 1000 rumania-este #f) (cdr r))) '(#t 6))
(probar "A: la fuerza bruta de arad a bucharest con tope 45 en rumania-tras-la-lluvia da una ruta más corta y arma 62 caminos" (let ((r (fuerza-bruta-contada 'arad 'bucharest 45 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'arad 'bucharest 45 rumania-tras-la-lluvia 450) (cdr r))) '(#t 62))
(probar "B: la búsqueda de arad a bucharest con tope 45 en rumania-tras-la-lluvia da una ruta más corta y arma 17 caminos" (let ((r (ruta-mas-corta-contada 'arad 'bucharest 45 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'arad 'bucharest 45 rumania-tras-la-lluvia 450) (cdr r))) '(#t 17))
(probar "C: la búsqueda podada de arad a bucharest con tope 45 en rumania-tras-la-lluvia da una ruta más corta y arma 17 caminos" (let ((r (ruta-mas-corta-podada 'arad 'bucharest 45 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'arad 'bucharest 45 rumania-tras-la-lluvia 450) (cdr r))) '(#t 17))
(probar "A: la fuerza bruta de lugoj a neamt con tope 50 en rumania-tras-la-lluvia da una ruta más corta y arma 180 caminos" (let ((r (fuerza-bruta-contada 'lugoj 'neamt 50 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'lugoj 'neamt 50 rumania-tras-la-lluvia #f) (cdr r))) '(#t 180))
(probar "B: la búsqueda de lugoj a neamt con tope 50 en rumania-tras-la-lluvia da una ruta más corta y arma 4 caminos" (let ((r (ruta-mas-corta-contada 'lugoj 'neamt 50 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'lugoj 'neamt 50 rumania-tras-la-lluvia #f) (cdr r))) '(#t 4))
(probar "C: la búsqueda podada de lugoj a neamt con tope 50 en rumania-tras-la-lluvia da una ruta más corta y arma 4 caminos" (let ((r (ruta-mas-corta-podada 'lugoj 'neamt 50 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'lugoj 'neamt 50 rumania-tras-la-lluvia #f) (cdr r))) '(#t 4))
(probar "B: la búsqueda de timisoara a rimnicu-vilcea con tope 60 en rumania-noroeste da una ruta más corta y arma 10 caminos" (let ((r (ruta-mas-corta-contada 'timisoara 'rimnicu-vilcea 60 rumania-noroeste))) (list (prueba-de-largo? (car r) 'timisoara 'rimnicu-vilcea 60 rumania-noroeste 495) (cdr r))) '(#t 10))
(probar "C: la búsqueda podada de timisoara a rimnicu-vilcea con tope 60 en rumania-noroeste da una ruta más corta y arma 9 caminos" (let ((r (ruta-mas-corta-podada 'timisoara 'rimnicu-vilcea 60 rumania-noroeste))) (list (prueba-de-largo? (car r) 'timisoara 'rimnicu-vilcea 60 rumania-noroeste 495) (cdr r))) '(#t 9))
(probar "B: la búsqueda de zerind a rimnicu-vilcea con tope 60 en rumania da una ruta más corta y arma 13 caminos" (let ((r (ruta-mas-corta-contada 'zerind 'rimnicu-vilcea 60 rumania))) (list (prueba-de-largo? (car r) 'zerind 'rimnicu-vilcea 60 rumania 302) (cdr r))) '(#t 13))
(probar "C: la búsqueda podada de zerind a rimnicu-vilcea con tope 60 en rumania da una ruta más corta y arma 13 caminos" (let ((r (ruta-mas-corta-podada 'zerind 'rimnicu-vilcea 60 rumania))) (list (prueba-de-largo? (car r) 'zerind 'rimnicu-vilcea 60 rumania 302) (cdr r))) '(#t 13))
(probar "B: la búsqueda de oradea a giurgiu con tope 60 en rumania da una ruta más corta y arma 32 caminos" (let ((r (ruta-mas-corta-contada 'oradea 'giurgiu 60 rumania))) (list (prueba-de-largo? (car r) 'oradea 'giurgiu 60 rumania 551) (cdr r))) '(#t 32))
(probar "C: la búsqueda podada de oradea a giurgiu con tope 60 en rumania da una ruta más corta y arma 28 caminos" (let ((r (ruta-mas-corta-podada 'oradea 'giurgiu 60 rumania))) (list (prueba-de-largo? (car r) 'oradea 'giurgiu 60 rumania 551) (cdr r))) '(#t 28))
(probar "B: la búsqueda de zerind a craiova con tope 100 en rumania da una ruta más corta y arma 26 caminos" (let ((r (ruta-mas-corta-contada 'zerind 'craiova 100 rumania))) (list (prueba-de-largo? (car r) 'zerind 'craiova 100 rumania 448) (cdr r))) '(#t 26))
(probar "C: la búsqueda podada de zerind a craiova con tope 100 en rumania da una ruta más corta y arma 25 caminos" (let ((r (ruta-mas-corta-podada 'zerind 'craiova 100 rumania))) (list (prueba-de-largo? (car r) 'zerind 'craiova 100 rumania 448) (cdr r))) '(#t 25))
(probar "B: la búsqueda de craiova a sibiu con tope 60 en rumania da una ruta más corta y arma 16 caminos" (let ((r (ruta-mas-corta-contada 'craiova 'sibiu 60 rumania))) (list (prueba-de-largo? (car r) 'craiova 'sibiu 60 rumania 315) (cdr r))) '(#t 16))
(probar "C: la búsqueda podada de craiova a sibiu con tope 60 en rumania da una ruta más corta y arma 15 caminos" (let ((r (ruta-mas-corta-podada 'craiova 'sibiu 60 rumania))) (list (prueba-de-largo? (car r) 'craiova 'sibiu 60 rumania 315) (cdr r))) '(#t 15))
(probar "B: la búsqueda de oradea a craiova con tope 60 en rumania-tras-la-lluvia da una ruta más corta y arma 17 caminos" (let ((r (ruta-mas-corta-contada 'oradea 'craiova 60 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'oradea 'craiova 60 rumania-tras-la-lluvia 512) (cdr r))) '(#t 17))
(probar "C: la búsqueda podada de oradea a craiova con tope 60 en rumania-tras-la-lluvia da una ruta más corta y arma 15 caminos" (let ((r (ruta-mas-corta-podada 'oradea 'craiova 60 rumania-tras-la-lluvia))) (list (prueba-de-largo? (car r) 'oradea 'craiova 60 rumania-tras-la-lluvia 512) (cdr r))) '(#t 15))
