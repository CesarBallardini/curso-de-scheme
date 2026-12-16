; fuentes: —
;;; propuesto
; Los mapas del proyecto: el noroeste de Rumania y el mapa entero, con
; las distancias de AIMA (cap. 3) y aima-python (MIT) y la tierra que
; agrega el curso. Cada fila es (ciudad tramo ...), y cada tramo,
; (destino km tierra). Un camino es un recorrido sin ciclos: una lista de
; ciudades, cada una unida a la siguiente, que no repite ninguna.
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

; filtrar, de la sección 5.4, y los plegados, de la 5.6 (dados).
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; De la etapa 7.2, dadas: pares-consecutivos (ejemplo 7-2-recorridos), y
; tramos-del-recorrido, longitud-del-recorrido y tierra-del-recorrido
; (ejercicio 7-2-01).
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

; Del ejemplo 7-3-caminos, dada: caminos-sin-ciclos, todos los caminos
; de origen a destino, en el orden de la búsqueda en profundidad.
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

; Del ejercicio 7-3-01, dadas: caminos-con-tope, mas-corto y
; ruta-por-fuerza-bruta.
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

; primeros, del ejercicio 3-2-08 (dada): los primeros n elementos de l,
; o la lista entera si tiene menos.
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; A. ordenados-por-longitud: los caminos de la lista, del más corto al
;    más largo, con sort. Dos caminos de la misma longitud quedan en el
;    orden en que estaban.
;    (ordenados-por-longitud '((arad sibiu oradea) (arad zerind oradea)) rumania-noroeste)
;    ; ⇒ ((arad zerind oradea) (arad sibiu oradea))
; firma: (lista-de recorrido) mapa -> (lista-de recorrido)
(define (ordenados-por-longitud caminos mapa)
  ...)

; B. k-mas-cortas: los k caminos más cortos de origen a destino cuya
;    tierra no pasa el tope, del más corto al más largo. Si hay menos de
;    k, todos los que haya.
;    (k-mas-cortas 'arad 'bucharest 75 2 rumania)
;    ; ⇒ ((arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))
; firma: ciudad ciudad numero numero mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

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

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; sort recibe la lista y la pregunta «¿va antes?». El sort del curso es
; estable: los empates conservan su orden.
; firma: (lista-de recorrido) mapa -> (lista-de recorrido)
(define (ordenados-por-longitud caminos mapa)
  (sort caminos
        (lambda (a b)
          (< (longitud-del-recorrido a mapa)
             (longitud-del-recorrido b mapa)))))

; Generar, filtrar, ordenar y cortar.
; firma: ciudad ciudad numero numero mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  (primeros k
            (ordenados-por-longitud (caminos-con-tope origen destino tope mapa)
                                    mapa)))
;;; alternativa con-la-longitud-al-lado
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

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

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; Cada camino se guarda junto a su longitud, (longitud . camino), para
; calcularla una sola vez: sort compara cada camino muchas veces. Se
; ordena por el car y al final se sacan las longitudes.
; firma: (lista-de recorrido) mapa -> (lista-de recorrido)
(define (ordenados-por-longitud caminos mapa)
  (map cdr
       (sort (map (lambda (camino)
                    (cons (longitud-del-recorrido camino mapa) camino))
                  caminos)
             (lambda (a b) (< (car a) (car b))))))

; firma: ciudad ciudad numero numero mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  (primeros k
            (ordenados-por-longitud (caminos-con-tope origen destino tope mapa)
                                    mapa)))
;;; alternativa eligiendo-de-a-uno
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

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

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; sin-el-primero-igual: la lista sin la primera aparición de x.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-el-primero-igual x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-el-primero-igual x (cdr l))))))

; Ordenar por selección: el más corto adelante, y después los demás
; ordenados. mas-corto elige el primero de los que empatan, así que los
; empates conservan su orden.
; firma: (lista-de recorrido) mapa -> (lista-de recorrido)
(define (ordenados-por-longitud caminos mapa)
  (if (null? caminos)
      '()
      (let ((primero (mas-corto caminos mapa)))
        (cons primero
              (ordenados-por-longitud (sin-el-primero-igual primero caminos)
                                      mapa)))))

