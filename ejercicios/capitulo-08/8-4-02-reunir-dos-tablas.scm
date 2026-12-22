; fuentes: HtDP2e-ej-411
;;; propuesto
; Las barreras de los tres registros y de la base (ejemplo
; 8-1-biblioteca, dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))
; firma: libro -> cadena
(define (libro-titulo l) (cadr l))
; firma: libro -> simbolo
(define (libro-autor l) (caddr l))
; firma: libro -> natural
(define (libro-anio l) (cadddr l))
; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: socio -> natural
(define (socio-numero s) (car s))
; firma: socio -> cadena
(define (socio-nombre s) (cadr s))
; firma: socio -> simbolo
(define (socio-barrio s) (caddr s))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: prestamo -> natural
(define (prestamo-codigo p) (car p))
; firma: prestamo -> natural
(define (prestamo-numero p) (cadr p))
; firma: prestamo -> dia
(define (prestamo-salida p) (caddr p))
; firma: prestamo -> (o-falso dia)
(define (prestamo-devolucion p) (cadddr p))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))
; firma: base -> (lista-de socio)
(define (base-socios b) (cadr b))
; firma: base -> (lista-de prestamo)
(define (base-prestamos b) (caddr b))

; Las dos bases que se ven: la del texto y la de la biblioteca de una
; escuela. Los títulos, los autores y los socios son inventados.
(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

(define esquema-de-libros '(codigo titulo autor anio genero))
(define esquema-de-socios '(numero nombre barrio))
(define esquema-de-prestamos '(codigo numero salida devolucion))

; Una fila por libro, armada con los selectores, en el orden del esquema.
; firma: (lista-de libro) -> tabla
(define (tabla-de-libros libros)
  (crea-tabla esquema-de-libros
              (map (lambda (l)
                     (list (libro-codigo l) (libro-titulo l) (libro-autor l)
                           (libro-anio l) (libro-genero l)))
                   libros)))

; firma: (lista-de socio) -> tabla
(define (tabla-de-socios socios)
  (crea-tabla esquema-de-socios
              (map (lambda (s)
                     (list (socio-numero s) (socio-nombre s) (socio-barrio s)))
                   socios)))

; firma: (lista-de prestamo) -> tabla
(define (tabla-de-prestamos prestamos)
  (crea-tabla esquema-de-prestamos
              (map (lambda (p)
                     (list (prestamo-codigo p) (prestamo-numero p)
                           (prestamo-salida p) (prestamo-devolucion p)))
                   prestamos)))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; La solución de referencia del ejercicio 8-4-01 (dada).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; Las filas sin repetir: una fila se saltea si vuelve a aparecer más
; adelante.
; firma: (lista-de fila) -> (lista-de fila)
(define (sin-repetidas filas)
  (cond ((null? filas) '())
        ((pertenece? (car filas) (cdr filas)) (sin-repetidas (cdr filas)))
        (else (cons (car filas) (sin-repetidas (cdr filas))))))

; firma: tabla tabla -> (tabla o simbolo)
(define (union-de-tablas t1 t2)
  (if (equal? (tabla-esquema t1) (tabla-esquema t2))
      (crea-tabla (tabla-esquema t1)
                  (sin-repetidas (append (tabla-filas t1) (tabla-filas t2))))
      'esquemas-distintos))

; A. reunion: recibe el nombre de una columna que tienen las dos tablas.
;    Su esquema es el de t1 seguido del de t2 sin esa columna, y tiene
;    una fila por cada par de filas, una de t1 y una de t2, que tienen
;    el mismo valor en esa columna: la de t1 seguida de la de t2 sin esa
;    celda. Las filas, en cualquier orden. Si a alguna de las dos le
;    falta la columna, el símbolo columna-inexistente. Se supone que las
;    dos tablas no comparten ningún otro nombre de columna.
;    (reunion 'clave
;             (crea-tabla '(clave x) '((1 a) (2 b) (1 c)))
;             (crea-tabla '(y clave) '((p 1) (q 3) (r 1))))
;    ; ⇒ ((clave x y) (1 a p) (1 a r) (1 c p) (1 c r)),
;    ;   con las filas en cualquier orden
; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  ...)

; B. prestamos-completos: la tabla de los socios reunida con la de los
;    préstamos por numero, y el resultado reunido con la de los libros
;    por codigo. Su esquema es
;    (numero nombre barrio codigo salida devolucion titulo autor anio genero)
;    y tiene una fila por préstamo.
; firma: base -> tabla
(define (prestamos-completos b)
  ...)

; C. titulos-por-socio: la tabla (nombre titulo), con el nombre del
;    socio y el título del libro de cada préstamo, abierto o no.
;    Atención: un socio sin préstamos no aparece en ninguna fila,
;    porque la reunión solo deja los pares que coinciden.
;    (titulos-por-socio biblioteca-del-barrio)
;    ; ⇒ una tabla de esquema (nombre titulo) con 10 filas, entre ellas
;    ;   ("Ana Lucero" "El faro de arena")
; firma: base -> tabla
(define (titulos-por-socio b)
  ...)

; D. titulos-leidos-en: la tabla (titulo) con los títulos que se
;    llevaron, alguna vez, los socios de un barrio, cada uno una sola
;    vez.
;    (titulos-leidos-en 'candioti biblioteca-del-barrio)
;    ; ⇒ ((titulo) ("El faro de arena") ("Historia de un puerto")
;    ;    ("La casa de los jacarandás") ("Poemas para leer en el colectivo")),
;    ;   con las filas en cualquier orden
; firma: simbolo base -> tabla
(define (titulos-leidos-en barrio b)
  ...)
;;; solucion
; Las barreras de los tres registros y de la base (ejemplo
; 8-1-biblioteca, dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))
; firma: libro -> cadena
(define (libro-titulo l) (cadr l))
; firma: libro -> simbolo
(define (libro-autor l) (caddr l))
; firma: libro -> natural
(define (libro-anio l) (cadddr l))
; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: socio -> natural
(define (socio-numero s) (car s))
; firma: socio -> cadena
(define (socio-nombre s) (cadr s))
; firma: socio -> simbolo
(define (socio-barrio s) (caddr s))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: prestamo -> natural
(define (prestamo-codigo p) (car p))
; firma: prestamo -> natural
(define (prestamo-numero p) (cadr p))
; firma: prestamo -> dia
(define (prestamo-salida p) (caddr p))
; firma: prestamo -> (o-falso dia)
(define (prestamo-devolucion p) (cadddr p))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))
; firma: base -> (lista-de socio)
(define (base-socios b) (cadr b))
; firma: base -> (lista-de prestamo)
(define (base-prestamos b) (caddr b))

; Las dos bases que se ven: la del texto y la de la biblioteca de una
; escuela. Los títulos, los autores y los socios son inventados.
(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

(define esquema-de-libros '(codigo titulo autor anio genero))
(define esquema-de-socios '(numero nombre barrio))
(define esquema-de-prestamos '(codigo numero salida devolucion))

; Una fila por libro, armada con los selectores, en el orden del esquema.
; firma: (lista-de libro) -> tabla
(define (tabla-de-libros libros)
  (crea-tabla esquema-de-libros
              (map (lambda (l)
                     (list (libro-codigo l) (libro-titulo l) (libro-autor l)
                           (libro-anio l) (libro-genero l)))
                   libros)))

; firma: (lista-de socio) -> tabla
(define (tabla-de-socios socios)
  (crea-tabla esquema-de-socios
              (map (lambda (s)
                     (list (socio-numero s) (socio-nombre s) (socio-barrio s)))
                   socios)))

; firma: (lista-de prestamo) -> tabla
(define (tabla-de-prestamos prestamos)
  (crea-tabla esquema-de-prestamos
              (map (lambda (p)
                     (list (prestamo-codigo p) (prestamo-numero p)
                           (prestamo-salida p) (prestamo-devolucion p)))
                   prestamos)))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; La solución de referencia del ejercicio 8-4-01 (dada).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; Las filas sin repetir: una fila se saltea si vuelve a aparecer más
; adelante.
; firma: (lista-de fila) -> (lista-de fila)
(define (sin-repetidas filas)
  (cond ((null? filas) '())
        ((pertenece? (car filas) (cdr filas)) (sin-repetidas (cdr filas)))
        (else (cons (car filas) (sin-repetidas (cdr filas))))))

; firma: tabla tabla -> (tabla o simbolo)
(define (union-de-tablas t1 t2)
  (if (equal? (tabla-esquema t1) (tabla-esquema t2))
      (crea-tabla (tabla-esquema t1)
                  (sin-repetidas (append (tabla-filas t1) (tabla-filas t2))))
      'esquemas-distintos))

; La fila sin la celda de la posición k.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-posicion k l)
  (if (= k 0)
      (cdr l)
      (cons (car l) (sin-posicion (- k 1) (cdr l)))))

; Para cada fila de t1, una fila nueva por cada fila de t2 que coincide
; con ella en la columna: la de t1 seguida de la de t2 sin esa celda.
; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  (let ((k1 (posicion-de-columna nombre (tabla-esquema t1)))
        (k2 (posicion-de-columna nombre (tabla-esquema t2))))
    (if (and k1 k2)
        (crea-tabla
         (append (tabla-esquema t1) (sin-posicion k2 (tabla-esquema t2)))
         (plegar-derecha
          (lambda (f1 resto)
            (append (map (lambda (f2) (append f1 (sin-posicion k2 f2)))
                         (filtrar (lambda (f2)
                                    (equal? (list-ref f1 k1) (list-ref f2 k2)))
                                  (tabla-filas t2)))
                    resto))
          '()
          (tabla-filas t1)))
        'columna-inexistente)))

; firma: base -> tabla
(define (prestamos-completos b)
  (reunion 'codigo
           (reunion 'numero
                    (tabla-de-socios (base-socios b))
                    (tabla-de-prestamos (base-prestamos b)))
           (tabla-de-libros (base-libros b))))

; firma: base -> tabla
(define (titulos-por-socio b)
  (proyeccion-de-columnas '(nombre titulo) (prestamos-completos b)))

; La unión con la tabla vacía del mismo esquema saca las filas
; repetidas.
; firma: simbolo base -> tabla
(define (titulos-leidos-en barrio b)
  (union-de-tablas
   (proyeccion-de-columnas
    '(titulo)
    (seleccion-de-filas (columna-igual-a 'barrio barrio) (prestamos-completos b)))
   (crea-tabla '(titulo) '())))
;;; alternativa con-recursion
; Las barreras de los tres registros y de la base (ejemplo
; 8-1-biblioteca, dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))
; firma: libro -> cadena
(define (libro-titulo l) (cadr l))
; firma: libro -> simbolo
(define (libro-autor l) (caddr l))
; firma: libro -> natural
(define (libro-anio l) (cadddr l))
; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: socio -> natural
(define (socio-numero s) (car s))
; firma: socio -> cadena
(define (socio-nombre s) (cadr s))
; firma: socio -> simbolo
(define (socio-barrio s) (caddr s))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: prestamo -> natural
(define (prestamo-codigo p) (car p))
; firma: prestamo -> natural
(define (prestamo-numero p) (cadr p))
; firma: prestamo -> dia
(define (prestamo-salida p) (caddr p))
; firma: prestamo -> (o-falso dia)
(define (prestamo-devolucion p) (cadddr p))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))
; firma: base -> (lista-de socio)
(define (base-socios b) (cadr b))
; firma: base -> (lista-de prestamo)
(define (base-prestamos b) (caddr b))

; Las dos bases que se ven: la del texto y la de la biblioteca de una
; escuela. Los títulos, los autores y los socios son inventados.
(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

(define esquema-de-libros '(codigo titulo autor anio genero))
(define esquema-de-socios '(numero nombre barrio))
(define esquema-de-prestamos '(codigo numero salida devolucion))

; Una fila por libro, armada con los selectores, en el orden del esquema.
; firma: (lista-de libro) -> tabla
(define (tabla-de-libros libros)
  (crea-tabla esquema-de-libros
              (map (lambda (l)
                     (list (libro-codigo l) (libro-titulo l) (libro-autor l)
                           (libro-anio l) (libro-genero l)))
                   libros)))

; firma: (lista-de socio) -> tabla
(define (tabla-de-socios socios)
  (crea-tabla esquema-de-socios
              (map (lambda (s)
                     (list (socio-numero s) (socio-nombre s) (socio-barrio s)))
                   socios)))

; firma: (lista-de prestamo) -> tabla
(define (tabla-de-prestamos prestamos)
  (crea-tabla esquema-de-prestamos
              (map (lambda (p)
                     (list (prestamo-codigo p) (prestamo-numero p)
                           (prestamo-salida p) (prestamo-devolucion p)))
                   prestamos)))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; La solución de referencia del ejercicio 8-4-01 (dada).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; Las filas sin repetir: una fila se saltea si vuelve a aparecer más
; adelante.
; firma: (lista-de fila) -> (lista-de fila)
(define (sin-repetidas filas)
  (cond ((null? filas) '())
        ((pertenece? (car filas) (cdr filas)) (sin-repetidas (cdr filas)))
        (else (cons (car filas) (sin-repetidas (cdr filas))))))

; firma: tabla tabla -> (tabla o simbolo)
(define (union-de-tablas t1 t2)
  (if (equal? (tabla-esquema t1) (tabla-esquema t2))
      (crea-tabla (tabla-esquema t1)
                  (sin-repetidas (append (tabla-filas t1) (tabla-filas t2))))
      'esquemas-distintos))

; La fila sin la celda de la posición k.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-posicion k l)
  (if (= k 0)
      (cdr l)
      (cons (car l) (sin-posicion (- k 1) (cdr l)))))

; Las filas reunidas de una fila f1 con las filas de t2 que coinciden.
; firma: fila natural (lista-de fila) natural -> (lista-de fila)
(define (pares-de-una-fila f1 k1 filas2 k2)
  (cond ((null? filas2) '())
        ((equal? (list-ref f1 k1) (list-ref (car filas2) k2))
         (cons (append f1 (sin-posicion k2 (car filas2)))
               (pares-de-una-fila f1 k1 (cdr filas2) k2)))
        (else (pares-de-una-fila f1 k1 (cdr filas2) k2))))

; Una fila de t1 por vez, y lo suyo delante de lo del resto.
; firma: (lista-de fila) natural (lista-de fila) natural -> (lista-de fila)
(define (filas-reunidas filas1 k1 filas2 k2)
  (if (null? filas1)
      '()
      (append (pares-de-una-fila (car filas1) k1 filas2 k2)
              (filas-reunidas (cdr filas1) k1 filas2 k2))))

; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  (let ((k1 (posicion-de-columna nombre (tabla-esquema t1)))
        (k2 (posicion-de-columna nombre (tabla-esquema t2))))
    (if (and k1 k2)
        (crea-tabla (append (tabla-esquema t1) (sin-posicion k2 (tabla-esquema t2)))
                    (filas-reunidas (tabla-filas t1) k1 (tabla-filas t2) k2))
        'columna-inexistente)))

; firma: base -> tabla
(define (prestamos-completos b)
  (reunion 'codigo
           (reunion 'numero
                    (tabla-de-socios (base-socios b))
                    (tabla-de-prestamos (base-prestamos b)))
           (tabla-de-libros (base-libros b))))

; firma: base -> tabla
(define (titulos-por-socio b)
  (proyeccion-de-columnas '(nombre titulo) (prestamos-completos b)))

; La unión con la tabla vacía del mismo esquema saca las filas
; repetidas.
; firma: simbolo base -> tabla
(define (titulos-leidos-en barrio b)
  (union-de-tablas
   (proyeccion-de-columnas
    '(titulo)
    (seleccion-de-filas (columna-igual-a 'barrio barrio) (prestamos-completos b)))
   (crea-tabla '(titulo) '())))
;;; alternativa seleccion-primero
; Las barreras de los tres registros y de la base (ejemplo
; 8-1-biblioteca, dadas).
; firma: natural cadena simbolo natural simbolo -> libro
(define (crea-libro codigo titulo autor anio genero)
  (list codigo titulo autor anio genero))

; firma: libro -> natural
(define (libro-codigo l) (car l))
; firma: libro -> cadena
(define (libro-titulo l) (cadr l))
; firma: libro -> simbolo
(define (libro-autor l) (caddr l))
; firma: libro -> natural
(define (libro-anio l) (cadddr l))
; firma: libro -> simbolo
(define (libro-genero l) (car (cddddr l)))

; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: socio -> natural
(define (socio-numero s) (car s))
; firma: socio -> cadena
(define (socio-nombre s) (cadr s))
; firma: socio -> simbolo
(define (socio-barrio s) (caddr s))

; firma: natural natural dia (o-falso dia) -> prestamo
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

; firma: prestamo -> natural
(define (prestamo-codigo p) (car p))
; firma: prestamo -> natural
(define (prestamo-numero p) (cadr p))
; firma: prestamo -> dia
(define (prestamo-salida p) (caddr p))
; firma: prestamo -> (o-falso dia)
(define (prestamo-devolucion p) (cadddr p))

; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))
; firma: base -> (lista-de socio)
(define (base-socios b) (cadr b))
; firma: base -> (lista-de prestamo)
(define (base-prestamos b) (caddr b))

; Las dos bases que se ven: la del texto y la de la biblioteca de una
; escuela. Los títulos, los autores y los socios son inventados.
(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))

(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))

; filtrar y todos?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; pertenece?, de la sección 3.2 (dada).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; Las tablas con esquema del ejemplo 8-4-tablas-con-esquema (dadas).
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

(define esquema-de-libros '(codigo titulo autor anio genero))
(define esquema-de-socios '(numero nombre barrio))
(define esquema-de-prestamos '(codigo numero salida devolucion))

; Una fila por libro, armada con los selectores, en el orden del esquema.
; firma: (lista-de libro) -> tabla
(define (tabla-de-libros libros)
  (crea-tabla esquema-de-libros
              (map (lambda (l)
                     (list (libro-codigo l) (libro-titulo l) (libro-autor l)
                           (libro-anio l) (libro-genero l)))
                   libros)))

; firma: (lista-de socio) -> tabla
(define (tabla-de-socios socios)
  (crea-tabla esquema-de-socios
              (map (lambda (s)
                     (list (socio-numero s) (socio-nombre s) (socio-barrio s)))
                   socios)))

; firma: (lista-de prestamo) -> tabla
(define (tabla-de-prestamos prestamos)
  (crea-tabla esquema-de-prestamos
              (map (lambda (p)
                     (list (prestamo-codigo p) (prestamo-numero p)
                           (prestamo-salida p) (prestamo-devolucion p)))
                   prestamos)))

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

; La solución de referencia del ejercicio 8-4-01 (dada).
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las columnas que quedan, en el orden de la tabla; cada fila nueva
; tiene sus celdas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; Las filas sin repetir: una fila se saltea si vuelve a aparecer más
; adelante.
; firma: (lista-de fila) -> (lista-de fila)
(define (sin-repetidas filas)
  (cond ((null? filas) '())
        ((pertenece? (car filas) (cdr filas)) (sin-repetidas (cdr filas)))
        (else (cons (car filas) (sin-repetidas (cdr filas))))))

; firma: tabla tabla -> (tabla o simbolo)
(define (union-de-tablas t1 t2)
  (if (equal? (tabla-esquema t1) (tabla-esquema t2))
      (crea-tabla (tabla-esquema t1)
                  (sin-repetidas (append (tabla-filas t1) (tabla-filas t2))))
      'esquemas-distintos))

; La fila sin la celda de la posición k.
; firma: natural (lista-de a) -> (lista-de a)
(define (sin-posicion k l)
  (if (= k 0)
      (cdr l)
      (cons (car l) (sin-posicion (- k 1) (cdr l)))))

; Para cada fila de t1, una fila nueva por cada fila de t2 que coincide
; con ella en la columna: la de t1 seguida de la de t2 sin esa celda.
; firma: simbolo tabla tabla -> (tabla o simbolo)
(define (reunion nombre t1 t2)
  (let ((k1 (posicion-de-columna nombre (tabla-esquema t1)))
        (k2 (posicion-de-columna nombre (tabla-esquema t2))))
    (if (and k1 k2)
        (crea-tabla
         (append (tabla-esquema t1) (sin-posicion k2 (tabla-esquema t2)))
         (plegar-derecha
          (lambda (f1 resto)
            (append (map (lambda (f2) (append f1 (sin-posicion k2 f2)))
                         (filtrar (lambda (f2)
                                    (equal? (list-ref f1 k1) (list-ref f2 k2)))
                                  (tabla-filas t2)))
                    resto))
          '()
          (tabla-filas t1)))
        'columna-inexistente)))

; firma: base -> tabla
(define (prestamos-completos b)
  (reunion 'codigo
           (reunion 'numero
                    (tabla-de-socios (base-socios b))
                    (tabla-de-prestamos (base-prestamos b)))
           (tabla-de-libros (base-libros b))))

; firma: base -> tabla
(define (titulos-por-socio b)
  (proyeccion-de-columnas '(nombre titulo) (prestamos-completos b)))

; Primero los socios del barrio, después las reuniones: se comparan
; menos pares de filas, y el resultado es el mismo.
; firma: simbolo base -> tabla
(define (titulos-leidos-en barrio b)
  (union-de-tablas
   (proyeccion-de-columnas
    '(titulo)
    (reunion 'codigo
             (reunion 'numero
                      (seleccion-de-filas (columna-igual-a 'barrio barrio)
                                          (tabla-de-socios (base-socios b)))
                      (tabla-de-prestamos (base-prestamos b)))
             (tabla-de-libros (base-libros b))))
   (crea-tabla '(titulo) '())))
;;; pruebas
(define biblioteca-del-barrio
  (crea-base
   (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)
         (crea-libro 102 "Cuentos del río Salado" 'ibarra 1979 'cuentos)
         (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)
         (crea-libro 104 "Poemas para leer en el colectivo" 'soria 2003 'poemas)
         (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo)
         (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)
         (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos)
         (crea-libro 108 "El jardín de los números" 'molina 1999 'ensayo))
   (list (crea-socio 1 "Ana Lucero" 'candioti)
         (crea-socio 2 "Bruno Acosta" 'guadalupe)
         (crea-socio 3 "Carla Benítez" 'centro)
         (crea-socio 4 "Diego Funes" 'candioti))
   (list (crea-prestamo 101 1 10 24)
         (crea-prestamo 104 2 12 20)
         (crea-prestamo 102 3 15 40)
         (crea-prestamo 105 1 26 33)
         (crea-prestamo 101 2 30 45)
         (crea-prestamo 106 3 41 #f)
         (crea-prestamo 103 1 44 58)
         (crea-prestamo 104 1 52 #f)
         (crea-prestamo 107 2 55 63)
         (crea-prestamo 102 2 60 #f))))
(define biblioteca-escolar
  (crea-base
   (list (crea-libro 201 "El zorro y la luna" 'ibarra 1979 'cuentos)
         (crea-libro 202 "Mapas de la costa" 'quintana 2008 'ensayo)
         (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela)
         (crea-libro 204 "Versos de recreo" 'soria 2001 'poemas)
         (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela)
         (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela)
         (crea-libro 207 "Rimas del patio" 'soria 2005 'poemas)
         (crea-libro 208 "Breve historia del tranvía" 'molina 1985 'ensayo)
         (crea-libro 209 "La obra de fin de año" 'paz 1974 'teatro)
         (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta)
         (crea-libro 211 "Cartas desde la isla" 'ibarra 1962 'cuentos)
         (crea-libro 212 "El club de los planetas" 'quintana 2012 'novela)
         (crea-libro 213 "Animales del monte" 'molina 1993 'ensayo)
         (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)
         (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela))
   (list (crea-socio 11 "Emilia Torres" 'centro)
         (crea-socio 12 "Facundo Gil" 'barranquitas)
         (crea-socio 13 "Gabriela Ruiz" 'guadalupe)
         (crea-socio 14 "Hernán Ortiz" 'barranquitas)
         (crea-socio 15 "Inés Medina" 'centro)
         (crea-socio 16 "Julián Vera" 'guadalupe)
         (crea-socio 17 "Karen Sosa" 'barranquitas))
   (list (crea-prestamo 201 11 5 12)
         (crea-prestamo 203 12 5 19)
         (crea-prestamo 204 13 6 13)
         (crea-prestamo 202 14 8 22)
         (crea-prestamo 206 11 12 26)
         (crea-prestamo 201 15 14 21)
         (crea-prestamo 210 12 15 18)
         (crea-prestamo 205 16 18 32)
         (crea-prestamo 212 13 20 27)
         (crea-prestamo 203 11 26 40)
         (crea-prestamo 207 14 27 #f)
         (crea-prestamo 210 15 30 37)
         (crea-prestamo 211 12 33 47)
         (crea-prestamo 204 16 35 49)
         (crea-prestamo 206 13 38 45)
         (crea-prestamo 215 11 41 #f)
         (crea-prestamo 201 14 44 58)
         (crea-prestamo 212 15 47 54)
         (crea-prestamo 205 12 50 #f)
         (crea-prestamo 202 16 52 66)
         (crea-prestamo 210 13 55 #f)
         (crea-prestamo 203 15 58 72)
         (crea-prestamo 204 11 61 75)
         (crea-prestamo 212 14 64 #f)
         (crea-prestamo 201 16 66 #f))))
(define biblioteca-popular
  (crea-base
   (list (crea-libro 301 "Crónicas del mercado" 'aguirre 1981 'ensayo)
         (crea-libro 302 "La vuelta del ferrocarril" 'aguirre 1956 'novela)
         (crea-libro 303 "Canciones de la ribera" 'soria 1970 'poemas)
         (crea-libro 304 "El inventario de las cosas" 'luna 2010 'novela)
         (crea-libro 305 "Diez cuentos de invierno" 'ibarra 1956 'cuentos)
         (crea-libro 306 "Manual del buen vecino" 'aguirre 1999 'ensayo)
         (crea-libro 307 "Los pájaros del parque" 'luna 2014 'cuentos)
         (crea-libro 308 "Teatro de títeres" 'paz 1988 'teatro)
         (crea-libro 309 "La isla del tesoro escondido" 'quintana 2002 'novela)
         (crea-libro 310 "Viaje al centro del barrio" 'rivas 2020 'historieta)
         (crea-libro 311 "Poemas de la línea 9" 'soria 1977 'poemas)
         (crea-libro 312 "El último tranvía" 'molina 1963 'ensayo))
   (list (crea-socio 51 "Lorena Díaz" 'centro)
         (crea-socio 52 "Martín Rojas" 'guadalupe)
         (crea-socio 53 "Nora Castro" 'candioti)
         (crea-socio 54 "Oscar Peralta" 'alto-verde)
         (crea-socio 55 "Paula Giménez" 'guadalupe))
   (list (crea-prestamo 302 52 3 17)
         (crea-prestamo 305 51 4 11)
         (crea-prestamo 301 53 9 #f)
         (crea-prestamo 309 54 10 24)
         (crea-prestamo 303 52 18 25)
         (crea-prestamo 307 55 20 34)
         (crea-prestamo 305 54 22 29)
         (crea-prestamo 302 51 25 39)
         (crea-prestamo 310 52 28 #f)
         (crea-prestamo 308 53 30 44)
         (crea-prestamo 309 55 33 40)
         (crea-prestamo 304 51 36 50)
         (crea-prestamo 305 52 40 #f)
         (crea-prestamo 312 54 42 49)
         (crea-prestamo 307 51 45 #f)
         (crea-prestamo 308 55 48 62)
         (crea-prestamo 304 54 52 #f)
         (crea-prestamo 302 55 55 69))))
; Comparar las filas como conjuntos: si la tabla obtenida tiene el mismo
; esquema, la misma cantidad de filas y las mismas filas que la
; esperada, en cualquier orden, devuelve la esperada; si no, la obtenida.
(define (prueba-contenidas? filas otras)
  (cond ((null? filas) #t)
        ((member (car filas) otras) (prueba-contenidas? (cdr filas) otras))
        (else #f)))
(define (prueba-como-conjunto obtenida esperada)
  (if (and (pair? obtenida)
           (equal? (car obtenida) (car esperada))
           (= (length (cdr obtenida)) (length (cdr esperada)))
           (prueba-contenidas? (cdr obtenida) (cdr esperada))
           (prueba-contenidas? (cdr esperada) (cdr obtenida)))
      esperada
      obtenida))
(define prueba-esperada-1 '((clave x y) (1 a p) (1 a r) (2 b s) (1 c p) (1 c r)))
(probar "reunion con claves repetidas a los dos lados: todas las combinaciones" (prueba-como-conjunto (reunion 'clave (crea-tabla '(clave x) '((1 a) (2 b) (1 c) (4 d))) (crea-tabla '(y clave) '((p 1) (q 3) (r 1) (s 2)))) prueba-esperada-1) prueba-esperada-1)
(probar "reunion sin coincidencias: el esquema y ninguna fila" (reunion 'clave (crea-tabla '(clave x) '((1 a) (2 b))) (crea-tabla '(clave y) '((3 p) (4 q)))) '((clave x y)))
(probar "reunion con una tabla sin filas" (reunion 'codigo (crea-tabla esquema-de-prestamos '()) (tabla-de-libros (base-libros biblioteca-escolar))) '((codigo numero salida devolucion titulo autor anio genero)))
(define prueba-esperada-2 '((nombre edad presente descripcion) ("Ana" 35 #t "presente") ("Bruno" 25 #f "ausente") ("Carla" 30 #t "presente")))
(probar "reunion por la última columna de t1 y la primera de t2, con booleanos" (prueba-como-conjunto (reunion 'presente (crea-tabla '(nombre edad presente) '(("Ana" 35 #t) ("Bruno" 25 #f) ("Carla" 30 #t))) (crea-tabla '(presente descripcion) '((#t "presente") (#f "ausente")))) prueba-esperada-2) prueba-esperada-2)
(probar "reunion cuando a t2 le falta la columna" (reunion 'numero (tabla-de-prestamos (base-prestamos biblioteca-del-barrio)) (tabla-de-libros (base-libros biblioteca-del-barrio))) 'columna-inexistente)
(probar "reunion cuando a t1 le falta la columna" (reunion 'codigo (tabla-de-socios (base-socios biblioteca-del-barrio)) (tabla-de-prestamos (base-prestamos biblioteca-del-barrio))) 'columna-inexistente)
(define prueba-esperada-3 '((numero nombre barrio codigo salida devolucion) (1 "Ana Lucero" candioti 101 10 24) (1 "Ana Lucero" candioti 105 26 33) (1 "Ana Lucero" candioti 103 44 58) (1 "Ana Lucero" candioti 104 52 #f) (2 "Bruno Acosta" guadalupe 104 12 20) (2 "Bruno Acosta" guadalupe 101 30 45) (2 "Bruno Acosta" guadalupe 107 55 63) (2 "Bruno Acosta" guadalupe 102 60 #f) (3 "Carla Benítez" centro 102 15 40) (3 "Carla Benítez" centro 106 41 #f)))
(probar "reunion de los socios y los préstamos del barrio por numero" (prueba-como-conjunto (reunion 'numero (tabla-de-socios (base-socios biblioteca-del-barrio)) (tabla-de-prestamos (base-prestamos biblioteca-del-barrio))) prueba-esperada-3) prueba-esperada-3)
(define prueba-esperada-4 '((codigo numero salida devolucion titulo autor anio genero) (201 11 5 12 "El zorro y la luna" ibarra 1979 cuentos) (203 12 5 19 "La escuela flotante" ferreyra 1990 novela) (204 13 6 13 "Versos de recreo" soria 2001 poemas) (202 14 8 22 "Mapas de la costa" quintana 2008 ensayo) (206 11 12 26 "Aventuras en el delta" ferreyra 1997 novela) (201 15 14 21 "El zorro y la luna" ibarra 1979 cuentos) (210 12 15 18 "Dragones de papel" rivas 2015 historieta) (205 16 18 32 "El reloj del abuelo" paz 1962 novela) (212 13 20 27 "El club de los planetas" quintana 2012 novela) (203 11 26 40 "La escuela flotante" ferreyra 1990 novela) (207 14 27 #f "Rimas del patio" soria 2005 poemas) (210 15 30 37 "Dragones de papel" rivas 2015 historieta) (211 12 33 47 "Cartas desde la isla" ibarra 1962 cuentos) (204 16 35 49 "Versos de recreo" soria 2001 poemas) (206 13 38 45 "Aventuras en el delta" ferreyra 1997 novela) (215 11 41 #f "La sombra del sauce" ferreyra 1990 novela) (201 14 44 58 "El zorro y la luna" ibarra 1979 cuentos) (212 15 47 54 "El club de los planetas" quintana 2012 novela) (205 12 50 #f "El reloj del abuelo" paz 1962 novela) (202 16 52 66 "Mapas de la costa" quintana 2008 ensayo) (210 13 55 #f "Dragones de papel" rivas 2015 historieta) (203 15 58 72 "La escuela flotante" ferreyra 1990 novela) (204 11 61 75 "Versos de recreo" soria 2001 poemas) (212 14 64 #f "El club de los planetas" quintana 2012 novela) (201 16 66 #f "El zorro y la luna" ibarra 1979 cuentos)))
(probar "reunion de los préstamos y los libros de la escolar por codigo" (prueba-como-conjunto (reunion 'codigo (tabla-de-prestamos (base-prestamos biblioteca-escolar)) (tabla-de-libros (base-libros biblioteca-escolar))) prueba-esperada-4) prueba-esperada-4)
(define prueba-esperada-5 '((codigo titulo autor anio genero numero salida devolucion) (301 "Crónicas del mercado" aguirre 1981 ensayo 53 9 #f) (302 "La vuelta del ferrocarril" aguirre 1956 novela 52 3 17) (302 "La vuelta del ferrocarril" aguirre 1956 novela 51 25 39) (302 "La vuelta del ferrocarril" aguirre 1956 novela 55 55 69) (303 "Canciones de la ribera" soria 1970 poemas 52 18 25) (304 "El inventario de las cosas" luna 2010 novela 51 36 50) (304 "El inventario de las cosas" luna 2010 novela 54 52 #f) (305 "Diez cuentos de invierno" ibarra 1956 cuentos 51 4 11) (305 "Diez cuentos de invierno" ibarra 1956 cuentos 54 22 29) (305 "Diez cuentos de invierno" ibarra 1956 cuentos 52 40 #f) (307 "Los pájaros del parque" luna 2014 cuentos 55 20 34) (307 "Los pájaros del parque" luna 2014 cuentos 51 45 #f) (308 "Teatro de títeres" paz 1988 teatro 53 30 44) (308 "Teatro de títeres" paz 1988 teatro 55 48 62) (309 "La isla del tesoro escondido" quintana 2002 novela 54 10 24) (309 "La isla del tesoro escondido" quintana 2002 novela 55 33 40) (310 "Viaje al centro del barrio" rivas 2020 historieta 52 28 #f) (312 "El último tranvía" molina 1963 ensayo 54 42 49)))
(probar "reunion de los libros y los préstamos de la popular por codigo" (prueba-como-conjunto (reunion 'codigo (tabla-de-libros (base-libros biblioteca-popular)) (tabla-de-prestamos (base-prestamos biblioteca-popular))) prueba-esperada-5) prueba-esperada-5)
(define prueba-esperada-6 '((codigo numero salida devolucion nombre barrio) (302 52 3 17 "Martín Rojas" guadalupe) (305 51 4 11 "Lorena Díaz" centro) (301 53 9 #f "Nora Castro" candioti) (309 54 10 24 "Oscar Peralta" alto-verde) (303 52 18 25 "Martín Rojas" guadalupe) (307 55 20 34 "Paula Giménez" guadalupe) (305 54 22 29 "Oscar Peralta" alto-verde) (302 51 25 39 "Lorena Díaz" centro) (310 52 28 #f "Martín Rojas" guadalupe) (308 53 30 44 "Nora Castro" candioti) (309 55 33 40 "Paula Giménez" guadalupe) (304 51 36 50 "Lorena Díaz" centro) (305 52 40 #f "Martín Rojas" guadalupe) (312 54 42 49 "Oscar Peralta" alto-verde) (307 51 45 #f "Lorena Díaz" centro) (308 55 48 62 "Paula Giménez" guadalupe) (304 54 52 #f "Oscar Peralta" alto-verde) (302 55 55 69 "Paula Giménez" guadalupe)))
(probar "reunion de los préstamos y los socios de la popular por numero, una columna del medio" (prueba-como-conjunto (reunion 'numero (tabla-de-prestamos (base-prestamos biblioteca-popular)) (tabla-de-socios (base-socios biblioteca-popular))) prueba-esperada-6) prueba-esperada-6)
(probar "reunion: cada préstamo de la escolar encuentra su libro" (length (tabla-filas (reunion 'codigo (tabla-de-prestamos (base-prestamos biblioteca-escolar)) (tabla-de-libros (base-libros biblioteca-escolar))))) 25)
(define prueba-esperada-7 '((numero nombre barrio codigo salida devolucion titulo autor anio genero) (1 "Ana Lucero" candioti 101 10 24 "El faro de arena" ferreyra 1987 novela) (1 "Ana Lucero" candioti 105 26 33 "Historia de un puerto" molina 1968 ensayo) (1 "Ana Lucero" candioti 103 44 58 "La casa de los jacarandás" ferreyra 1995 novela) (1 "Ana Lucero" candioti 104 52 #f "Poemas para leer en el colectivo" soria 2003 poemas) (2 "Bruno Acosta" guadalupe 104 12 20 "Poemas para leer en el colectivo" soria 2003 poemas) (2 "Bruno Acosta" guadalupe 101 30 45 "El faro de arena" ferreyra 1987 novela) (2 "Bruno Acosta" guadalupe 107 55 63 "Noches de laguna" ibarra 1984 cuentos) (2 "Bruno Acosta" guadalupe 102 60 #f "Cuentos del río Salado" ibarra 1979 cuentos) (3 "Carla Benítez" centro 102 15 40 "Cuentos del río Salado" ibarra 1979 cuentos) (3 "Carla Benítez" centro 106 41 #f "Las islas de enfrente" quintana 2011 novela)))
(probar "prestamos-completos de la del barrio" (prueba-como-conjunto (prestamos-completos biblioteca-del-barrio) prueba-esperada-7) prueba-esperada-7)
(define prueba-esperada-8 '((numero nombre barrio codigo salida devolucion titulo autor anio genero) (11 "Emilia Torres" centro 201 5 12 "El zorro y la luna" ibarra 1979 cuentos) (11 "Emilia Torres" centro 206 12 26 "Aventuras en el delta" ferreyra 1997 novela) (11 "Emilia Torres" centro 203 26 40 "La escuela flotante" ferreyra 1990 novela) (11 "Emilia Torres" centro 215 41 #f "La sombra del sauce" ferreyra 1990 novela) (11 "Emilia Torres" centro 204 61 75 "Versos de recreo" soria 2001 poemas) (12 "Facundo Gil" barranquitas 203 5 19 "La escuela flotante" ferreyra 1990 novela) (12 "Facundo Gil" barranquitas 210 15 18 "Dragones de papel" rivas 2015 historieta) (12 "Facundo Gil" barranquitas 211 33 47 "Cartas desde la isla" ibarra 1962 cuentos) (12 "Facundo Gil" barranquitas 205 50 #f "El reloj del abuelo" paz 1962 novela) (13 "Gabriela Ruiz" guadalupe 204 6 13 "Versos de recreo" soria 2001 poemas) (13 "Gabriela Ruiz" guadalupe 212 20 27 "El club de los planetas" quintana 2012 novela) (13 "Gabriela Ruiz" guadalupe 206 38 45 "Aventuras en el delta" ferreyra 1997 novela) (13 "Gabriela Ruiz" guadalupe 210 55 #f "Dragones de papel" rivas 2015 historieta) (14 "Hernán Ortiz" barranquitas 202 8 22 "Mapas de la costa" quintana 2008 ensayo) (14 "Hernán Ortiz" barranquitas 207 27 #f "Rimas del patio" soria 2005 poemas) (14 "Hernán Ortiz" barranquitas 201 44 58 "El zorro y la luna" ibarra 1979 cuentos) (14 "Hernán Ortiz" barranquitas 212 64 #f "El club de los planetas" quintana 2012 novela) (15 "Inés Medina" centro 201 14 21 "El zorro y la luna" ibarra 1979 cuentos) (15 "Inés Medina" centro 210 30 37 "Dragones de papel" rivas 2015 historieta) (15 "Inés Medina" centro 212 47 54 "El club de los planetas" quintana 2012 novela) (15 "Inés Medina" centro 203 58 72 "La escuela flotante" ferreyra 1990 novela) (16 "Julián Vera" guadalupe 205 18 32 "El reloj del abuelo" paz 1962 novela) (16 "Julián Vera" guadalupe 204 35 49 "Versos de recreo" soria 2001 poemas) (16 "Julián Vera" guadalupe 202 52 66 "Mapas de la costa" quintana 2008 ensayo) (16 "Julián Vera" guadalupe 201 66 #f "El zorro y la luna" ibarra 1979 cuentos)))
(probar "prestamos-completos de la escolar" (prueba-como-conjunto (prestamos-completos biblioteca-escolar) prueba-esperada-8) prueba-esperada-8)
(define prueba-esperada-9 '((numero nombre barrio codigo salida devolucion titulo autor anio genero) (51 "Lorena Díaz" centro 305 4 11 "Diez cuentos de invierno" ibarra 1956 cuentos) (51 "Lorena Díaz" centro 302 25 39 "La vuelta del ferrocarril" aguirre 1956 novela) (51 "Lorena Díaz" centro 304 36 50 "El inventario de las cosas" luna 2010 novela) (51 "Lorena Díaz" centro 307 45 #f "Los pájaros del parque" luna 2014 cuentos) (52 "Martín Rojas" guadalupe 302 3 17 "La vuelta del ferrocarril" aguirre 1956 novela) (52 "Martín Rojas" guadalupe 303 18 25 "Canciones de la ribera" soria 1970 poemas) (52 "Martín Rojas" guadalupe 310 28 #f "Viaje al centro del barrio" rivas 2020 historieta) (52 "Martín Rojas" guadalupe 305 40 #f "Diez cuentos de invierno" ibarra 1956 cuentos) (53 "Nora Castro" candioti 301 9 #f "Crónicas del mercado" aguirre 1981 ensayo) (53 "Nora Castro" candioti 308 30 44 "Teatro de títeres" paz 1988 teatro) (54 "Oscar Peralta" alto-verde 309 10 24 "La isla del tesoro escondido" quintana 2002 novela) (54 "Oscar Peralta" alto-verde 305 22 29 "Diez cuentos de invierno" ibarra 1956 cuentos) (54 "Oscar Peralta" alto-verde 312 42 49 "El último tranvía" molina 1963 ensayo) (54 "Oscar Peralta" alto-verde 304 52 #f "El inventario de las cosas" luna 2010 novela) (55 "Paula Giménez" guadalupe 307 20 34 "Los pájaros del parque" luna 2014 cuentos) (55 "Paula Giménez" guadalupe 309 33 40 "La isla del tesoro escondido" quintana 2002 novela) (55 "Paula Giménez" guadalupe 308 48 62 "Teatro de títeres" paz 1988 teatro) (55 "Paula Giménez" guadalupe 302 55 69 "La vuelta del ferrocarril" aguirre 1956 novela)))
(probar "prestamos-completos de la popular" (prueba-como-conjunto (prestamos-completos biblioteca-popular) prueba-esperada-9) prueba-esperada-9)
(probar "prestamos-completos de una base vacía" (prestamos-completos (crea-base '() '() '())) '((numero nombre barrio codigo salida devolucion titulo autor anio genero)))
(define prueba-esperada-10 '((nombre titulo) ("Ana Lucero" "El faro de arena") ("Ana Lucero" "Historia de un puerto") ("Ana Lucero" "La casa de los jacarandás") ("Ana Lucero" "Poemas para leer en el colectivo") ("Bruno Acosta" "Poemas para leer en el colectivo") ("Bruno Acosta" "El faro de arena") ("Bruno Acosta" "Noches de laguna") ("Bruno Acosta" "Cuentos del río Salado") ("Carla Benítez" "Cuentos del río Salado") ("Carla Benítez" "Las islas de enfrente")))
(probar "titulos-por-socio de la del barrio" (prueba-como-conjunto (titulos-por-socio biblioteca-del-barrio) prueba-esperada-10) prueba-esperada-10)
(define prueba-esperada-11 '((nombre titulo) ("Emilia Torres" "El zorro y la luna") ("Emilia Torres" "Aventuras en el delta") ("Emilia Torres" "La escuela flotante") ("Emilia Torres" "La sombra del sauce") ("Emilia Torres" "Versos de recreo") ("Facundo Gil" "La escuela flotante") ("Facundo Gil" "Dragones de papel") ("Facundo Gil" "Cartas desde la isla") ("Facundo Gil" "El reloj del abuelo") ("Gabriela Ruiz" "Versos de recreo") ("Gabriela Ruiz" "El club de los planetas") ("Gabriela Ruiz" "Aventuras en el delta") ("Gabriela Ruiz" "Dragones de papel") ("Hernán Ortiz" "Mapas de la costa") ("Hernán Ortiz" "Rimas del patio") ("Hernán Ortiz" "El zorro y la luna") ("Hernán Ortiz" "El club de los planetas") ("Inés Medina" "El zorro y la luna") ("Inés Medina" "Dragones de papel") ("Inés Medina" "El club de los planetas") ("Inés Medina" "La escuela flotante") ("Julián Vera" "El reloj del abuelo") ("Julián Vera" "Versos de recreo") ("Julián Vera" "Mapas de la costa") ("Julián Vera" "El zorro y la luna")))
(probar "titulos-por-socio de la escolar" (prueba-como-conjunto (titulos-por-socio biblioteca-escolar) prueba-esperada-11) prueba-esperada-11)
(define prueba-esperada-12 '((nombre titulo) ("Lorena Díaz" "Diez cuentos de invierno") ("Lorena Díaz" "La vuelta del ferrocarril") ("Lorena Díaz" "El inventario de las cosas") ("Lorena Díaz" "Los pájaros del parque") ("Martín Rojas" "La vuelta del ferrocarril") ("Martín Rojas" "Canciones de la ribera") ("Martín Rojas" "Viaje al centro del barrio") ("Martín Rojas" "Diez cuentos de invierno") ("Nora Castro" "Crónicas del mercado") ("Nora Castro" "Teatro de títeres") ("Oscar Peralta" "La isla del tesoro escondido") ("Oscar Peralta" "Diez cuentos de invierno") ("Oscar Peralta" "El último tranvía") ("Oscar Peralta" "El inventario de las cosas") ("Paula Giménez" "Los pájaros del parque") ("Paula Giménez" "La isla del tesoro escondido") ("Paula Giménez" "Teatro de títeres") ("Paula Giménez" "La vuelta del ferrocarril")))
(probar "titulos-por-socio de la popular" (prueba-como-conjunto (titulos-por-socio biblioteca-popular) prueba-esperada-12) prueba-esperada-12)
(probar "titulos-por-socio: un socio sin préstamos no aparece" (seleccion-de-filas (columna-igual-a 'nombre "Diego Funes") (titulos-por-socio biblioteca-del-barrio)) '((nombre titulo)))
(define prueba-esperada-13 '((titulo) ("El faro de arena") ("Historia de un puerto") ("La casa de los jacarandás") ("Poemas para leer en el colectivo")))
(probar "titulos-leidos-en candioti, en la del barrio" (prueba-como-conjunto (titulos-leidos-en 'candioti biblioteca-del-barrio) prueba-esperada-13) prueba-esperada-13)
(define prueba-esperada-14 '((titulo) ("Poemas para leer en el colectivo") ("El faro de arena") ("Noches de laguna") ("Cuentos del río Salado")))
(probar "titulos-leidos-en guadalupe, en la del barrio" (prueba-como-conjunto (titulos-leidos-en 'guadalupe biblioteca-del-barrio) prueba-esperada-14) prueba-esperada-14)
(define prueba-esperada-15 '((titulo) ("El zorro y la luna") ("Aventuras en el delta") ("La escuela flotante") ("La sombra del sauce") ("Versos de recreo") ("Dragones de papel") ("El club de los planetas")))
(probar "titulos-leidos-en centro, en la escolar" (prueba-como-conjunto (titulos-leidos-en 'centro biblioteca-escolar) prueba-esperada-15) prueba-esperada-15)
(define prueba-esperada-16 '((titulo) ("La escuela flotante") ("Dragones de papel") ("Cartas desde la isla") ("El reloj del abuelo") ("Mapas de la costa") ("Rimas del patio") ("El zorro y la luna") ("El club de los planetas")))
(probar "titulos-leidos-en barranquitas, en la escolar" (prueba-como-conjunto (titulos-leidos-en 'barranquitas biblioteca-escolar) prueba-esperada-16) prueba-esperada-16)
(define prueba-esperada-17 '((titulo) ("La vuelta del ferrocarril") ("Canciones de la ribera") ("Viaje al centro del barrio") ("Diez cuentos de invierno") ("Los pájaros del parque") ("La isla del tesoro escondido") ("Teatro de títeres")))
(probar "titulos-leidos-en guadalupe, en la popular" (prueba-como-conjunto (titulos-leidos-en 'guadalupe biblioteca-popular) prueba-esperada-17) prueba-esperada-17)
(define prueba-esperada-18 '((titulo) ("La isla del tesoro escondido") ("Diez cuentos de invierno") ("El último tranvía") ("El inventario de las cosas")))
(probar "titulos-leidos-en alto-verde, en la popular" (prueba-como-conjunto (titulos-leidos-en 'alto-verde biblioteca-popular) prueba-esperada-18) prueba-esperada-18)
(probar "titulos-leidos-en centro, en la escolar: cada título una sola vez" (length (tabla-filas (titulos-leidos-en 'centro biblioteca-escolar))) 7)
(probar "titulos-leidos-en un barrio sin socios" (titulos-leidos-en 'sur biblioteca-escolar) '((titulo)))
