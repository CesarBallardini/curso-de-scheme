; fuentes: P3-2a, P3-2b, P3-2c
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
; 7-1-mapa).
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

; filtrar, de la sección 5.4 (dada).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejemplo 7-4-dos-busquedas, dadas: extremo, la ciudad a la que llegó
; un camino parcial, y extensiones, el camino parcial seguido un tramo
; más hacia cada vecina de su extremo que no está entre las visitadas.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; A. Las dos combinaciones. Una combinación recibe los caminos nuevos y
;    la agenda que quedaba, y devuelve la agenda que sigue. en-profundidad
;    pone los nuevos adelante; en-anchura, atrás.
;    (en-profundidad '((b a) (c a)) '((d a))) ; ⇒ ((b a) (c a) (d a))
;    (en-anchura '((b a) (c a)) '((d a)))     ; ⇒ ((d a) (b a) (c a))
; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  ...)

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  ...)

; B. busqueda: la ruta desde inicio hasta la primera ciudad que cumple el
;    objetivo, o #f si la agenda se vacía antes. La agenda empieza con un
;    solo camino parcial, el que tiene nada más que inicio, y no hay
;    ciudades visitadas. Cada paso saca el primer camino de la agenda:
;    - si su extremo ya está entre las visitadas, lo descarta;
;    - si su extremo cumple el objetivo, la respuesta es ese camino, del
;      inicio al extremo;
;    - si no, la agenda que sigue es la combinación de sus extensiones
;      con el resto de la agenda, y el extremo pasa a estar visitado.
;    (busqueda 'arad (lambda (ciudad) (eq? ciudad 'zerind)) en-profundidad rumania-noroeste)
;    ; ⇒ (arad sibiu oradea zerind)
;    (busqueda 'arad (lambda (ciudad) (eq? ciudad 'zerind)) en-anchura rumania-noroeste)
;    ; ⇒ (arad zerind)
; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  ...)

