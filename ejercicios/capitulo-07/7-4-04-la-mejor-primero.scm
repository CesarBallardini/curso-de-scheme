; fuentes: —
;;; propuesto
; El mapa de Rumania (AIMA, cap. 3; distancias de aima-python, licencia
; MIT; la tierra es dato del curso). Cada fila es (ciudad tramo ...), y
; cada tramo, (destino km tierra). Un camino parcial se guarda al revés:
; su extremo va adelante.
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

; La distancia en línea recta de cada ciudad a bucharest, en km (AIMA,
; fig. 3.16; también en aima-python): una tabla de la sección 3.9, con
; una fila (ciudad . km) por ciudad.
(define linea-recta-a-bucharest
  '((arad . 366) (bucharest . 0) (craiova . 160) (drobeta . 242)
    (eforie . 161) (fagaras . 176) (giurgiu . 77) (hirsova . 151)
    (iasi . 226) (lugoj . 244) (mehadia . 241) (neamt . 234)
    (oradea . 380) (pitesti . 100) (rimnicu-vilcea . 193) (sibiu . 253)
    (timisoara . 329) (urziceni . 80) (vaslui . 199) (zerind . 374)))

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

; De la etapa 7.2, dadas, para medir las rutas: pares-consecutivos,
; tramos-del-recorrido y longitud-del-recorrido.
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

; Del ejemplo 7-4-dos-busquedas y del ejercicio 7-4-01, dadas: extremo,
; extensiones, las dos combinaciones, busqueda y orden-de-visita.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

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

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; A. estimacion: lo que se estima que le falta a un camino parcial para
;    llegar: el número que la tabla le da a su extremo.
;    (estimacion '(sibiu arad) linea-recta-a-bucharest) ; ⇒ 253
; firma: (lista-de ciudad) (tabla-de ciudad numero) -> numero
(define (estimacion camino estimaciones)
  ...)

; B. por-estimacion: recibe la tabla de estimaciones y devuelve una
;    combinación para busqueda. La combinación da la agenda con los
;    caminos nuevos y los que quedaban, ordenada de menor a mayor
;    estimación. Si dos empatan, los nuevos van antes que los que
;    quedaban, y dos de la misma lista no cambian de orden entre sí. La
;    agenda que recibe ya está ordenada.
;    ((por-estimacion linea-recta-a-bucharest) '((fagaras sibiu arad) (oradea sibiu arad)) '((timisoara arad) (zerind arad)))
;    ; ⇒ ((fagaras sibiu arad) (timisoara arad) (zerind arad) (oradea sibiu arad))
; firma: (tabla-de ciudad numero) -> (agenda agenda -> agenda)
(define (por-estimacion estimaciones)
  ...)

; C. ruta-mejor-primero: la ruta de origen a destino que encuentra
;    busqueda con esa combinación, o #f. La tabla tiene que ser la de
;    las estimaciones hasta ese destino.
;    (ruta-mejor-primero 'arad 'bucharest linea-recta-a-bucharest rumania)
;    ; ⇒ (arad sibiu fagaras bucharest)
; firma: ciudad ciudad (tabla-de ciudad numero) mapa -> (o-falso recorrido)
(define (ruta-mejor-primero origen destino estimaciones mapa)
  ...)
;;; solucion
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

(define linea-recta-a-bucharest
  '((arad . 366) (bucharest . 0) (craiova . 160) (drobeta . 242)
    (eforie . 161) (fagaras . 176) (giurgiu . 77) (hirsova . 151)
    (iasi . 226) (lugoj . 244) (mehadia . 241) (neamt . 234)
    (oradea . 380) (pitesti . 100) (rimnicu-vilcea . 193) (sibiu . 253)
    (timisoara . 329) (urziceni . 80) (vaslui . 199) (zerind . 374)))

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

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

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

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; El extremo del camino es la ciudad a la que llegó, y la tabla dice
; cuánto le falta en línea recta.
; firma: (lista-de ciudad) (tabla-de ciudad numero) -> numero
(define (estimacion camino estimaciones)
  (valor-de (extremo camino) estimaciones 0))

; Una fábrica: la combinación recuerda la tabla con la que se la armó.
; sort es estable, y con los nuevos adelante en el append, en un empate
; quedan adelante.
; firma: (tabla-de ciudad numero) -> (agenda agenda -> agenda)
(define (por-estimacion estimaciones)
  (lambda (nuevos agenda)
    (sort (append nuevos agenda)
          (lambda (a b)
            (< (estimacion a estimaciones) (estimacion b estimaciones))))))

