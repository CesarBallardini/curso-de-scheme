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

; A. mejor-segun: el mejor elemento de una lista no vacía, según una
;    comparación. (mejor? a b) da #t si a es estrictamente mejor que b.
;    Si varios empatan, el que está antes en la lista.
;    (mejor-segun < '(5 2 8 2)) ; ⇒ 2
;    (mejor-segun (lambda (a b) (> (length a) (length b))) '((a) (b c) (d e)))
;    ; ⇒ (b c)
; firma: (a a -> booleano) (lista-de a) -> a
(define (mejor-segun mejor? l)
  ...)

; B. comparador-por: recibe dos medidas (funciones que dan un número) y
;    devuelve la comparación «a es mejor que b si su primera medida es
;    menor, o si es igual y su segunda medida es menor».
;    ((comparador-por length car) '(3 9) '(1 2 3)) ; ⇒ #t  (2 elementos contra 3)
;    ((comparador-por length car) '(3 9) '(1 9))   ; ⇒ #f  (empatan en 2, y 3 no es menor que 1)
; firma: (a -> numero) (a -> numero) -> (a a -> booleano)
(define (comparador-por medida desempate)
  ...)

; C. ruta-con-menos-tierra: entre los caminos de origen a destino cuya
;    longitud no pasa de largo, el de menos tierra; si empatan, el más
;    corto; si siguen empatados, el primero en el orden de
;    caminos-sin-ciclos. #f si no hay ninguno. Con mejor-segun y
;    comparador-por.
;    (ruta-con-menos-tierra 'arad 'bucharest 500 rumania)
;    ; ⇒ (arad sibiu fagaras bucharest)
;    (ruta-con-menos-tierra 'arad 'bucharest 400 rumania) ; ⇒ #f
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-con-menos-tierra origen destino largo mapa)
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

; El plegado de mas-corto, con la comparación como argumento: el mejor
; visto hasta ahora se cambia solo por uno estrictamente mejor.
; firma: (a a -> booleano) (lista-de a) -> a
(define (mejor-segun mejor? l)
  (plegar-izquierda (lambda (mejor x) (if (mejor? x mejor) x mejor))
                    (car l)
                    (cdr l)))

; firma: (a -> numero) (a -> numero) -> (a a -> booleano)
(define (comparador-por medida desempate)
  (lambda (a b)
    (or (< (medida a) (medida b))
        (and (= (medida a) (medida b))
             (< (desempate a) (desempate b))))))

; Generar, filtrar por longitud y elegir: primero por tierra, después
; por longitud.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-con-menos-tierra origen destino largo mapa)
  (let ((candidatos
         (filtrar (lambda (camino) (<= (longitud-del-recorrido camino mapa) largo))
                  (caminos-sin-ciclos origen destino mapa))))
    (if (null? candidatos)
        #f
        (mejor-segun (comparador-por
                      (lambda (camino) (tierra-del-recorrido camino mapa))
                      (lambda (camino) (longitud-del-recorrido camino mapa)))
                     candidatos))))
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

; Con el sort del curso, que es estable: el mejor es el primero de la
; lista ordenada, y los empates conservan su orden.
; firma: (a a -> booleano) (lista-de a) -> a
(define (mejor-segun mejor? l)
  (car (sort l mejor?)))

; firma: (a -> numero) (a -> numero) -> (a a -> booleano)
(define (comparador-por medida desempate)
  (lambda (a b)
    (or (< (medida a) (medida b))
        (and (= (medida a) (medida b))
             (< (desempate a) (desempate b))))))

; Generar, filtrar por longitud y elegir: primero por tierra, después
; por longitud.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-con-menos-tierra origen destino largo mapa)
  (let ((candidatos
         (filtrar (lambda (camino) (<= (longitud-del-recorrido camino mapa) largo))
                  (caminos-sin-ciclos origen destino mapa))))
    (if (null? candidatos)
        #f
        (mejor-segun (comparador-por
                      (lambda (camino) (tierra-del-recorrido camino mapa))
                      (lambda (camino) (longitud-del-recorrido camino mapa)))
                     candidatos))))
