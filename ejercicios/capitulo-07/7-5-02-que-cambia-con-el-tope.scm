; fuentes: —
;;; contexto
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

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> (o-falso recorrido)
(define (busqueda-con-agenda agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (busqueda-con-agenda (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          objetivo?
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  (busqueda-con-agenda (list (list inicio)) objetivo? combinacion mapa '()))

; firma: (lista-de ciudad) mapa -> agenda
(define (extensiones-sin-ciclos camino mapa)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad camino)))
                (vecinas (extremo camino) mapa))))

; firma: mapa -> (agenda agenda -> agenda)
(define (por-longitud mapa)
  (lambda (nuevos agenda)
    (sort (append agenda nuevos)
          (lambda (a b)
            (< (longitud-del-recorrido a mapa)
               (longitud-del-recorrido b mapa))))))

; firma: numero mapa -> (agenda agenda -> agenda)
(define (por-longitud-con-tope tope mapa)
  (lambda (nuevos agenda)
    ((por-longitud mapa)
     (filtrar (lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))
              nuevos)
     agenda)))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (sin-ciclos-con-agenda agenda objetivo? combinacion mapa)
  (cond ((null? agenda) #f)
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (sin-ciclos-con-agenda
          (combinacion (extensiones-sin-ciclos (car agenda) mapa) (cdr agenda))
          objetivo?
          combinacion
          mapa))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda-sin-ciclos inicio objetivo? combinacion mapa)
  (sin-ciclos-con-agenda (list (list inicio)) objetivo? combinacion mapa))

; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-mas-corta origen destino tope mapa)
  (busqueda-sin-ciclos origen
                       (lambda (ciudad) (eq? ciudad destino))
                       (por-longitud-con-tope tope mapa)
                       mapa))

