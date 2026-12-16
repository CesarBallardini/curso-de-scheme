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

; A. caminos-con-tope: los caminos de origen a destino cuya tierra no
;    pasa el tope, con filtrar. Un camino con tanta tierra como el tope
;    entra.
;    (caminos-con-tope 'arad 'rimnicu-vilcea 60 rumania-noroeste)
;    ; ⇒ ((arad zerind oradea sibiu rimnicu-vilcea))
; firma: ciudad ciudad numero mapa -> (lista-de recorrido)
(define (caminos-con-tope origen destino tope mapa)
  ...)

; B. mas-corto: el camino de menor longitud de una lista no vacía de
;    caminos, con un plegado. Si hay empate, el que está antes en la
;    lista.
;    (mas-corto '((arad sibiu oradea) (arad zerind oradea)) rumania-noroeste)
;    ; ⇒ (arad zerind oradea)
; firma: (lista-de recorrido) mapa -> recorrido
(define (mas-corto caminos mapa)
  ...)

; C. ruta-por-fuerza-bruta: el camino más corto de origen a destino cuya
;    tierra no pasa el tope, o #f si no hay ninguno.
;    (ruta-por-fuerza-bruta 'arad 'bucharest 75 rumania)
;    ; ⇒ (arad sibiu fagaras bucharest)
;    (ruta-por-fuerza-bruta 'arad 'bucharest 20 rumania) ; ⇒ #f
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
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

; Generar y filtrar: de todos los caminos, los que no pasan el tope.
; firma: ciudad ciudad numero mapa -> (lista-de recorrido)
(define (caminos-con-tope origen destino tope mapa)
  (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
           (caminos-sin-ciclos origen destino mapa)))

; El plegado lleva el mejor camino visto hasta ahora, y empieza con el
; primero. Un camino nuevo lo reemplaza solo si es estrictamente más
; corto: así, en un empate queda el que estaba antes.
; firma: (lista-de recorrido) mapa -> recorrido
(define (mas-corto caminos mapa)
  (plegar-izquierda (lambda (mejor camino)
                      (if (< (longitud-del-recorrido camino mapa)
                             (longitud-del-recorrido mejor mapa))
                          camino
                          mejor))
                    (car caminos)
                    (cdr caminos)))

; Sin candidatos no hay ruta; mas-corto necesita al menos uno.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (let ((candidatos (caminos-con-tope origen destino tope mapa)))
    (if (null? candidatos)
        #f
        (mas-corto candidatos mapa))))
;;; alternativa con-falso-inicial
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

; El plegado por la derecha empieza con #f, «todavía no hay ninguno», y
; la lista vacía da #f. Como recorre la lista desde el final, un camino
; gana también cuando empata con el mejor de los que le siguen: por eso
; <= y no <.
; firma: (lista-de recorrido) mapa -> (o-falso recorrido)
(define (mas-corto caminos mapa)
  (plegar-derecha (lambda (camino mejor)
                    (if (or (not mejor)
                            (<= (longitud-del-recorrido camino mapa)
                                (longitud-del-recorrido mejor mapa)))
                        camino
                        mejor))
                  #f
                  caminos))

; mas-corto ya responde #f cuando no hay candidatos.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (mas-corto (caminos-con-tope origen destino tope mapa) mapa))
;;; alternativa con-sort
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

; Sin filtrar: la recursión de la sección 5.4, escrita para este caso.
; firma: (lista-de recorrido) numero mapa -> (lista-de recorrido)
(define (los-que-no-pasan caminos tope mapa)
  (cond ((null? caminos) '())
        ((<= (tierra-del-recorrido (car caminos) mapa) tope)
         (cons (car caminos) (los-que-no-pasan (cdr caminos) tope mapa)))
        (else (los-que-no-pasan (cdr caminos) tope mapa))))

; firma: ciudad ciudad numero mapa -> (lista-de recorrido)
(define (caminos-con-tope origen destino tope mapa)
  (los-que-no-pasan (caminos-sin-ciclos origen destino mapa) tope mapa))

; Ordenados por longitud, el más corto es el primero. El sort del curso
; es estable: dos caminos de la misma longitud quedan en el orden en que
; estaban, y el empate se resuelve solo.
; firma: (lista-de recorrido) mapa -> recorrido
(define (mas-corto caminos mapa)
  (car (sort caminos
             (lambda (a b)
               (< (longitud-del-recorrido a mapa)
                  (longitud-del-recorrido b mapa))))))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (let ((candidatos (caminos-con-tope origen destino tope mapa)))
    (if (null? candidatos)
        #f
        (mas-corto candidatos mapa))))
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
(define (prueba-incluidos? a b)
  (or (null? a) (and (member (car a) b) (prueba-incluidos? (cdr a) b))))
