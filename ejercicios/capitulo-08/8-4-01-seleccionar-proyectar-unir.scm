; fuentes: HtDP2e-ej-408, HtDP2e-ej-405, HtDP2e-ej-410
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

; Una tabla es (esquema fila …), con la barrera crea-tabla, tabla-esquema
; y tabla-filas. Un criterio de fila recibe el esquema y la fila, como
; los que devuelve columna-igual-a.

; A. seleccion-de-filas: la tabla con el mismo esquema y solo las filas
;    que cumplen el criterio, en su orden.
;    (seleccion-de-filas (columna-igual-a 'autor 'ibarra)
;                        (tabla-de-libros (base-libros biblioteca-del-barrio)))
;    ; ⇒ ((codigo titulo autor anio genero)
;    ;    (102 "Cuentos del río Salado" ibarra 1979 cuentos)
;    ;    (107 "Noches de laguna" ibarra 1984 cuentos))
; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  ...)

; B. proyeccion-de-columnas: la tabla con solo las columnas nombradas,
;    en el orden en que están en la tabla, y una fila por cada fila de
;    la tabla, aunque queden repetidas. Si algún nombre no es una
;    columna de la tabla, el símbolo columna-inexistente.
;    (proyeccion-de-columnas '(genero codigo)
;                            (tabla-de-libros (base-libros biblioteca-del-barrio)))
;    ; ⇒ ((codigo genero) (101 novela) (102 cuentos) (103 novela)
;    ;    (104 poemas) (105 ensayo) (106 novela) (107 cuentos) (108 ensayo))
;    (proyeccion-de-columnas '(titulo editorial)
;                            (tabla-de-libros (base-libros biblioteca-del-barrio)))
;    ; ⇒ columna-inexistente
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  ...)

; C. union-de-tablas: si las dos tablas tienen el mismo esquema (las
;    mismas columnas, en el mismo orden), la tabla con ese esquema y
;    cada fila que está en alguna de las dos, una sola vez, en
;    cualquier orden. Si no, el símbolo esquemas-distintos.
;    (union-de-tablas (proyeccion-de-columnas '(autor) (tabla-de-libros (base-libros biblioteca-del-barrio)))
;                     (crea-tabla '(autor) '()))
;    ; ⇒ ((autor) (ferreyra) (ibarra) (soria) (molina) (quintana)),
;    ;   con las filas en cualquier orden
;    (union-de-tablas (tabla-de-libros (base-libros biblioteca-del-barrio))
;                     (tabla-de-socios (base-socios biblioteca-del-barrio)))
;    ; ⇒ esquemas-distintos
; firma: tabla tabla -> (tabla o simbolo)
(define (union-de-tablas t1 t2)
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
;;; alternativa con-marcas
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

; firma: ((lista-de simbolo) fila -> booleano) tabla -> tabla
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))