; C. orden-de-visita: las ciudades en el orden en que las visita la
;    búsqueda cuando ninguna cumple el objetivo: todas las que se
;    alcanzan desde inicio, cada una una sola vez.
;    (orden-de-visita 'arad en-anchura rumania-noroeste)
;    ; ⇒ (arad sibiu timisoara zerind oradea rimnicu-vilcea)
; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; La línea que cambiaba entre las dos búsquedas del ejemplo, con nombre.
; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

; La función del ejemplo, con dos cambios: pregunta por el objetivo con
; el predicado que recibe, y arma la agenda con la combinación que
; recibe.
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

; El mismo recorrido de la agenda, sin objetivo: sigue hasta vaciarla, y
; entonces las visitadas, dadas vuelta, son la respuesta.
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
;;; alternativa una-sola-exploracion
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; exploracion: los caminos parciales que la búsqueda visita, en orden,
; hasta el primero cuyo extremo cumple el objetivo, que queda último. Si
; ninguno lo cumple, son todos los visitados.
; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> agenda
(define (exploracion agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) '())
        ((memq (extremo (car agenda)) visitadas)
         (exploracion (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (list (car agenda)))
        (else
         (cons (car agenda)
               (exploracion
                (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
                objetivo?
                combinacion
                mapa
                (cons (extremo (car agenda)) visitadas))))))

; ultimo, del ejercicio 3-2-10.
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; La exploración nunca es vacía: el inicio siempre se visita. El último
; camino visitado es la respuesta si cumple el objetivo; si no, la agenda
; se vació.
; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  (let ((final (ultimo (exploracion (list (list inicio)) objetivo? combinacion mapa '()))))
    (if (objetivo? (extremo final))
        (reverse final)
        #f)))

; Con un objetivo que nunca se cumple, los extremos de la exploración son
; el orden de visita.
; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (map extremo
       (exploracion (list (list inicio))
                    (lambda (ciudad) #f)
                    combinacion
                    mapa
                    '())))
;;; alternativa sin-filtrar-al-extender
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

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; todas-las-extensiones: el camino seguido hacia todas las vecinas de su
; extremo, también las ya visitadas. Los caminos de más salen de la
; agenda más tarde, y la primera pregunta del cond los descarta.
; firma: (lista-de ciudad) mapa -> agenda
(define (todas-las-extensiones camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (vecinas (extremo camino) mapa)))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> (o-falso recorrido)
(define (busqueda-con-agenda agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (busqueda-con-agenda (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (todas-las-extensiones (car agenda) mapa) (cdr agenda))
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
          (combinacion (todas-las-extensiones (car agenda) mapa) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))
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
(define (prueba-sin-repetidas? l)
  (or (null? l)
      (and (not (memq (car l) (cdr l))) (prueba-sin-repetidas? (cdr l)))))
(define (prueba-vecinas ciudad mapa)
  (let ((fila (assq ciudad mapa)))
    (if fila (map car (cdr fila)) '())))
; Todos los caminos sin ciclos, como en 7-3-caminos.
(define (prueba-caminos ciudad destino mapa recorrido)
  (cond ((memq ciudad recorrido) '())
        ((eq? ciudad destino) (list (reverse (cons ciudad recorrido))))
        (else (prueba-caminos-lista (prueba-vecinas ciudad mapa) destino mapa (cons ciudad recorrido)))))
(define (prueba-caminos-lista cs destino mapa recorrido)
  (if (null? cs)
      '()
      (append (prueba-caminos (car cs) destino mapa recorrido)
              (prueba-caminos-lista (cdr cs) destino mapa recorrido))))
(define (prueba-menor-largo caminos)
  (if (null? (cdr caminos))
      (length (car caminos))
      (min (length (car caminos)) (prueba-menor-largo (cdr caminos)))))
; Los kilómetros de un camino parcial (da lo mismo al revés: el mapa es
; no dirigido).
(define (prueba-km camino mapa)
  (if (null? (cdr camino))
      0
      (+ (cadr (assq (cadr camino) (cdr (assq (car camino) mapa))))
         (prueba-km (cdr camino) mapa))))
; La combinación de la sección 7.5, adelantada: la agenda ordenada por
; kilómetros.
(define (prueba-por-km mapa)
  (lambda (nuevos agenda)
    (sort (append agenda nuevos)
          (lambda (a b) (< (prueba-km a mapa) (prueba-km b mapa))))))
(probar "A: en-profundidad es un procedimiento" (procedure? en-profundidad) #t)
(probar "A: en-anchura es un procedimiento" (procedure? en-anchura) #t)
(probar "A: en-profundidad pone los nuevos adelante" (en-profundidad '((b a) (c a)) '((d a) (e a))) '((b a) (c a) (d a) (e a)))
(probar "A: en-anchura pone los nuevos atrás" (en-anchura '((b a) (c a)) '((d a) (e a))) '((d a) (e a) (b a) (c a)))
(probar "A: en-profundidad sin nuevos" (en-profundidad '() '((d a))) '((d a)))
(probar "A: en-anchura sin nuevos" (en-anchura '() '((d a))) '((d a)))
(probar "A: en-profundidad con la agenda vacía" (en-profundidad '((b a)) '()) '((b a)))
(probar "A: en-anchura con la agenda vacía" (en-anchura '((b a)) '()) '((b a)))
(probar "B: en profundidad, de arad a zerind" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'zerind)) en-profundidad rumania-noroeste) '(arad sibiu oradea zerind))
(probar "B: en anchura, de arad a zerind" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'zerind)) en-anchura rumania-noroeste) '(arad zerind))
(probar "B: en profundidad, de timisoara a zerind" (busqueda 'timisoara (lambda (ciudad) (eq? ciudad 'zerind)) en-profundidad rumania-noroeste) '(timisoara arad sibiu oradea zerind))
(probar "B: en anchura, de timisoara a zerind" (busqueda 'timisoara (lambda (ciudad) (eq? ciudad 'zerind)) en-anchura rumania-noroeste) '(timisoara arad zerind))
(probar "B: en profundidad, de zerind a rimnicu-vilcea" (busqueda 'zerind (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea)) en-profundidad rumania-noroeste) '(zerind arad sibiu rimnicu-vilcea))
(probar "B: en anchura, de zerind a rimnicu-vilcea" (busqueda 'zerind (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea)) en-anchura rumania-noroeste) '(zerind arad sibiu rimnicu-vilcea))
(probar "B: de una ciudad a ella misma" (busqueda 'sibiu (lambda (ciudad) (eq? ciudad 'sibiu)) en-profundidad rumania-noroeste) '(sibiu))
(probar "B: de una ciudad a ella misma, en anchura" (busqueda 'sibiu (lambda (ciudad) (eq? ciudad 'sibiu)) en-anchura rumania-noroeste) '(sibiu))
(probar "B: un objetivo que no está en el mapa, en profundidad" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-profundidad rumania-noroeste) #f)
(probar "B: un objetivo que no está en el mapa, en anchura" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania-noroeste) #f)
(probar "B: en profundidad, de arad a bucharest" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-profundidad rumania) '(arad sibiu fagaras bucharest))
(probar "B: en anchura, de arad a bucharest" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania) '(arad sibiu fagaras bucharest))
(probar "B: en profundidad, de rimnicu-vilcea a bucharest" (busqueda 'rimnicu-vilcea (lambda (ciudad) (eq? ciudad 'bucharest)) en-profundidad rumania) '(rimnicu-vilcea craiova drobeta mehadia lugoj timisoara arad sibiu fagaras bucharest))
(probar "B: en anchura, de rimnicu-vilcea a bucharest" (busqueda 'rimnicu-vilcea (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania) '(rimnicu-vilcea pitesti bucharest))
(probar "B: en profundidad, de oradea a giurgiu" (busqueda 'oradea (lambda (ciudad) (eq? ciudad 'giurgiu)) en-profundidad rumania) '(oradea sibiu arad timisoara lugoj mehadia drobeta craiova pitesti bucharest giurgiu))
(probar "B: en anchura, de oradea a giurgiu" (busqueda 'oradea (lambda (ciudad) (eq? ciudad 'giurgiu)) en-anchura rumania) '(oradea sibiu fagaras bucharest giurgiu))
(probar "B: en anchura, de neamt a mehadia" (busqueda 'neamt (lambda (ciudad) (eq? ciudad 'mehadia)) en-anchura rumania) '(neamt iasi vaslui urziceni bucharest pitesti craiova drobeta mehadia))
(probar "B: en profundidad, de eforie a timisoara" (busqueda 'eforie (lambda (ciudad) (eq? ciudad 'timisoara)) en-profundidad rumania) '(eforie hirsova urziceni bucharest fagaras sibiu arad timisoara))
(probar "B: en el este, de neamt a eforie" (busqueda 'neamt (lambda (ciudad) (eq? ciudad 'eforie)) en-profundidad rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "B: en el este, en anchura" (busqueda 'iasi (lambda (ciudad) (eq? ciudad 'hirsova)) en-anchura rumania-este) '(iasi vaslui urziceni hirsova))
(probar "B: desde la ciudad aislada no se llega" (busqueda 'giurgiu (lambda (ciudad) (eq? ciudad 'eforie)) en-profundidad rumania-este) #f)
(probar "B: hasta la ciudad aislada no se llega" (busqueda 'eforie (lambda (ciudad) (eq? ciudad 'giurgiu)) en-anchura rumania-este) #f)
(probar "B: la ciudad aislada llega a sí misma" (busqueda 'giurgiu (lambda (ciudad) (eq? ciudad 'giurgiu)) en-anchura rumania-este) '(giurgiu))
(probar "B: tras la lluvia, las rutas no cambian" (busqueda 'pitesti (lambda (ciudad) (eq? ciudad 'zerind)) en-profundidad rumania-tras-la-lluvia) '(pitesti bucharest fagaras sibiu arad zerind))
(probar "B: el objetivo es un predicado: la primera de dos ciudades, en anchura" (busqueda 'rimnicu-vilcea (lambda (ciudad) (if (memq ciudad '(oradea timisoara)) #t #f)) en-anchura rumania) '(rimnicu-vilcea sibiu oradea))
(probar "B: el objetivo es un predicado: la primera de dos ciudades, en profundidad" (busqueda 'rimnicu-vilcea (lambda (ciudad) (if (memq ciudad '(oradea timisoara)) #t #f)) en-profundidad rumania) '(rimnicu-vilcea craiova drobeta mehadia lugoj timisoara))
(probar "B: un objetivo que nada cumple" (busqueda 'arad (lambda (ciudad) #f) en-anchura rumania) #f)
(probar "B: un objetivo que todo cumple" (busqueda 'arad (lambda (ciudad) #t) en-profundidad rumania) '(arad))
(probar "B: otra combinación, sin tocar busqueda: las vecinas al revés" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) (lambda (nuevos agenda) (append (reverse nuevos) agenda)) rumania) '(arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))
(probar "B: otra combinación: la agenda ordenada por kilómetros da la ruta de 418 km" (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) (prueba-por-km rumania) rumania) '(arad sibiu rimnicu-vilcea pitesti bucharest))
(probar "B: la agenda ordenada por kilómetros, de oradea a giurgiu" (busqueda 'oradea (lambda (ciudad) (eq? ciudad 'giurgiu)) (prueba-por-km rumania) rumania) '(oradea sibiu rimnicu-vilcea pitesti bucharest giurgiu))
(probar "C: en profundidad desde arad, en el noroeste" (orden-de-visita 'arad en-profundidad rumania-noroeste) '(arad sibiu oradea zerind rimnicu-vilcea timisoara))
(probar "C: en anchura desde arad, en el noroeste" (orden-de-visita 'arad en-anchura rumania-noroeste) '(arad sibiu timisoara zerind oradea rimnicu-vilcea))
(probar "C: en profundidad desde rimnicu-vilcea" (orden-de-visita 'rimnicu-vilcea en-profundidad rumania-noroeste) '(rimnicu-vilcea sibiu arad timisoara zerind oradea))
(probar "C: en anchura desde oradea" (orden-de-visita 'oradea en-anchura rumania-noroeste) '(oradea sibiu zerind arad rimnicu-vilcea timisoara))
(probar "C: en profundidad desde arad, en el mapa entero" (orden-de-visita 'arad en-profundidad rumania) '(arad sibiu fagaras bucharest giurgiu pitesti craiova drobeta mehadia lugoj timisoara rimnicu-vilcea urziceni hirsova eforie vaslui iasi neamt oradea zerind))
(probar "C: en anchura desde arad, en el mapa entero" (orden-de-visita 'arad en-anchura rumania) '(arad sibiu timisoara zerind fagaras oradea rimnicu-vilcea lugoj bucharest craiova pitesti mehadia giurgiu urziceni drobeta hirsova vaslui eforie iasi neamt))
(probar "C: en profundidad desde bucharest" (orden-de-visita 'bucharest en-profundidad rumania) '(bucharest fagaras sibiu arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea zerind oradea giurgiu urziceni hirsova eforie vaslui iasi neamt))
(probar "C: en anchura desde bucharest" (orden-de-visita 'bucharest en-anchura rumania) '(bucharest fagaras giurgiu pitesti urziceni sibiu craiova rimnicu-vilcea hirsova vaslui arad oradea drobeta eforie iasi timisoara zerind mehadia neamt lugoj))
(probar "C: en el este, desde iasi" (orden-de-visita 'iasi en-anchura rumania-este) '(iasi neamt vaslui urziceni hirsova eforie))
(probar "C: en el este, desde urziceni, en profundidad" (orden-de-visita 'urziceni en-profundidad rumania-este) '(urziceni hirsova eforie vaslui iasi neamt))
(probar "C: en el este, desde urziceni, en anchura" (orden-de-visita 'urziceni en-anchura rumania-este) '(urziceni hirsova vaslui eforie iasi neamt))
(probar "C: la ciudad aislada solo se visita a sí misma" (orden-de-visita 'giurgiu en-profundidad rumania-este) '(giurgiu))
(probar "C: tras la lluvia, en anchura desde neamt" (orden-de-visita 'neamt en-anchura rumania-tras-la-lluvia) '(neamt iasi vaslui urziceni bucharest hirsova fagaras giurgiu pitesti eforie sibiu craiova rimnicu-vilcea arad oradea drobeta timisoara zerind mehadia lugoj))
(probar "C: con las vecinas al revés" (orden-de-visita 'arad (lambda (nuevos agenda) (append (reverse nuevos) agenda)) rumania) '(arad zerind oradea sibiu rimnicu-vilcea pitesti craiova drobeta mehadia lugoj timisoara bucharest urziceni vaslui iasi neamt hirsova eforie giurgiu fagaras))
(probar "C: desde arad, en-profundidad visita las veinte ciudades" (length (orden-de-visita 'arad en-profundidad rumania)) 20)
(probar "C: desde arad, en-profundidad no repite ninguna" (prueba-sin-repetidas? (orden-de-visita 'arad en-profundidad rumania)) #t)
(probar "C: desde arad, en-anchura visita las veinte ciudades" (length (orden-de-visita 'arad en-anchura rumania)) 20)
(probar "C: desde arad, en-anchura no repite ninguna" (prueba-sin-repetidas? (orden-de-visita 'arad en-anchura rumania)) #t)
(probar "C: desde craiova, en-profundidad visita las veinte ciudades" (length (orden-de-visita 'craiova en-profundidad rumania)) 20)
(probar "C: desde craiova, en-profundidad no repite ninguna" (prueba-sin-repetidas? (orden-de-visita 'craiova en-profundidad rumania)) #t)
(probar "C: desde craiova, en-anchura visita las veinte ciudades" (length (orden-de-visita 'craiova en-anchura rumania)) 20)
(probar "C: desde craiova, en-anchura no repite ninguna" (prueba-sin-repetidas? (orden-de-visita 'craiova en-anchura rumania)) #t)
(probar "C: desde eforie, en-profundidad visita las veinte ciudades" (length (orden-de-visita 'eforie en-profundidad rumania)) 20)
(probar "C: desde eforie, en-profundidad no repite ninguna" (prueba-sin-repetidas? (orden-de-visita 'eforie en-profundidad rumania)) #t)
(probar "C: desde eforie, en-anchura visita las veinte ciudades" (length (orden-de-visita 'eforie en-anchura rumania)) 20)
(probar "C: desde eforie, en-anchura no repite ninguna" (prueba-sin-repetidas? (orden-de-visita 'eforie en-anchura rumania)) #t)
(probar "la anchura da la menor cantidad de tramos, de arad a bucharest" (length (busqueda 'arad (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania)) (prueba-menor-largo (prueba-caminos 'arad 'bucharest rumania '())))
(probar "la anchura da la menor cantidad de tramos, de rimnicu-vilcea a bucharest" (length (busqueda 'rimnicu-vilcea (lambda (ciudad) (eq? ciudad 'bucharest)) en-anchura rumania)) (prueba-menor-largo (prueba-caminos 'rimnicu-vilcea 'bucharest rumania '())))
(probar "la anchura da la menor cantidad de tramos, de oradea a giurgiu" (length (busqueda 'oradea (lambda (ciudad) (eq? ciudad 'giurgiu)) en-anchura rumania)) (prueba-menor-largo (prueba-caminos 'oradea 'giurgiu rumania '())))
(probar "la anchura da la menor cantidad de tramos, de timisoara a pitesti" (length (busqueda 'timisoara (lambda (ciudad) (eq? ciudad 'pitesti)) en-anchura rumania)) (prueba-menor-largo (prueba-caminos 'timisoara 'pitesti rumania '())))
(probar "la anchura da la menor cantidad de tramos, de craiova a fagaras" (length (busqueda 'craiova (lambda (ciudad) (eq? ciudad 'fagaras)) en-anchura rumania)) (prueba-menor-largo (prueba-caminos 'craiova 'fagaras rumania '())))
(probar "la anchura da la menor cantidad de tramos, de zerind a rimnicu-vilcea" (length (busqueda 'zerind (lambda (ciudad) (eq? ciudad 'rimnicu-vilcea)) en-anchura rumania-noroeste)) (prueba-menor-largo (prueba-caminos 'zerind 'rimnicu-vilcea rumania-noroeste '())))
(probar "la anchura da la menor cantidad de tramos, de lugoj a sibiu" (length (busqueda 'lugoj (lambda (ciudad) (eq? ciudad 'sibiu)) en-anchura rumania-tras-la-lluvia)) (prueba-menor-largo (prueba-caminos 'lugoj 'sibiu rumania-tras-la-lluvia '())))
