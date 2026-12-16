; fuentes: —
;;; propuesto
; Un mapa bien formado: cada tramo tiene su vuelta con los mismos datos,
; los datos tienen sentido, y se sabe qué ciudades quedaron sin carreteras.
; Las mismas preguntas sirven para un mapa escrito a mano, con errores.
(define rumania-noroeste
  '((arad (sibiu 140 50) (timisoara 118 0) (zerind 75 0))
    (oradea (sibiu 151 10) (zerind 71 15))
    (rimnicu-vilcea (sibiu 80 30))
    (sibiu (arad 140 50) (oradea 151 10) (rimnicu-vilcea 80 30))
    (timisoara (arad 118 0))
    (zerind (arad 75 0) (oradea 71 15))))

; Un mapa con errores: falta una vuelta, y una ciudad no tiene tramos.
(define mapa-con-errores
  '((arad (sibiu 140 50) (zerind 75 0))
    (sibiu (arad 140 50))
    (zerind)))

; La barrera del tramo y la del mapa (ejemplo 7-1-mapa, dadas).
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

; filtrar y todos?, de la sección 5.4 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; tramo-entre, del ejercicio 7-1-01 (dada).
; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; A. simetrico?: si cada tramo de cada ciudad tiene su vuelta, un tramo
;    de su destino hasta esa ciudad, con los mismos km y la misma tierra.
;    (simetrico? rumania-noroeste) ; ⇒ #t
;    (simetrico? mapa-con-errores) ; ⇒ #f
; firma: mapa -> booleano
(define (simetrico? mapa)
  ...)

; B. datos-validos?: si en cada tramo los km son positivos y la tierra
;    está entre 0 y los km.
;    (datos-validos? rumania-noroeste) ; ⇒ #t
; firma: mapa -> booleano
(define (datos-validos? mapa)
  ...)