; firma: ciudad ciudad numero mapa -> (o-falso (lista-de valor))
(define (informe-de-ruta origen destino tope mapa)
  (let ((ruta (ruta-mas-corta origen destino tope mapa)))
    (if ruta
        (list ruta
              (longitud-del-recorrido ruta mapa)
              (tierra-del-recorrido ruta mapa))
        #f)))

; La búsqueda con la lista de visitadas, la de la sección 7.4, con la
; agenda ordenada y el tope.
; firma: ciudad ciudad numero mapa -> (o-falso recorrido)
(define (ruta-con-visitadas origen destino tope mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-longitud-con-tope tope mapa)
            mapa))
;;; predecir
(informe-de-ruta 'arad 'bucharest 1000 rumania) ; ⇒ ((arad sibiu rimnicu-vilcea pitesti bucharest) 418 100)
; Un tope de 1000 no limita nada: es la ruta más corta del mapa, la de 418 km, con 100 de tierra.
(informe-de-ruta 'arad 'bucharest 100 rumania) ; ⇒ ((arad sibiu rimnicu-vilcea pitesti bucharest) 418 100)
; La misma: su tierra es justo 100, y un camino con tanta tierra como el tope no lo pasa.
(informe-de-ruta 'arad 'bucharest 99 rumania)  ; ⇒ ((arad sibiu fagaras bucharest) 450 75)
; Con un kilómetro de tierra menos, la de 418 queda afuera. La siguiente en longitud es la de fagaras, 450 km con 75 de tierra.
(informe-de-ruta 'arad 'bucharest 74 rumania)  ; ⇒ ((arad zerind oradea sibiu fagaras bucharest) 607 50)
; Por fagaras ya no se puede. A sibiu se llega dando la vuelta por zerind y oradea, con 25 de tierra en lugar de 50, y desde ahí por fagaras: 607 km con 50.
(informe-de-ruta 'arad 'bucharest 49 rumania)  ; ⇒ ((arad timisoara lugoj mehadia drobeta craiova pitesti bucharest) 733 25)
; Toda ruta que pasa por sibiu lleva al menos 50 de tierra. Queda la del sur, por timisoara, lugoj, mehadia, drobeta, craiova y pitesti: 733 km con 25.
(informe-de-ruta 'arad 'bucharest 24 rumania)  ; ⇒ #f
; Las cuatro rutas de la escalera llevan 25 o más, y cualquier otra también: no hay ruta, y la respuesta es #f.
(ruta-mas-corta 'arad 'bucharest 0 rumania)    ; ⇒ #f
; Con tope 0 solo sirven los caminos todos de asfalto, y a bucharest no llega ninguno.
(ruta-mas-corta 'arad 'timisoara 0 rumania)    ; ⇒ (arad timisoara)
; La carretera de arad a timisoara es toda de asfalto, así que con tope 0 hay ruta.
(ruta-mas-corta 'bucharest 'arad 75 rumania)   ; ⇒ (bucharest fagaras sibiu arad)
; Es la ruta de 450 km, dada vuelta: el mapa es no dirigido, y la longitud y la tierra son las mismas en los dos sentidos.
(informe-de-ruta 'sibiu 'bucharest 25 rumania) ; ⇒ ((sibiu fagaras bucharest) 310 25)
; Por rimnicu-vilcea y pitesti son 278 km, pero con 50 de tierra. Por fagaras son 310 km, con 25.
(ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste) ; ⇒ (arad zerind oradea sibiu rimnicu-vilcea)
; El contraejemplo de la sección: la ruta directa lleva 80 de tierra, y la que da la vuelta, 55.
(ruta-con-visitadas 'arad 'rimnicu-vilcea 60 rumania-noroeste) ; ⇒ #f
; Con la lista de visitadas, sibiu se visita con el camino directo, que trae 50 de tierra; cuando llega el camino por oradea, sibiu ya está visitada y se descarta. Se pierde la única ruta.
(ruta-con-visitadas 'arad 'bucharest 60 rumania) ; ⇒ (arad timisoara lugoj mehadia drobeta craiova pitesti bucharest)
; Aquí no da #f sino una ruta peor: la de 733 km, cuando la más corta dentro del tope mide 607. Le pasa lo mismo que en el noroeste: sibiu queda visitada por el camino directo.
(ruta-con-visitadas 'arad 'bucharest 1000 rumania) ; ⇒ (arad sibiu rimnicu-vilcea pitesti bucharest)
; Sin un tope que limite, la lista de visitadas no pierde nada: el primer camino que llega a cada ciudad es el más corto hasta ella.
;;; clasificar
; opciones: siempre, a veces, nunca
"Al bajar el tope, la ruta más corta se acorta." ; ⇒ nunca
; Con un tope menor sirven los mismos caminos o menos, nunca otros nuevos: la más corta entre menos caminos no puede ser más corta.
"Al bajar el tope, la ruta más corta cambia." ; ⇒ a veces
; De 1000 a 100 no cambia; de 100 a 99, sí. Cambia cuando la ruta que se tenía pasa el tope nuevo.
"Al subir el tope, si había una ruta, sigue habiendo una." ; ⇒ siempre
; La ruta que había sigue sin pasar el tope nuevo, que es mayor.
"Con tope 0, ruta-mas-corta encuentra una ruta." ; ⇒ a veces
; Solo si hay un camino todo de asfalto: de arad a timisoara sí, de arad a bucharest no.
"La ruta que devuelve ruta-mas-corta pasa dos veces por la misma ciudad." ; ⇒ nunca
; Las extensiones sin ciclos nunca agregan una ciudad que ya está en el camino.
"Con un tope que no limita, ruta-con-visitadas da una ruta tan corta como la de ruta-mas-corta." ; ⇒ siempre
; Sin tope, la primera vez que la agenda ordenada saca un camino a una ciudad, es el más corto hasta ella: los que llegan después son más largos, y descartarlos no pierde nada.
"Con un tope que limita, ruta-con-visitadas da una ruta más larga que la más corta, o #f habiendo ruta." ; ⇒ a veces
; De arad a bucharest con tope 60 da una peor, y con tope 75 da la correcta. Que falle depende de si la ciudad que queda visitada primero es la que trae demasiada tierra.
