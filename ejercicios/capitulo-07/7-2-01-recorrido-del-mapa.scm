; fuentes: —
;;; propuesto
; Los mapas del proyecto: el noroeste de Rumania y el mapa entero, con
; las distancias de AIMA (cap. 3) y aima-python (MIT) y la tierra que
; agrega el curso. Cada fila es (ciudad tramo ...), y cada tramo,
; (destino km tierra). Un recorrido es una lista de ciudades.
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

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa) y tramo-entre
; (ejercicio 7-1-01), dadas.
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

; todos?, de la sección 5.4, plegar-derecha, de la 5.6, y
; pares-consecutivos, del ejemplo 7-2-recorridos (dadas).
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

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

; A. recorrido-valido?: #t si cada ciudad del recorrido está unida a la
;    siguiente por un tramo del mapa, y #f si no. Con todos?. Un
;    recorrido de una sola ciudad es válido.
;    (recorrido-valido? '(arad sibiu rimnicu-vilcea) rumania-noroeste) ; ⇒ #t
;    (recorrido-valido? '(arad oradea sibiu) rumania-noroeste) ; ⇒ #f
; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  ...)

; B. longitud-del-recorrido: la suma de los km de sus tramos, con un
;    plegado. Solo se pide para recorridos válidos; el de una ciudad
;    mide 0.
;    (longitud-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste) ; ⇒ 220
; firma: recorrido mapa -> numero
(define (longitud-del-recorrido recorrido mapa)
  ...)

; C. tierra-del-recorrido: la suma de la tierra de sus tramos, con un
;    plegado. Solo para recorridos válidos.
;    (tierra-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste) ; ⇒ 80
; firma: recorrido mapa -> numero
(define (tierra-del-recorrido recorrido mapa)
  ...)

; D. sin-ciclos?: #t si ninguna ciudad aparece dos veces en el
;    recorrido. No necesita el mapa.
;    (sin-ciclos? '(arad sibiu arad)) ; ⇒ #f
; firma: recorrido -> booleano
(define (sin-ciclos? recorrido)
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

; unidas?: si hay un tramo de a hasta b; tramo-entre da el tramo o #f.
; firma: ciudad ciudad mapa -> booleano
(define (unidas? a b mapa)
  (if (tramo-entre a b mapa) #t #f))

; tramos-del-recorrido: el tramo de cada par consecutivo. En un
; recorrido válido, ninguno es #f.
; firma: recorrido mapa -> (lista-de tramo)
(define (tramos-del-recorrido recorrido mapa)
  (map (lambda (par) (tramo-entre (car par) (cadr par) mapa))
       (pares-consecutivos recorrido)))

; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (todos? (lambda (par) (unidas? (car par) (cadr par) mapa))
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

; firma: recorrido -> booleano
(define (sin-ciclos? recorrido)
  (cond ((null? recorrido) #t)
        ((memq (car recorrido) (cdr recorrido)) #f)
        (else (sin-ciclos? (cdr recorrido)))))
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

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

; Sin pares-consecutivos ni orden superior: cada función recorre el
; recorrido mirando sus dos primeras ciudades. El caso base es el
; recorrido de una ciudad, que no tiene tramos.
; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (cond ((null? (cdr recorrido)) #t)
        ((tramo-entre (car recorrido) (cadr recorrido) mapa)
         (recorrido-valido? (cdr recorrido) mapa))
        (else #f)))

; firma: recorrido mapa -> numero
(define (longitud-del-recorrido recorrido mapa)
  (if (null? (cdr recorrido))
      0
      (+ (tramo-km (tramo-entre (car recorrido) (cadr recorrido) mapa))
         (longitud-del-recorrido (cdr recorrido) mapa))))

; firma: recorrido mapa -> numero
(define (tierra-del-recorrido recorrido mapa)
  (if (null? (cdr recorrido))
      0
      (+ (tramo-tierra (tramo-entre (car recorrido) (cadr recorrido) mapa))
         (tierra-del-recorrido (cdr recorrido) mapa))))

; firma: recorrido -> booleano
(define (sin-ciclos? recorrido)
  (or (null? recorrido)
      (and (not (memq (car recorrido) (cdr recorrido)))
           (sin-ciclos? (cdr recorrido)))))
;;; alternativa una-suma-por-campo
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

; Un recorrido es válido si ninguno de sus tramos es #f.
; firma: recorrido mapa -> booleano
(define (recorrido-valido? recorrido mapa)
  (not (memq #f (tramos-del-recorrido recorrido mapa))))

; La longitud y la tierra son la misma suma con otro selector: el
; selector es un argumento (sección 5.2).
; firma: (tramo -> numero) recorrido mapa -> numero
(define (suma-del-recorrido campo recorrido mapa)
  (plegar-derecha + 0 (map campo (tramos-del-recorrido recorrido mapa))))

; firma: recorrido mapa -> numero
(define (longitud-del-recorrido recorrido mapa)
  (suma-del-recorrido tramo-km recorrido mapa))

; firma: recorrido mapa -> numero
(define (tierra-del-recorrido recorrido mapa)
  (suma-del-recorrido tramo-tierra recorrido mapa))

; sin-duplicados, con un plegado: cada ciudad entra si todavía no está.
; Sin ciclos es no perder ninguna.
; firma: (lista-de ciudad) -> (lista-de ciudad)
(define (sin-duplicados l)
  (plegar-derecha (lambda (c vistas)
                    (if (memq c vistas) vistas (cons c vistas)))
                  '()
                  l))

; firma: recorrido -> booleano
(define (sin-ciclos? recorrido)
  (= (length recorrido) (length (sin-duplicados recorrido))))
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
(probar "válido en el noroeste" (recorrido-valido? '(arad sibiu rimnicu-vilcea) rumania-noroeste) #t)
(probar "salta una ciudad" (recorrido-valido? '(arad oradea sibiu) rumania-noroeste) #f)
(probar "de una ciudad" (recorrido-valido? '(arad) rumania-noroeste) #t)
(probar "de dos ciudades" (recorrido-valido? '(arad zerind) rumania-noroeste) #t)
(probar "largo" (recorrido-valido? '(timisoara arad zerind oradea sibiu rimnicu-vilcea) rumania-noroeste) #t)
(probar "al revés" (recorrido-valido? '(rimnicu-vilcea sibiu arad) rumania-noroeste) #t)
(probar "falla en el último par" (recorrido-valido? '(arad zerind oradea arad) rumania-noroeste) #f)
(probar "hacia una ciudad que no está" (recorrido-valido? '(arad bucharest) rumania-noroeste) #f)
(probar "con un ciclo, válido" (recorrido-valido? '(arad zerind oradea sibiu arad) rumania-noroeste) #t)
(probar "de arad a bucharest" (recorrido-valido? '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania) #t)
(probar "sin carretera de sibiu a pitesti" (recorrido-valido? '(arad sibiu pitesti bucharest) rumania) #f)
(probar "no vecinas en el mapa entero" (recorrido-valido? '(arad bucharest) rumania) #f)
(probar "en el este" (recorrido-valido? '(neamt iasi vaslui urziceni hirsova eforie) rumania-este) #t)
(probar "ciudad aislada" (recorrido-valido? '(giurgiu) rumania-este) #t)
(probar "bucharest no está en el este" (recorrido-valido? '(urziceni bucharest) rumania-este) #f)
(probar "tras la lluvia" (recorrido-valido? '(lugoj mehadia drobeta) rumania-tras-la-lluvia) #t)
(probar "longitud y tierra en el noroeste" (list (longitud-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste) (tierra-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste)) '(220 80))
(probar "longitud y tierra al revés" (list (longitud-del-recorrido '(rimnicu-vilcea sibiu arad) rumania-noroeste) (tierra-del-recorrido '(rimnicu-vilcea sibiu arad) rumania-noroeste)) '(220 80))
(probar "longitud y tierra de una ciudad" (list (longitud-del-recorrido '(arad) rumania-noroeste) (tierra-del-recorrido '(arad) rumania-noroeste)) '(0 0))
(probar "longitud y tierra de dos ciudades" (list (longitud-del-recorrido '(zerind oradea) rumania-noroeste) (tierra-del-recorrido '(zerind oradea) rumania-noroeste)) '(71 15))
(probar "longitud y tierra de un recorrido largo" (list (longitud-del-recorrido '(timisoara arad zerind oradea sibiu rimnicu-vilcea) rumania-noroeste) (tierra-del-recorrido '(timisoara arad zerind oradea sibiu rimnicu-vilcea) rumania-noroeste)) '(495 55))
(probar "longitud y tierra con un ciclo" (list (longitud-del-recorrido '(arad zerind oradea sibiu arad) rumania-noroeste) (tierra-del-recorrido '(arad zerind oradea sibiu arad) rumania-noroeste)) '(437 75))
(probar "la ruta más corta de arad a bucharest" (list (longitud-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania) (tierra-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania)) '(418 100))
(probar "por fagaras" (list (longitud-del-recorrido '(arad sibiu fagaras bucharest) rumania) (tierra-del-recorrido '(arad sibiu fagaras bucharest) rumania)) '(450 75))
(probar "por el sur" (list (longitud-del-recorrido '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) rumania) (tierra-del-recorrido '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) rumania)) '(733 25))
(probar "en el este" (list (longitud-del-recorrido '(neamt iasi vaslui urziceni hirsova eforie) rumania-este) (tierra-del-recorrido '(neamt iasi vaslui urziceni hirsova eforie) rumania-este)) '(505 95))
(probar "ciudad aislada" (list (longitud-del-recorrido '(giurgiu) rumania-este) (tierra-del-recorrido '(giurgiu) rumania-este)) '(0 0))
(probar "tras la lluvia" (list (longitud-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania-tras-la-lluvia) (tierra-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania-tras-la-lluvia)) '(418 50))
(probar "todo de tierra tras la lluvia" (list (longitud-del-recorrido '(lugoj mehadia) rumania-tras-la-lluvia) (tierra-del-recorrido '(lugoj mehadia) rumania-tras-la-lluvia)) '(70 70))
(probar "sin ciclos" (sin-ciclos? '(arad sibiu rimnicu-vilcea)) #t)
(probar "una ciudad" (sin-ciclos? '(arad)) #t)
(probar "ida y vuelta" (sin-ciclos? '(arad sibiu arad)) #f)
(probar "vuelve al principio" (sin-ciclos? '(arad zerind oradea sibiu arad)) #f)
(probar "repite en el medio" (sin-ciclos? '(arad sibiu fagaras sibiu rimnicu-vilcea)) #f)
(probar "largo sin ciclos" (sin-ciclos? '(neamt iasi vaslui urziceni hirsova eforie)) #t)
