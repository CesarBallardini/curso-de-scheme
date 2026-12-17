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
; Es un flujo que se acaba.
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

; A. filtrar-flujo: el flujo de los elementos de s que cumplen p, en el
;    mismo orden. El del ejercicio 6-3-07 supone que infinitos elementos
;    cumplen p; este sirve también con un flujo que se acaba: si s se
;    acaba, el filtro también. Como el de 6-3-07, no arma más pares de
;    los que hacen falta.
;    (primeros 5 (filtrar-flujo (lambda (camino) (eq? (ultimo camino) 'oradea))
;                               (caminos-por-longitud 'arad rumania-noroeste)))
;    ; ⇒ ((arad zerind oradea) (arad sibiu oradea))
; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  ...)

; B. rutas-en-orden: el flujo de las rutas sin ciclos de origen a destino
;    cuya tierra no pasa el tope, de la más corta a la más larga.
;    (primeros 2 (rutas-en-orden 'arad 'rimnicu-vilcea 1000 rumania-noroeste))
;    ; ⇒ ((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea))
; firma: ciudad ciudad numero mapa -> (flujo-de recorrido)
(define (rutas-en-orden origen destino tope mapa)
  ...)

; C. k-mas-cortas: la del ejercicio 7-3-04, con el flujo: las k rutas más
;    cortas de origen a destino cuya tierra no pasa el tope, de la más
;    corta a la más larga, en una lista. Si hay menos de k, todas las que
;    haya.
;    (k-mas-cortas 'arad 'bucharest 75 2 rumania)
;    ; ⇒ ((arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))
; firma: ciudad ciudad numero natural mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  ...)

; D. ruta-mas-corta: la del ejercicio 7-5-01, con el flujo: la ruta más
;    corta de origen a destino cuya tierra no pasa el tope, o #f si no hay
;    ninguna.
;    (ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste)
;    ; ⇒ (arad zerind oradea sibiu rimnicu-vilcea)
;    (ruta-mas-corta 'arad 'oradea 10 rumania-noroeste)
;    ; ⇒ #f
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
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

; A. El de 6-3-07, con un caso más: el flujo vacío da el flujo vacío.
; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (cond ((null? s) '())
        ((p (cabeza s))
         (cons (cabeza s) (delay (filtrar-flujo p (cola s)))))
        (else (filtrar-flujo p (cola s)))))

; B. Generar todos los caminos en orden, y elegir los que sirven.
; firma: ciudad ciudad numero mapa -> (flujo-de recorrido)
(define (rutas-en-orden origen destino tope mapa)
  (filtrar-flujo (lambda (camino)
                   (and (eq? (ultimo camino) destino)
                        (<= (tierra-del-recorrido camino mapa) tope)))
                 (caminos-por-longitud origen mapa)))

; C. Las primeras k del flujo de rutas.
; firma: ciudad ciudad numero natural mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  (primeros k (rutas-en-orden origen destino tope mapa)))

; D. La primera del flujo de rutas, si lo hay.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  (let ((rutas (rutas-en-orden origen destino tope mapa)))
    (if (null? rutas)
        #f
        (cabeza rutas))))
;;; alternativa desde-el-que-cumple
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

; A. En dos pasos: primero se busca el flujo que empieza en el primer
; elemento que cumple, o el final; después se arma el par con él.
; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (define (desde-el-que-cumple s)
    (cond ((null? s) '())
          ((p (cabeza s)) s)
          (else (desde-el-que-cumple (cola s)))))
  (let ((t (desde-el-que-cumple s)))
    (if (null? t)
        '()
        (cons (cabeza t) (delay (filtrar-flujo p (cola t)))))))

; firma: ciudad ciudad numero mapa -> (flujo-de recorrido)
(define (rutas-en-orden origen destino tope mapa)
  (filtrar-flujo (lambda (camino)
                   (and (eq? (ultimo camino) destino)
                        (<= (tierra-del-recorrido camino mapa) tope)))
                 (caminos-por-longitud origen mapa)))

; firma: ciudad ciudad numero natural mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  (primeros k (rutas-en-orden origen destino tope mapa)))

