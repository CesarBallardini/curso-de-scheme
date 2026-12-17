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

(define rumania-este
  '((eforie (hirsova 86 30))
    (giurgiu)
    (hirsova (eforie 86 30) (urziceni 98 0))
    (iasi (neamt 87 40) (vaslui 92 0))
    (neamt (iasi 87 40))
    (urziceni (hirsova 98 0) (vaslui 142 25))
    (vaslui (iasi 92 0) (urziceni 142 25))))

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

; De las etapas 7.4 y 7.5, dadas: extremo (ejemplo 7-4-dos-busquedas),
; extensiones-sin-ciclos (ejercicio 7-4-05) y por-longitud (ejemplo
; 7-5-agenda-ordenada).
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

; ultimo, del ejercicio 3-2-10 (dada): el último elemento de una lista no
; vacía.
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; Los flujos, dados: cabeza y cola, del ejemplo 6-3-flujos, y primeros,
; del ejemplo 7-6-flujo-de-caminos: los primeros n elementos, o todos si
; el flujo se acaba antes. Un flujo que se acaba termina en '().
; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros (- n 1) (cola s))))))

; Del ejemplo 7-6-flujo-de-caminos, dada: caminos-por-longitud, el flujo
; de los caminos sin ciclos que salen del origen, en orden de longitud.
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

; Un recorrido puede repetir ciudades: (arad zerind arad) va y vuelve.
; A. extensiones-con-ciclos: el camino parcial seguido un tramo más hacia
;    cada vecina de su extremo, en el orden de vecinas, esté o no en el
;    camino.
;    (extensiones-con-ciclos '(sibiu arad) rumania-noroeste)
;    ; ⇒ ((arad sibiu arad) (oradea sibiu arad) (rimnicu-vilcea sibiu arad))
; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-con-ciclos camino mapa)
  ...)

; B. recorridos-por-longitud: el flujo de los recorridos que salen del
;    origen, en orden de longitud, como caminos-por-longitud pero con
;    extensiones-con-ciclos. Con un auxiliar, recorridos-de-la-agenda, que
;    recibe la agenda.
;    (primeros 6 (recorridos-por-longitud 'arad rumania-noroeste))
;    ; ⇒ ((arad) (arad zerind) (arad timisoara) (arad sibiu) (arad zerind oradea) (arad zerind arad))
; firma: agenda mapa -> (flujo-de recorrido)
(define (recorridos-de-la-agenda agenda mapa)
  ...)

; firma: ciudad mapa -> (flujo-de recorrido)
(define (recorridos-por-longitud origen mapa)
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

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros (- n 1) (cola s))))))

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

; A. Como extensiones-sin-ciclos, sin el filtro.
; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-con-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (vecinas (extremo camino) mapa)))

; B. Como caminos-por-longitud, con la otra extensión. Si el origen tiene
; alguna vecina, la agenda nunca se vacía y el flujo no se acaba.
; firma: agenda mapa -> (flujo-de recorrido)
(define (recorridos-de-la-agenda agenda mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (delay (recorridos-de-la-agenda
                    ((por-longitud mapa)
                     (extensiones-con-ciclos (car agenda) mapa)
                     (cdr agenda))
                    mapa)))))

; firma: ciudad mapa -> (flujo-de recorrido)
(define (recorridos-por-longitud origen mapa)
  (recorridos-de-la-agenda (list (list origen)) mapa))
;;; alternativa con-la-extension-como-argumento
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

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros (- n 1) (cola s))))))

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

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-con-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (vecinas (extremo camino) mapa)))

; B. Los dos flujos difieren solo en la extensión. El auxiliar la recibe
; como argumento, y cada flujo es una llamada.
; firma: agenda ((lista-de ciudad) mapa -> agenda) mapa -> (flujo-de recorrido)
(define (flujo-de-la-agenda agenda extender mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (delay (flujo-de-la-agenda
                    ((por-longitud mapa) (extender (car agenda) mapa) (cdr agenda))
                    extender
                    mapa)))))

