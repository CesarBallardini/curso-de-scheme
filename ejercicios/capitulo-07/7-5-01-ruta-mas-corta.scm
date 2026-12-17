; fuentes: FRSF-guia2-ej33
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

; A. por-longitud-con-tope: una fábrica de combinaciones. Recibe el tope
;    de tierra y el mapa, y devuelve la combinación que descarta los
;    caminos nuevos cuya tierra pasa el tope y ordena el resto, junto con
;    la agenda que quedaba, por longitud, como por-longitud. Un camino con
;    tanta tierra como el tope no lo pasa. La agenda que recibe ya está
;    ordenada, porque la armó la misma combinación.
;    ((por-longitud-con-tope 60 rumania-noroeste)
;     '((oradea sibiu arad) (rimnicu-vilcea sibiu arad))
;     '((oradea zerind arad)))
;    ; ⇒ ((oradea zerind arad) (oradea sibiu arad))
; firma: numero mapa -> (agenda agenda -> agenda)
(define (por-longitud-con-tope tope mapa)
  ...)

; B. busqueda-sin-ciclos: como busqueda, pero sin la lista de visitadas.
;    Cada paso saca el primer camino de la agenda: si su extremo cumple el
;    objetivo, es la respuesta, del inicio al extremo; si no, la agenda que
;    sigue es la combinación de sus extensiones-sin-ciclos con el resto.
;    Un camino solo evita las ciudades por las que ya pasó él mismo.
;    (busqueda-sin-ciclos 'arad
;                         (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea))
;                         (por-longitud-con-tope 60 rumania-noroeste)
;                         rumania-noroeste)
;    ; ⇒ (arad zerind oradea sibiu rimnicu-vilcea)
; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda-sin-ciclos inicio objetivo? combinacion mapa)
  ...)

; C. ruta-mas-corta: la ruta más corta de origen a destino cuya tierra no
;    pasa el tope, o #f si no hay ninguna.
;    (ruta-mas-corta 'arad 'bucharest 1000 rumania)
;    ; ⇒ (arad sibiu rimnicu-vilcea pitesti bucharest)
;    (ruta-mas-corta 'arad 'bucharest 60 rumania)
;    ; ⇒ (arad zerind oradea sibiu fagaras bucharest)
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  ...)

; D. informe-de-ruta: la lista (ruta km tierra) de la ruta más corta, o
;    #f si no hay ninguna.
;    (informe-de-ruta 'arad 'bucharest 60 rumania)
;    ; ⇒ ((arad zerind oradea sibiu fagaras bucharest) 607 50)
; firma: ciudad ciudad numero mapa -> (o-falso (lista-de valor))
(define (informe-de-ruta origen destino tope mapa)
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

; A. El filtro va sobre los caminos nuevos: los de la agenda ya pasaron
; por él cuando entraron. El orden es el de por-longitud.
; firma: numero mapa -> (agenda agenda -> agenda)
(define (por-longitud-con-tope tope mapa)
  (lambda (nuevos agenda)
    ((por-longitud mapa)
     (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
              nuevos)
     agenda)))

; B. La búsqueda de la sección 7.4 sin las visitadas: se van la cláusula
; que descartaba un camino con el extremo visitado y el argumento que las
; llevaba, y las extensiones son las que solo miran el propio camino.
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

; C. La búsqueda con la agenda ordenada y el tope.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  (busqueda-sin-ciclos origen
                       (lambda (ciudad) (eq? ciudad destino))
                       (por-longitud-con-tope tope mapa)
                       mapa))

