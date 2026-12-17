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

; Del ejemplo 7-4-dos-busquedas, dada: extremo, la ciudad a la que llegó
; un camino parcial.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; A. extensiones-sin-ciclos: el camino parcial seguido un tramo más,
;    hacia cada vecina de su extremo que no está en el propio camino, en
;    el orden de la fila del mapa. Aquí no hay ciudades visitadas: cada
;    camino cuida solo de no repetir las suyas.
;    (extensiones-sin-ciclos '(sibiu arad) rumania-noroeste)
;    ; ⇒ ((oradea sibiu arad) (rimnicu-vilcea sibiu arad))
; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  ...)

; B. exploracion-con-limite: la búsqueda en profundidad que no sigue los
;    caminos de más de limite tramos. Devuelve un par: la ruta (o #f) y
;    la cantidad de caminos que sacó de la agenda. La agenda empieza con
;    el camino que solo tiene el origen. Cada paso saca el primero y lo
;    cuenta:
;    - si su extremo es el destino, es la ruta;
;    - si ya tiene limite tramos, lo descarta;
;    - si no, pone sus extensiones sin ciclos adelante de la agenda.
;    (exploracion-con-limite 'arad 'bucharest 3 rumania)
;    ; ⇒ ((arad sibiu fagaras bucharest) . 4)
;    (exploracion-con-limite 'arad 'bucharest 2 rumania) ; ⇒ (#f . 9)
; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (exploracion-con-limite origen destino limite mapa)
  ...)

; C. ruta-por-profundizacion: prueba con límite 0, después 1, después
;    2..., y da la primera ruta que encuentra. Ningún camino tiene más
;    tramos que las ciudades del mapa menos una: si con ese límite
;    tampoco hay ruta, #f.
;    (ruta-por-profundizacion 'rimnicu-vilcea 'bucharest rumania)
;    ; ⇒ (rimnicu-vilcea pitesti bucharest)
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-por-profundizacion origen destino mapa)
  ...)

; D. sacados-por-profundizacion: cuántos caminos sacó de la agenda cada
;    intento de la parte C, en orden: una lista con un número por límite
;    probado.
;    (sacados-por-profundizacion 'arad 'bucharest rumania) ; ⇒ (1 4 9 4)
; firma: ciudad ciudad mapa -> (lista-de numero)
(define (sacados-por-profundizacion origen destino mapa)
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

; Como extensiones, del ejemplo, pero el filtro mira el propio camino en
; lugar de las visitadas.
; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad camino)))
                (vecinas (extremo camino) mapa))))

; La profundidad del ejemplo, con tres cambios: no lleva visitadas,
; cuenta cada camino que saca, y antes de extender un camino pregunta si
; ya llegó al límite. La pregunta por el destino va primero: un camino
; con justo limite tramos que llega, sirve.
; firma: (lista-de ciudad) -> numero
(define (tramos camino)
  (- (length camino) 1))

; firma: agenda ciudad numero mapa numero -> (par-de (o-falso recorrido) numero)
(define (limitada-con-agenda agenda destino limite mapa sacados)
  (cond ((null? agenda) (cons #f sacados))
        ((eq? (extremo (car agenda)) destino)
         (cons (reverse (car agenda)) (+ sacados 1)))
        ((= (tramos (car agenda)) limite)
         (limitada-con-agenda (cdr agenda) destino limite mapa (+ sacados 1)))
        (else
         (limitada-con-agenda
          (append (extensiones-sin-ciclos (car agenda) mapa) (cdr agenda))
          destino
          limite
          mapa
          (+ sacados 1)))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (exploracion-con-limite origen destino limite mapa)
  (limitada-con-agenda (list (list origen)) destino limite mapa 0))

; El límite más grande que tiene sentido: un camino sin ciclos no puede
; tener más ciudades que el mapa.
; firma: mapa -> numero
(define (limite-mayor mapa)
  (- (length (ciudades mapa)) 1))

; firma: numero ciudad ciudad mapa -> (o-falso recorrido)
(define (profundizacion-desde limite origen destino mapa)
  (if (> limite (limite-mayor mapa))
      #f
      (or (car (exploracion-con-limite origen destino limite mapa))
          (profundizacion-desde (+ limite 1) origen destino mapa))))

; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-por-profundizacion origen destino mapa)
  (profundizacion-desde 0 origen destino mapa))

; La misma recursión, juntando la cuenta de cada intento. El que
; encuentra la ruta es el último de la lista.
; firma: numero ciudad ciudad mapa -> (lista-de numero)
(define (sacados-desde limite origen destino mapa)
  (if (> limite (limite-mayor mapa))
      '()
      (let ((intento (exploracion-con-limite origen destino limite mapa)))
        (if (car intento)
            (list (cdr intento))
            (cons (cdr intento)
                  (sacados-desde (+ limite 1) origen destino mapa))))))

; firma: ciudad ciudad mapa -> (lista-de numero)
(define (sacados-por-profundizacion origen destino mapa)
  (sacados-desde 0 origen destino mapa))
;;; alternativa todos-los-intentos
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

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad camino)))
                (vecinas (extremo camino) mapa))))