; Sin ordenar todos: se elige el más corto k veces, o hasta que no quede
; ninguno.
; firma: numero (lista-de recorrido) mapa -> (lista-de recorrido)
(define (los-k-mas-cortos k caminos mapa)
  (if (or (= k 0) (null? caminos))
      '()
      (let ((primero (mas-corto caminos mapa)))
        (cons primero
              (los-k-mas-cortos (- k 1)
                                (sin-el-primero-igual primero caminos)
                                mapa)))))

; firma: ciudad ciudad numero numero mapa -> (lista-de recorrido)
(define (k-mas-cortas origen destino tope k mapa)
  (los-k-mas-cortos k (caminos-con-tope origen destino tope mapa) mapa))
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
(probar "A: dos caminos" (ordenados-por-longitud '((arad sibiu oradea) (arad zerind oradea)) rumania-noroeste) '((arad zerind oradea) (arad sibiu oradea)))
(probar "A: ya ordenados" (ordenados-por-longitud '((arad zerind oradea) (arad sibiu oradea)) rumania-noroeste) '((arad zerind oradea) (arad sibiu oradea)))
(probar "A: la lista vacía" (ordenados-por-longitud '() rumania-noroeste) '())
(probar "A: uno solo" (ordenados-por-longitud '((arad sibiu)) rumania-noroeste) '((arad sibiu)))
(probar "A: el empate conserva el orden" (ordenados-por-longitud '((arad sibiu oradea) (sibiu arad) (arad zerind) (arad sibiu)) rumania-noroeste) '((arad zerind) (sibiu arad) (arad sibiu) (arad sibiu oradea)))
(probar "A: el empate conserva el orden, al revés" (ordenados-por-longitud '((arad sibiu oradea) (arad sibiu) (arad zerind) (sibiu arad)) rumania-noroeste) '((arad zerind) (arad sibiu) (sibiu arad) (arad sibiu oradea)))
(probar "A: los diez de arad a bucharest" (ordenados-por-longitud (caminos-sin-ciclos 'arad 'bucharest rumania) rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad zerind oradea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest)))
(probar "B: las dos más cortas con tope 75" (k-mas-cortas 'arad 'bucharest 75 2 rumania) '((arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)))
(probar "B: las tres más cortas sin tope que moleste" (k-mas-cortas 'arad 'bucharest 1000 3 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)))
(probar "B: la más corta sola" (k-mas-cortas 'arad 'bucharest 1000 1 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest)))
(probar "B: k igual a 0" (k-mas-cortas 'arad 'bucharest 1000 0 rumania) '())
(probar "B: menos de k: todas las que hay" (k-mas-cortas 'arad 'bucharest 50 5 rumania) '((arad zerind oradea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest)))
(probar "B: ninguna con tope 0" (k-mas-cortas 'arad 'bucharest 0 3 rumania) '())
(probar "B: las diez" (k-mas-cortas 'arad 'bucharest 1000 10 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad zerind oradea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest)))
(probar "B: más de las que hay" (k-mas-cortas 'arad 'bucharest 1000 50 rumania) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad zerind oradea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest)))
(probar "B: en el noroeste" (k-mas-cortas 'arad 'rimnicu-vilcea 80 2 rumania-noroeste) '((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea)))
(probar "B: en el noroeste, con tope 60" (k-mas-cortas 'arad 'rimnicu-vilcea 60 2 rumania-noroeste) '((arad zerind oradea sibiu rimnicu-vilcea)))
(probar "B: de una ciudad a ella misma" (k-mas-cortas 'arad 'arad 0 3 rumania-noroeste) '((arad)))
(probar "B: en el este" (k-mas-cortas 'neamt 'eforie 95 2 rumania-este) '((neamt iasi vaslui urziceni hirsova eforie)))
(probar "B: ciudad aislada" (k-mas-cortas 'giurgiu 'eforie 1000 2 rumania-este) '())
(probar "B: tras la lluvia" (k-mas-cortas 'arad 'bucharest 60 3 rumania-tras-la-lluvia) '((arad sibiu rimnicu-vilcea pitesti bucharest) (arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest)))
(probar "B: la primera es la ruta por fuerza bruta" (equal? (car (k-mas-cortas 'oradea 'giurgiu 80 4 rumania)) (ruta-por-fuerza-bruta 'oradea 'giurgiu 80 rumania)) #t)