(define (prueba-mismos? a b)
  (and (= (length a) (length b)) (prueba-incluidos? a b) (prueba-incluidos? b a) #t))
(probar "con tope 60 en el noroeste queda uno" (prueba-mismos? (caminos-con-tope 'arad 'rimnicu-vilcea 60 rumania-noroeste) '((arad zerind oradea sibiu rimnicu-vilcea))) #t)
(probar "con tope 80 quedan los dos" (prueba-mismos? (caminos-con-tope 'arad 'rimnicu-vilcea 80 rumania-noroeste) '((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea))) #t)
(probar "con tope 55, el que lleva justo 55 entra" (prueba-mismos? (caminos-con-tope 'arad 'rimnicu-vilcea 55 rumania-noroeste) '((arad zerind oradea sibiu rimnicu-vilcea))) #t)
(probar "con tope 54 no queda ninguno" (prueba-mismos? (caminos-con-tope 'arad 'rimnicu-vilcea 54 rumania-noroeste) '()) #t)
(probar "de arad a bucharest con tope 75" (prueba-mismos? (caminos-con-tope 'arad 'bucharest 75 rumania) '((arad sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad zerind oradea sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))) #t)
(probar "de arad a bucharest con tope 0" (prueba-mismos? (caminos-con-tope 'arad 'bucharest 0 rumania) '()) #t)
(probar "con un tope enorme, los diez" (prueba-mismos? (caminos-con-tope 'arad 'bucharest 100000 rumania) '((arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest) (arad zerind oradea sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))) #t)
(probar "en el este, tope 95" (prueba-mismos? (caminos-con-tope 'neamt 'eforie 95 rumania-este) '((neamt iasi vaslui urziceni hirsova eforie))) #t)
(probar "en el este, tope 94" (prueba-mismos? (caminos-con-tope 'neamt 'eforie 94 rumania-este) '()) #t)
(probar "tras la lluvia, tope 50" (prueba-mismos? (caminos-con-tope 'arad 'bucharest 50 rumania-tras-la-lluvia) '((arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest))) #t)
(probar "de una ciudad a ella misma, tope 0" (prueba-mismos? (caminos-con-tope 'sibiu 'sibiu 0 rumania-noroeste) '((sibiu))) #t)
(probar "el más corto de dos" (mas-corto '((arad sibiu oradea) (arad zerind oradea)) rumania-noroeste) '(arad zerind oradea))
(probar "el más corto está primero" (mas-corto '((arad zerind oradea) (arad sibiu oradea)) rumania-noroeste) '(arad zerind oradea))
(probar "de una lista de uno" (mas-corto '((arad sibiu rimnicu-vilcea)) rumania-noroeste) '(arad sibiu rimnicu-vilcea))
(probar "empate: el primero" (mas-corto '((arad sibiu) (sibiu arad) (arad zerind oradea)) rumania-noroeste) '(arad sibiu))
(probar "empate al revés: el primero" (mas-corto '((arad zerind oradea) (sibiu arad) (arad sibiu)) rumania-noroeste) '(sibiu arad))
(probar "empate entre el segundo y el tercero" (mas-corto '((arad sibiu oradea) (sibiu arad) (arad sibiu)) rumania-noroeste) '(sibiu arad))
(probar "el más corto está en el medio" (mas-corto '((arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest) (arad zerind oradea sibiu fagaras bucharest)) rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "el de una sola ciudad mide 0" (mas-corto '((arad zerind) (arad)) rumania-noroeste) '(arad))
(probar "tras la lluvia" (mas-corto '((arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest)) rumania-tras-la-lluvia) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "el más corto de todos los caminos" (mas-corto (caminos-sin-ciclos 'arad 'bucharest rumania) rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "solo asfalto: no hay ruta" (ruta-por-fuerza-bruta 'arad 'bucharest 0 rumania) #f)
(probar "tope 24: no hay ruta" (ruta-por-fuerza-bruta 'arad 'bucharest 24 rumania) #f)
(probar "tope 25: por el sur" (ruta-por-fuerza-bruta 'arad 'bucharest 25 rumania) '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "tope 49: por el sur" (ruta-por-fuerza-bruta 'arad 'bucharest 49 rumania) '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "tope 50: por zerind y fagaras" (ruta-por-fuerza-bruta 'arad 'bucharest 50 rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "tope 74" (ruta-por-fuerza-bruta 'arad 'bucharest 74 rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "tope 75: por fagaras" (ruta-por-fuerza-bruta 'arad 'bucharest 75 rumania) '(arad sibiu fagaras bucharest))
(probar "tope 99" (ruta-por-fuerza-bruta 'arad 'bucharest 99 rumania) '(arad sibiu fagaras bucharest))
(probar "tope 100: la más corta" (ruta-por-fuerza-bruta 'arad 'bucharest 100 rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "tope enorme: la más corta" (ruta-por-fuerza-bruta 'arad 'bucharest 100000 rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "al revés, de bucharest a arad" (ruta-por-fuerza-bruta 'bucharest 'arad 75 rumania) '(bucharest fagaras sibiu arad))
(probar "origen igual a destino" (ruta-por-fuerza-bruta 'arad 'arad 0 rumania) '(arad))
(probar "de oradea a giurgiu, tope 60" (ruta-por-fuerza-bruta 'oradea 'giurgiu 60 rumania) '(oradea sibiu fagaras bucharest giurgiu))
(probar "de oradea a giurgiu, tope 80" (ruta-por-fuerza-bruta 'oradea 'giurgiu 80 rumania) '(oradea sibiu rimnicu-vilcea pitesti bucharest giurgiu))
(probar "en el noroeste, tope 60: la vuelta por oradea" (ruta-por-fuerza-bruta 'arad 'rimnicu-vilcea 60 rumania-noroeste) '(arad zerind oradea sibiu rimnicu-vilcea))
(probar "en el noroeste, tope 80: directo" (ruta-por-fuerza-bruta 'arad 'rimnicu-vilcea 80 rumania-noroeste) '(arad sibiu rimnicu-vilcea))
(probar "hacia una ciudad que no está" (ruta-por-fuerza-bruta 'arad 'bucharest 1000 rumania-noroeste) #f)
(probar "en el este, tope 94: no hay ruta" (ruta-por-fuerza-bruta 'neamt 'eforie 94 rumania-este) #f)
(probar "en el este, tope 95" (ruta-por-fuerza-bruta 'neamt 'eforie 95 rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "ciudad aislada" (ruta-por-fuerza-bruta 'giurgiu 'eforie 1000 rumania-este) #f)
(probar "la ciudad aislada llega a sí misma" (ruta-por-fuerza-bruta 'giurgiu 'giurgiu 0 rumania-este) '(giurgiu))
(probar "tras la lluvia, tope 44" (ruta-por-fuerza-bruta 'arad 'bucharest 44 rumania-tras-la-lluvia) #f)
(probar "tras la lluvia, tope 45" (ruta-por-fuerza-bruta 'arad 'bucharest 45 rumania-tras-la-lluvia) '(arad sibiu fagaras bucharest))
(probar "tras la lluvia, tope 49" (ruta-por-fuerza-bruta 'arad 'bucharest 49 rumania-tras-la-lluvia) '(arad sibiu fagaras bucharest))
(probar "tras la lluvia, tope 50" (ruta-por-fuerza-bruta 'arad 'bucharest 50 rumania-tras-la-lluvia) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "tras la lluvia, de lugoj a mehadia, tope 69" (ruta-por-fuerza-bruta 'lugoj 'mehadia 69 rumania-tras-la-lluvia) #f)
(probar "tras la lluvia, de lugoj a mehadia, tope 70" (ruta-por-fuerza-bruta 'lugoj 'mehadia 70 rumania-tras-la-lluvia) '(lugoj mehadia))
