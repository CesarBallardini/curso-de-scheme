; fuentes: HtDP2e-ej-167, HtDP2e-ej-168, HtDP2e-ej-169, HtDP2e-ej-170, PY-sp22-lab12.city
;;; propuesto
; La recursión del capítulo 3, sobre listas cuyos elementos son
; registros. Los constructores y los selectores ya están escritos.
; Escribir:
; - suma-de-abscisas: la suma de las abscisas de una lista de puntos;
; - puntos-subidos: la lista con cada punto una unidad más arriba;
; - puntos-en-el-rectangulo: los puntos de la lista que caen en el
;   rectángulo de esquinas (0, 0) y (ancho, alto), bordes incluidos;
; - telefonos-con-area: la lista de teléfonos con la característica
;   vieja cambiada por la nueva; los demás quedan igual;
; - distancia-entre: la distancia entre dos ciudades, la raíz de la suma
;   de los cuadrados de las diferencias de latitud y de longitud;
; - ciudad-mas-cercana: la ciudad de una lista no vacía más cercana a la
;   latitud y la longitud dadas.
; (suma-de-abscisas (list (crea-punto 1 2) (crea-punto 5 -1))) ; ⇒ 6
; (puntos-subidos (list (crea-punto 1 2))) ; ⇒ ((punto 1 3))

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; Un teléfono: (telefono area numero), con la característica y el número.
; firma: natural natural -> telefono
(define (crea-telefono area numero)
  (list 'telefono area numero))

; firma: telefono -> natural
(define (telefono-area t)
  (cadr t))

; firma: telefono -> natural
(define (telefono-numero t)
  (caddr t))

; Una ciudad: (ciudad nombre latitud longitud), en grados.
; firma: cadena numero numero -> ciudad
(define (crea-ciudad nombre latitud longitud)
  (list 'ciudad nombre latitud longitud))

; firma: ciudad -> cadena
(define (ciudad-nombre c)
  (cadr c))

; firma: ciudad -> numero
(define (ciudad-latitud c)
  (caddr c))

; firma: ciudad -> numero
(define (ciudad-longitud c)
  (cadddr c))

; firma: (lista-de punto) -> numero
(define (suma-de-abscisas l)
  ...)

; firma: (lista-de punto) -> (lista-de punto)
(define (puntos-subidos l)
  ...)

; firma: (lista-de punto) numero numero -> (lista-de punto)
(define (puntos-en-el-rectangulo l ancho alto)
  ...)

; firma: (lista-de telefono) natural natural -> (lista-de telefono)
(define (telefonos-con-area l vieja nueva)
  ...)

; firma: ciudad ciudad -> numero
(define (distancia-entre c1 c2)
  ...)

; firma: (lista-de ciudad) numero numero -> ciudad
(define (ciudad-mas-cercana l latitud longitud)
  ...)
;;; solucion
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: natural natural -> telefono
(define (crea-telefono area numero)
  (list 'telefono area numero))

; firma: telefono -> natural
(define (telefono-area t)
  (cadr t))

; firma: telefono -> natural
(define (telefono-numero t)
  (caddr t))

; firma: cadena numero numero -> ciudad
(define (crea-ciudad nombre latitud longitud)
  (list 'ciudad nombre latitud longitud))

; firma: ciudad -> cadena
(define (ciudad-nombre c)
  (cadr c))

; firma: ciudad -> numero
(define (ciudad-latitud c)
  (caddr c))

; firma: ciudad -> numero
(define (ciudad-longitud c)
  (cadddr c))

; Molde «acumular»: car y cdr recorren la lista; punto-x mira el punto.
; firma: (lista-de punto) -> numero
(define (suma-de-abscisas l)
  (if (null? l)
      0
      (+ (punto-x (car l)) (suma-de-abscisas (cdr l)))))

; firma: punto -> punto
(define (punto-subido p)
  (crea-punto (punto-x p) (+ (punto-y p) 1)))

; Molde «transformar»: una función de punto a punto, aplicada a cada uno.
; firma: (lista-de punto) -> (lista-de punto)
(define (puntos-subidos l)
  (if (null? l)
      '()
      (cons (punto-subido (car l)) (puntos-subidos (cdr l)))))

; firma: punto numero numero -> booleano
(define (en-el-rectangulo? p ancho alto)
  (and (<= 0 (punto-x p) ancho)
       (<= 0 (punto-y p) alto)))

; Molde «filtrar», con la pregunta sobre un punto escrita aparte.
; firma: (lista-de punto) numero numero -> (lista-de punto)
(define (puntos-en-el-rectangulo l ancho alto)
  (cond ((null? l) '())
        ((en-el-rectangulo? (car l) ancho alto)
         (cons (car l) (puntos-en-el-rectangulo (cdr l) ancho alto)))
        (else (puntos-en-el-rectangulo (cdr l) ancho alto))))

; firma: telefono natural natural -> telefono
(define (telefono-con-area t vieja nueva)
  (if (= (telefono-area t) vieja)
      (crea-telefono nueva (telefono-numero t))
      t))

; firma: (lista-de telefono) natural natural -> (lista-de telefono)
(define (telefonos-con-area l vieja nueva)
  (if (null? l)
      '()
      (cons (telefono-con-area (car l) vieja nueva)
            (telefonos-con-area (cdr l) vieja nueva))))

; firma: numero numero numero numero -> numero
(define (distancia-al-cuadrado lat1 lon1 lat2 lon2)
  (+ (* (- lat1 lat2) (- lat1 lat2))
     (* (- lon1 lon2) (- lon1 lon2))))

; firma: ciudad ciudad -> numero
(define (distancia-entre c1 c2)
  (sqrt (distancia-al-cuadrado (ciudad-latitud c1) (ciudad-longitud c1)
                               (ciudad-latitud c2) (ciudad-longitud c2))))

; firma: ciudad numero numero -> numero
(define (lejania c latitud longitud)
  (distancia-al-cuadrado (ciudad-latitud c) (ciudad-longitud c) latitud longitud))

; Molde «máximo», sobre una lista no vacía: la de una sola ciudad es
; esa; si no, la primera compite con la mejor del resto. Compara los
; cuadrados de las distancias, sin la raíz: el orden es el mismo.
; firma: (lista-de ciudad) numero numero -> ciudad
(define (ciudad-mas-cercana l latitud longitud)
  (if (null? (cdr l))
      (car l)
      (let ((del-resto (ciudad-mas-cercana (cdr l) latitud longitud)))
        (if (<= (lejania (car l) latitud longitud)
                (lejania del-resto latitud longitud))
            (car l)
            del-resto))))
;;; alternativa con-acumulador
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: natural natural -> telefono
(define (crea-telefono area numero)
  (list 'telefono area numero))

; firma: telefono -> natural
(define (telefono-area t)
  (cadr t))

; firma: telefono -> natural
(define (telefono-numero t)
  (caddr t))

; firma: cadena numero numero -> ciudad
(define (crea-ciudad nombre latitud longitud)
  (list 'ciudad nombre latitud longitud))

; firma: ciudad -> cadena
(define (ciudad-nombre c)
  (cadr c))

; firma: ciudad -> numero
(define (ciudad-latitud c)
  (caddr c))

; firma: ciudad -> numero
(define (ciudad-longitud c)
  (cadddr c))

; Con un let con nombre y un acumulador, como en la sección 3.7.
; firma: (lista-de punto) -> numero
(define (suma-de-abscisas l)
  (let sumar ((resto l) (suma 0))
    (if (null? resto)
        suma
        (sumar (cdr resto) (+ suma (punto-x (car resto)))))))

; firma: (lista-de punto) -> (lista-de punto)
(define (puntos-subidos l)
  (if (null? l)
      '()
      (cons (crea-punto (punto-x (car l)) (+ (punto-y (car l)) 1))
            (puntos-subidos (cdr l)))))

; firma: (lista-de punto) numero numero -> (lista-de punto)
(define (puntos-en-el-rectangulo l ancho alto)
  (cond ((null? l) '())
        ((and (<= 0 (punto-x (car l)) ancho) (<= 0 (punto-y (car l)) alto))
         (cons (car l) (puntos-en-el-rectangulo (cdr l) ancho alto)))
        (else (puntos-en-el-rectangulo (cdr l) ancho alto))))

; firma: (lista-de telefono) natural natural -> (lista-de telefono)
(define (telefonos-con-area l vieja nueva)
  (cond ((null? l) '())
        ((= (telefono-area (car l)) vieja)
         (cons (crea-telefono nueva (telefono-numero (car l)))
               (telefonos-con-area (cdr l) vieja nueva)))
        (else (cons (car l) (telefonos-con-area (cdr l) vieja nueva)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: ciudad ciudad -> numero
(define (distancia-entre c1 c2)
  (sqrt (+ (cuadrado (- (ciudad-latitud c1) (ciudad-latitud c2)))
           (cuadrado (- (ciudad-longitud c1) (ciudad-longitud c2))))))

; La mejor hasta ahora viaja en el acumulador; la lejanía se compara con
; una ciudad armada en el punto pedido, para usar distancia-entre.
; firma: (lista-de ciudad) numero numero -> ciudad
(define (ciudad-mas-cercana l latitud longitud)
  (let ((aqui (crea-ciudad "aquí" latitud longitud)))
    (let buscar ((resto (cdr l)) (mejor (car l)))
      (cond ((null? resto) mejor)
            ((< (distancia-entre (car resto) aqui) (distancia-entre mejor aqui))
             (buscar (cdr resto) (car resto)))
            (else (buscar (cdr resto) mejor))))))
;;; pruebas
(define puntos (list (crea-punto 1 2) (crea-punto 5 -1) (crea-punto 30 40) (crea-punto 0 0)))

(probar "la suma de las abscisas" (suma-de-abscisas puntos) 36)
(probar "la suma de una lista vacía" (suma-de-abscisas '()) 0)
(probar "abscisas negativas y fraccionarias"
        (suma-de-abscisas (list (crea-punto -3 1) (crea-punto 1/2 0)))
        -5/2)
(probar "los puntos subidos"
        (puntos-subidos (list (crea-punto 1 2) (crea-punto 5 -1)))
        (list (crea-punto 1 3) (crea-punto 5 0)))
(probar "subir la vacía" (puntos-subidos '()) '())
(probar "la lista original no cambia"
        (let ((subidos (puntos-subidos puntos)))
          (list (punto-y (car subidos)) (punto-y (car puntos))))
        '(3 2))
(probar "los puntos en el rectángulo"
        (puntos-en-el-rectangulo puntos 10 5)
        (list (crea-punto 1 2) (crea-punto 0 0)))
(probar "los bordes cuentan"
        (puntos-en-el-rectangulo (list (crea-punto 10 5) (crea-punto 10 6) (crea-punto -1 0)) 10 5)
        (list (crea-punto 10 5)))
(probar "un rectángulo grande los tiene a casi todos"
        (puntos-en-el-rectangulo puntos 100 100)
        (list (crea-punto 1 2) (crea-punto 30 40) (crea-punto 0 0)))

(define agenda
  (list (crea-telefono 342 4551234) (crea-telefono 11 43216789) (crea-telefono 342 155001)))

(probar "cambiar una característica"
        (telefonos-con-area agenda 342 3424)
        (list (crea-telefono 3424 4551234) (crea-telefono 11 43216789) (crea-telefono 3424 155001)))
(probar "una característica que no está"
        (telefonos-con-area agenda 223 2234)
        agenda)
(probar "la agenda vacía" (telefonos-con-area '() 342 3424) '())
(probar "la agenda original no cambia"
        (let ((nueva (telefonos-con-area agenda 342 3424)))
          (list (telefono-area (car nueva)) (telefono-area (car agenda))))
        '(3424 342))

(define santa-fe (crea-ciudad "Santa Fe" -31.63 -60.70))
(define parana (crea-ciudad "Paraná" -31.73 -60.53))
(define rosario (crea-ciudad "Rosario" -32.95 -60.64))
(define rafaela (crea-ciudad "Rafaela" -31.25 -61.49))
(define reconquista (crea-ciudad "Reconquista" -29.15 -59.65))
(define litoral (list rosario santa-fe rafaela parana reconquista))

(probar-aprox "la distancia entre dos ciudades" (distancia-entre santa-fe parana) 0.1972308292331624 1e-9)
(probar-aprox "en el otro orden" (distancia-entre parana santa-fe) 0.1972308292331624 1e-9)
(probar-aprox "otra distancia" (distancia-entre santa-fe rosario) 1.3213629327327183 1e-9)
(probar-aprox "de una ciudad a sí misma" (distancia-entre rafaela rafaela) 0 1e-9)
(probar "la más cercana a un punto" (ciudad-mas-cercana litoral -31.6 -60.75) santa-fe)
(probar "la más cercana, al norte" (ciudad-mas-cercana litoral -29.5 -60.0) reconquista)
(probar "la más cercana es la primera" (ciudad-mas-cercana litoral -33.0 -60.7) rosario)
(probar "la más cercana es la última" (ciudad-mas-cercana litoral -28.0 -59.0) reconquista)
(probar "una lista de una ciudad" (ciudad-mas-cercana (list parana) 0 0) parana)
(probar "el nombre de la más cercana"
        (ciudad-nombre (ciudad-mas-cercana litoral -31.3 -61.4))
        "Rafaela")
