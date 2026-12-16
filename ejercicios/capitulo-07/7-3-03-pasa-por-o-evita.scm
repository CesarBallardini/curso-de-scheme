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

; Del ejemplo 7-3-caminos, dada: caminos-sin-ciclos.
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

; A. pasa-por: recibe una ciudad y devuelve un predicado, que recibe un
;    camino y da #t si el camino pasa por esa ciudad, y #f si no.
;    ((pasa-por 'sibiu) '(arad sibiu fagaras)) ; ⇒ #t
; firma: ciudad -> (recorrido -> booleano)
(define (pasa-por ciudad)
  ...)

; B. evita: el predicado contrario, #t si el camino no pasa por la
;    ciudad.
;    ((evita 'sibiu) '(arad sibiu fagaras)) ; ⇒ #f
; firma: ciudad -> (recorrido -> booleano)
(define (evita ciudad)
  ...)

; C. y-tambien: recibe dos predicados y devuelve el predicado que da #t
;    cuando los dos lo dan.
;    ((y-tambien (pasa-por 'sibiu) (evita 'oradea)) '(arad sibiu fagaras)) ; ⇒ #t
; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien p q)
  ...)

; D. caminos-que-cumplen: los caminos de origen a destino que cumplen el
;    predicado, en el orden de caminos-sin-ciclos.
;    (caminos-que-cumplen (pasa-por 'oradea) 'arad 'rimnicu-vilcea rumania-noroeste)
;    ; ⇒ ((arad zerind oradea sibiu rimnicu-vilcea))
; firma: (recorrido -> booleano) ciudad ciudad mapa -> (lista-de recorrido)
(define (caminos-que-cumplen predicado origen destino mapa)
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

; memq da la cola de la lista o #f; el if lo convierte en #t o #f, para
; que el predicado sea un predicado.
; firma: ciudad -> (recorrido -> booleano)
(define (pasa-por ciudad)
  (lambda (camino)
    (if (memq ciudad camino) #t #f)))

; firma: ciudad -> (recorrido -> booleano)
(define (evita ciudad)
  (lambda (camino)
    (not (memq ciudad camino))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien p q)
  (lambda (x)
    (and (p x) (q x))))

; firma: (recorrido -> booleano) ciudad ciudad mapa -> (lista-de recorrido)
(define (caminos-que-cumplen predicado origen destino mapa)
  (filtrar predicado (caminos-sin-ciclos origen destino mapa)))
;;; alternativa con-complemento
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

; firma: ciudad -> (recorrido -> booleano)
(define (pasa-por ciudad)
  (lambda (camino)
    (if (memq ciudad camino) #t #f)))

; complemento, del ejercicio 5-5-08: el predicado que dice lo contrario.
; firma: (a -> booleano) -> (a -> booleano)
(define (complemento p)
  (lambda (x)
    (not (p x))))

; Evitar una ciudad es lo contrario de pasar por ella.
; firma: ciudad -> (recorrido -> booleano)
(define (evita ciudad)
  (complemento (pasa-por ciudad)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien p q)
  (lambda (x)
    (if (p x) (q x) #f)))

; firma: (recorrido -> booleano) ciudad ciudad mapa -> (lista-de recorrido)
(define (caminos-que-cumplen predicado origen destino mapa)
  (filtrar predicado (caminos-sin-ciclos origen destino mapa)))
;;; alternativa con-plegado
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

; plegar-derecha, de la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; Pasar por una ciudad es que alguna ciudad del camino sea esa: un
; plegado con or.
; firma: ciudad -> (recorrido -> booleano)
(define (pasa-por ciudad)
  (lambda (camino)
    (plegar-derecha (lambda (c resto) (or (eq? c ciudad) resto))
                    #f
                    camino)))

; Evitarla es que todas sean otra: un plegado con and.
; firma: ciudad -> (recorrido -> booleano)
(define (evita ciudad)
  (lambda (camino)
    (plegar-derecha (lambda (c resto) (and (not (eq? c ciudad)) resto))
                    #t
                    camino)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien p q)
  (lambda (x)
    (and (p x) (q x))))

; El filtro, también como plegado: cada camino entra si cumple.
; firma: (recorrido -> booleano) ciudad ciudad mapa -> (lista-de recorrido)
(define (caminos-que-cumplen predicado origen destino mapa)
  (plegar-derecha (lambda (camino resto)
                    (if (predicado camino) (cons camino resto) resto))
                  '()
                  (caminos-sin-ciclos origen destino mapa)))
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
(probar "A: pasa-por devuelve un procedimiento" (procedure? (pasa-por 'sibiu)) #t)
(probar "A: pasa por una ciudad del medio" ((pasa-por 'sibiu) '(arad sibiu fagaras)) #t)
(probar "A: pasa por la primera" ((pasa-por 'arad) '(arad sibiu fagaras)) #t)
(probar "A: pasa por la última" ((pasa-por 'fagaras) '(arad sibiu fagaras)) #t)
(probar "A: no pasa" ((pasa-por 'oradea) '(arad sibiu fagaras)) #f)
(probar "A: el camino de una ciudad" ((pasa-por 'arad) '(arad)) #t)
(probar "B: evita devuelve un procedimiento" (procedure? (evita 'sibiu)) #t)
(probar "B: no la evita" ((evita 'sibiu) '(arad sibiu fagaras)) #f)
(probar "B: no evita la última" ((evita 'fagaras) '(arad sibiu fagaras)) #f)
(probar "B: la evita" ((evita 'oradea) '(arad sibiu fagaras)) #t)
(probar "C: y-tambien devuelve un procedimiento" (procedure? (y-tambien (pasa-por 'sibiu) (evita 'oradea))) #t)
(probar "C: cumple los dos" ((y-tambien (pasa-por 'sibiu) (evita 'oradea)) '(arad sibiu fagaras)) #t)
(probar "C: falla el primero" ((y-tambien (pasa-por 'zerind) (evita 'oradea)) '(arad sibiu fagaras)) #f)
(probar "C: falla el segundo" ((y-tambien (pasa-por 'sibiu) (evita 'fagaras)) '(arad sibiu fagaras)) #f)
(probar "C: fallan los dos" ((y-tambien (pasa-por 'zerind) (evita 'fagaras)) '(arad sibiu fagaras)) #f)
(probar "C: con predicados de números" ((y-tambien even? positive?) 8) #t)
(probar "C: con predicados de números, falla uno" ((y-tambien even? positive?) -8) #f)
(probar "C: tres condiciones" ((y-tambien (pasa-por 'sibiu) (y-tambien (evita 'oradea) (evita 'pitesti))) '(arad sibiu fagaras bucharest)) #t)
(probar "D: por oradea, en el noroeste" (caminos-que-cumplen (pasa-por 'oradea) 'arad 'rimnicu-vilcea rumania-noroeste) '((arad zerind oradea sibiu rimnicu-vilcea)))
(probar "D: sin oradea, en el noroeste" (caminos-que-cumplen (evita 'oradea) 'arad 'rimnicu-vilcea rumania-noroeste) '((arad sibiu rimnicu-vilcea)))
(probar "D: sin sibiu no se llega" (caminos-que-cumplen (evita 'sibiu) 'arad 'rimnicu-vilcea rumania-noroeste) '())
(probar "D: por fagaras y sin oradea" (caminos-que-cumplen (y-tambien (pasa-por 'fagaras) (evita 'oradea)) 'arad 'bucharest rumania) '((arad sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest)))
(probar "D: sin sibiu, por el sur" (caminos-que-cumplen (evita 'sibiu) 'arad 'bucharest rumania) '((arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest)))
(probar "D: por craiova" (caminos-que-cumplen (pasa-por 'craiova) 'arad 'bucharest rumania) '((arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest)))
(probar "D: evitar el destino no deja ninguno" (caminos-que-cumplen (evita 'bucharest) 'arad 'bucharest rumania) '())
(probar "D: pasar por el origen los deja todos" (caminos-que-cumplen (pasa-por 'arad) 'arad 'bucharest rumania) '((arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest) (arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest) (arad zerind oradea sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)))
(probar "D: con un predicado cualquiera" (caminos-que-cumplen (lambda (c) (< (length c) 6)) 'arad 'bucharest rumania) '((arad sibiu fagaras bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest)))
(probar "D: en el este" (caminos-que-cumplen (pasa-por 'vaslui) 'neamt 'eforie rumania-este) '((neamt iasi vaslui urziceni hirsova eforie)))
(probar "D: en el este, sin urziceni" (caminos-que-cumplen (evita 'urziceni) 'neamt 'eforie rumania-este) '())
(probar "D: tras la lluvia" (caminos-que-cumplen (y-tambien (evita 'fagaras) (evita 'timisoara)) 'arad 'bucharest rumania-tras-la-lluvia) '((arad sibiu rimnicu-vilcea craiova pitesti bucharest) (arad sibiu rimnicu-vilcea pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)))