; busqueda no cambia: recibe una combinación más.
; firma: ciudad ciudad (tabla-de ciudad numero) mapa -> (o-falso recorrido)
(define (ruta-mejor-primero origen destino estimaciones mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-estimacion estimaciones)
            mapa))
;;; alternativa insertando-en-orden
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

(define linea-recta-a-bucharest
  '((arad . 366) (bucharest . 0) (craiova . 160) (drobeta . 242)
    (eforie . 161) (fagaras . 176) (giurgiu . 77) (hirsova . 151)
    (iasi . 226) (lugoj . 244) (mehadia . 241) (neamt . 234)
    (oradea . 380) (pitesti . 100) (rimnicu-vilcea . 193) (sibiu . 253)
    (timisoara . 329) (urziceni . 80) (vaslui . 199) (zerind . 374)))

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

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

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

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; firma: (lista-de ciudad) (tabla-de ciudad numero) -> numero
(define (estimacion camino estimaciones)
  (valor-de (extremo camino) estimaciones 0))

; insertado: el camino en su lugar de una agenda ya ordenada: adelante
; del primero cuya estimación no es menor que la suya. Por eso, en un
; empate queda antes que los que ya estaban.
; firma: (lista-de ciudad) agenda (tabla-de ciudad numero) -> agenda
(define (insertado camino agenda estimaciones)
  (cond ((null? agenda) (list camino))
        ((<= (estimacion camino estimaciones)
             (estimacion (car agenda) estimaciones))
         (cons camino agenda))
        (else (cons (car agenda)
                    (insertado camino (cdr agenda) estimaciones)))))

; Sin sort: la agenda que llega ya está ordenada, y cada camino nuevo se
; inserta en su lugar. El plegado por la derecha inserta primero el
; último de los nuevos, y así dos nuevos que empatan conservan su orden.
; firma: (tabla-de ciudad numero) -> (agenda agenda -> agenda)
(define (por-estimacion estimaciones)
  (lambda (nuevos agenda)
    (plegar-derecha (lambda (camino ordenada)
                      (insertado camino ordenada estimaciones))
                    agenda
                    nuevos)))

; firma: ciudad ciudad (tabla-de ciudad numero) mapa -> (o-falso recorrido)
(define (ruta-mejor-primero origen destino estimaciones mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-estimacion estimaciones)
            mapa))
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
(define prueba-a-bucharest
  '((arad . 366) (bucharest . 0) (craiova . 160) (drobeta . 242)
    (eforie . 161) (fagaras . 176) (giurgiu . 77) (hirsova . 151)
    (iasi . 226) (lugoj . 244) (mehadia . 241) (neamt . 234)
    (oradea . 380) (pitesti . 100) (rimnicu-vilcea . 193) (sibiu . 253)
    (timisoara . 329) (urziceni . 80) (vaslui . 199) (zerind . 374)))
; Las distancias en línea recta a arad, calculadas con las posiciones de
; aima-python: dato del curso, solo para estas pruebas.
(define prueba-a-arad
  '((arad . 0) (bucharest . 350) (craiova . 260) (drobeta . 206)
    (eforie . 511) (fagaras . 218) (giurgiu . 360) (hirsova . 465)
    (iasi . 382) (lugoj . 135) (mehadia . 171) (neamt . 318)
    (oradea . 88) (pitesti . 260) (rimnicu-vilcea . 163) (sibiu . 121)
    (timisoara . 82) (urziceni . 391) (vaslui . 420) (zerind . 42)))