;;; alternativa con-recursion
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

; el-mejor-desde: el mejor entre el candidato y los elementos de l.
; firma: (a a -> booleano) a (lista-de a) -> a
(define (el-mejor-desde mejor? candidato l)
  (cond ((null? l) candidato)
        ((mejor? (car l) candidato) (el-mejor-desde mejor? (car l) (cdr l)))
        (else (el-mejor-desde mejor? candidato (cdr l)))))

; firma: (a a -> booleano) (lista-de a) -> a
(define (mejor-segun mejor? l)
  (el-mejor-desde mejor? (car l) (cdr l)))

; La misma comparación con cond: gana la primera medida, y la segunda
; solo se mira en el empate.
; firma: (a -> numero) (a -> numero) -> (a a -> booleano)
(define (comparador-por medida desempate)
  (lambda (a b)
    (cond ((< (medida a) (medida b)) #t)
          ((> (medida a) (medida b)) #f)
          (else (< (desempate a) (desempate b))))))

; Generar, filtrar por longitud y elegir: primero por tierra, después
; por longitud.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-con-menos-tierra origen destino largo mapa)
  (let ((candidatos
         (filtrar (lambda (camino) (<= (longitud-del-recorrido camino mapa) largo))
                  (caminos-sin-ciclos origen destino mapa))))
    (if (null? candidatos)
        #f
        (mejor-segun (comparador-por
                      (lambda (camino) (tierra-del-recorrido camino mapa))
                      (lambda (camino) (longitud-del-recorrido camino mapa)))
                     candidatos))))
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
(probar "A: el menor" (mejor-segun < '(5 2 8 2)) 2)
(probar "A: el mayor" (mejor-segun > '(5 2 8 2)) 8)
(probar "A: uno solo" (mejor-segun < '(7)) 7)
(probar "A: el mejor está primero" (mejor-segun < '(1 5 3)) 1)
(probar "A: el mejor está último" (mejor-segun < '(5 3 1)) 1)
(probar "A: empate, el primero" (mejor-segun (lambda (a b) (> (length a) (length b))) '((a) (b c) (d e))) '(b c))
(probar "A: empate entre todos, el primero" (mejor-segun (lambda (a b) (< (car a) (car b))) '((1 x) (1 y) (1 z))) '(1 x))
(probar "A: mas-corto es un caso" (mejor-segun (lambda (a b) (< (longitud-del-recorrido a rumania) (longitud-del-recorrido b rumania))) (caminos-sin-ciclos 'arad 'bucharest rumania)) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "B: comparador-por devuelve un procedimiento" (procedure? (comparador-por length car)) #t)
(probar "B: gana la primera medida" ((comparador-por length car) '(3 9) '(1 2 3)) #t)
(probar "B: pierde la primera medida" ((comparador-por length car) '(1 2 3) '(3 9)) #f)
(probar "B: empate y gana el desempate" ((comparador-por length car) '(1 9) '(3 9)) #t)
(probar "B: empate y pierde el desempate" ((comparador-por length car) '(3 9) '(1 9)) #f)
(probar "B: empate en las dos: no es mejor" ((comparador-por length car) '(3 9) '(3 7)) #f)
(probar "B: la primera medida manda aunque el desempate diga lo contrario" ((comparador-por length car) '(9 9) '(1 2 3)) #t)
(probar "B: con mejor-segun, empate en las dos: el primero" (mejor-segun (comparador-por length car) '((3 9 9) (2 8) (2 7) (5 1))) '(2 8))
(probar "C: de arad a bucharest, hasta 400 km" (ruta-con-menos-tierra 'arad 'bucharest 400 rumania) #f)
(probar "C: de arad a bucharest, hasta 417 km" (ruta-con-menos-tierra 'arad 'bucharest 417 rumania) #f)
(probar "C: de arad a bucharest, hasta 418 km" (ruta-con-menos-tierra 'arad 'bucharest 418 rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "C: de arad a bucharest, hasta 449 km" (ruta-con-menos-tierra 'arad 'bucharest 449 rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "C: de arad a bucharest, hasta 450 km" (ruta-con-menos-tierra 'arad 'bucharest 450 rumania) '(arad sibiu fagaras bucharest))
(probar "C: de arad a bucharest, hasta 575 km" (ruta-con-menos-tierra 'arad 'bucharest 575 rumania) '(arad sibiu fagaras bucharest))
(probar "C: de arad a bucharest, hasta 606 km" (ruta-con-menos-tierra 'arad 'bucharest 606 rumania) '(arad sibiu fagaras bucharest))
(probar "C: de arad a bucharest, hasta 607 km" (ruta-con-menos-tierra 'arad 'bucharest 607 rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "C: de arad a bucharest, hasta 732 km" (ruta-con-menos-tierra 'arad 'bucharest 732 rumania) '(arad zerind oradea sibiu fagaras bucharest))
(probar "C: de arad a bucharest, hasta 733 km" (ruta-con-menos-tierra 'arad 'bucharest 733 rumania) '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "C: de arad a bucharest, hasta 100000 km" (ruta-con-menos-tierra 'arad 'bucharest 100000 rumania) '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "C: origen igual a destino" (ruta-con-menos-tierra 'arad 'arad 0 rumania) '(arad))
(probar "C: en el noroeste, hasta 300 km" (ruta-con-menos-tierra 'arad 'rimnicu-vilcea 300 rumania-noroeste) '(arad sibiu rimnicu-vilcea))
(probar "C: en el noroeste, hasta 400 km" (ruta-con-menos-tierra 'arad 'rimnicu-vilcea 400 rumania-noroeste) '(arad zerind oradea sibiu rimnicu-vilcea))
(probar "C: en el noroeste, hasta 200 km" (ruta-con-menos-tierra 'arad 'rimnicu-vilcea 200 rumania-noroeste) #f)
(probar "C: hacia una ciudad que no está" (ruta-con-menos-tierra 'arad 'bucharest 1000 rumania-noroeste) #f)
(probar "C: en el este, hasta 504 km" (ruta-con-menos-tierra 'neamt 'eforie 504 rumania-este) #f)
(probar "C: en el este, hasta 505 km" (ruta-con-menos-tierra 'neamt 'eforie 505 rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "C: ciudad aislada" (ruta-con-menos-tierra 'giurgiu 'eforie 1000 rumania-este) #f)
(probar "C: tras la lluvia, hasta 418 km" (ruta-con-menos-tierra 'arad 'bucharest 418 rumania-tras-la-lluvia) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "C: tras la lluvia, hasta 450 km" (ruta-con-menos-tierra 'arad 'bucharest 450 rumania-tras-la-lluvia) '(arad sibiu fagaras bucharest))
(probar "C: tras la lluvia, hasta 100000 km" (ruta-con-menos-tierra 'arad 'bucharest 100000 rumania-tras-la-lluvia) '(arad sibiu fagaras bucharest))
(probar "C: de oradea a giurgiu, hasta 600 km" (ruta-con-menos-tierra 'oradea 'giurgiu 600 rumania) '(oradea sibiu fagaras bucharest giurgiu))
(probar "C: empate en tierra: gana el más corto, no el primero" (ruta-con-menos-tierra 'arad 'pitesti 600 rumania) '(arad zerind oradea sibiu rimnicu-vilcea pitesti))
(probar "C: otro empate en tierra" (ruta-con-menos-tierra 'arad 'rimnicu-vilcea 700 rumania) '(arad zerind oradea sibiu rimnicu-vilcea))