; D. Un let para no buscar dos veces.
; firma: ciudad ciudad numero mapa -> (o-falso (lista-de valor))
(define (informe-de-ruta origen destino tope mapa)
  (let ((ruta (ruta-mas-corta origen destino tope mapa)))
    (if ruta
        (list ruta
              (longitud-del-recorrido ruta mapa)
              (tierra-del-recorrido ruta mapa))
        #f)))
;;; alternativa insertando-en-orden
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

; insertado: el camino en su lugar dentro de una agenda ordenada por
; longitud, después de los que miden lo mismo.
; firma: (lista-de ciudad) agenda mapa -> agenda
(define (insertado camino agenda mapa)
  (cond ((null? agenda) (list camino))
        ((< (longitud-del-recorrido camino mapa)
            (longitud-del-recorrido (car agenda) mapa))
         (cons camino agenda))
        (else (cons (car agenda) (insertado camino (cdr agenda) mapa)))))

; insertados: los caminos, uno por uno, en la agenda ordenada.
; firma: agenda agenda mapa -> agenda
(define (insertados caminos agenda mapa)
  (if (null? caminos)
      agenda
      (insertados (cdr caminos) (insertado (car caminos) agenda mapa) mapa)))

; La agenda que recibe la combinación ya está ordenada, porque la armó la
; misma combinación: basta con meter los nuevos en su lugar.
; firma: numero mapa -> (agenda agenda -> agenda)
(define (por-longitud-con-tope tope mapa)
  (lambda (nuevos agenda)
    (insertados (filtrar (lambda (camino)
                           (<= (tierra-del-recorrido camino mapa) tope))
                         nuevos)
                agenda
                mapa)))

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

;;; alternativa sin-ciclos-al-sacar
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

; con-ciclo?: si el extremo del camino ya estaba antes en el mismo camino.
; firma: (lista-de ciudad) -> booleano
(define (con-ciclo? camino)
  (if (memq (extremo camino) (cdr camino)) #t #f))

; Las extensiones van hacia todas las vecinas, también las del propio
; camino (extensiones con ninguna visitada), y el camino con un ciclo se
; descarta cuando sale de la agenda, como las visitadas de la sección 7.4.
; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (sin-ciclos-con-agenda agenda objetivo? combinacion mapa)
  (cond ((null? agenda) #f)
        ((con-ciclo? (car agenda))
         (sin-ciclos-con-agenda (cdr agenda) objetivo? combinacion mapa))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (sin-ciclos-con-agenda
          (combinacion (extensiones (car agenda) mapa '()) (cdr agenda))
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
(define (prueba-en-profundidad nuevos agenda) (append nuevos agenda))
(define (prueba-en-anchura nuevos agenda) (append agenda nuevos))
(probar "A: por-longitud-con-tope devuelve un procedimiento" (procedure? (por-longitud-con-tope 60 rumania-noroeste)) #t)
(probar "A: descarta el camino que pasa el tope y ordena" ((por-longitud-con-tope 60 rumania-noroeste) '((oradea sibiu arad) (rimnicu-vilcea sibiu arad)) '((oradea zerind arad))) '((oradea zerind arad) (oradea sibiu arad)))
(probar "A: un camino con tanta tierra como el tope no lo pasa" ((por-longitud-con-tope 60 rumania-noroeste) '((oradea sibiu arad)) '()) '((oradea sibiu arad)))
(probar "A: con un tope menor, se descarta también" ((por-longitud-con-tope 59 rumania-noroeste) '((oradea sibiu arad) (rimnicu-vilcea sibiu arad)) '((oradea zerind arad))) '((oradea zerind arad)))
(probar "A: con un tope que no limita, solo ordena" ((por-longitud-con-tope 1000 rumania-noroeste) '((oradea sibiu arad) (rimnicu-vilcea sibiu arad)) '((oradea zerind arad))) '((oradea zerind arad) (rimnicu-vilcea sibiu arad) (oradea sibiu arad)))
(probar "A: sin caminos nuevos, la agenda queda igual" ((por-longitud-con-tope 0 rumania-noroeste) '() '((zerind arad) (timisoara arad))) '((zerind arad) (timisoara arad)))
(probar "A: con tope 0 quedan los caminos de asfalto" ((por-longitud-con-tope 0 rumania-noroeste) '((sibiu arad) (timisoara arad) (zerind arad)) '()) '((zerind arad) (timisoara arad)))
(probar "A: los nuevos entran ordenados entre los viejos" ((por-longitud-con-tope 100 rumania) '((pitesti rimnicu-vilcea sibiu arad) (craiova rimnicu-vilcea sibiu arad)) '((lugoj timisoara arad) (fagaras sibiu arad) (oradea sibiu arad))) '((lugoj timisoara arad) (fagaras sibiu arad) (oradea sibiu arad) (pitesti rimnicu-vilcea sibiu arad)))
(probar "A: tras la lluvia, otra tierra" ((por-longitud-con-tope 40 rumania-tras-la-lluvia) '((lugoj timisoara arad) (zerind arad)) '((sibiu arad))) '((zerind arad) (sibiu arad)))
(probar "B: en profundidad, de arad a zerind" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'zerind)) prueba-en-profundidad rumania-noroeste) '(arad sibiu oradea zerind))
(probar "B: en anchura, de arad a zerind" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'zerind)) prueba-en-anchura rumania-noroeste) '(arad zerind))
(probar "B: en anchura, de timisoara a oradea" (busqueda-sin-ciclos 'timisoara (lambda (ciudad) (eq? ciudad 'oradea)) prueba-en-anchura rumania-noroeste) '(timisoara arad sibiu oradea))
(probar "B: de una ciudad a ella misma" (busqueda-sin-ciclos 'sibiu (lambda (ciudad) (eq? ciudad 'sibiu)) prueba-en-profundidad rumania-noroeste) '(sibiu))
(probar "B: un objetivo que no está en el mapa" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) prueba-en-anchura rumania-noroeste) #f)
(probar "B: en profundidad, de rimnicu-vilcea a bucharest" (busqueda-sin-ciclos 'rimnicu-vilcea (lambda (ciudad) (eq? ciudad 'bucharest)) prueba-en-profundidad rumania) '(rimnicu-vilcea craiova drobeta mehadia lugoj timisoara arad sibiu fagaras bucharest))
(probar "B: en anchura, de arad a bucharest" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) prueba-en-anchura rumania) '(arad sibiu fagaras bucharest))
(probar "B: en el este, hasta la ciudad aislada no se llega" (busqueda-sin-ciclos 'neamt (lambda (ciudad) (eq? ciudad 'giurgiu)) prueba-en-profundidad rumania-este) #f)
(probar "B: en el este, de iasi a eforie" (busqueda-sin-ciclos 'iasi (lambda (ciudad) (eq? ciudad 'eforie)) prueba-en-anchura rumania-este) '(iasi vaslui urziceni hirsova eforie))
(probar "B: con por-longitud, la más corta" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea)) (por-longitud rumania-noroeste) rumania-noroeste) '(arad sibiu rimnicu-vilcea))
(probar "B: con el tope, el camino que da la vuelta por oradea" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea)) (por-longitud-con-tope 60 rumania-noroeste) rumania-noroeste) '(arad zerind oradea sibiu rimnicu-vilcea))
(probar "B: con un tope que ningún camino cumple" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea)) (por-longitud-con-tope 54 rumania-noroeste) rumania-noroeste) #f)
(probar "B: con el tope, en el mapa entero" (busqueda-sin-ciclos 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) (por-longitud-con-tope 60 rumania) rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "B: un objetivo que nada cumple" (busqueda-sin-ciclos 'arad (lambda (ciudad) #f) prueba-en-anchura rumania-noroeste) #f)
(probar "B: el objetivo es un predicado: la primera de dos ciudades" (busqueda-sin-ciclos 'rimnicu-vilcea (lambda (ciudad) (if (memq ciudad '(oradea timisoara)) #t #f)) prueba-en-anchura rumania) '(rimnicu-vilcea sibiu oradea))
(probar "C: en el noroeste, sin tope que limite" (ruta-mas-corta 'arad 'rimnicu-vilcea 1000 rumania-noroeste) '(arad sibiu rimnicu-vilcea))
(probar "C: en el noroeste, con tope 60: la vuelta por zerind y oradea" (ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste) '(arad zerind oradea sibiu rimnicu-vilcea))
(probar "C: en el noroeste, con tope 54 no hay ruta" (ruta-mas-corta 'arad 'rimnicu-vilcea 54 rumania-noroeste) #f)
(probar "C: de arad a bucharest con tope 100" (ruta-mas-corta 'arad 'bucharest 100 rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "C: de arad a bucharest con tope 99" (ruta-mas-corta 'arad 'bucharest 99 rumania) '(arad sibiu fagaras bucharest))
(probar "C: de arad a bucharest con tope 74" (ruta-mas-corta 'arad 'bucharest 74 rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "C: de arad a bucharest con tope 50" (ruta-mas-corta 'arad 'bucharest 50 rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "C: de arad a bucharest con tope 49" (ruta-mas-corta 'arad 'bucharest 49 rumania) '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "C: de arad a bucharest con tope 25" (ruta-mas-corta 'arad 'bucharest 25 rumania) '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "C: de arad a bucharest con tope 24" (ruta-mas-corta 'arad 'bucharest 24 rumania) #f)
(probar "C: de bucharest a arad con tope 60" (ruta-mas-corta 'bucharest 'arad 60 rumania) '(bucharest fagaras sibiu oradea zerind arad))
(probar "C: tras la lluvia, con tope 45" (ruta-mas-corta 'arad 'bucharest 45 rumania-tras-la-lluvia) '(arad sibiu fagaras bucharest))
(probar "C: tras la lluvia, con tope 44" (ruta-mas-corta 'arad 'bucharest 44 rumania-tras-la-lluvia) #f)
(probar "C: en el este, de neamt a eforie con tope 95" (ruta-mas-corta 'neamt 'eforie 95 rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "C: en el este, de neamt a eforie con tope 94" (ruta-mas-corta 'neamt 'eforie 94 rumania-este) #f)
(probar "C: en el este, hasta la ciudad aislada" (ruta-mas-corta 'iasi 'giurgiu 1000 rumania-este) #f)
(probar "C: de una ciudad a ella misma" (ruta-mas-corta 'sibiu 'sibiu 0 rumania) '(sibiu))
(probar "C: la ruta de timisoara a rimnicu-vilcea con tope 0 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'timisoara 'rimnicu-vilcea 0 rumania-noroeste) 'timisoara 'rimnicu-vilcea 0 rumania-noroeste) #t)
(probar "C: la ruta de timisoara a rimnicu-vilcea con tope 25 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'timisoara 'rimnicu-vilcea 25 rumania-noroeste) 'timisoara 'rimnicu-vilcea 25 rumania-noroeste) #t)
(probar "C: la ruta de timisoara a rimnicu-vilcea con tope 60 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'timisoara 'rimnicu-vilcea 60 rumania-noroeste) 'timisoara 'rimnicu-vilcea 60 rumania-noroeste) #t)
(probar "C: la ruta de timisoara a rimnicu-vilcea con tope 1000 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'timisoara 'rimnicu-vilcea 1000 rumania-noroeste) 'timisoara 'rimnicu-vilcea 1000 rumania-noroeste) #t)
(probar "C: la ruta de zerind a rimnicu-vilcea con tope 0 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'zerind 'rimnicu-vilcea 0 rumania-noroeste) 'zerind 'rimnicu-vilcea 0 rumania-noroeste) #t)
(probar "C: la ruta de zerind a rimnicu-vilcea con tope 25 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'zerind 'rimnicu-vilcea 25 rumania-noroeste) 'zerind 'rimnicu-vilcea 25 rumania-noroeste) #t)
(probar "C: la ruta de zerind a rimnicu-vilcea con tope 60 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'zerind 'rimnicu-vilcea 60 rumania-noroeste) 'zerind 'rimnicu-vilcea 60 rumania-noroeste) #t)
(probar "C: la ruta de zerind a rimnicu-vilcea con tope 1000 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'zerind 'rimnicu-vilcea 1000 rumania-noroeste) 'zerind 'rimnicu-vilcea 1000 rumania-noroeste) #t)
(probar "C: la ruta de oradea a timisoara con tope 0 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'oradea 'timisoara 0 rumania-noroeste) 'oradea 'timisoara 0 rumania-noroeste) #t)
(probar "C: la ruta de oradea a timisoara con tope 25 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'oradea 'timisoara 25 rumania-noroeste) 'oradea 'timisoara 25 rumania-noroeste) #t)
(probar "C: la ruta de oradea a timisoara con tope 60 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'oradea 'timisoara 60 rumania-noroeste) 'oradea 'timisoara 60 rumania-noroeste) #t)
(probar "C: la ruta de oradea a timisoara con tope 1000 en rumania-noroeste es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'oradea 'timisoara 1000 rumania-noroeste) 'oradea 'timisoara 1000 rumania-noroeste) #t)
(probar "C: la ruta de neamt a hirsova con tope 30 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'neamt 'hirsova 30 rumania-este) 'neamt 'hirsova 30 rumania-este) #t)
(probar "C: la ruta de neamt a hirsova con tope 70 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'neamt 'hirsova 70 rumania-este) 'neamt 'hirsova 70 rumania-este) #t)
(probar "C: la ruta de neamt a hirsova con tope 1000 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'neamt 'hirsova 1000 rumania-este) 'neamt 'hirsova 1000 rumania-este) #t)
(probar "C: la ruta de eforie a iasi con tope 30 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'eforie 'iasi 30 rumania-este) 'eforie 'iasi 30 rumania-este) #t)
(probar "C: la ruta de eforie a iasi con tope 70 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'eforie 'iasi 70 rumania-este) 'eforie 'iasi 70 rumania-este) #t)
(probar "C: la ruta de eforie a iasi con tope 1000 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'eforie 'iasi 1000 rumania-este) 'eforie 'iasi 1000 rumania-este) #t)
(probar "C: la ruta de urziceni a giurgiu con tope 30 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'urziceni 'giurgiu 30 rumania-este) 'urziceni 'giurgiu 30 rumania-este) #t)
(probar "C: la ruta de urziceni a giurgiu con tope 70 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'urziceni 'giurgiu 70 rumania-este) 'urziceni 'giurgiu 70 rumania-este) #t)
(probar "C: la ruta de urziceni a giurgiu con tope 1000 en rumania-este es tan corta como la de la fuerza bruta" (prueba-buena-ruta? (ruta-mas-corta 'urziceni 'giurgiu 1000 rumania-este) 'urziceni 'giurgiu 1000 rumania-este) #t)
(probar "C: la ruta de zerind a rimnicu-vilcea con tope 60 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'zerind 'rimnicu-vilcea 60 rumania) 'zerind 'rimnicu-vilcea 60 rumania 302) #t)
(probar "C: la ruta de craiova a sibiu con tope 60 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'craiova 'sibiu 60 rumania) 'craiova 'sibiu 60 rumania 315) #t)
(probar "C: la ruta de oradea a giurgiu con tope 60 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'oradea 'giurgiu 60 rumania) 'oradea 'giurgiu 60 rumania 551) #t)
(probar "C: la ruta de zerind a craiova con tope 100 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'zerind 'craiova 100 rumania) 'zerind 'craiova 100 rumania 448) #t)
(probar "C: la ruta de lugoj a fagaras con tope 25 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'lugoj 'fagaras 25 rumania) 'lugoj 'fagaras 25 rumania 625) #t)
(probar "C: la ruta de eforie a drobeta con tope 1000 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'eforie 'drobeta 1000 rumania) 'eforie 'drobeta 1000 rumania 628) #t)
(probar "C: la ruta de giurgiu a oradea con tope 0 en rumania es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'giurgiu 'oradea 0 rumania) 'giurgiu 'oradea 0 rumania #f) #t)
(probar "C: la ruta de oradea a craiova con tope 60 en rumania-tras-la-lluvia es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'oradea 'craiova 60 rumania-tras-la-lluvia) 'oradea 'craiova 60 rumania-tras-la-lluvia 512) #t)
(probar "C: la ruta de mehadia a fagaras con tope 40 en rumania-tras-la-lluvia es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'mehadia 'fagaras 40 rumania-tras-la-lluvia) 'mehadia 'fagaras 40 rumania-tras-la-lluvia #f) #t)
(probar "C: la ruta de neamt a timisoara con tope 1000 en rumania-tras-la-lluvia es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'neamt 'timisoara 1000 rumania-tras-la-lluvia) 'neamt 'timisoara 1000 rumania-tras-la-lluvia 942) #t)
(probar "C: la ruta de arad a bucharest con tope 0 en rumania-tras-la-lluvia es tan corta como la de la fuerza bruta" (prueba-de-largo? (ruta-mas-corta 'arad 'bucharest 0 rumania-tras-la-lluvia) 'arad 'bucharest 0 rumania-tras-la-lluvia #f) #t)
(probar "D: de arad a bucharest con tope 1000" (informe-de-ruta 'arad 'bucharest 1000 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest) 418 100))
(probar "D: de arad a bucharest con tope 60" (informe-de-ruta 'arad 'bucharest 60 rumania) '((arad zerind oradea sibiu fagaras bucharest) 607 50))
(probar "D: de arad a bucharest con tope 24" (informe-de-ruta 'arad 'bucharest 24 rumania) #f)
(probar "D: en el noroeste, con tope 60" (informe-de-ruta 'arad 'rimnicu-vilcea 60 rumania-noroeste) '((arad zerind oradea sibiu rimnicu-vilcea) 377 55))
(probar "D: tras la lluvia, con tope 50" (informe-de-ruta 'arad 'bucharest 50 rumania-tras-la-lluvia) '((arad sibiu rimnicu-vilcea pitesti bucharest) 418 50))
(probar "D: de una ciudad a ella misma" (informe-de-ruta 'arad 'arad 0 rumania-noroeste) '((arad) 0 0))
(probar "D: hasta la ciudad aislada" (informe-de-ruta 'eforie 'giurgiu 1000 rumania-este) #f)
