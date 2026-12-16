; fuentes: —
; El noroeste del mapa de Rumania (AIMA, cap. 3; distancias de
; aima-python, licencia MIT; la tierra es dato del curso), como en el
; ejemplo 7-1-mapa: una fila (ciudad tramo ...) por ciudad, y cada tramo,
; (destino km tierra).
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

; Lo que hace falta de la barrera del tramo y del mapa (ejemplo
; 7-1-mapa) y tramo-entre (ejercicio 7-1-01).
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

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; Un recorrido es una lista de ciudades, de la primera a la última.
(define por-sibiu '(arad sibiu rimnicu-vilcea))
(define salteado '(arad oradea sibiu))

; pares-consecutivos: cada elemento junto con el que le sigue, como una
; lista de dos. Una lista de n elementos tiene n - 1 pares; la vacía y la
; de uno no tienen ninguno.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))

(pares-consecutivos por-sibiu)             ; ⇒ ((arad sibiu) (sibiu rimnicu-vilcea))
(pares-consecutivos '(timisoara arad zerind oradea sibiu))
; ⇒ ((timisoara arad) (arad zerind) (zerind oradea) (oradea sibiu))
(pares-consecutivos '(arad))               ; ⇒ ()
(pares-consecutivos '())                   ; ⇒ ()

; La traza: cada paso pone adelante el par de los dos primeros, y sigue
; con la lista sin el primero.
(cons (list 'arad 'sibiu)
      (pares-consecutivos '(sibiu rimnicu-vilcea)))
; ⇒ ((arad sibiu) (sibiu rimnicu-vilcea))
(cons (list 'arad 'sibiu)
      (cons (list 'sibiu 'rimnicu-vilcea)
            (pares-consecutivos '(rimnicu-vilcea))))
; ⇒ ((arad sibiu) (sibiu rimnicu-vilcea))

; La misma función con map de dos listas: la lista sin el último y la
; lista sin el primero tienen el mismo largo, y se recorren juntas.
; sin-ultimo es la del ejercicio 3-2-10.
; firma: (lista-de a) -> (lista-de a)
(define (sin-ultimo l)
  (if (null? (cdr l))
      '()
      (cons (car l) (sin-ultimo (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (pares-consecutivos-con-map l)
  (if (null? l)
      '()
      (map list (sin-ultimo l) (cdr l))))

(sin-ultimo por-sibiu)                     ; ⇒ (arad sibiu)
(cdr por-sibiu)                            ; ⇒ (sibiu rimnicu-vilcea)
(pares-consecutivos-con-map por-sibiu)     ; ⇒ ((arad sibiu) (sibiu rimnicu-vilcea))
(pares-consecutivos-con-map '(arad))       ; ⇒ ()
(equal? (pares-consecutivos-con-map '(timisoara arad zerind oradea sibiu))
        (pares-consecutivos '(timisoara arad zerind oradea sibiu)))
; ⇒ #t

; Cada par de un recorrido tiene que ser un tramo del mapa: tramo-entre
; da el tramo, o #f si las dos ciudades no están unidas.
(map (lambda (par) (tramo-entre (car par) (cadr par) rumania-noroeste))
     (pares-consecutivos por-sibiu))
; ⇒ ((sibiu 140 50) (rimnicu-vilcea 80 30))

; salteado va de arad a oradea sin pasar por zerind: su primer par no
; es un tramo.
(map (lambda (par) (tramo-entre (car par) (cadr par) rumania-noroeste))
     (pares-consecutivos salteado))
; ⇒ (#f (sibiu 151 10))

; Una ciudad que no está en el mapa no da error: no tiene tramos.
(tramo-entre 'arad 'bucharest rumania-noroeste) ; ⇒ #f

; Al revés, el recorrido usa los mismos tramos vistos desde la otra
; punta: el mapa no es dirigido.
(map (lambda (par) (tramo-entre (car par) (cadr par) rumania-noroeste))
     (pares-consecutivos (reverse por-sibiu)))
; ⇒ ((sibiu 80 30) (arad 140 50))
