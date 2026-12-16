; fuentes: —
;;; propuesto
; Los mapas del proyecto (AIMA, cap. 3, y aima-python, MIT; la tierra
; es dato del curso). Por asfalto se va a 90 km por hora, y por tierra
; a 30.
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

; Las velocidades, en km por hora.
(define velocidad-en-asfalto 90)
(define velocidad-en-tierra 30)

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa), tramo-entre
; (ejercicio 7-1-01), plegar-derecha y plegar-izquierda (sección 5.6),
; pares-consecutivos (ejemplo 7-2-recorridos) y tramos-del-recorrido
; (ejercicio 7-2-01), dadas.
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

; A. horas-del-tramo: las horas que lleva recorrer el tramo: su asfalto
;    a la velocidad en asfalto, y su tierra a la velocidad en tierra.
;    (horas-del-tramo (crea-tramo 'sibiu 140 50)) ; ⇒ 8/3
; firma: tramo -> racional
(define (horas-del-tramo t)
  ...)

; B. velocidad-media: los km del tramo divididos por sus horas.
;    (velocidad-media (crea-tramo 'sibiu 140 50)) ; ⇒ 105/2
; firma: tramo -> racional
(define (velocidad-media t)
  ...)

; C. horas-del-recorrido: la suma de las horas de sus tramos, con un
;    plegado. Solo para recorridos válidos; el de una ciudad lleva 0.
;    (horas-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste) ; ⇒ 38/9
; firma: recorrido mapa -> racional
(define (horas-del-recorrido recorrido mapa)
  ...)

; D. tramo-mas-lento: el par del recorrido cuyo tramo tiene la menor
;    velocidad media, como (desde hasta velocidad); si hay empate, el
;    primero. Solo para recorridos válidos de dos ciudades o más.
;    (tramo-mas-lento '(arad sibiu rimnicu-vilcea) rumania-noroeste)
;    ; ⇒ (sibiu rimnicu-vilcea 360/7)
; firma: recorrido mapa -> (lista-de valor)
(define (tramo-mas-lento recorrido mapa)
  ...)
;;; solucion
; Las velocidades, en km por hora.
(define velocidad-en-asfalto 90)
(define velocidad-en-tierra 30)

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

; firma: tramo -> racional
(define (horas-del-tramo t)
  (+ (/ (- (tramo-km t) (tramo-tierra t)) velocidad-en-asfalto)
     (/ (tramo-tierra t) velocidad-en-tierra)))

; firma: tramo -> racional
(define (velocidad-media t)
  (/ (tramo-km t) (horas-del-tramo t)))

; firma: recorrido mapa -> racional
(define (horas-del-recorrido recorrido mapa)
  (plegar-derecha (lambda (t suma) (+ (horas-del-tramo t) suma))
                  0
                  (tramos-del-recorrido recorrido mapa)))

; velocidades-del-recorrido: (desde hasta velocidad) por cada par.
; firma: recorrido mapa -> (lista-de (lista-de valor))
(define (velocidades-del-recorrido recorrido mapa)
  (map (lambda (par)
         (list (car par)
               (cadr par)
               (velocidad-media (tramo-entre (car par) (cadr par) mapa))))
       (pares-consecutivos recorrido)))

; Se pliega desde la izquierda, con el primero como elegido: otro lo
; reemplaza solo si es estrictamente más lento, así que en un empate
; queda el primero.
; firma: recorrido mapa -> (lista-de valor)
(define (tramo-mas-lento recorrido mapa)
  (let ((datos (velocidades-del-recorrido recorrido mapa)))
    (plegar-izquierda (lambda (elegido otro)
                        (if (< (caddr otro) (caddr elegido)) otro elegido))
                      (car datos)
                      (cdr datos))))
;;; alternativa con-sort
; Las velocidades, en km por hora.
(define velocidad-en-asfalto 90)
(define velocidad-en-tierra 30)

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

; firma: tramo -> racional
(define (horas-del-tramo t)
  (+ (/ (- (tramo-km t) (tramo-tierra t)) velocidad-en-asfalto)
     (/ (tramo-tierra t) velocidad-en-tierra)))

; firma: tramo -> racional
(define (velocidad-media t)
  (/ (tramo-km t) (horas-del-tramo t)))

; firma: recorrido mapa -> racional
(define (horas-del-recorrido recorrido mapa)
  (plegar-derecha (lambda (t suma) (+ (horas-del-tramo t) suma))
                  0
                  (tramos-del-recorrido recorrido mapa)))

; velocidades-del-recorrido: (desde hasta velocidad) por cada par.
; firma: recorrido mapa -> (lista-de (lista-de valor))
(define (velocidades-del-recorrido recorrido mapa)
  (map (lambda (par)
         (list (car par)
               (cadr par)
               (velocidad-media (tramo-entre (car par) (cadr par) mapa))))
       (pares-consecutivos recorrido)))

; sort, de la biblioteca del curso, es estable: entre dos de la misma
; velocidad, el primero queda primero.
; firma: recorrido mapa -> (lista-de valor)
(define (tramo-mas-lento recorrido mapa)
  (car (sort (velocidades-del-recorrido recorrido mapa)
             (lambda (a b) (< (caddr a) (caddr b))))))
;;; alternativa con-recursion
; Las velocidades, en km por hora.
(define velocidad-en-asfalto 90)
(define velocidad-en-tierra 30)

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

; firma: tramo -> racional
(define (horas-del-tramo t)
  (+ (/ (- (tramo-km t) (tramo-tierra t)) velocidad-en-asfalto)
     (/ (tramo-tierra t) velocidad-en-tierra)))

; firma: tramo -> racional
(define (velocidad-media t)
  (/ (tramo-km t) (horas-del-tramo t)))

; firma: recorrido mapa -> racional
(define (horas-del-recorrido recorrido mapa)
  (if (null? (cdr recorrido))
      0
      (+ (horas-del-tramo (tramo-entre (car recorrido) (cadr recorrido) mapa))
         (horas-del-recorrido (cdr recorrido) mapa))))

; El más lento de un recorrido de dos ciudades es su único par; si hay
; más, se compara el primer par con el más lento del resto, y en un
; empate gana el primero.
; firma: recorrido mapa -> (lista-de valor)
(define (tramo-mas-lento recorrido mapa)
  (let ((primero (list (car recorrido)
                       (cadr recorrido)
                       (velocidad-media
                        (tramo-entre (car recorrido) (cadr recorrido) mapa)))))
    (if (null? (cddr recorrido))
        primero
        (let ((del-resto (tramo-mas-lento (cdr recorrido) mapa)))
          (if (< (caddr del-resto) (caddr primero)) del-resto primero)))))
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
(probar "horas de un tramo con tierra" (horas-del-tramo (crea-tramo 'sibiu 140 50)) 8/3)
(probar "horas de un tramo de asfalto" (horas-del-tramo (crea-tramo 'zerind 75 0)) 5/6)
(probar "horas de un tramo todo de tierra" (horas-del-tramo (crea-tramo 'mehadia 70 70)) 7/3)
(probar "horas de otro tramo" (horas-del-tramo (crea-tramo 'bucharest 211 25)) 29/10)
(probar "velocidad de un tramo con tierra" (velocidad-media (crea-tramo 'sibiu 140 50)) 105/2)
(probar "velocidad en asfalto" (velocidad-media (crea-tramo 'zerind 75 0)) 90)
(probar "velocidad todo de tierra" (velocidad-media (crea-tramo 'mehadia 70 70)) 30)
(probar "velocidad de otro tramo" (velocidad-media (crea-tramo 'rimnicu-vilcea 80 30)) 360/7)
(probar "horas en el noroeste" (horas-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste) 38/9)
(probar "horas de una ciudad" (horas-del-recorrido '(arad) rumania-noroeste) 0)
(probar "horas de la ruta más corta" (horas-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania) 103/15)
(probar "horas por fagaras" (horas-del-recorrido '(arad sibiu fagaras bucharest) rumania) 20/3)
(probar "horas en el este" (horas-del-recorrido '(neamt iasi vaslui urziceni hirsova eforie) rumania-este) 139/18)
(probar "horas tras la lluvia" (horas-del-recorrido '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania-tras-la-lluvia) 259/45)
(probar "más lento en el noroeste" (tramo-mas-lento '(arad sibiu rimnicu-vilcea) rumania-noroeste) '(sibiu rimnicu-vilcea 360/7))
(probar "empate en asfalto" (tramo-mas-lento '(timisoara arad zerind) rumania-noroeste) '(timisoara arad 90))
(probar "un solo par" (tramo-mas-lento '(zerind oradea) rumania-noroeste) '(zerind oradea 6390/101))
(probar "más lento en el mapa entero" (tramo-mas-lento '(arad sibiu rimnicu-vilcea pitesti bucharest) rumania) '(sibiu rimnicu-vilcea 360/7))
(probar "más lento por el sur" (tramo-mas-lento '(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) rumania) '(mehadia drobeta 450/7))
(probar "más lento en el este" (tramo-mas-lento '(neamt iasi vaslui urziceni hirsova eforie) rumania-este) '(neamt iasi 7830/167))
(probar "más lento tras la lluvia" (tramo-mas-lento '(timisoara lugoj mehadia drobeta) rumania-tras-la-lluvia) '(lugoj mehadia 30))