; Las marcas salen del esquema, una vez: #t en cada columna que queda.
; fila-filtrada recorre la fila y las marcas a la vez (5-6-35).
; firma: (lista-de a) (lista-de booleano) -> (lista-de a)
(define (fila-filtrada fila marcas)
  (cond ((null? fila) '())
        ((car marcas) (cons (car fila) (fila-filtrada (cdr fila) (cdr marcas))))
        (else (fila-filtrada (cdr fila) (cdr marcas)))))

; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((marcas (map (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla (fila-filtrada esquema marcas)
                      (map (lambda (fila) (fila-filtrada fila marcas))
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
;;; alternativa con-plegado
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

; Cada fila se agrega delante de las que quedaron del resto, salvo que
; ya esté entre ellas.
; firma: tabla tabla -> (tabla o simbolo)
(define (union-de-tablas t1 t2)
  (if (equal? (tabla-esquema t1) (tabla-esquema t2))
      (crea-tabla (tabla-esquema t1)
                  (plegar-derecha (lambda (fila resto)
                                    (if (pertenece? fila resto)
                                        resto
                                        (cons fila resto)))
                                  '()
                                  (append (tabla-filas t1) (tabla-filas t2))))
      'esquemas-distintos))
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
(probar "seleccion-de-filas: los libros de ibarra del barrio" (seleccion-de-filas (columna-igual-a 'autor 'ibarra) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((codigo titulo autor anio genero) (102 "Cuentos del río Salado" ibarra 1979 cuentos) (107 "Noches de laguna" ibarra 1984 cuentos)))
(probar "seleccion-de-filas: las novelas de la escolar" (seleccion-de-filas (columna-igual-a 'genero 'novela) (tabla-de-libros (base-libros biblioteca-escolar))) '((codigo titulo autor anio genero) (203 "La escuela flotante" ferreyra 1990 novela) (205 "El reloj del abuelo" paz 1962 novela) (206 "Aventuras en el delta" ferreyra 1997 novela) (212 "El club de los planetas" quintana 2012 novela) (215 "La sombra del sauce" ferreyra 1990 novela)))
(probar "seleccion-de-filas con un criterio escrito a mano: los libros anteriores a 1980 de la popular" (seleccion-de-filas (lambda (esquema fila) (< (valor-en-columna 'anio esquema fila) 1980)) (tabla-de-libros (base-libros biblioteca-popular))) '((codigo titulo autor anio genero) (302 "La vuelta del ferrocarril" aguirre 1956 novela) (303 "Canciones de la ribera" soria 1970 poemas) (305 "Diez cuentos de invierno" ibarra 1956 cuentos) (311 "Poemas de la línea 9" soria 1977 poemas) (312 "El último tranvía" molina 1963 ensayo)))
(probar "seleccion-de-filas: los préstamos abiertos de la escolar" (seleccion-de-filas (columna-igual-a 'devolucion #f) (tabla-de-prestamos (base-prestamos biblioteca-escolar))) '((codigo numero salida devolucion) (207 14 27 #f) (215 11 41 #f) (205 12 50 #f) (210 13 55 #f) (212 14 64 #f) (201 16 66 #f)))
(probar "seleccion-de-filas: los socios de guadalupe de la popular" (seleccion-de-filas (columna-igual-a 'barrio 'guadalupe) (tabla-de-socios (base-socios biblioteca-popular))) '((numero nombre barrio) (52 "Martín Rojas" guadalupe) (55 "Paula Giménez" guadalupe)))
(probar "seleccion-de-filas cuando ninguna fila cumple: el esquema y ninguna fila" (seleccion-de-filas (columna-igual-a 'autor 'paz) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((codigo titulo autor anio genero)))
(probar "seleccion-de-filas de una tabla sin filas" (seleccion-de-filas (columna-igual-a 'barrio 'centro) (crea-tabla '(numero nombre barrio) '())) '((numero nombre barrio)))
(probar "seleccion-de-filas usa el esquema de la tabla que recibe" (seleccion-de-filas (lambda (esquema fila) (> (valor-en-columna 'anio esquema fila) 2000)) (proyeccion-de-columnas '(titulo anio) (tabla-de-libros (base-libros biblioteca-escolar)))) '((titulo anio) ("Mapas de la costa" 2008) ("Versos de recreo" 2001) ("Rimas del patio" 2005) ("Dragones de papel" 2015) ("El club de los planetas" 2012) ("Viñetas de la plaza" 2018)))
(probar "proyeccion-de-columnas: el código y el género del barrio, en el orden de la tabla" (proyeccion-de-columnas '(genero codigo) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((codigo genero) (101 novela) (102 cuentos) (103 novela) (104 poemas) (105 ensayo) (106 novela) (107 cuentos) (108 ensayo)))
(probar "proyeccion-de-columnas: el título y el año del barrio" (proyeccion-de-columnas '(titulo anio) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((titulo anio) ("El faro de arena" 1987) ("Cuentos del río Salado" 1979) ("La casa de los jacarandás" 1995) ("Poemas para leer en el colectivo" 2003) ("Historia de un puerto" 1968) ("Las islas de enfrente" 2011) ("Noches de laguna" 1984) ("El jardín de los números" 1999)))
(probar "proyeccion-de-columnas: los autores de la escolar, una fila por libro, con repetidos" (proyeccion-de-columnas '(autor) (tabla-de-libros (base-libros biblioteca-escolar))) '((autor) (ibarra) (quintana) (ferreyra) (soria) (paz) (ferreyra) (soria) (molina) (paz) (rivas) (ibarra) (quintana) (molina) (rivas) (ferreyra)))
(probar "proyeccion-de-columnas: los nombres de los socios de la popular" (proyeccion-de-columnas '(nombre) (tabla-de-socios (base-socios biblioteca-popular))) '((nombre) ("Lorena Díaz") ("Martín Rojas") ("Nora Castro") ("Oscar Peralta") ("Paula Giménez")))
(probar "proyeccion-de-columnas con todas las columnas, en otro orden, da la misma tabla" (proyeccion-de-columnas '(genero anio autor titulo codigo) (tabla-de-libros (base-libros biblioteca-popular))) '((codigo titulo autor anio genero) (301 "Crónicas del mercado" aguirre 1981 ensayo) (302 "La vuelta del ferrocarril" aguirre 1956 novela) (303 "Canciones de la ribera" soria 1970 poemas) (304 "El inventario de las cosas" luna 2010 novela) (305 "Diez cuentos de invierno" ibarra 1956 cuentos) (306 "Manual del buen vecino" aguirre 1999 ensayo) (307 "Los pájaros del parque" luna 2014 cuentos) (308 "Teatro de títeres" paz 1988 teatro) (309 "La isla del tesoro escondido" quintana 2002 novela) (310 "Viaje al centro del barrio" rivas 2020 historieta) (311 "Poemas de la línea 9" soria 1977 poemas) (312 "El último tranvía" molina 1963 ensayo)))
(probar "proyeccion-de-columnas: el número y la devolución de los préstamos de la popular" (proyeccion-de-columnas '(devolucion numero) (tabla-de-prestamos (base-prestamos biblioteca-popular))) '((numero devolucion) (52 17) (51 11) (53 #f) (54 24) (52 25) (55 34) (54 29) (51 39) (52 #f) (53 44) (55 40) (51 50) (52 #f) (54 49) (51 #f) (55 62) (54 #f) (55 69)))
(probar "proyeccion-de-columnas con una columna que no está" (proyeccion-de-columnas '(titulo editorial) (tabla-de-libros (base-libros biblioteca-del-barrio))) 'columna-inexistente)
(probar "proyeccion-de-columnas con una columna de otra tabla" (proyeccion-de-columnas '(nombre) (tabla-de-prestamos (base-prestamos biblioteca-escolar))) 'columna-inexistente)
(probar "proyeccion-de-columnas de una tabla sin filas" (proyeccion-de-columnas '(codigo) (crea-tabla '(codigo numero salida devolucion) '())) '((codigo)))
(probar "proyeccion-de-columnas después de seleccion-de-filas: los códigos de los préstamos abiertos de la popular" (proyeccion-de-columnas '(codigo) (seleccion-de-filas (columna-igual-a 'devolucion #f) (tabla-de-prestamos (base-prestamos biblioteca-popular)))) '((codigo) (301) (310) (305) (307) (304)))
(define prueba-esperada-1 '((codigo titulo autor anio genero) (101 "El faro de arena" ferreyra 1987 novela) (103 "La casa de los jacarandás" ferreyra 1995 novela) (106 "Las islas de enfrente" quintana 2011 novela)))
(probar "union-de-tablas: las novelas y los libros de ferreyra del barrio" (prueba-como-conjunto (union-de-tablas (seleccion-de-filas (columna-igual-a 'genero 'novela) (tabla-de-libros (base-libros biblioteca-del-barrio))) (seleccion-de-filas (columna-igual-a 'autor 'ferreyra) (tabla-de-libros (base-libros biblioteca-del-barrio)))) prueba-esperada-1) prueba-esperada-1)
(define prueba-esperada-2 '((numero nombre barrio) (1 "Ana Lucero" candioti) (2 "Bruno Acosta" guadalupe) (3 "Carla Benítez" centro) (4 "Diego Funes" candioti) (11 "Emilia Torres" centro) (12 "Facundo Gil" barranquitas) (13 "Gabriela Ruiz" guadalupe) (14 "Hernán Ortiz" barranquitas) (15 "Inés Medina" centro) (16 "Julián Vera" guadalupe) (17 "Karen Sosa" barranquitas)))
(probar "union-de-tablas: los socios del barrio y los de la escolar" (prueba-como-conjunto (union-de-tablas (tabla-de-socios (base-socios biblioteca-del-barrio)) (tabla-de-socios (base-socios biblioteca-escolar))) prueba-esperada-2) prueba-esperada-2)
(define prueba-esperada-3 '((codigo titulo autor anio genero) (201 "El zorro y la luna" ibarra 1979 cuentos) (202 "Mapas de la costa" quintana 2008 ensayo) (203 "La escuela flotante" ferreyra 1990 novela) (204 "Versos de recreo" soria 2001 poemas) (205 "El reloj del abuelo" paz 1962 novela) (206 "Aventuras en el delta" ferreyra 1997 novela) (207 "Rimas del patio" soria 2005 poemas) (208 "Breve historia del tranvía" molina 1985 ensayo) (209 "La obra de fin de año" paz 1974 teatro) (210 "Dragones de papel" rivas 2015 historieta) (211 "Cartas desde la isla" ibarra 1962 cuentos) (212 "El club de los planetas" quintana 2012 novela) (213 "Animales del monte" molina 1993 ensayo) (214 "Viñetas de la plaza" rivas 2018 historieta) (215 "La sombra del sauce" ferreyra 1990 novela)))
(probar "union-de-tablas de una tabla consigo misma" (prueba-como-conjunto (union-de-tablas (tabla-de-libros (base-libros biblioteca-escolar)) (tabla-de-libros (base-libros biblioteca-escolar))) prueba-esperada-3) prueba-esperada-3)
(define prueba-esperada-4 '((autor) (ibarra) (quintana) (ferreyra) (soria) (paz) (molina) (rivas)))
(probar "union-de-tablas con la tabla vacía saca las filas repetidas: los autores de la escolar" (prueba-como-conjunto (union-de-tablas (proyeccion-de-columnas '(autor) (tabla-de-libros (base-libros biblioteca-escolar))) (crea-tabla '(autor) '())) prueba-esperada-4) prueba-esperada-4)
(define prueba-esperada-5 '((autor) (ferreyra) (ibarra) (soria) (molina) (quintana) (aguirre) (luna) (paz) (rivas)))
(probar "union-de-tablas saca las repetidas de las dos tablas: los autores del barrio y de la popular" (prueba-como-conjunto (union-de-tablas (proyeccion-de-columnas '(autor) (tabla-de-libros (base-libros biblioteca-del-barrio))) (proyeccion-de-columnas '(autor) (tabla-de-libros (base-libros biblioteca-popular)))) prueba-esperada-5) prueba-esperada-5)
(define prueba-esperada-6 '((codigo numero salida devolucion) (301 53 9 #f) (310 52 28 #f) (305 52 40 #f) (307 51 45 #f) (304 54 52 #f) (302 52 3 17) (303 52 18 25)))
(probar "union-de-tablas: los préstamos abiertos y los del socio 52 de la popular" (prueba-como-conjunto (union-de-tablas (seleccion-de-filas (columna-igual-a 'devolucion #f) (tabla-de-prestamos (base-prestamos biblioteca-popular))) (seleccion-de-filas (columna-igual-a 'numero 52) (tabla-de-prestamos (base-prestamos biblioteca-popular)))) prueba-esperada-6) prueba-esperada-6)
(define prueba-esperada-7 '((genero) (ensayo) (novela) (poemas) (cuentos) (teatro) (historieta)))
(probar "union-de-tablas: los géneros de la popular, sin repetir" (prueba-como-conjunto (union-de-tablas (crea-tabla '(genero) '()) (proyeccion-de-columnas '(genero) (tabla-de-libros (base-libros biblioteca-popular)))) prueba-esperada-7) prueba-esperada-7)
(probar "union-de-tablas de dos tablas sin filas" (union-de-tablas (crea-tabla '(codigo anio) '()) (crea-tabla '(codigo anio) '())) '((codigo anio)))
(probar "union-de-tablas con esquemas distintos" (union-de-tablas (tabla-de-libros (base-libros biblioteca-del-barrio)) (tabla-de-socios (base-socios biblioteca-del-barrio))) 'esquemas-distintos)
(probar "union-de-tablas con las mismas columnas en otro orden" (union-de-tablas (proyeccion-de-columnas '(titulo autor) (tabla-de-libros (base-libros biblioteca-popular))) (crea-tabla '(autor titulo) '())) 'esquemas-distintos)
(probar "union-de-tablas: cuántos libros distintos tienen la escolar y la popular juntas" (length (tabla-filas (union-de-tablas (tabla-de-libros (base-libros biblioteca-escolar)) (tabla-de-libros (base-libros biblioteca-popular))))) 27)
