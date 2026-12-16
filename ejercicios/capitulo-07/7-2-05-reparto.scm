; fuentes: —
;;; propuesto
; Los mapas del proyecto (AIMA, cap. 3, y aima-python, MIT; la tierra
; es dato del curso).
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

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa), tramo-entre
; (ejercicio 7-1-01), todos? y filtrar (sección 5.4),
; pares-consecutivos (ejemplo 7-2-recorridos), y unidas? y
; recorrido-valido? (ejercicio 7-2-01), dadas.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; firma: ciudad ciudad mapa -> booleano
(define (unidas? a b mapa)
  (if (tramo-entre a b mapa) #t #f))

; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (todos? (lambda (par) (unidas? (car par) (cadr par) mapa))
          (pares-consecutivos recorrido)))

; A. pasa-por-todos?: #t si cada ciudad de entregas aparece en el
;    recorrido, en cualquier lugar y en cualquier orden. Con todos? y
;    memq.
;    (pasa-por-todos? '(sibiu arad zerind oradea sibiu) '(oradea arad)) ; ⇒ #t
; firma: recorrido (lista-de ciudad) -> booleano
(define (pasa-por-todos? recorrido entregas)
  ...)

; B. reparto-valido?: #t si el recorrido es un recorrido del mapa, empieza
;    y termina en el depósito, y pasa por todas las entregas.
;    (reparto-valido? '(sibiu arad zerind oradea sibiu) 'sibiu
;                     '(arad oradea) rumania-noroeste) ; ⇒ #t
; firma: recorrido ciudad (lista-de ciudad) mapa -> booleano
(define (reparto-valido? recorrido deposito entregas mapa)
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; firma: ciudad ciudad mapa -> booleano
(define (unidas? a b mapa)
  (if (tramo-entre a b mapa) #t #f))

; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (todos? (lambda (par) (unidas? (car par) (cadr par) mapa))
          (pares-consecutivos recorrido)))

; memq da una lista o #f; el if lo vuelve #t o #f.
; firma: recorrido (lista-de ciudad) -> booleano
(define (pasa-por-todos? recorrido entregas)
  (todos? (lambda (c) (if (memq c recorrido) #t #f))
          entregas))

; ultimo, del ejercicio 3-2-10.
; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: recorrido ciudad (lista-de ciudad) mapa -> booleano
(define (reparto-valido? recorrido deposito entregas mapa)
  (and (recorrido-valido? recorrido mapa)
       (eq? (car recorrido) deposito)
       (eq? (ultimo recorrido) deposito)
       (pasa-por-todos? recorrido entregas)))
;;; alternativa con-filtrar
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; firma: ciudad ciudad mapa -> booleano
(define (unidas? a b mapa)
  (if (tramo-entre a b mapa) #t #f))

; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (todos? (lambda (par) (unidas? (car par) (cadr par) mapa))
          (pares-consecutivos recorrido)))

; Las entregas que faltan son las que no están en el recorrido: pasa por
; todas si no falta ninguna.
; firma: recorrido (lista-de ciudad) -> (lista-de ciudad)
(define (entregas-que-faltan recorrido entregas)
  (filtrar (lambda (c) (not (memq c recorrido))) entregas))

; firma: recorrido (lista-de ciudad) -> booleano
(define (pasa-por-todos? recorrido entregas)
  (null? (entregas-que-faltan recorrido entregas)))

; El último es el primero del recorrido dado vuelta.
; firma: recorrido ciudad (lista-de ciudad) mapa -> booleano
(define (reparto-valido? recorrido deposito entregas mapa)
  (and (recorrido-valido? recorrido mapa)
       (eq? (car recorrido) deposito)
       (eq? (car (reverse recorrido)) deposito)
       (pasa-por-todos? recorrido entregas)))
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

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

; firma: ciudad ciudad mapa -> booleano
(define (unidas? a b mapa)
  (if (tramo-entre a b mapa) #t #f))

; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (todos? (lambda (par) (unidas? (car par) (cadr par) mapa))
          (pares-consecutivos recorrido)))

; firma: recorrido (lista-de ciudad) -> booleano
(define (pasa-por-todos? recorrido entregas)
  (cond ((null? entregas) #t)
        ((memq (car entregas) recorrido)
         (pasa-por-todos? recorrido (cdr entregas)))
        (else #f)))

; ultimo, del ejercicio 3-2-10.
; firma: (lista-no-vacia-de a) -> a
(define (ultimo l)
  (if (null? (cdr l))
      (car l)
      (ultimo (cdr l))))

; firma: recorrido ciudad (lista-de ciudad) mapa -> booleano
(define (reparto-valido? recorrido deposito entregas mapa)
  (and (recorrido-valido? recorrido mapa)
       (eq? (car recorrido) deposito)
       (eq? (ultimo recorrido) deposito)
       (pasa-por-todos? recorrido entregas)))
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
(probar "pasa por todas" (pasa-por-todos? '(sibiu arad zerind oradea sibiu) '(oradea arad)) #t)
(probar "falta una" (pasa-por-todos? '(sibiu arad sibiu) '(arad oradea)) #f)
(probar "sin entregas" (pasa-por-todos? '(sibiu) '()) #t)
(probar "una entrega repetida" (pasa-por-todos? '(arad zerind) '(zerind zerind)) #t)
(probar "ninguna" (pasa-por-todos? '(arad zerind) '(sibiu)) #f)
(probar "la del depósito" (pasa-por-todos? '(arad sibiu arad) '(arad)) #t)
(probar "reparto válido" (reparto-valido? '(sibiu arad zerind oradea sibiu) 'sibiu '(arad oradea) rumania-noroeste) #t)
(probar "en el otro sentido" (reparto-valido? '(sibiu oradea zerind arad sibiu) 'sibiu '(arad oradea) rumania-noroeste) #t)
(probar "no vuelve al depósito" (reparto-valido? '(sibiu arad zerind oradea) 'sibiu '(arad oradea) rumania-noroeste) #f)
(probar "no sale del depósito" (reparto-valido? '(arad zerind oradea sibiu arad) 'sibiu '(arad oradea) rumania-noroeste) #f)
(probar "falta una entrega" (reparto-valido? '(sibiu arad sibiu) 'sibiu '(arad oradea) rumania-noroeste) #f)
(probar "no es un recorrido del mapa" (reparto-valido? '(sibiu arad oradea sibiu) 'sibiu '(arad oradea) rumania-noroeste) #f)
(probar "sin entregas, sin moverse" (reparto-valido? '(sibiu) 'sibiu '() rumania-noroeste) #t)
(probar "ida y vuelta" (reparto-valido? '(arad timisoara arad) 'arad '(timisoara) rumania-noroeste) #t)
(probar "en el mapa entero" (reparto-valido? '(bucharest pitesti rimnicu-vilcea sibiu fagaras bucharest) 'bucharest '(fagaras pitesti) rumania) #t)
(probar "salta en el mapa entero" (reparto-valido? '(bucharest pitesti sibiu fagaras bucharest) 'bucharest '(fagaras pitesti) rumania) #f)
(probar "en el este, por la misma carretera" (reparto-valido? '(urziceni hirsova eforie hirsova urziceni vaslui iasi vaslui urziceni) 'urziceni '(eforie iasi) rumania-este) #t)
(probar "hacia una ciudad que no está" (reparto-valido? '(urziceni bucharest urziceni) 'urziceni '(bucharest) rumania-este) #f)
(probar "tras la lluvia" (reparto-valido? '(bucharest giurgiu bucharest) 'bucharest '(giurgiu) rumania-tras-la-lluvia) #t)