; D. Con primeros: la lista de la primera ruta, que puede estar vacía.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  (let ((una (primeros 1 (rutas-en-orden origen destino tope mapa))))
    (if (null? una)
        #f
        (car una))))
;;; alternativa con-el-tope-al-generar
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

; B. El tope se aplica al generar, como en la sección 7.5: un camino que
; pasa el tope no entra en la agenda, porque seguirlo no lo arregla. El
; flujo tiene entonces solo los caminos dentro del tope, y el filtro
; pregunta solo por el destino.
; firma: numero mapa -> (agenda agenda -> agenda)
(define (por-longitud-con-tope tope mapa)
  (lambda (nuevos agenda)
    ((por-longitud mapa)
     (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
              nuevos)
     agenda)))

; firma: agenda numero mapa -> (flujo-de recorrido)
(define (caminos-dentro-del-tope agenda tope mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (delay (caminos-dentro-del-tope
                    ((por-longitud-con-tope tope mapa)
                     (extensiones-sin-ciclos (car agenda) mapa)
                     (cdr agenda))
                    tope
                    mapa)))))

; firma: ciudad ciudad numero mapa -> (flujo-de recorrido)
(define (rutas-en-orden origen destino tope mapa)
  (filtrar-flujo (lambda (camino) (eq? (ultimo camino) destino))
                 (caminos-dentro-del-tope (list (list origen)) tope mapa)))

; firma: ciudad ciudad numero natural mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  (primeros k (rutas-en-orden origen destino tope mapa)))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  (let ((rutas (rutas-en-orden origen destino tope mapa)))
    (if (null? rutas)
        #f
        (cabeza rutas))))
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
(define (prueba-flujo l)
  (if (null? l)
      '()
      (cons (car l) (delay (prueba-flujo (cdr l))))))
