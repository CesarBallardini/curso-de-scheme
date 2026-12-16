; fuentes: —
;;; propuesto
; La vuelta del ejemplo 7-1-de-carreteras-a-mapa: del mapa al registro de
; carreteras, cada carretera una sola vez.
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa) y el constructor
; de la carretera (ejemplo 7-1-de-carreteras-a-mapa), dados.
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

; firma: ciudad ciudad numero numero -> carretera
(define (crea-carretera desde hasta km tierra)
  (list desde hasta km tierra))

; filtrar, de la sección 5.4 (dada).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; carreteras-del-mapa: la lista de las carreteras del mapa, cada una una sola
; vez, como (desde hasta km tierra). desde es la ciudad cuya fila
; aparece antes en la tabla. Las carreteras pueden ir en cualquier orden.
;   (carreteras-del-mapa '((arad (zerind 75 0)) (zerind (arad 75 0))))
;   ; ⇒ ((arad zerind 75 0))
; firma: mapa -> (lista-de carretera)
(define (carreteras-del-mapa mapa)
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

; firma: ciudad ciudad numero numero -> carretera
(define (crea-carretera desde hasta km tierra)
  (list desde hasta km tierra))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; carreteras-de-ciudades: las carreteras de las ciudades cs, sin las que van
; a una ciudad de vistas, cuyas filas ya se recorrieron.
; firma: (lista-de ciudad) (lista-de ciudad) mapa -> (lista-de carretera)
(define (carreteras-de-ciudades cs vistas mapa)
  (if (null? cs)
      '()
      (append (map (lambda (t)
                     (crea-carretera (car cs) (tramo-destino t) (tramo-km t) (tramo-tierra t)))
                   (filtrar (lambda (t) (not (memq (tramo-destino t) vistas)))
                            (tramos-desde (car cs) mapa)))
              (carreteras-de-ciudades (cdr cs) (cons (car cs) vistas) mapa))))

; firma: mapa -> (lista-de carretera)
(define (carreteras-del-mapa mapa)
  (carreteras-de-ciudades (ciudades mapa) '() mapa))
;;; alternativa ciudades-siguientes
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

; firma: ciudad ciudad numero numero -> carretera
(define (crea-carretera desde hasta km tierra)
  (list desde hasta km tierra))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Sin acumulador: un tramo de c a d queda si d está entre las ciudades
; que siguen a c en la tabla. (memq c cs) es la cola de cs que empieza
; en c; su cdr, las que vienen después.
; firma: ciudad ciudad mapa -> booleano
(define (despues? c d mapa)
  (if (memq d (cdr (memq c (ciudades mapa)))) #t #f))

; firma: ciudad mapa -> (lista-de carretera)
(define (carreteras-que-salen c mapa)
  (map (lambda (t) (crea-carretera c (tramo-destino t) (tramo-km t) (tramo-tierra t)))
       (filtrar (lambda (t) (despues? c (tramo-destino t) mapa))
                (tramos-desde c mapa))))

; firma: mapa -> (lista-de carretera)
(define (carreteras-del-mapa mapa)
  (apply append (map (lambda (c) (carreteras-que-salen c mapa))
                     (ciudades mapa))))
;;; alternativa sin-orden-superior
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

; firma: ciudad ciudad numero numero -> carretera
(define (crea-carretera desde hasta km tierra)
  (list desde hasta km tierra))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Dos recursiones: una por las ciudades, con las vistas, y otra por los
; tramos de una ciudad.
; firma: ciudad (lista-de tramo) (lista-de ciudad) (lista-de carretera) -> (lista-de carretera)
(define (carreteras-de-tramos c tramos vistas resto)
  (cond ((null? tramos) resto)
        ((memq (tramo-destino (car tramos)) vistas)
         (carreteras-de-tramos c (cdr tramos) vistas resto))
        (else (cons (crea-carretera c (tramo-destino (car tramos))
                                 (tramo-km (car tramos)) (tramo-tierra (car tramos)))
                    (carreteras-de-tramos c (cdr tramos) vistas resto)))))

; firma: (lista-de ciudad) (lista-de ciudad) mapa -> (lista-de carretera)
(define (carreteras-de-ciudades cs vistas mapa)
  (if (null? cs)
      '()
      (carreteras-de-tramos (car cs) (tramos-desde (car cs) mapa) vistas
                         (carreteras-de-ciudades (cdr cs) (cons (car cs) vistas) mapa))))

; firma: mapa -> (lista-de carretera)
(define (carreteras-del-mapa mapa)
  (carreteras-de-ciudades (ciudades mapa) '() mapa))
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
(define (prueba-con-tramo c t m)
  (cond ((null? m) (list (list c t)))
        ((eq? (car (car m)) c) (cons (cons c (cons t (cdr (car m)))) (cdr m)))
        (else (cons (car m) (prueba-con-tramo c t (cdr m))))))
(define (prueba-mapa-de-carreteras cs)
  (if (null? cs)
      '()
      (let ((c (car cs)))
        (prueba-con-tramo (cadr c) (list (car c) (caddr c) (cadddr c))
                          (prueba-con-tramo (car c) (list (cadr c) (caddr c) (cadddr c))
                                            (prueba-mapa-de-carreteras (cdr cs)))))))
(define (prueba-filas-iguales? cs m1 m2)
  (or (null? cs)
      (and (prueba-mismos? (cdr (assq (car cs) m1)) (cdr (assq (car cs) m2)))
           (prueba-filas-iguales? (cdr cs) m1 m2))))
(define (prueba-misma-funcion? m1 m2)
  (and (prueba-mismos? (map car m1) (map car m2))
       (prueba-filas-iguales? (map car m1) m1 m2)))
(define construido
  '((rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (oradea (sibiu 151 10) (zerind 71 15))
    (zerind (arad 75 0) (oradea 71 15))
    (arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (timisoara (arad 118 0))))
(probar "una sola carretera" (carreteras-del-mapa '((arad (zerind 75 0)) (zerind (arad 75 0)))) '((arad zerind 75 0)))
(probar "el mapa vacío" (carreteras-del-mapa '()) '())
(probar "una ciudad sin tramos" (carreteras-del-mapa '((giurgiu))) '())
(probar "el noroeste, como conjunto" (prueba-mismos? (carreteras-del-mapa rumania-noroeste) '((arad sibiu 140 50) (arad timisoara 118 0) (arad zerind 75 0) (oradea sibiu 151 10) (oradea zerind 71 15) (rimnicu-vilcea sibiu 80 30))) #t)
(probar "el mapa entero, como conjunto" (prueba-mismos? (carreteras-del-mapa rumania) '((arad sibiu 140 50) (arad timisoara 118 0) (arad zerind 75 0) (bucharest fagaras 211 25) (bucharest giurgiu 90 20) (bucharest pitesti 101 0) (bucharest urziceni 85 0) (craiova drobeta 120 0) (craiova pitesti 138 10) (craiova rimnicu-vilcea 146 40) (drobeta mehadia 75 15) (eforie hirsova 86 30) (fagaras sibiu 99 0) (hirsova urziceni 98 0) (iasi neamt 87 40) (iasi vaslui 92 0) (lugoj mehadia 70 0) (lugoj timisoara 111 0) (oradea sibiu 151 10) (oradea zerind 71 15) (pitesti rimnicu-vilcea 97 20) (rimnicu-vilcea sibiu 80 30) (urziceni vaslui 142 25))) #t)
(probar "el este, como conjunto" (prueba-mismos? (carreteras-del-mapa rumania-este) '((eforie hirsova 86 30) (hirsova urziceni 98 0) (iasi neamt 87 40) (iasi vaslui 92 0) (urziceni vaslui 142 25))) #t)
(probar "tras la lluvia, como conjunto" (prueba-mismos? (carreteras-del-mapa rumania-tras-la-lluvia) '((arad sibiu 140 0) (arad timisoara 118 40) (arad zerind 75 30) (bucharest fagaras 211 0) (bucharest giurgiu 90 0) (bucharest pitesti 101 35) (bucharest urziceni 85 10) (craiova drobeta 120 50) (craiova pitesti 138 0) (craiova rimnicu-vilcea 146 0) (drobeta mehadia 75 0) (eforie hirsova 86 0) (fagaras sibiu 99 45) (hirsova urziceni 98 20) (iasi neamt 87 0) (iasi vaslui 92 30) (lugoj mehadia 70 70) (lugoj timisoara 111 25) (oradea sibiu 151 60) (oradea zerind 71 0) (pitesti rimnicu-vilcea 97 0) (rimnicu-vilcea sibiu 80 15) (urziceni vaslui 142 0))) #t)
(probar "23 carreteras en el mapa entero" (length (carreteras-del-mapa rumania)) 23)
(probar "desde es la ciudad que aparece antes"
        (prueba-mismos? (carreteras-del-mapa construido)
                        '((rimnicu-vilcea sibiu 80 30) (sibiu arad 140 50) (sibiu oradea 151 10)
                          (oradea zerind 71 15) (zerind arad 75 0) (arad timisoara 118 0)))
        #t)
(probar "ida y vuelta en el noroeste" (prueba-misma-funcion? (prueba-mapa-de-carreteras (carreteras-del-mapa rumania-noroeste)) rumania-noroeste) #t)
(probar "ida y vuelta en el mapa entero" (prueba-misma-funcion? (prueba-mapa-de-carreteras (carreteras-del-mapa rumania)) rumania) #t)
(probar "ida y vuelta tras la lluvia" (prueba-misma-funcion? (prueba-mapa-de-carreteras (carreteras-del-mapa rumania-tras-la-lluvia)) rumania-tras-la-lluvia) #t)