(probar "A: la estimación de un camino es la de su extremo" (estimacion '(sibiu arad) prueba-a-bucharest) 253)
(probar "A: la de un camino de una ciudad" (estimacion '(arad) prueba-a-bucharest) 366)
(probar "A: la del destino es 0" (estimacion '(bucharest fagaras sibiu arad) prueba-a-bucharest) 0)
(probar "A: con otra tabla" (estimacion '(bucharest fagaras sibiu arad) prueba-a-arad) 350)
(probar "B: por-estimacion devuelve un procedimiento" (procedure? (por-estimacion prueba-a-bucharest)) #t)
(probar "B: los nuevos se mezclan con los que quedaban" ((por-estimacion prueba-a-bucharest) '((fagaras sibiu arad) (oradea sibiu arad)) '((timisoara arad) (zerind arad))) '((fagaras sibiu arad) (timisoara arad) (zerind arad) (oradea sibiu arad)))
(probar "B: con la agenda vacía, los nuevos ordenados" ((por-estimacion prueba-a-bucharest) '((zerind arad) (timisoara arad) (sibiu arad)) '()) '((sibiu arad) (timisoara arad) (zerind arad)))
(probar "B: sin nuevos, la agenda queda igual" ((por-estimacion prueba-a-bucharest) '() '((sibiu arad) (timisoara arad))) '((sibiu arad) (timisoara arad)))
(probar "B: en un empate, el nuevo va antes" ((por-estimacion prueba-a-bucharest) '((sibiu oradea) (zerind oradea)) '((sibiu arad) (timisoara arad))) '((sibiu oradea) (sibiu arad) (timisoara arad) (zerind oradea)))
(probar "B: dos nuevos que empatan conservan su orden" ((por-estimacion prueba-a-bucharest) '((pitesti craiova) (pitesti bucharest) (pitesti rimnicu-vilcea)) '((giurgiu bucharest) (fagaras sibiu))) '((giurgiu bucharest) (pitesti craiova) (pitesti bucharest) (pitesti rimnicu-vilcea) (fagaras sibiu)))
(probar "B: con otra tabla, otro orden" ((por-estimacion prueba-a-arad) '((fagaras sibiu) (oradea sibiu)) '((zerind arad) (timisoara arad))) '((zerind arad) (timisoara arad) (oradea sibiu) (fagaras sibiu)))
(probar "C: de arad a bucharest" (ruta-mejor-primero 'arad 'bucharest prueba-a-bucharest rumania) '(arad sibiu fagaras bucharest))
(probar "C: de oradea a bucharest" (ruta-mejor-primero 'oradea 'bucharest prueba-a-bucharest rumania) '(oradea sibiu fagaras bucharest))
(probar "C: de lugoj a bucharest" (ruta-mejor-primero 'lugoj 'bucharest prueba-a-bucharest rumania) '(lugoj mehadia drobeta craiova pitesti bucharest))
(probar "C: de zerind a bucharest" (ruta-mejor-primero 'zerind 'bucharest prueba-a-bucharest rumania) '(zerind arad sibiu fagaras bucharest))
(probar "C: de craiova a bucharest" (ruta-mejor-primero 'craiova 'bucharest prueba-a-bucharest rumania) '(craiova pitesti bucharest))
(probar "C: de neamt a bucharest" (ruta-mejor-primero 'neamt 'bucharest prueba-a-bucharest rumania) '(neamt iasi vaslui urziceni bucharest))
(probar "C: de eforie a bucharest" (ruta-mejor-primero 'eforie 'bucharest prueba-a-bucharest rumania) '(eforie hirsova urziceni bucharest))
(probar "C: de timisoara a bucharest" (ruta-mejor-primero 'timisoara 'bucharest prueba-a-bucharest rumania) '(timisoara lugoj mehadia drobeta craiova pitesti bucharest))
(probar "C: de bucharest a bucharest" (ruta-mejor-primero 'bucharest 'bucharest prueba-a-bucharest rumania) '(bucharest))
(probar "C: con las estimaciones hasta arad, de bucharest a arad" (ruta-mejor-primero 'bucharest 'arad prueba-a-arad rumania) '(bucharest fagaras sibiu arad))
(probar "C: con las estimaciones hasta arad, de eforie a arad" (ruta-mejor-primero 'eforie 'arad prueba-a-arad rumania) '(eforie hirsova urziceni bucharest fagaras sibiu arad))
(probar "C: con las estimaciones hasta arad, de craiova a arad" (ruta-mejor-primero 'craiova 'arad prueba-a-arad rumania) '(craiova rimnicu-vilcea sibiu arad))
(probar "C: con las estimaciones hasta arad, de pitesti a arad" (ruta-mejor-primero 'pitesti 'arad prueba-a-arad rumania) '(pitesti rimnicu-vilcea sibiu arad))
(probar "C: con las estimaciones hasta arad, de neamt a arad" (ruta-mejor-primero 'neamt 'arad prueba-a-arad rumania) '(neamt iasi vaslui urziceni bucharest fagaras sibiu arad))
(probar "C: tras la lluvia, la misma ruta" (ruta-mejor-primero 'arad 'bucharest prueba-a-bucharest rumania-tras-la-lluvia) '(arad sibiu fagaras bucharest))
(probar "C: en el noroeste no se llega a bucharest" (ruta-mejor-primero 'arad 'bucharest prueba-a-bucharest rumania-noroeste) #f)
(probar "C: en el este, de neamt a eforie con las estimaciones a bucharest" (ruta-mejor-primero 'neamt 'eforie prueba-a-bucharest rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "C: la combinación sirve para orden-de-visita" (orden-de-visita 'arad (por-estimacion prueba-a-bucharest) rumania-noroeste) '(arad sibiu rimnicu-vilcea timisoara zerind oradea))
;;; contexto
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

(define linea-recta-a-bucharest
  '((arad . 366) (bucharest . 0) (craiova . 160) (drobeta . 242)
    (eforie . 161) (fagaras . 176) (giurgiu . 77) (hirsova . 151)
    (iasi . 226) (lugoj . 244) (mehadia . 241) (neamt . 234)
    (oradea . 380) (pitesti . 100) (rimnicu-vilcea . 193) (sibiu . 253)
    (timisoara . 329) (urziceni . 80) (vaslui . 199) (zerind . 374)))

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

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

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

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; firma: (lista-de ciudad) (tabla-de ciudad numero) -> numero
(define (estimacion camino estimaciones)
  (valor-de (extremo camino) estimaciones 0))

; firma: (tabla-de ciudad numero) -> (agenda agenda -> agenda)
(define (por-estimacion estimaciones)
  (lambda (nuevos agenda)
    (sort (append nuevos agenda)
          (lambda (a b)
            (< (estimacion a estimaciones) (estimacion b estimaciones))))))

; firma: ciudad ciudad (tabla-de ciudad numero) mapa -> (o-falso recorrido)
(define (ruta-mejor-primero origen destino estimaciones mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-estimacion estimaciones)
            mapa))
;;; predecir
(estimacion '(fagaras sibiu arad) linea-recta-a-bucharest) ; ⇒ 176
; La estimación mira solo el extremo, fagaras. Los 239 km que el camino ya recorrió desde arad no cuentan.
((por-estimacion linea-recta-a-bucharest) '((sibiu arad) (timisoara arad) (zerind arad)) '()) ; ⇒ ((sibiu arad) (timisoara arad) (zerind arad))
; Las tres extensiones de (arad). En línea recta, sibiu está a 253 km de bucharest, timisoara a 329 y zerind a 374: ya estaban en orden.
(ruta-mejor-primero 'arad 'bucharest linea-recta-a-bucharest rumania) ; ⇒ (arad sibiu fagaras bucharest)
; De arad sale sibiu (253). De las vecinas de sibiu, fagaras está a 176 en línea recta y rimnicu-vilcea a 193: sale fagaras, y de fagaras, bucharest. Es el ejemplo del libro.
(longitud-del-recorrido (ruta-mejor-primero 'arad 'bucharest linea-recta-a-bucharest rumania) rumania) ; ⇒ 450
; La ruta más corta mide 418 km y pasa por rimnicu-vilcea y pitesti. La búsqueda el mejor primero la deja de lado porque rimnicu-vilcea parece más lejos que fagaras, y parecer cerca no es estar cerca por carretera: de fagaras a bucharest hay 211 km.
(ruta-mejor-primero 'oradea 'bucharest linea-recta-a-bucharest rumania) ; ⇒ (oradea sibiu fagaras bucharest)
; El mismo tropiezo desde oradea: 461 km por fagaras, cuando por rimnicu-vilcea y pitesti son 429.
(ruta-mejor-primero 'lugoj 'bucharest linea-recta-a-bucharest rumania) ; ⇒ (lugoj mehadia drobeta craiova pitesti bucharest)
; mehadia (241) parece mejor que timisoara (329), y esta vez la estimación acierta: es la ruta más corta, de 504 km.
(length (orden-de-visita 'arad (por-estimacion linea-recta-a-bucharest) rumania)) ; ⇒ 20
; Con cualquier combinación, la búsqueda sin objetivo visita todas las ciudades alcanzables, una vez cada una. La combinación solo decide el orden.
(car (cdr (cdr (cdr (orden-de-visita 'arad (por-estimacion linea-recta-a-bucharest) rumania))))) ; ⇒ bucharest
; La cuarta ciudad visitada: arad, sibiu, fagaras y bucharest. Para llegar, la búsqueda el mejor primero visitó cuatro ciudades y no se desvió nunca; la anchura visita nueve antes de sacar bucharest de la agenda.