; firma: (lista-de ciudad) -> numero
(define (tramos camino)
  (- (length camino) 1))

; firma: agenda ciudad numero mapa numero -> (par-de (o-falso recorrido) numero)
(define (limitada-con-agenda agenda destino limite mapa sacados)
  (cond ((null? agenda) (cons #f sacados))
        ((eq? (extremo (car agenda)) destino)
         (cons (reverse (car agenda)) (+ sacados 1)))
        ((= (tramos (car agenda)) limite)
         (limitada-con-agenda (cdr agenda) destino limite mapa (+ sacados 1)))
        (else
         (limitada-con-agenda
          (append (extensiones-sin-ciclos (car agenda) mapa) (cdr agenda))
          destino
          limite
          mapa
          (+ sacados 1)))))

; firma: ciudad ciudad numero mapa -> (par-de (o-falso recorrido) numero)
(define (exploracion-con-limite origen destino limite mapa)
  (limitada-con-agenda (list (list origen)) destino limite mapa 0))

; firma: mapa -> numero
(define (limite-mayor mapa)
  (- (length (ciudades mapa)) 1))

; intentos: los resultados de exploracion-con-limite para cada límite,
; desde limite, hasta el primero que encuentra una ruta, que queda
; último. Cada resultado es un par (ruta . sacados).
; firma: numero ciudad ciudad mapa -> (lista-de (par-de (o-falso recorrido) numero))
(define (intentos limite origen destino mapa)
  (if (> limite (limite-mayor mapa))
      '()
      (let ((intento (exploracion-con-limite origen destino limite mapa)))
        (if (car intento)
            (list intento)
            (cons intento (intentos (+ limite 1) origen destino mapa))))))

; ultimo, del ejercicio 3-2-10.
; firma: (lista-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; La ruta es la del último intento, que es #f si ninguno la encontró.
; El límite 0 siempre se prueba: la lista de intentos nunca es vacía.
; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-por-profundizacion origen destino mapa)
  (car (ultimo (intentos 0 origen destino mapa))))

; firma: ciudad ciudad mapa -> (lista-de numero)
(define (sacados-por-profundizacion origen destino mapa)
  (map cdr (intentos 0 origen destino mapa)))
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
(define (prueba-vecinas ciudad mapa)
  (let ((fila (assq ciudad mapa)))
    (if fila (map car (cdr fila)) '())))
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
(probar "A: desde sibiu, sin volver a arad" (extensiones-sin-ciclos '(sibiu arad) rumania-noroeste) '((oradea sibiu arad) (rimnicu-vilcea sibiu arad)))
(probar "A: el camino de una ciudad" (extensiones-sin-ciclos '(arad) rumania-noroeste) '((sibiu arad) (timisoara arad) (zerind arad)))
(probar "A: un callejón sin salida" (extensiones-sin-ciclos '(timisoara arad) rumania-noroeste) '())
(probar "A: todas las vecinas ya están en el camino" (extensiones-sin-ciclos '(zerind oradea sibiu arad) rumania-noroeste) '())
(probar "A: no mira otras ciudades, solo las del camino" (extensiones-sin-ciclos '(oradea zerind) rumania-noroeste) '((sibiu oradea zerind)))
(probar "A: en el mapa entero" (extensiones-sin-ciclos '(pitesti craiova rimnicu-vilcea) rumania) '((bucharest pitesti craiova rimnicu-vilcea)))
(probar "A: la ciudad aislada" (extensiones-sin-ciclos '(giurgiu) rumania-este) '())
(probar "B: de arad a bucharest con límite 3" (exploracion-con-limite 'arad 'bucharest 3 rumania) (cons '(arad sibiu fagaras bucharest) 4))
(probar "B: con límite 2 no llega" (exploracion-con-limite 'arad 'bucharest 2 rumania) (cons #f 9))
(probar "B: con límite 0 saca un solo camino" (exploracion-con-limite 'arad 'bucharest 0 rumania) (cons #f 1))
(probar "B: con límite 1" (exploracion-con-limite 'arad 'bucharest 1 rumania) (cons #f 4))
(probar "B: con límite 0, de una ciudad a ella misma" (exploracion-con-limite 'arad 'arad 0 rumania) (cons '(arad) 1))
(probar "B: con un límite grande es la profundidad sin límite" (exploracion-con-limite 'arad 'bucharest 19 rumania) (cons '(arad sibiu fagaras bucharest) 4))
(probar "B: de rimnicu-vilcea a bucharest con límite 2" (exploracion-con-limite 'rimnicu-vilcea 'bucharest 2 rumania) (cons '(rimnicu-vilcea pitesti bucharest) 6))
(probar "B: de rimnicu-vilcea a bucharest con límite 1" (exploracion-con-limite 'rimnicu-vilcea 'bucharest 1 rumania) (cons #f 4))
(probar "B: de rimnicu-vilcea a bucharest con límite 3" (exploracion-con-limite 'rimnicu-vilcea 'bucharest 3 rumania) (cons '(rimnicu-vilcea craiova pitesti bucharest) 6))
(probar "B: de rimnicu-vilcea a bucharest con límite 19" (exploracion-con-limite 'rimnicu-vilcea 'bucharest 19 rumania) (cons '(rimnicu-vilcea craiova drobeta mehadia lugoj timisoara arad sibiu fagaras bucharest) 10))
(probar "B: un camino con justo el límite que llega, sirve" (exploracion-con-limite 'arad 'zerind 1 rumania-noroeste) (cons '(arad zerind) 4))
(probar "B: en el noroeste, con límite 3" (exploracion-con-limite 'timisoara 'oradea 3 rumania-noroeste) (cons '(timisoara arad sibiu oradea) 4))
(probar "B: en el noroeste, con límite 2" (exploracion-con-limite 'timisoara 'oradea 2 rumania-noroeste) (cons #f 4))
(probar "B: hacia una ciudad que no está" (exploracion-con-limite 'arad 'bucharest 5 rumania-noroeste) (cons #f 10))
(probar "B: en el este, con límite 5" (exploracion-con-limite 'neamt 'eforie 5 rumania-este) (cons '(neamt iasi vaslui urziceni hirsova eforie) 6))
(probar "B: en el este, con límite 4" (exploracion-con-limite 'neamt 'eforie 4 rumania-este) (cons #f 5))
(probar "B: desde la ciudad aislada" (exploracion-con-limite 'giurgiu 'eforie 6 rumania-este) (cons #f 1))
(probar "B: tras la lluvia, lo mismo que antes" (exploracion-con-limite 'arad 'bucharest 3 rumania-tras-la-lluvia) (cons '(arad sibiu fagaras bucharest) 4))
(probar "C: de arad a bucharest" (ruta-por-profundizacion 'arad 'bucharest rumania) '(arad sibiu fagaras bucharest))
(probar "D: de arad a bucharest" (sacados-por-profundizacion 'arad 'bucharest rumania) '(1 4 9 4))
(probar "C: de arad a bucharest, la menor cantidad de tramos" (length (ruta-por-profundizacion 'arad 'bucharest rumania)) (prueba-menor-largo (prueba-caminos 'arad 'bucharest rumania '())))
(probar "C: de rimnicu-vilcea a bucharest" (ruta-por-profundizacion 'rimnicu-vilcea 'bucharest rumania) '(rimnicu-vilcea pitesti bucharest))
(probar "D: de rimnicu-vilcea a bucharest" (sacados-por-profundizacion 'rimnicu-vilcea 'bucharest rumania) '(1 4 6))
(probar "C: de rimnicu-vilcea a bucharest, la menor cantidad de tramos" (length (ruta-por-profundizacion 'rimnicu-vilcea 'bucharest rumania)) (prueba-menor-largo (prueba-caminos 'rimnicu-vilcea 'bucharest rumania '())))
(probar "C: de oradea a giurgiu" (ruta-por-profundizacion 'oradea 'giurgiu rumania) '(oradea sibiu fagaras bucharest giurgiu))
(probar "D: de oradea a giurgiu" (sacados-por-profundizacion 'oradea 'giurgiu rumania) '(1 3 7 14 9))
(probar "C: de oradea a giurgiu, la menor cantidad de tramos" (length (ruta-por-profundizacion 'oradea 'giurgiu rumania)) (prueba-menor-largo (prueba-caminos 'oradea 'giurgiu rumania '())))
(probar "C: de arad a arad" (ruta-por-profundizacion 'arad 'arad rumania) '(arad))
(probar "D: de arad a arad" (sacados-por-profundizacion 'arad 'arad rumania) '(1))
(probar "C: de arad a arad, la menor cantidad de tramos" (length (ruta-por-profundizacion 'arad 'arad rumania)) (prueba-menor-largo (prueba-caminos 'arad 'arad rumania '())))
(probar "C: de craiova a fagaras" (ruta-por-profundizacion 'craiova 'fagaras rumania) '(craiova pitesti bucharest fagaras))
(probar "D: de craiova a fagaras" (sacados-por-profundizacion 'craiova 'fagaras rumania) '(1 4 9 7))
(probar "C: de craiova a fagaras, la menor cantidad de tramos" (length (ruta-por-profundizacion 'craiova 'fagaras rumania)) (prueba-menor-largo (prueba-caminos 'craiova 'fagaras rumania '())))
(probar "C: de arad a zerind" (ruta-por-profundizacion 'arad 'zerind rumania-noroeste) '(arad zerind))
(probar "D: de arad a zerind" (sacados-por-profundizacion 'arad 'zerind rumania-noroeste) '(1 4))
(probar "C: de arad a zerind, la menor cantidad de tramos" (length (ruta-por-profundizacion 'arad 'zerind rumania-noroeste)) (prueba-menor-largo (prueba-caminos 'arad 'zerind rumania-noroeste '())))
(probar "C: de timisoara a oradea" (ruta-por-profundizacion 'timisoara 'oradea rumania-noroeste) '(timisoara arad sibiu oradea))
(probar "D: de timisoara a oradea" (sacados-por-profundizacion 'timisoara 'oradea rumania-noroeste) '(1 2 4 4))
(probar "C: de timisoara a oradea, la menor cantidad de tramos" (length (ruta-por-profundizacion 'timisoara 'oradea rumania-noroeste)) (prueba-menor-largo (prueba-caminos 'timisoara 'oradea rumania-noroeste '())))
(probar "C: de arad a bucharest" (ruta-por-profundizacion 'arad 'bucharest rumania-noroeste) #f)
(probar "D: de arad a bucharest" (sacados-por-profundizacion 'arad 'bucharest rumania-noroeste) '(1 4 7 9 10 10))
(probar "C: de neamt a eforie" (ruta-por-profundizacion 'neamt 'eforie rumania-este) '(neamt iasi vaslui urziceni hirsova eforie))
(probar "D: de neamt a eforie" (sacados-por-profundizacion 'neamt 'eforie rumania-este) '(1 2 3 4 5 6))
(probar "C: de neamt a eforie, la menor cantidad de tramos" (length (ruta-por-profundizacion 'neamt 'eforie rumania-este)) (prueba-menor-largo (prueba-caminos 'neamt 'eforie rumania-este '())))
(probar "C: de giurgiu a eforie" (ruta-por-profundizacion 'giurgiu 'eforie rumania-este) #f)
(probar "D: de giurgiu a eforie" (sacados-por-profundizacion 'giurgiu 'eforie rumania-este) '(1 1 1 1 1 1 1))
(probar "C: de eforie a giurgiu" (ruta-por-profundizacion 'eforie 'giurgiu rumania-este) #f)
(probar "D: de eforie a giurgiu" (sacados-por-profundizacion 'eforie 'giurgiu rumania-este) '(1 2 3 4 5 6 6))
(probar "C: de lugoj a sibiu" (ruta-por-profundizacion 'lugoj 'sibiu rumania-tras-la-lluvia) '(lugoj timisoara arad sibiu))
(probar "D: de lugoj a sibiu" (sacados-por-profundizacion 'lugoj 'sibiu rumania-tras-la-lluvia) '(1 3 5 7))
(probar "C: de lugoj a sibiu, la menor cantidad de tramos" (length (ruta-por-profundizacion 'lugoj 'sibiu rumania-tras-la-lluvia)) (prueba-menor-largo (prueba-caminos 'lugoj 'sibiu rumania-tras-la-lluvia '())))
