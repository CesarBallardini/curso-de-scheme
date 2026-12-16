; fuentes: AIMA-3-rumania
; El noroeste del mapa de carreteras de Rumania de Russell y Norvig
; (AIMA, cap. 3), con las distancias de romania_map de aima-python
; (licencia MIT). Los kilómetros de tierra de cada carretera son datos del
; curso. El mapa es una tabla de la sección 3.9: una fila por ciudad,
; (ciudad tramo ...), y cada tramo es (destino km tierra).
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

; La barrera del tramo, un registro de la sección 4.1 sin etiqueta:
; el constructor y un selector por campo.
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

(crea-tramo 'sibiu 140 50)                     ; ⇒ (sibiu 140 50)
(tramo-km (crea-tramo 'sibiu 140 50))          ; ⇒ 140
(tramo-tierra (crea-tramo 'zerind 75 0))       ; ⇒ 0

; valor-de, de la sección 3.9.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; La barrera del mapa. tramos-desde: los tramos que salen de la ciudad;
; la lista vacía si la ciudad no tiene fila.
; firma: ciudad mapa -> (lista-de tramo)
(define (tramos-desde ciudad mapa)
  (valor-de ciudad mapa '()))

; ciudades: la primera de cada fila, en el orden de la tabla.
; firma: mapa -> (lista-de ciudad)
(define (ciudades mapa)
  (map car mapa))

; vecinas: las ciudades a las que llega un tramo, en el orden de la fila.
; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas ciudad mapa)
  (map tramo-destino (tramos-desde ciudad mapa)))

(tramos-desde 'zerind rumania-noroeste)        ; ⇒ ((arad 75 0) (oradea 71 15))
(tramos-desde 'bucharest rumania-noroeste)     ; ⇒ ()
(ciudades rumania-noroeste)                    ; ⇒ (arad oradea rimnicu-vilcea sibiu timisoara zerind)
(vecinas 'sibiu rumania-noroeste)              ; ⇒ (arad oradea rimnicu-vilcea)
(vecinas 'timisoara rumania-noroeste)          ; ⇒ (arad)

; La traza de (tramos-desde 'rimnicu-vilcea rumania-noroeste): valor-de
; deja atrás las filas de arad y de oradea, y devuelve el cdr de la
; tercera.
(valor-de 'rimnicu-vilcea (cdr rumania-noroeste) '()) ; ⇒ ((sibiu 80 30))
(valor-de 'rimnicu-vilcea (cddr rumania-noroeste) '()) ; ⇒ ((sibiu 80 30))
(cdr (car (cddr rumania-noroeste)))            ; ⇒ ((sibiu 80 30))

; El mapa no es dirigido: cada carretera está en las dos filas, con los
; mismos datos. De arad a sibiu y de sibiu a arad hay 140 km, 50 de
; tierra.
(car (tramos-desde 'arad rumania-noroeste))    ; ⇒ (sibiu 140 50)
(car (tramos-desde 'sibiu rumania-noroeste))   ; ⇒ (arad 140 50)

; Con los selectores se preguntan cosas del mapa sin saber cómo está
; escrito un tramo: los km de cada tramo que sale de sibiu, y cuáles son
; de asfalto, sin tierra.
(map tramo-km (tramos-desde 'sibiu rumania-noroeste)) ; ⇒ (140 151 80)
(map (lambda (t) (= (tramo-tierra t) 0))
     (tramos-desde 'arad rumania-noroeste))     ; ⇒ (#f #t #t)

; La lista de adyacencia de la sección 4.7 guardaba solo el nombre de
; cada vecino; aquí, vecinas da esa misma lista.
(map (lambda (c) (cons c (vecinas c rumania-noroeste)))
     (ciudades rumania-noroeste))
; ⇒ ((arad sibiu timisoara zerind) (oradea sibiu zerind) (rimnicu-vilcea sibiu) (sibiu arad oradea rimnicu-vilcea) (timisoara arad) (zerind arad oradea))