; firma: agenda mapa -> (flujo-de recorrido)
(define (recorridos-de-la-agenda agenda mapa)
  (flujo-de-la-agenda agenda extensiones-con-ciclos mapa))

; firma: ciudad mapa -> (flujo-de recorrido)
(define (recorridos-por-longitud origen mapa)
  (recorridos-de-la-agenda (list (list origen)) mapa))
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

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros (- n 1) (cola s))))))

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

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-con-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (vecinas (extremo camino) mapa)))

; B. Sin sort: cada recorrido nuevo se inserta en su lugar en la agenda,
; que ya está ordenada, detrás de los que miden lo mismo.
; firma: (lista-de ciudad) agenda mapa -> agenda
(define (insertado camino agenda mapa)
  (cond ((null? agenda) (list camino))
        ((< (longitud-del-recorrido camino mapa)
            (longitud-del-recorrido (car agenda) mapa))
         (cons camino agenda))
        (else (cons (car agenda) (insertado camino (cdr agenda) mapa)))))

; firma: agenda agenda mapa -> agenda
(define (insertados nuevos agenda mapa)
  (if (null? nuevos)
      agenda
      (insertados (cdr nuevos) (insertado (car nuevos) agenda mapa) mapa)))

; firma: agenda mapa -> (flujo-de recorrido)
(define (recorridos-de-la-agenda agenda mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (delay (recorridos-de-la-agenda
                    (insertados (extensiones-con-ciclos (car agenda) mapa)
                                (cdr agenda)
                                mapa)
                    mapa)))))

; firma: ciudad mapa -> (flujo-de recorrido)
(define (recorridos-por-longitud origen mapa)
  (recorridos-de-la-agenda (list (list origen)) mapa))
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
(define (prueba-tramo a b mapa)
  (let ((fila (assq a mapa)))
    (and fila (assq b (cdr fila)))))
(define (prueba-valido? r mapa)
  (or (null? (cdr r))
      (and (prueba-tramo (car r) (cadr r) mapa) (prueba-valido? (cdr r) mapa))))
(define (prueba-km r mapa)
  (if (null? (cdr r)) 0 (+ (cadr (prueba-tramo (car r) (cadr r) mapa)) (prueba-km (cdr r) mapa))))
(define (prueba-primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (car s)))
        (else (cons (car s) (prueba-primeros (- n 1) (force (cdr s)))))))
(define (prueba-distintos? l)
  (or (null? l) (and (not (member (car l) (cdr l))) (prueba-distintos? (cdr l)))))
; Los recorridos: todos salen del origen, son recorridos del mapa, son
; distintos, y sus longitudes son kms, en ese orden.
(define (prueba-recorridos? rs origen mapa kms)
  (and (equal? (map (lambda (r) (prueba-km r mapa)) rs) kms)
       (prueba-distintos? rs)
       (let loop ((rs rs))
         (or (null? rs)
             (and (eq? (car (car rs)) origen)
                  (prueba-valido? (car rs) mapa)
                  (loop (cdr rs)))))))
