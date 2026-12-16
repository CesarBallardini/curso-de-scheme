; fuentes: —
; El registro de carreteras, como lo llevaría una dirección de vialidad:
; cada carretera una sola vez, (desde hasta km tierra), en orden
; alfabético. Son las seis carreteras del noroeste de Rumania (AIMA y
; aima-python; la tierra es dato del curso). Con un plegado se arma la
; tabla del mapa, con cada carretera en las dos filas.

; La barrera de la carretera, otro registro de la sección 4.1.
; firma: ciudad ciudad numero numero -> carretera
(define (crea-carretera desde hasta km tierra)
  (list desde hasta km tierra))

; firma: carretera -> ciudad
(define (carretera-desde c)
  (car c))

; firma: carretera -> ciudad
(define (carretera-hasta c)
  (cadr c))

; firma: carretera -> numero
(define (carretera-km c)
  (caddr c))

; firma: carretera -> numero
(define (carretera-tierra c)
  (cadddr c))

(define carreteras-del-noroeste
  (list (crea-carretera 'arad 'sibiu 140 50)
        (crea-carretera 'arad 'timisoara 118 0)
        (crea-carretera 'arad 'zerind 75 0)
        (crea-carretera 'oradea 'sibiu 151 10)
        (crea-carretera 'oradea 'zerind 71 15)
        (crea-carretera 'rimnicu-vilcea 'sibiu 80 30)))

; La barrera del tramo y la del mapa, del ejemplo 7-1-mapa.
; firma: ciudad numero numero -> tramo
(define (crea-tramo destino km tierra)
  (list destino km tierra))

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

; firma: mapa -> (lista-de ciudad)
(define (ciudades mapa)
  (map car mapa))

; sobrescrita, de la sección 3.9: la tabla con el valor de la clave
; reemplazado en su lugar, o con el par nuevo al final.
; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; con-tramo: el mapa con un tramo más adelante en la fila de la ciudad;
; si la ciudad no tiene fila, sobrescrita la agrega al final.
; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

(con-tramo 'arad (crea-tramo 'zerind 75 0) '())
; ⇒ ((arad (zerind 75 0)))
(con-tramo 'arad (crea-tramo 'sibiu 140 50) '((arad (zerind 75 0))))
; ⇒ ((arad (sibiu 140 50) (zerind 75 0)))

; con-carretera: el mapa con la carretera en las dos filas, de ida y de vuelta.
; firma: carretera mapa -> mapa
(define (con-carretera c mapa)
  (con-tramo (carretera-hasta c)
             (crea-tramo (carretera-desde c) (carretera-km c) (carretera-tierra c))
             (con-tramo (carretera-desde c)
                        (crea-tramo (carretera-hasta c) (carretera-km c) (carretera-tierra c))
                        mapa)))

(con-carretera (crea-carretera 'arad 'zerind 75 0) '())
; ⇒ ((arad (zerind 75 0)) (zerind (arad 75 0)))

; plegar-derecha, de la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; mapa-de-carreteras: el mapa de la lista de carreteras. El de la lista vacía
; no tiene filas; el de una lista es el del resto con la primera carretera.
; firma: (lista-de carretera) -> mapa
(define (mapa-de-carreteras carreteras)
  (plegar-derecha con-carretera '() carreteras))

(define construido (mapa-de-carreteras carreteras-del-noroeste))

construido
; ⇒ ((rimnicu-vilcea (sibiu 80 30)) (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30)) (oradea (sibiu 151 10) (zerind 71 15)) (zerind (arad 75 0) (oradea 71 15)) (arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0)) (timisoara (arad 118 0)))

; El plegado empieza a juntar por la última carretera: las filas aparecen
; en el orden en que se crean, de rimnicu-vilcea a timisoara, y cada
; tramo nuevo va adelante de su fila. El último paso agrega la primera
; carretera, de arad a sibiu, al mapa de los otros cinco, donde arad tiene
; dos tramos:
(tramos-desde 'arad (mapa-de-carreteras (cdr carreteras-del-noroeste)))
; ⇒ ((timisoara 118 0) (zerind 75 0))
(tramos-desde 'arad (con-carretera (car carreteras-del-noroeste)
                                (mapa-de-carreteras (cdr carreteras-del-noroeste))))
; ⇒ ((sibiu 140 50) (timisoara 118 0) (zerind 75 0))
(equal? (con-carretera (car carreteras-del-noroeste)
                    (mapa-de-carreteras (cdr carreteras-del-noroeste)))
        construido)                            ; ⇒ #t

; La tabla del ejemplo 7-1-mapa, escrita a mano en orden alfabético.
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

; Las dos listas son distintas: las filas están en otro orden.
(equal? construido rumania-noroeste)           ; ⇒ #f
(ciudades construido)                          ; ⇒ (rimnicu-vilcea sibiu oradea zerind arad timisoara)

; Pero la función finita es la misma: cada ciudad tiene los mismos
; tramos, en el mismo orden, en las dos tablas.
(map (lambda (c) (equal? (tramos-desde c construido)
                         (tramos-desde c rumania-noroeste)))
     (ciudades rumania-noroeste))               ; ⇒ (#t #t #t #t #t #t)
(length construido)                            ; ⇒ 6

; Seis carreteras dan doce tramos: cada una, una vez en cada punta.
(length carreteras-del-noroeste)                  ; ⇒ 6
(plegar-derecha (lambda (fila n) (+ (length (cdr fila)) n)) 0 construido) ; ⇒ 12