; C. ciudades-aisladas: las ciudades cuya fila no tiene tramos, en el
;    orden de la tabla.
;    (ciudades-aisladas mapa-con-errores) ; ⇒ (zerind)
; firma: mapa -> (lista-de ciudad)
(define (ciudades-aisladas mapa)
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; con-vuelta?: si el tramo t, que sale de la ciudad, tiene su vuelta con
; los mismos datos. Sin vuelta, and da #f sin mirar los números.
; firma: ciudad tramo mapa -> booleano
(define (con-vuelta? ciudad t mapa)
  (let ((vuelta (tramo-entre (tramo-destino t) ciudad mapa)))
    (and vuelta
         (= (tramo-km vuelta) (tramo-km t))
         (= (tramo-tierra vuelta) (tramo-tierra t)))))

; firma: mapa -> booleano
(define (simetrico? mapa)
  (todos? (lambda (c)
            (todos? (lambda (t) (con-vuelta? c t mapa))
                    (tramos-desde c mapa)))
          (ciudades mapa)))

; firma: tramo -> booleano
(define (tramo-valido? t)
  (and (> (tramo-km t) 0)
       (<= 0 (tramo-tierra t) (tramo-km t))))

; firma: mapa -> booleano
(define (datos-validos? mapa)
  (todos? (lambda (c) (todos? tramo-valido? (tramos-desde c mapa)))
          (ciudades mapa)))

; firma: mapa -> (lista-de ciudad)
(define (ciudades-aisladas mapa)
  (filtrar (lambda (c) (null? (tramos-desde c mapa)))
           (ciudades mapa)))
;;; alternativa con-equal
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; La vuelta esperada se arma con el constructor y se compara entera con
; equal?: un tramo es una lista, y dos tramos con los mismos datos son
; iguales.
; firma: ciudad tramo mapa -> booleano
(define (con-vuelta? ciudad t mapa)
  (equal? (tramo-entre (tramo-destino t) ciudad mapa)
          (crea-tramo ciudad (tramo-km t) (tramo-tierra t))))

; firma: mapa -> booleano
(define (simetrico? mapa)
  (todos? (lambda (c)
            (todos? (lambda (t) (con-vuelta? c t mapa))
                    (tramos-desde c mapa)))
          (ciudades mapa)))

; firma: mapa -> booleano
(define (datos-validos? mapa)
  (todos? (lambda (c)
            (todos? (lambda (t) (and (> (tramo-km t) 0)
                                     (>= (tramo-tierra t) 0)
                                     (<= (tramo-tierra t) (tramo-km t))))
                    (tramos-desde c mapa)))
          (ciudades mapa)))

; firma: mapa -> (lista-de ciudad)
(define (ciudades-aisladas mapa)
  (filtrar (lambda (c) (null? (vecinas c mapa)))
           (ciudades mapa)))
;;; alternativa contando-los-malos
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: ciudad (lista-de tramo) -> (o-falso tramo)
(define (tramo-hacia b tramos)
  (cond ((null? tramos) #f)
        ((eq? (tramo-destino (car tramos)) b) (car tramos))
        (else (tramo-hacia b (cdr tramos)))))

; firma: ciudad ciudad mapa -> (o-falso tramo)
(define (tramo-entre a b mapa)
  (tramo-hacia b (tramos-desde a mapa)))

; Una pregunta por todos es una pregunta por ninguno: el mapa es
; simétrico si no hay ninguna ciudad con un tramo sin vuelta.
; firma: ciudad tramo mapa -> booleano
(define (sin-vuelta? ciudad t mapa)
  (let ((vuelta (tramo-entre (tramo-destino t) ciudad mapa)))
    (not (and vuelta
              (= (tramo-km vuelta) (tramo-km t))
              (= (tramo-tierra vuelta) (tramo-tierra t))))))

; firma: mapa -> booleano
(define (simetrico? mapa)
  (null? (filtrar (lambda (c)
                    (not (null? (filtrar (lambda (t) (sin-vuelta? c t mapa))
                                         (tramos-desde c mapa)))))
                  (ciudades mapa))))

; firma: tramo -> booleano
(define (tramo-invalido? t)
  (or (<= (tramo-km t) 0)
      (< (tramo-tierra t) 0)
      (> (tramo-tierra t) (tramo-km t))))

; firma: mapa -> booleano
(define (datos-validos? mapa)
  (null? (filtrar (lambda (c)
                    (not (null? (filtrar tramo-invalido? (tramos-desde c mapa)))))
                  (ciudades mapa))))

; firma: mapa -> (lista-de ciudad)
(define (ciudades-aisladas mapa)
  (filtrar (lambda (c) (null? (tramos-desde c mapa)))
           (ciudades mapa)))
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
(define sin-vuelta '((arad (sibiu 140 50) (zerind 75 0)) (sibiu (arad 140 50)) (zerind)))
(define vuelta-con-otros-km '((oradea (zerind 71 15)) (zerind (oradea 17 15))))
(define vuelta-con-otra-tierra '((oradea (zerind 71 15)) (zerind (oradea 71 51))))
(define destino-sin-fila '((sibiu (fagaras 99 0) (rimnicu-vilcea 80 30)) (rimnicu-vilcea (sibiu 80 30))))
(define tierra-de-mas '((lugoj (mehadia 70 80)) (mehadia (lugoj 70 80))))
(define tierra-negativa '((iasi (neamt 87 -40)) (neamt (iasi 87 -40))))
(define largo-cero '((iasi (vaslui 0 0)) (vaslui (iasi 0 0))))
(define todo-de-tierra '((lugoj (mehadia 70 70)) (mehadia (lugoj 70 70))))
(define dos-aisladas '((giurgiu) (pitesti (bucharest 101 0)) (neamt) (bucharest (pitesti 101 0))))
(probar "simetrico? el noroeste" (simetrico? rumania-noroeste) #t)
(probar "simetrico? el mapa entero" (simetrico? rumania) #t)
(probar "simetrico? el este, con una aislada" (simetrico? rumania-este) #t)
(probar "simetrico? tras la lluvia" (simetrico? rumania-tras-la-lluvia) #t)
(probar "simetrico? un tramo sin vuelta" (simetrico? sin-vuelta) #f)
(probar "simetrico? una vuelta con otros km" (simetrico? vuelta-con-otros-km) #f)
(probar "simetrico? una vuelta con otra tierra" (simetrico? vuelta-con-otra-tierra) #f)
(probar "simetrico? un destino sin fila" (simetrico? destino-sin-fila) #f)
(probar "simetrico? datos inválidos pero iguales" (simetrico? tierra-de-mas) #t)
(probar "simetrico? el mapa vacío" (simetrico? '()) #t)
(probar "datos-validos? el noroeste" (datos-validos? rumania-noroeste) #t)
(probar "datos-validos? el mapa entero" (datos-validos? rumania) #t)
(probar "datos-validos? tras la lluvia" (datos-validos? rumania-tras-la-lluvia) #t)
(probar "datos-validos? tierra igual al largo" (datos-validos? todo-de-tierra) #t)
(probar "datos-validos? tierra mayor que el largo" (datos-validos? tierra-de-mas) #f)
(probar "datos-validos? tierra negativa" (datos-validos? tierra-negativa) #f)
(probar "datos-validos? largo cero" (datos-validos? largo-cero) #f)
(probar "datos-validos? sin vuelta pero con datos buenos" (datos-validos? sin-vuelta) #t)
(probar "datos-validos? el mapa vacío" (datos-validos? '()) #t)
(probar "ciudades-aisladas ninguna" (ciudades-aisladas rumania) '())
(probar "ciudades-aisladas en el este" (ciudades-aisladas rumania-este) '(giurgiu))
(probar "ciudades-aisladas una" (ciudades-aisladas sin-vuelta) '(zerind))
(probar "ciudades-aisladas dos, en orden" (ciudades-aisladas dos-aisladas) '(giurgiu neamt))
(probar "ciudades-aisladas del mapa vacío" (ciudades-aisladas '()) '())