; Un mapa cuyo tramo de b a c no tiene un número: medir un camino que lo
; usa da error. Sirve para ver que el flujo no mide antes de tiempo.
(define prueba-raro
  '((a (b 1 0)) (b (a 1 0) (c x 0)) (c (b x 0))))
(probar "A: desde sibiu, también de vuelta a arad" (extensiones-con-ciclos '(sibiu arad) rumania-noroeste) '((arad sibiu arad) (oradea sibiu arad) (rimnicu-vilcea sibiu arad)))
(probar "A: desde un camino de una ciudad" (extensiones-con-ciclos '(arad) rumania-noroeste) '((sibiu arad) (timisoara arad) (zerind arad)))
(probar "A: aunque el camino ya pasó por todas" (extensiones-con-ciclos '(zerind oradea zerind arad) rumania-noroeste) '((arad zerind oradea zerind arad) (oradea zerind oradea zerind arad)))
(probar "A: una ciudad aislada" (extensiones-con-ciclos '(giurgiu) rumania-este) '())
(probar "A: en el mapa entero" (extensiones-con-ciclos '(pitesti bucharest) rumania) '((bucharest pitesti bucharest) (craiova pitesti bucharest) (rimnicu-vilcea pitesti bucharest)))
(probar "B: los primeros 12 desde arad en rumania-noroeste" (prueba-recorridos? (prueba-primeros 12 (recorridos-por-longitud 'arad rumania-noroeste)) 'arad rumania-noroeste '(0 75 118 140 146 150 217 220 225 236 268 280)) #t)
(probar "B: los primeros 15 desde oradea en rumania-noroeste" (prueba-recorridos? (prueba-primeros 15 (recorridos-por-longitud 'oradea rumania-noroeste)) 'oradea rumania-noroeste '(0 71 142 146 151 213 221 231 264 284 286 288 291 292 293)) #t)
(probar "B: los primeros 6 desde timisoara en rumania-noroeste" (prueba-recorridos? (prueba-primeros 6 (recorridos-por-longitud 'timisoara rumania-noroeste)) 'timisoara rumania-noroeste '(0 118 193 236 258 264)) #t)
(probar "B: los primeros 12 desde urziceni en rumania-este" (prueba-recorridos? (prueba-primeros 12 (recorridos-por-longitud 'urziceni rumania-este)) 'urziceni rumania-este '(0 98 142 184 196 234 270 284 294 321 326 338)) #t)
(probar "B: los primeros 10 desde eforie en rumania-este" (prueba-recorridos? (prueba-primeros 10 (recorridos-por-longitud 'eforie rumania-este)) 'eforie rumania-este '(0 86 172 184 258 282 326 344 356 368)) #t)
(probar "B: los primeros 8 desde neamt en rumania-este" (prueba-recorridos? (prueba-primeros 8 (recorridos-por-longitud 'neamt rumania-este)) 'neamt rumania-este '(0 87 174 179 261 271 321 348)) #t)
(probar "B: los primeros 10 desde bucharest en rumania" (prueba-recorridos? (prueba-primeros 10 (recorridos-por-longitud 'bucharest rumania)) 'bucharest rumania '(0 85 90 101 170 180 183 198 202 211)) #t)
(probar "B: los primeros 6 desde giurgiu en rumania" (prueba-recorridos? (prueba-primeros 6 (recorridos-por-longitud 'giurgiu rumania)) 'giurgiu rumania '(0 90 175 180 191 260)) #t)
(probar "B: el flujo empieza en el origen solo" (car (recorridos-por-longitud 'sibiu rumania-noroeste)) '(sibiu))
(probar "B: ir y volver es un recorrido" (if (member '(arad zerind arad) (prueba-primeros 6 (recorridos-por-longitud 'arad rumania-noroeste))) #t #f) #t)
(probar "B: no se acaba" (length (prueba-primeros 40 (recorridos-por-longitud 'eforie rumania-este))) 40)
(probar "B: desde una ciudad aislada, se acaba enseguida" (prueba-primeros 5 (recorridos-por-longitud 'giurgiu rumania-este)) '((giurgiu)))
(probar "B: no mide la agenda antes de que se la pidan" (prueba-primeros 2 (recorridos-por-longitud 'a prueba-raro)) '((a) (a b)))
(probar "B: las longitudes no bajan" (let ((ks (map (lambda (r) (prueba-km r rumania-noroeste)) (prueba-primeros 30 (recorridos-por-longitud 'zerind rumania-noroeste))))) (equal? ks (sort ks <))) #t)
;;; contexto
; Los mapas, lo de las etapas anteriores, los flujos, caminos-por-longitud
; y la solución de este ejercicio; filtrar-flujo es el del ejercicio
; 7-6-01, que sirve también con un flujo que se acaba.
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))
(define rumania-este
  '((eforie (hirsova 86 30))
    (giurgiu)
    (hirsova (eforie 86 30) (urziceni 98 0))
    (iasi (neamt 87 40) (vaslui 92 0))
    (neamt (iasi 87 40))
    (urziceni (hirsova 98 0) (vaslui 142 25))
    (vaslui (iasi 92 0) (urziceni 142 25))))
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

; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (cabeza s)))
        (else (cons (cabeza s) (primeros (- n 1) (cola s))))))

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

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (cond ((null? s) '())
        ((p (cabeza s))
         (cons (cabeza s) (delay (filtrar-flujo p (cola s)))))
        (else (filtrar-flujo p (cola s)))))

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-con-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (vecinas (extremo camino) mapa)))

; firma: agenda mapa -> (flujo-de recorrido)
(define (recorridos-de-la-agenda agenda mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (delay (recorridos-de-la-agenda
                    ((por-longitud mapa)
                     (extensiones-con-ciclos (car agenda) mapa)
                     (cdr agenda))
                    mapa)))))

; firma: ciudad mapa -> (flujo-de recorrido)
(define (recorridos-por-longitud origen mapa)
  (recorridos-de-la-agenda (list (list origen)) mapa))

;;; predecir
(primeros 6 (recorridos-por-longitud 'arad rumania-noroeste)) ; ⇒ ((arad) (arad zerind) (arad timisoara) (arad sibiu) (arad zerind oradea) (arad zerind arad))
; Los cinco primeros son los mismos caminos del flujo sin ciclos; el sexto, (arad zerind arad), de 150 km, vuelve a arad, y cabe antes que (arad sibiu rimnicu-vilcea), de 220.
(cdr (recorridos-por-longitud 'arad rumania-noroeste)) ; ⇒ promesa
; El resto del flujo está prometido: nadie lo pidió todavía.
(length (primeros 50 (recorridos-por-longitud 'arad rumania-noroeste))) ; ⇒ 50
; Los recorridos no se acaban: siempre se puede ir y volver por una carretera más.
(length (primeros 50 (caminos-por-longitud 'arad rumania-noroeste))) ; ⇒ 10
; Los caminos sin ciclos sí se acaban: desde arad hay diez, y primeros da los que hay.
(primeros 3 (recorridos-por-longitud 'giurgiu rumania-este)) ; ⇒ ((giurgiu))
; En el este, giurgiu no tiene carreteras: el único recorrido es el que no sale, y el flujo se acaba.
(cabeza (cola (recorridos-por-longitud 'giurgiu rumania-este))) ; ⇒ error
; La cola es el flujo vacío, '(), y la cabeza de la lista vacía es un error.
(primeros 4 (recorridos-por-longitud 'eforie rumania-este)) ; ⇒ ((eforie) (eforie hirsova) (eforie hirsova eforie) (eforie hirsova urziceni))
; eforie tiene una sola vecina. Después de ir a hirsova, volver a eforie (172 km) es más corto que seguir a urziceni (184).
(cabeza (filtrar-flujo (lambda (r) (and (pair? (cdr r)) (eq? (ultimo r) 'arad))) (recorridos-por-longitud 'arad rumania-noroeste))) ; ⇒ (arad zerind arad)
; El recorrido más corto que sale de arad y vuelve: ir hasta la vecina más cercana y volver. (pair? (cdr r)) deja afuera a (arad), que no sale.
(cabeza (filtrar-flujo (lambda (r) (eq? (ultimo r) 'neamt)) (recorridos-por-longitud 'urziceni rumania-este))) ; ⇒ (urziceni vaslui iasi neamt)
; El filtro salta los recorridos más cortos que terminan en otra ciudad. El primero que llega a neamt no repite ninguna: repetir solo alarga.
(primeros 1 (filtrar-flujo (lambda (r) (eq? (ultimo r) 'giurgiu)) (caminos-por-longitud 'urziceni rumania-este))) ; ⇒ ()
; Ningún camino llega a giurgiu, que está aislada. El flujo de caminos se acaba, el filtro también, y primeros da la lista vacía: la respuesta es «no hay».
(primeros 1 (filtrar-flujo (lambda (r) (eq? (ultimo r) 'giurgiu)) (recorridos-por-longitud 'urziceni rumania-este))) ; ⇒ no-termina
; La misma pregunta sobre los recorridos no termina: el flujo no se acaba, y el filtro sigue buscando un recorrido que no existe. En un flujo infinito, «no hay ninguno» no se puede responder.
