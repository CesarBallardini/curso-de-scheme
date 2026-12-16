; fuentes: —
;;; contexto
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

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

; firma: ciudad ciudad mapa -> booleano
(define (unidas? a b mapa)
  (if (tramo-entre a b mapa) #t #f))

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
;;; predecir
(pares-consecutivos '(zerind oradea sibiu))    ; ⇒ ((zerind oradea) (oradea sibiu))
; Tres ciudades, dos pares: cada ciudad con la que le sigue.
(recorrido-valido? '(zerind oradea sibiu) rumania-noroeste) ; ⇒ #t
; Hay tramo de zerind a oradea (71 km) y de oradea a sibiu (151 km).
(longitud-del-recorrido '(zerind oradea sibiu) rumania-noroeste) ; ⇒ 222
; 71 más 151.
(tierra-del-recorrido '(zerind oradea sibiu) rumania-noroeste) ; ⇒ 25
; 15 de la carretera de zerind a oradea y 10 de la de oradea a sibiu.
(longitud-del-recorrido '(sibiu oradea zerind) rumania-noroeste) ; ⇒ 222
; Al revés pasa por las mismas carreteras, cada una vista desde la otra punta, con los mismos datos: el mapa no es dirigido.
(recorrido-valido? '(timisoara zerind oradea) rumania-noroeste) ; ⇒ #f
; timisoara solo está unida a arad: el primer par no es un tramo, aunque el segundo sí.
(recorrido-valido? '(arad bucharest) rumania-noroeste) ; ⇒ #f
; bucharest no tiene fila en el noroeste, pero tramo-entre no da error: no encuentra ningún tramo de arad a bucharest y da #f.
(recorrido-valido? '(oradea) rumania-noroeste) ; ⇒ #t
; Un recorrido de una ciudad no tiene pares, y todos? de la lista vacía es #t: no hay ningún par que falle.
(longitud-del-recorrido '(oradea) rumania-noroeste) ; ⇒ 0
; Sin tramos, el plegado da su valor inicial.
(recorrido-valido? '(sibiu sibiu) rumania-noroeste) ; ⇒ #f
; No hay ningún tramo de sibiu a sibiu: quedarse en el lugar no es un recorrido del mapa.
(recorrido-valido? '(arad zerind oradea sibiu arad) rumania-noroeste) ; ⇒ #t
; Da la vuelta al ciclo del noroeste y vuelve a arad: cada par es un tramo, así que es válido.
(sin-ciclos? '(arad zerind oradea sibiu arad)) ; ⇒ #f
; arad aparece dos veces, al principio y al final: es válido, pero tiene un ciclo.
(tierra-del-recorrido '(arad zerind oradea sibiu arad) rumania-noroeste) ; ⇒ 75
; 0 de arad a zerind, 15 de zerind a oradea, 10 de oradea a sibiu y 50 de sibiu a arad.
(longitud-del-recorrido '(arad oradea) rumania-noroeste) ; ⇒ error
; La longitud solo se pide para recorridos válidos. Aquí tramo-entre da #f, y tramo-km aplicado a #f es un error: hay que preguntar antes con recorrido-valido?.
