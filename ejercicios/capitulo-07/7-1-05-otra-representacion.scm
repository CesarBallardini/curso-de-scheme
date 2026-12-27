; fuentes: —
;;; propuesto
; Otra representación del tramo: la lista etiquetada
; (tramo destino km asfalto), que guarda los km de asfalto en lugar de
; los de tierra. Escribir la barrera nueva; el resto del bloque es el de
; la sección y el del ejercicio 7-1-01, sin cambios, y tiene que seguir
; funcionando.
;   (crea-tramo 'sibiu 140 50)               ; ⇒ (tramo sibiu 140 90)
;   (tramo-tierra (crea-tramo 'sibiu 140 50)) ; ⇒ 50

; firma: ciudad numero numero -> tramo
(define (crea-tramo destino km tierra)
  ...)

; firma: tramo -> ciudad
(define (tramo-destino t)
  ...)

; firma: tramo -> numero
(define (tramo-km t)
  ...)

; La tierra no está guardada: se calcula.
; firma: tramo -> numero
(define (tramo-tierra t)
  ...)

; tramo?: si x es un tramo, por su etiqueta.
; firma: a -> booleano
(define (tramo? x)
  ...)

; Lo que sigue no cambia (dado): la barrera del mapa, filtrar,
; plegar-derecha, el mapa a partir del registro de carreteras (ejemplo
; 7-1-de-carreteras-a-mapa) y la solución del ejercicio 7-1-01.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

; firma: carretera mapa -> mapa
(define (con-carretera c mapa)
  (con-tramo (carretera-hasta c)
             (crea-tramo (carretera-desde c) (carretera-km c) (carretera-tierra c))
             (con-tramo (carretera-desde c)
                        (crea-tramo (carretera-hasta c) (carretera-km c) (carretera-tierra c))
                        mapa)))

; firma: (lista-de carretera) -> mapa
(define (mapa-de-carreteras carreteras)
  (plegar-derecha con-carretera '() carreteras))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (if t
        (tramo-km t)
        #f)))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  (map tramo-destino
       (filtrar (lambda (t) (= (tramo-tierra t) 0))
                (tramos-desde ciudad mapa))))

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))

; El mapa se arma con crea-tramo, a partir del registro de carreteras. Una
; tabla escrita a mano, con los tramos como listas, no serviría con la
; barrera nueva.
(define carreteras-del-noroeste
  (list (crea-carretera 'arad 'sibiu 140 50)
        (crea-carretera 'arad 'timisoara 118 0)
        (crea-carretera 'arad 'zerind 75 0)
        (crea-carretera 'oradea 'sibiu 151 10)
        (crea-carretera 'oradea 'zerind 71 15)
        (crea-carretera 'rimnicu-vilcea 'sibiu 80 30)))

(define rumania-noroeste (mapa-de-carreteras carreteras-del-noroeste))

(tramo-entre 'arad 'sibiu rumania-noroeste)
(vecinas-sin-tierra 'arad rumania-noroeste)
;;; solucion
; firma: ciudad numero numero -> tramo
(define (crea-tramo destino km tierra)
  (list 'tramo destino km (- km tierra)))

; firma: tramo -> ciudad
(define (tramo-destino t)
  (cadr t))

; firma: tramo -> numero
(define (tramo-km t)
  (caddr t))

; firma: tramo -> numero
(define (tramo-tierra t)
  (- (tramo-km t) (cadddr t)))

; firma: a -> booleano
(define (tramo? x)
  (and (pair? x) (eq? (car x) 'tramo)))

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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

; firma: carretera mapa -> mapa
(define (con-carretera c mapa)
  (con-tramo (carretera-hasta c)
             (crea-tramo (carretera-desde c) (carretera-km c) (carretera-tierra c))
             (con-tramo (carretera-desde c)
                        (crea-tramo (carretera-hasta c) (carretera-km c) (carretera-tierra c))
                        mapa)))

; firma: (lista-de carretera) -> mapa
(define (mapa-de-carreteras carreteras)
  (plegar-derecha con-carretera '() carreteras))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (if t
        (tramo-km t)
        #f)))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  (map tramo-destino
       (filtrar (lambda (t) (= (tramo-tierra t) 0))
                (tramos-desde ciudad mapa))))

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))
;;; alternativa con-selector-de-asfalto
; Un selector más, tramo-asfalto, que es el único que sabe dónde está el
; asfalto; tramo-tierra se escribe con los otros dos.
; firma: ciudad numero numero -> tramo
(define (crea-tramo destino km tierra)
  (list 'tramo destino km (- km tierra)))

; firma: tramo -> ciudad
(define (tramo-destino t)
  (list-ref t 1))

; firma: tramo -> numero
(define (tramo-km t)
  (list-ref t 2))

; firma: tramo -> numero
(define (tramo-asfalto t)
  (list-ref t 3))

; firma: tramo -> numero
(define (tramo-tierra t)
  (- (tramo-km t) (tramo-asfalto t)))

; firma: a -> booleano
(define (tramo? x)
  (and (pair? x) (eq? (car x) 'tramo) (= (length x) 4)))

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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: ciudad tramo mapa -> mapa
(define (con-tramo ciudad tramo mapa)
  (sobrescrita ciudad (cons tramo (tramos-desde ciudad mapa)) mapa))

; firma: carretera mapa -> mapa
(define (con-carretera c mapa)
  (con-tramo (carretera-hasta c)
             (crea-tramo (carretera-desde c) (carretera-km c) (carretera-tierra c))
             (con-tramo (carretera-desde c)
                        (crea-tramo (carretera-hasta c) (carretera-km c) (carretera-tierra c))
                        mapa)))

; firma: (lista-de carretera) -> mapa
(define (mapa-de-carreteras carreteras)
  (plegar-derecha con-carretera '() carreteras))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; firma: ciudad ciudad mapa -> (o-falso numero)
(define (km-entre a b mapa)
  (let ((t (tramo-entre a b mapa)))
    (if t
        (tramo-km t)
        #f)))

; firma: ciudad mapa -> (lista-de ciudad)
(define (vecinas-sin-tierra ciudad mapa)
  (map tramo-destino
       (filtrar (lambda (t) (= (tramo-tierra t) 0))
                (tramos-desde ciudad mapa))))

; firma: ciudad mapa -> numero
(define (tierra-total-desde ciudad mapa)
  (plegar-derecha (lambda (t suma) (+ (tramo-tierra t) suma))
                  0
                  (tramos-desde ciudad mapa)))
;;; pruebas
(define (prueba-mapa carreteras)
  (if (null? carreteras)
      '()
      (let ((c (car carreteras)) (resto (prueba-mapa (cdr carreteras))))
        (con-tramo (cadr c) (crea-tramo (car c) (caddr c) (cadddr c))
                   (con-tramo (car c) (crea-tramo (cadr c) (caddr c) (cadddr c)) resto)))))
(define rumania-noroeste (prueba-mapa '((arad sibiu 140 50)
    (arad timisoara 118 0)
    (arad zerind 75 0)
    (oradea sibiu 151 10)
    (oradea zerind 71 15)
    (rimnicu-vilcea sibiu 80 30))))
(define rumania (prueba-mapa '((arad sibiu 140 50)
    (arad timisoara 118 0)
    (arad zerind 75 0)
    (bucharest fagaras 211 25)
    (bucharest giurgiu 90 20)
    (bucharest pitesti 101 0)
    (bucharest urziceni 85 0)
    (craiova drobeta 120 0)
    (craiova pitesti 138 10)
    (craiova rimnicu-vilcea 146 40)
    (drobeta mehadia 75 15)
    (eforie hirsova 86 30)
    (fagaras sibiu 99 0)
    (hirsova urziceni 98 0)
    (iasi neamt 87 40)
    (iasi vaslui 92 0)
    (lugoj mehadia 70 0)
    (lugoj timisoara 111 0)
    (oradea sibiu 151 10)
    (oradea zerind 71 15)
    (pitesti rimnicu-vilcea 97 20)
    (rimnicu-vilcea sibiu 80 30)
    (urziceni vaslui 142 25))))
(define rumania-este (prueba-mapa '((eforie hirsova 86 30)
    (hirsova urziceni 98 0)
    (iasi neamt 87 40)
    (iasi vaslui 92 0)
    (urziceni vaslui 142 25))))
(define rumania-tras-la-lluvia (prueba-mapa '((arad sibiu 140 0)
    (arad timisoara 118 40)
    (arad zerind 75 30)
    (bucharest fagaras 211 0)
    (bucharest giurgiu 90 0)
    (bucharest pitesti 101 35)
    (bucharest urziceni 85 10)
    (craiova drobeta 120 50)
    (craiova pitesti 138 0)
    (craiova rimnicu-vilcea 146 0)
    (drobeta mehadia 75 0)
    (eforie hirsova 86 0)
    (fagaras sibiu 99 45)
    (hirsova urziceni 98 20)
    (iasi neamt 87 0)
    (iasi vaslui 92 30)
    (lugoj mehadia 70 70)
    (lugoj timisoara 111 25)
    (oradea sibiu 151 60)
    (oradea zerind 71 0)
    (pitesti rimnicu-vilcea 97 0)
    (rimnicu-vilcea sibiu 80 15)
    (urziceni vaslui 142 0))))
(probar "crea-tramo guarda el asfalto" (crea-tramo 'sibiu 140 50) '(tramo sibiu 140 90))
(probar "crea-tramo todo de asfalto" (crea-tramo 'zerind 75 0) '(tramo zerind 75 75))
(probar "crea-tramo todo de tierra" (crea-tramo 'mehadia 70 70) '(tramo mehadia 70 0))
(probar "los selectores" (let ((t (crea-tramo 'pitesti 97 20))) (list (tramo-destino t) (tramo-km t) (tramo-tierra t))) '(pitesti 97 20))
(probar "tramo-tierra de un tramo escrito a mano" (tramo-tierra '(tramo giurgiu 90 70)) 20)
(probar "tramo? de un tramo" (tramo? (crea-tramo 'iasi 92 0)) #t)
(probar "tramo? de un tramo viejo" (tramo? '(iasi 92 0)) #f)
(probar "tramo? de un número" (tramo? 92) #f)
(probar "tramo-entre en el noroeste" (tramo-entre 'arad 'sibiu rumania-noroeste) '(tramo sibiu 140 90))
(probar "tramo-entre que no son vecinas" (tramo-entre 'arad 'oradea rumania-noroeste) #f)
(probar "tramo-entre en el mapa entero" (tramo-entre 'bucharest 'giurgiu rumania) (crea-tramo 'giurgiu 90 20))
(probar "km-entre" (km-entre 'craiova 'pitesti rumania) 138)
(probar "km-entre en el este" (km-entre 'neamt 'iasi rumania-este) 87)
(probar "km-entre sin tramo" (km-entre 'arad 'bucharest rumania) #f)
(probar "vecinas-sin-tierra" (vecinas-sin-tierra 'arad rumania-noroeste) '(timisoara zerind))
(probar "vecinas-sin-tierra en el mapa entero" (vecinas-sin-tierra 'bucharest rumania) '(pitesti urziceni))
(probar "vecinas-sin-tierra tras la lluvia" (vecinas-sin-tierra 'arad rumania-tras-la-lluvia) '(sibiu))
(probar "tierra-total-desde" (tierra-total-desde 'sibiu rumania-noroeste) 90)
(probar "tierra-total-desde en el mapa entero" (tierra-total-desde 'bucharest rumania) 45)
(probar "tierra-total-desde tras la lluvia" (tierra-total-desde 'lugoj rumania-tras-la-lluvia) 95)
(probar "tierra-total-desde en el este" (tierra-total-desde 'iasi rumania-este) 40)