(define (prueba-primeros n s)
  (cond ((or (= n 0) (null? s)) '())
        ((= n 1) (list (car s)))
        (else (cons (car s) (prueba-primeros (- n 1) (force (cdr s)))))))
(define (prueba-desde n)
  (cons n (delay (prueba-desde (+ n 1)))))
; Rutas buenas: cada una es un recorrido válido, sin ciclos, del origen
; al destino y dentro del tope, y sus longitudes son kms, en ese orden.
(define (prueba-rutas? rutas origen destino tope mapa kms)
  (and (= (length rutas) (length kms))
       (equal? (map (lambda (r) (prueba-km r mapa)) rutas) kms)
       (let loop ((rs rutas))
         (or (null? rs)
             (and (prueba-de-largo? (car rs) origen destino tope mapa (prueba-km (car rs) mapa))
                  (loop (cdr rs)))))))
(probar "A: un flujo que se acaba" (prueba-primeros 10 (filtrar-flujo odd? (prueba-flujo '(1 2 3 4 5 6)))) '(1 3 5))
(probar "A: ninguno cumple" (filtrar-flujo odd? (prueba-flujo '(2 4 6))) '())
(probar "A: el flujo vacío" (filtrar-flujo odd? '()) '())
(probar "A: el último es el único que cumple" (prueba-primeros 5 (filtrar-flujo (lambda (x) (eq? x 'c)) (prueba-flujo '(a b c)))) '(c))
(probar "A: un flujo infinito" (prueba-primeros 4 (filtrar-flujo (lambda (n) (= 0 (remainder n 7))) (prueba-desde 1))) '(7 14 21 28))
(probar "A: el primero que cumple, sin mirar lo que sigue" (car (filtrar-flujo even? (cons 3 (delay (cons 8 (delay (/ 1 0))))))) 8)
(probar "A: si la cabeza cumple, no se fuerza ninguna cola" (car (filtrar-flujo odd? (cons 5 (delay (/ 1 0))))) 5)
(probar "A: el resto del filtro queda prometido" (car (force (cdr (filtrar-flujo odd? (cons 5 (delay (cons 7 (delay (/ 1 0))))))))) 7)
(probar "B: las primeras 10 de arad a rimnicu-vilcea con tope 1000 en el noroeste" (prueba-rutas? (prueba-primeros 10 (rutas-en-orden 'arad 'rimnicu-vilcea 1000 rumania-noroeste)) 'arad 'rimnicu-vilcea 1000 rumania-noroeste '(220 377)) #t)
(probar "B: las primeras 10 de arad a rimnicu-vilcea con tope 60 en el noroeste" (prueba-rutas? (prueba-primeros 10 (rutas-en-orden 'arad 'rimnicu-vilcea 60 rumania-noroeste)) 'arad 'rimnicu-vilcea 60 rumania-noroeste '(377)) #t)
(probar "B: las primeras 10 de arad a oradea con tope 10 en el noroeste" (prueba-rutas? (prueba-primeros 10 (rutas-en-orden 'arad 'oradea 10 rumania-noroeste)) 'arad 'oradea 10 rumania-noroeste '()) #t)
(probar "B: las primeras 10 de timisoara a oradea con tope 1000 en el noroeste" (prueba-rutas? (prueba-primeros 10 (rutas-en-orden 'timisoara 'oradea 1000 rumania-noroeste)) 'timisoara 'oradea 1000 rumania-noroeste '(264 409)) #t)
(probar "B: las primeras 3 de rimnicu-vilcea a rimnicu-vilcea con tope 0 en el noroeste" (prueba-rutas? (prueba-primeros 3 (rutas-en-orden 'rimnicu-vilcea 'rimnicu-vilcea 0 rumania-noroeste)) 'rimnicu-vilcea 'rimnicu-vilcea 0 rumania-noroeste '(0)) #t)
(probar "B: las primeras 3 de arad a bucharest con tope 1000 en rumania" (prueba-rutas? (prueba-primeros 3 (rutas-en-orden 'arad 'bucharest 1000 rumania)) 'arad 'bucharest 1000 rumania '(418 450 575)) #t)
(probar "B: las primeras 3 de arad a bucharest con tope 75 en rumania" (prueba-rutas? (prueba-primeros 3 (rutas-en-orden 'arad 'bucharest 75 rumania)) 'arad 'bucharest 75 rumania '(450 575 607)) #t)
(probar "B: las primeras 2 de sibiu a bucharest con tope 60 en rumania" (prueba-rutas? (prueba-primeros 2 (rutas-en-orden 'sibiu 'bucharest 60 rumania)) 'sibiu 'bucharest 60 rumania '(278 310)) #t)
(probar "B: las primeras 2 de pitesti a sibiu con tope 50 en rumania" (prueba-rutas? (prueba-primeros 2 (rutas-en-orden 'pitesti 'sibiu 50 rumania)) 'pitesti 'sibiu 50 rumania '(177 411)) #t)
(probar "B: las primeras 5 de neamt a eforie con tope 1000 en el este" (prueba-rutas? (prueba-primeros 5 (rutas-en-orden 'neamt 'eforie 1000 rumania-este)) 'neamt 'eforie 1000 rumania-este '(505)) #t)
(probar "B: las primeras 5 de neamt a eforie con tope 94 en el este" (prueba-rutas? (prueba-primeros 5 (rutas-en-orden 'neamt 'eforie 94 rumania-este)) 'neamt 'eforie 94 rumania-este '()) #t)
(probar "B: las primeras 5 de giurgiu a eforie con tope 1000 en el este" (prueba-rutas? (prueba-primeros 5 (rutas-en-orden 'giurgiu 'eforie 1000 rumania-este)) 'giurgiu 'eforie 1000 rumania-este '()) #t)
(probar "B: las primeras 5 de eforie a iasi con tope 1000 en el este" (prueba-rutas? (prueba-primeros 5 (rutas-en-orden 'eforie 'iasi 1000 rumania-este)) 'eforie 'iasi 1000 rumania-este '(418)) #t)
(probar "B: las primeras 3 de arad a bucharest con tope 50 tras la lluvia" (prueba-rutas? (prueba-primeros 3 (rutas-en-orden 'arad 'bucharest 50 rumania-tras-la-lluvia)) 'arad 'bucharest 50 rumania-tras-la-lluvia '(418 450 605)) #t)
(probar "B: las primeras 1 de arad a bucharest con tope 45 tras la lluvia" (prueba-rutas? (prueba-primeros 1 (rutas-en-orden 'arad 'bucharest 45 rumania-tras-la-lluvia)) 'arad 'bucharest 45 rumania-tras-la-lluvia '(450)) #t)
(probar "B: las primeras 2 de craiova a sibiu con tope 50 tras la lluvia" (prueba-rutas? (prueba-primeros 2 (rutas-en-orden 'craiova 'sibiu 50 rumania-tras-la-lluvia)) 'craiova 'sibiu 50 rumania-tras-la-lluvia '(226 315)) #t)
(probar "B: las longitudes no bajan, con el mismo largo de la fuerza bruta" (map (lambda (r) (prueba-km r rumania-noroeste)) (prueba-primeros 10 (rutas-en-orden 'zerind 'rimnicu-vilcea 1000 rumania-noroeste))) '(295 302))
(probar "C: 2 de arad a bucharest con tope 75 en rumania" (k-mas-cortas 'arad 'bucharest 75 2 rumania) '((arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)))
(probar "C: 3 de arad a bucharest con tope 1000 en rumania" (k-mas-cortas 'arad 'bucharest 1000 3 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)))
(probar "C: 1 de arad a bucharest con tope 1000 en rumania" (k-mas-cortas 'arad 'bucharest 1000 1 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest)))
(probar "C: 0 de arad a bucharest con tope 1000 en rumania" (k-mas-cortas 'arad 'bucharest 1000 0 rumania) '())
(probar "C: 2 de arad a rimnicu-vilcea con tope 80 en el noroeste" (k-mas-cortas 'arad 'rimnicu-vilcea 80 2 rumania-noroeste) '((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea)))
(probar "C: 2 de arad a rimnicu-vilcea con tope 60 en el noroeste" (k-mas-cortas 'arad 'rimnicu-vilcea 60 2 rumania-noroeste) '((arad zerind oradea sibiu rimnicu-vilcea)))
(probar "C: 5 de arad a rimnicu-vilcea con tope 1000 en el noroeste" (k-mas-cortas 'arad 'rimnicu-vilcea 1000 5 rumania-noroeste) '((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea)))
(probar "C: 3 de arad a arad con tope 0 en el noroeste" (k-mas-cortas 'arad 'arad 0 3 rumania-noroeste) '((arad)))
(probar "C: 3 de arad a oradea con tope 10 en el noroeste" (k-mas-cortas 'arad 'oradea 10 3 rumania-noroeste) '())
(probar "C: 2 de neamt a eforie con tope 95 en el este" (k-mas-cortas 'neamt 'eforie 95 2 rumania-este) '((neamt iasi vaslui urziceni hirsova eforie)))
(probar "C: 2 de giurgiu a eforie con tope 1000 en el este" (k-mas-cortas 'giurgiu 'eforie 1000 2 rumania-este) '())
(probar "C: 3 de arad a bucharest con tope 60 tras la lluvia" (k-mas-cortas 'arad 'bucharest 60 3 rumania-tras-la-lluvia) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest)))
(probar "D: de arad a rimnicu-vilcea con tope 1000 en el noroeste" (prueba-de-largo? (ruta-mas-corta 'arad 'rimnicu-vilcea 1000 rumania-noroeste) 'arad 'rimnicu-vilcea 1000 rumania-noroeste 220) #t)
(probar "D: de arad a rimnicu-vilcea con tope 60 en el noroeste" (prueba-de-largo? (ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste) 'arad 'rimnicu-vilcea 60 rumania-noroeste 377) #t)
(probar "D: de arad a oradea con tope 10 en el noroeste" (prueba-de-largo? (ruta-mas-corta 'arad 'oradea 10 rumania-noroeste) 'arad 'oradea 10 rumania-noroeste #f) #t)
(probar "D: de oradea a timisoara con tope 1000 en el noroeste" (prueba-de-largo? (ruta-mas-corta 'oradea 'timisoara 1000 rumania-noroeste) 'oradea 'timisoara 1000 rumania-noroeste 264) #t)
(probar "D: de sibiu a sibiu con tope 0 en el noroeste" (prueba-de-largo? (ruta-mas-corta 'sibiu 'sibiu 0 rumania-noroeste) 'sibiu 'sibiu 0 rumania-noroeste 0) #t)
(probar "D: de arad a bucharest con tope 1000 en rumania" (prueba-de-largo? (ruta-mas-corta 'arad 'bucharest 1000 rumania) 'arad 'bucharest 1000 rumania 418) #t)
(probar "D: de arad a bucharest con tope 99 en rumania" (prueba-de-largo? (ruta-mas-corta 'arad 'bucharest 99 rumania) 'arad 'bucharest 99 rumania 450) #t)
(probar "D: de arad a bucharest con tope 74 en rumania" (prueba-de-largo? (ruta-mas-corta 'arad 'bucharest 74 rumania) 'arad 'bucharest 74 rumania 607) #t)
(probar "D: de zerind a rimnicu-vilcea con tope 60 en rumania" (prueba-de-largo? (ruta-mas-corta 'zerind 'rimnicu-vilcea 60 rumania) 'zerind 'rimnicu-vilcea 60 rumania 302) #t)
(probar "D: de craiova a sibiu con tope 60 en rumania" (prueba-de-largo? (ruta-mas-corta 'craiova 'sibiu 60 rumania) 'craiova 'sibiu 60 rumania 315) #t)
(probar "D: de oradea a giurgiu con tope 75 en rumania" (prueba-de-largo? (ruta-mas-corta 'oradea 'giurgiu 75 rumania) 'oradea 'giurgiu 75 rumania 551) #t)
(probar "D: de neamt a eforie con tope 99 en rumania" (prueba-de-largo? (ruta-mas-corta 'neamt 'eforie 99 rumania) 'neamt 'eforie 99 rumania 505) #t)
(probar "D: de neamt a eforie con tope 95 en el este" (prueba-de-largo? (ruta-mas-corta 'neamt 'eforie 95 rumania-este) 'neamt 'eforie 95 rumania-este 505) #t)
(probar "D: de neamt a eforie con tope 94 en el este" (prueba-de-largo? (ruta-mas-corta 'neamt 'eforie 94 rumania-este) 'neamt 'eforie 94 rumania-este #f) #t)
(probar "D: de giurgiu a eforie con tope 1000 en el este" (prueba-de-largo? (ruta-mas-corta 'giurgiu 'eforie 1000 rumania-este) 'giurgiu 'eforie 1000 rumania-este #f) #t)
(probar "D: de eforie a vaslui con tope 30 en el este" (prueba-de-largo? (ruta-mas-corta 'eforie 'vaslui 30 rumania-este) 'eforie 'vaslui 30 rumania-este #f) #t)
(probar "D: de arad a bucharest con tope 49 tras la lluvia" (prueba-de-largo? (ruta-mas-corta 'arad 'bucharest 49 rumania-tras-la-lluvia) 'arad 'bucharest 49 rumania-tras-la-lluvia 450) #t)
(probar "D: de arad a bucharest con tope 50 tras la lluvia" (prueba-de-largo? (ruta-mas-corta 'arad 'bucharest 50 rumania-tras-la-lluvia) 'arad 'bucharest 50 rumania-tras-la-lluvia 418) #t)
(probar "D: de pitesti a sibiu con tope 25 tras la lluvia" (prueba-de-largo? (ruta-mas-corta 'pitesti 'sibiu 25 rumania-tras-la-lluvia) 'pitesti 'sibiu 25 rumania-tras-la-lluvia 177) #t)
