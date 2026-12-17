; fuentes: —
; El noroeste del mapa de Rumania y el mapa entero (AIMA, cap. 3;
; distancias de aima-python, licencia MIT; la tierra es dato del curso),
; como en el ejemplo 7-1-mapa: una fila (ciudad tramo ...) por ciudad, y
; cada tramo, (destino km tierra).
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

; Lo que hace falta de la barrera del tramo y del mapa (ejemplo
; 7-1-mapa), y filtrar, de la sección 5.4.
; firma: tramo -> ciudad
(define (tramo-destino t)
  (car t))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: ciudad mapa -> (lista-de tramo)
(define (tramos-desde ciudad mapa)
  (valor-de ciudad mapa '()))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas ciudad mapa)
  (map tramo-destino (tramos-desde ciudad mapa)))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Un camino parcial se guarda al revés, como el recorrido de 7-3-caminos:
; la ciudad a la que llegó, su extremo, va adelante. (sibiu arad) salió
; de arad y llegó a sibiu.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; extensiones: el camino parcial seguido un tramo más, hacia cada vecina
; de su extremo que no está entre las visitadas. Son caminos parciales
; nuevos, en el orden de la fila del mapa.
; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

(extensiones '(arad) rumania-noroeste '())
; ⇒ ((sibiu arad) (timisoara arad) (zerind arad))
(extensiones '(sibiu arad) rumania-noroeste '(arad))
; ⇒ ((oradea sibiu arad) (rimnicu-vilcea sibiu arad))
(extensiones '(zerind oradea sibiu arad) rumania-noroeste '(oradea sibiu arad))
; ⇒ ()

; La agenda es la lista de los caminos parciales que falta explorar. Cada
; paso saca el primero. Si su extremo ya se visitó, lo descarta. Si su
; extremo es el destino, es la respuesta. Si no, mete sus extensiones en
; la agenda y anota el extremo entre las visitadas.

; profundidad-con-agenda: las extensiones van adelante de la agenda, que
; funciona como una pila.
; firma: agenda ciudad mapa (lista-de ciudad) -> (o-falso recorrido)
(define (profundidad-con-agenda agenda destino mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (profundidad-con-agenda (cdr agenda) destino mapa visitadas))
        ((eq? (extremo (car agenda)) destino)
         (reverse (car agenda)))
        (else
         (profundidad-con-agenda
          (append (extensiones (car agenda) mapa visitadas) (cdr agenda))
          destino
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-en-profundidad origen destino mapa)
  (profundidad-con-agenda (list (list origen)) destino mapa '()))

; anchura-con-agenda: la misma función, con las extensiones atrás de la
; agenda, que funciona como una cola. Solo cambia la línea del append.
; firma: agenda ciudad mapa (lista-de ciudad) -> (o-falso recorrido)
(define (anchura-con-agenda agenda destino mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (anchura-con-agenda (cdr agenda) destino mapa visitadas))
        ((eq? (extremo (car agenda)) destino)
         (reverse (car agenda)))
        (else
         (anchura-con-agenda
          (append (cdr agenda) (extensiones (car agenda) mapa visitadas))
          destino
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad ciudad mapa -> (o-falso recorrido)
(define (ruta-en-anchura origen destino mapa)
  (anchura-con-agenda (list (list origen)) destino mapa '()))

; De arad a zerind, en el noroeste. La profundidad sigue por sibiu, la
; primera vecina, hasta donde llegue; la anchura prueba antes los caminos
; de un tramo.
(ruta-en-profundidad 'arad 'zerind rumania-noroeste) ; ⇒ (arad sibiu oradea zerind)
(ruta-en-anchura 'arad 'zerind rumania-noroeste)     ; ⇒ (arad zerind)

; Un paso de cada una, con la misma agenda y las mismas visitadas: sale
; (sibiu arad), y sus dos extensiones quedan adelante o atrás.
(append (extensiones '(sibiu arad) rumania-noroeste '(arad))
        '((timisoara arad) (zerind arad)))
; ⇒ ((oradea sibiu arad) (rimnicu-vilcea sibiu arad) (timisoara arad) (zerind arad))
(append '((timisoara arad) (zerind arad))
        (extensiones '(sibiu arad) rumania-noroeste '(arad)))
; ⇒ ((timisoara arad) (zerind arad) (oradea sibiu arad) (rimnicu-vilcea sibiu arad))

; La búsqueda se puede retomar desde cualquier paso: la agenda y las
; visitadas son todo lo que recuerda.
(profundidad-con-agenda '((oradea sibiu arad) (rimnicu-vilcea sibiu arad) (timisoara arad) (zerind arad))
                        'zerind
                        rumania-noroeste
                        '(sibiu arad))
; ⇒ (arad sibiu oradea zerind)

; Los bordes: de una ciudad a ella misma, el camino de una ciudad; hacia
; una ciudad que no está en el mapa, la agenda se vacía y la respuesta es
; #f.
(ruta-en-profundidad 'arad 'arad rumania-noroeste)   ; ⇒ (arad)
(ruta-en-anchura 'arad 'bucharest rumania-noroeste)  ; ⇒ #f
(ruta-en-profundidad 'arad 'bucharest rumania-noroeste) ; ⇒ #f

; En el mapa entero. De arad a bucharest las dos dan la misma ruta, que
; no es la más corta: mide 450 km, y la de 418 tiene un tramo más.
(ruta-en-profundidad 'arad 'bucharest rumania)       ; ⇒ (arad sibiu fagaras bucharest)
(ruta-en-anchura 'arad 'bucharest rumania)           ; ⇒ (arad sibiu fagaras bucharest)

; De rimnicu-vilcea a bucharest, la profundidad sale por craiova y da la
; vuelta al mapa.
(ruta-en-profundidad 'rimnicu-vilcea 'bucharest rumania)
; ⇒ (rimnicu-vilcea craiova drobeta mehadia lugoj timisoara arad sibiu fagaras bucharest)
(ruta-en-anchura 'rimnicu-vilcea 'bucharest rumania) ; ⇒ (rimnicu-vilcea pitesti bucharest)
