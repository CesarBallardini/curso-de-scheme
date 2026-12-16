; fuentes: —
;;; propuesto
; Abrir y cortar carreteras: cada función devuelve un mapa nuevo, y el que
; recibe sigue igual.
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa, dadas).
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

; sobrescrita, de la sección 3.9, y con-tramo, del ejemplo
; 7-1-de-carreteras-a-mapa (dadas): con-tramo pone un tramo adelante en la
; fila de la ciudad, y crea la fila al final si falta.
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

; filtrar, de la sección 5.4, y tramo-entre, del ejercicio 7-1-01 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; A. mapa-con-carretera: el mapa con una carretera nueva entre a y b, en las dos
;    filas; si a o b no tienen fila, se agrega. Se supone que todavía no
;    hay una carretera entre a y b.
;    (tramo-entre 'oradea 'arad
;                 (mapa-con-carretera 'arad 'oradea 130 0 rumania-noroeste))
;    ; ⇒ (arad 130 0)
; firma: ciudad ciudad numero numero mapa -> mapa
(define (mapa-con-carretera a b km tierra mapa)
  ...)

; B. mapa-sin-carretera: el mapa sin la carretera entre a y b, en las dos filas.
;    Las ciudades se quedan, aunque queden sin tramos, y los otros tramos
;    no cambian de orden. Si no hay carretera, el mismo mapa.
;    (vecinas 'arad (mapa-sin-carretera 'arad 'sibiu rumania-noroeste))
;    ; ⇒ (timisoara zerind)
; firma: ciudad ciudad mapa -> mapa
(define (mapa-sin-carretera a b mapa)
  ...)

; C. mapa-asfaltado: el mapa con la carretera entre a y b sin tierra, en las
;    dos filas, con los mismos km. Si no hay carretera, el mismo mapa.
;    (tramo-entre 'sibiu 'arad (mapa-asfaltado 'arad 'sibiu rumania-noroeste))
;    ; ⇒ (arad 140 0)
; firma: ciudad ciudad mapa -> mapa
(define (mapa-asfaltado a b mapa)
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

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; Una carretera nueva son dos tramos, uno en cada fila.
; firma: ciudad ciudad numero numero mapa -> mapa
(define (mapa-con-carretera a b km tierra mapa)
  (con-tramo b (crea-tramo a km tierra)
             (con-tramo a (crea-tramo b km tierra) mapa)))

; mapa-sin-tramo: el mapa sin el tramo de a hasta b. Si a no tiene fila,
; el mismo mapa: sobrescrita agregaría una fila (a) vacía.
; firma: ciudad ciudad mapa -> mapa
(define (mapa-sin-tramo a b mapa)
  (if (memq a (ciudades mapa))
      (sobrescrita a
                   (filtrar (lambda (t) (not (eq? (tramo-destino t) b)))
                            (tramos-desde a mapa))
                   mapa)
      mapa))

; firma: ciudad ciudad mapa -> mapa
(define (mapa-sin-carretera a b mapa)
  (mapa-sin-tramo b a (mapa-sin-tramo a b mapa)))

; Asfaltar es sacar la carretera y volver a abrirla con tierra 0.
; firma: ciudad ciudad mapa -> mapa
(define (mapa-asfaltado a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (if t
        (mapa-con-carretera a b (tramo-km t) 0 (mapa-sin-carretera a b mapa))
        mapa)))
;;; alternativa en-su-lugar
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

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: ciudad ciudad numero numero mapa -> mapa
(define (mapa-con-carretera a b km tierra mapa)
  (con-tramo b (crea-tramo a km tierra)
             (con-tramo a (crea-tramo b km tierra) mapa)))

; Una sola función para cortar y asfaltar: el mapa con cada tramo de a
; hasta b reemplazado por la lista que da cambio (vacía para cortar, o
; con el tramo nuevo), en su lugar. map recorre las filas.
; firma: ciudad ciudad (tramo -> (lista-de tramo)) mapa -> mapa
(define (con-tramos-cambiados a b cambio mapa)
  (map (lambda (fila)
         (if (eq? (car fila) a)
             (cons a (cambiados b cambio (cdr fila)))
             fila))
       mapa))

; firma: ciudad (tramo -> (lista-de tramo)) (lista-de tramo) -> (lista-de tramo)
(define (cambiados b cambio tramos)
  (cond ((null? tramos) '())
        ((eq? (tramo-destino (car tramos)) b)
         (append (cambio (car tramos)) (cambiados b cambio (cdr tramos))))
        (else (cons (car tramos) (cambiados b cambio (cdr tramos))))))

; firma: ciudad ciudad (tramo -> (lista-de tramo)) mapa -> mapa
(define (carretera-cambiada a b cambio mapa)
  (con-tramos-cambiados b a cambio (con-tramos-cambiados a b cambio mapa)))

; firma: ciudad ciudad mapa -> mapa
(define (mapa-sin-carretera a b mapa)
  (carretera-cambiada a b (lambda (t) '()) mapa))

; firma: ciudad ciudad mapa -> mapa
(define (mapa-asfaltado a b mapa)
  (carretera-cambiada a b
                      (lambda (t) (list (crea-tramo (tramo-destino t) (tramo-km t) 0)))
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
(define (prueba-incluidos? a b)
  (or (null? a) (and (member (car a) b) (prueba-incluidos? (cdr a) b))))
(define (prueba-mismos? a b)
  (and (= (length a) (length b)) (prueba-incluidos? a b) (prueba-incluidos? b a) #t))
(define con-arad-oradea (mapa-con-carretera 'arad 'oradea 130 0 rumania-noroeste))
(define con-fagaras (mapa-con-carretera 'sibiu 'fagaras 99 0 rumania-noroeste))
(define sin-arad-sibiu (mapa-sin-carretera 'arad 'sibiu rumania-noroeste))
(define sin-rimnicu (mapa-sin-carretera 'sibiu 'rimnicu-vilcea rumania-noroeste))
(define asfaltado (mapa-asfaltado 'arad 'sibiu rumania-noroeste))
(probar "con-carretera: ida" (tramo-entre 'arad 'oradea con-arad-oradea) '(oradea 130 0))
(probar "con-carretera: vuelta" (tramo-entre 'oradea 'arad con-arad-oradea) '(arad 130 0))
(probar "con-carretera: los otros tramos siguen" (prueba-mismos? (vecinas 'arad con-arad-oradea) '(sibiu timisoara zerind oradea)) #t)
(probar "con-carretera: las mismas ciudades" (prueba-mismos? (ciudades con-arad-oradea) (ciudades rumania-noroeste)) #t)
(probar "con-carretera: una ciudad nueva" (tramo-entre 'fagaras 'sibiu con-fagaras) '(sibiu 99 0))
(probar "con-carretera: la ciudad nueva tiene fila" (prueba-mismos? (ciudades con-fagaras) '(arad oradea rimnicu-vilcea sibiu timisoara zerind fagaras)) #t)
(probar "con-carretera: dos ciudades nuevas" (tramo-entre 'giurgiu 'pitesti (mapa-con-carretera 'giurgiu 'pitesti 120 40 '())) '(pitesti 120 40))
(probar "con-carretera: a una ciudad aislada" (vecinas 'giurgiu (mapa-con-carretera 'giurgiu 'urziceni 150 30 rumania-este)) '(urziceni))
(probar "con-carretera: el mapa viejo no cambió" (vecinas 'arad rumania-noroeste) '(sibiu timisoara zerind))
(probar "sin-carretera: ida" (tramo-entre 'arad 'sibiu sin-arad-sibiu) #f)
(probar "sin-carretera: vuelta" (tramo-entre 'sibiu 'arad sin-arad-sibiu) #f)
(probar "sin-carretera: los demás en su orden" (vecinas 'arad sin-arad-sibiu) '(timisoara zerind))
(probar "sin-carretera: la otra punta en su orden" (vecinas 'sibiu sin-arad-sibiu) '(oradea rimnicu-vilcea))
(probar "sin-carretera: la ciudad se queda sin tramos" (tramos-desde 'rimnicu-vilcea sin-rimnicu) '())
(probar "sin-carretera: pero sigue en el mapa" (ciudades sin-rimnicu) '(arad oradea rimnicu-vilcea sibiu timisoara zerind))
(probar "sin-carretera: dado vuelta da lo mismo" (equal? (mapa-sin-carretera 'sibiu 'arad rumania-noroeste) sin-arad-sibiu) #t)
(probar "sin-carretera: sin carretera, el mismo mapa" (equal? (mapa-sin-carretera 'arad 'oradea rumania-noroeste) rumania-noroeste) #t)
(probar "sin-carretera: una ciudad que no está" (equal? (mapa-sin-carretera 'bucharest 'arad rumania-noroeste) rumania-noroeste) #t)
(probar "sin-carretera: en el mapa entero" (list (cadr (tramo-entre 'bucharest 'giurgiu rumania)) (vecinas 'giurgiu (mapa-sin-carretera 'giurgiu 'bucharest rumania))) '(90 ()))
(probar "sin-carretera: el mapa viejo no cambió" (tramo-entre 'arad 'sibiu rumania-noroeste) '(sibiu 140 50))
(probar "asfaltado: ida" (tramo-entre 'arad 'sibiu asfaltado) '(sibiu 140 0))
(probar "asfaltado: vuelta" (tramo-entre 'sibiu 'arad asfaltado) '(arad 140 0))
(probar "asfaltado: los demás tramos" (list (tramo-entre 'arad 'zerind asfaltado) (tramo-entre 'sibiu 'oradea asfaltado)) '((zerind 75 0) (oradea 151 10)))
(probar "asfaltado: en el mapa entero" (tramo-entre 'bucharest 'fagaras (mapa-asfaltado 'fagaras 'bucharest rumania)) '(fagaras 211 0))
(probar "asfaltado: todo de tierra" (tramo-entre 'mehadia 'lugoj (mapa-asfaltado 'lugoj 'mehadia rumania-tras-la-lluvia)) '(lugoj 70 0))
(probar "asfaltado: sin carretera, el mismo mapa" (equal? (mapa-asfaltado 'arad 'oradea rumania-noroeste) rumania-noroeste) #t)
(probar "asfaltado: una ciudad que no está" (equal? (mapa-asfaltado 'arad 'cluj rumania-noroeste) rumania-noroeste) #t)
(probar "asfaltado: el mapa viejo no cambió" (tramo-entre 'sibiu 'arad rumania-noroeste) '(arad 140 50))
