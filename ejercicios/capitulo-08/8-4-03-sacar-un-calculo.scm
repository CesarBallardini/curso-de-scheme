; fuentes: HtDP2e-ej-406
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; Las columnas nombradas, en el orden de la tabla. Se supone que todos
; los nombres son columnas de la tabla.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (columnas-que-quedan nombres esquema)
  (filtrar (lambda (c) (pertenece? c nombres)) esquema))

; Dónde está cada una de unas columnas en el esquema.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de natural)
(define (posiciones columnas esquema)
  (map (lambda (c) (posicion-de-columna c esquema)) columnas))

; Las celdas de una fila que están en unas posiciones.
; firma: fila (lista-de natural) -> fila
(define (celdas-en fila lugares)
  (map (lambda (k) (list-ref fila k)) lugares))

; La proyección de 8-4-01, sin el caso de error: para cada fila vuelve
; a buscar en el esquema la posición de cada columna.
; firma: (lista-de simbolo) tabla -> tabla
(define (proyeccion-fila-por-fila nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (crea-tabla columnas
                  (map (lambda (fila) (celdas-en fila (posiciones columnas esquema)))
                       (tabla-filas tabla))))))

; Las posiciones de unas columnas, junto con cuántas posiciones calculó:
; el par (posiciones . cuantas).
; firma: (lista-de simbolo) (lista-de simbolo) -> (par-de (lista-de natural) natural)
(define (posiciones-contadas columnas esquema)
  (cons (posiciones columnas esquema) (length columnas)))

; A. proyeccion-con-posiciones: la misma tabla que proyeccion-fila-por-fila,
;    pero las posiciones de las columnas se calculan una sola vez, con
;    un let, antes de recorrer las filas.
;    (proyeccion-con-posiciones '(anio titulo)
;                               (tabla-de-libros (base-libros biblioteca-del-barrio)))
;    ; ⇒ ((titulo anio) ("El faro de arena" 1987) …), como
;    ;   proyeccion-fila-por-fila
; firma: (lista-de simbolo) tabla -> tabla
(define (proyeccion-con-posiciones nombres tabla)
  ...)

; B. Las dos versiones, contadas: cada una devuelve el par
;    (tabla . posiciones-calculadas), con la tabla proyectada y la suma
;    de las cuentas de todas las llamadas a posiciones-contadas que hizo.
;    fila-por-fila-contada llama a posiciones-contadas una vez por fila;
;    con-posiciones-contada, una sola vez, antes de mirar las filas,
;    aunque la tabla no tenga ninguna.
;    (cdr (fila-por-fila-contada '(titulo anio)
;                                (tabla-de-libros (base-libros biblioteca-del-barrio))))
;    ; ⇒ 16
;    (cdr (con-posiciones-contada '(titulo anio)
;                                 (tabla-de-libros (base-libros biblioteca-del-barrio))))
;    ; ⇒ 2
; firma: (lista-de simbolo) tabla -> (par-de tabla natural)
(define (fila-por-fila-contada nombres tabla)
  ...)

; firma: (lista-de simbolo) tabla -> (par-de tabla natural)
(define (con-posiciones-contada nombres tabla)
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; Las columnas nombradas, en el orden de la tabla. Se supone que todos
; los nombres son columnas de la tabla.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (columnas-que-quedan nombres esquema)
  (filtrar (lambda (c) (pertenece? c nombres)) esquema))

; Dónde está cada una de unas columnas en el esquema.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de natural)
(define (posiciones columnas esquema)
  (map (lambda (c) (posicion-de-columna c esquema)) columnas))

; Las celdas de una fila que están en unas posiciones.
; firma: fila (lista-de natural) -> fila
(define (celdas-en fila lugares)
  (map (lambda (k) (list-ref fila k)) lugares))

; La proyección de 8-4-01, sin el caso de error: para cada fila vuelve
; a buscar en el esquema la posición de cada columna.
; firma: (lista-de simbolo) tabla -> tabla
(define (proyeccion-fila-por-fila nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (crea-tabla columnas
                  (map (lambda (fila) (celdas-en fila (posiciones columnas esquema)))
                       (tabla-filas tabla))))))

; Las posiciones de unas columnas, junto con cuántas posiciones calculó:
; el par (posiciones . cuantas).
; firma: (lista-de simbolo) (lista-de simbolo) -> (par-de (lista-de natural) natural)
(define (posiciones-contadas columnas esquema)
  (cons (posiciones columnas esquema) (length columnas)))

; firma: (lista-de simbolo) tabla -> tabla
(define (proyeccion-con-posiciones nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (let ((lugares (posiciones columnas esquema)))
        (crea-tabla columnas
                    (map (lambda (fila) (celdas-en fila lugares))
                         (tabla-filas tabla)))))))

; Las filas proyectadas, con la cuenta de las posiciones calculadas: el
; par (filas . cuantas). Cada fila pide sus posiciones otra vez.
; firma: (lista-de simbolo) (lista-de simbolo) (lista-de fila) -> (par-de (lista-de fila) natural)
(define (filas-contadas columnas esquema filas)
  (if (null? filas)
      (cons '() 0)
      (let ((pedido (posiciones-contadas columnas esquema))
            (resto (filas-contadas columnas esquema (cdr filas))))
        (cons (cons (celdas-en (car filas) (car pedido)) (car resto))
              (+ (cdr pedido) (cdr resto))))))

; firma: (lista-de simbolo) tabla -> (par-de tabla natural)
(define (fila-por-fila-contada nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (let ((resultado (filas-contadas columnas esquema (tabla-filas tabla))))
        (cons (crea-tabla columnas (car resultado)) (cdr resultado))))))

; firma: (lista-de simbolo) tabla -> (par-de tabla natural)
(define (con-posiciones-contada nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (let ((pedido (posiciones-contadas columnas esquema)))
        (cons (crea-tabla columnas
                          (map (lambda (fila) (celdas-en fila (car pedido)))
                               (tabla-filas tabla)))
              (cdr pedido))))))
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6 (dadas).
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

; Las columnas nombradas, en el orden de la tabla. Se supone que todos
; los nombres son columnas de la tabla.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de simbolo)
(define (columnas-que-quedan nombres esquema)
  (filtrar (lambda (c) (pertenece? c nombres)) esquema))

; Dónde está cada una de unas columnas en el esquema.
; firma: (lista-de simbolo) (lista-de simbolo) -> (lista-de natural)
(define (posiciones columnas esquema)
  (map (lambda (c) (posicion-de-columna c esquema)) columnas))

; Las celdas de una fila que están en unas posiciones.
; firma: fila (lista-de natural) -> fila
(define (celdas-en fila lugares)
  (map (lambda (k) (list-ref fila k)) lugares))

; La proyección de 8-4-01, sin el caso de error: para cada fila vuelve
; a buscar en el esquema la posición de cada columna.
; firma: (lista-de simbolo) tabla -> tabla
(define (proyeccion-fila-por-fila nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (crea-tabla columnas
                  (map (lambda (fila) (celdas-en fila (posiciones columnas esquema)))
                       (tabla-filas tabla))))))

; Las posiciones de unas columnas, junto con cuántas posiciones calculó:
; el par (posiciones . cuantas).
; firma: (lista-de simbolo) (lista-de simbolo) -> (par-de (lista-de natural) natural)
(define (posiciones-contadas columnas esquema)
  (cons (posiciones columnas esquema) (length columnas)))

; firma: (lista-de simbolo) tabla -> tabla
(define (proyeccion-con-posiciones nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (let ((lugares (posiciones columnas esquema)))
        (crea-tabla columnas
                    (map (lambda (fila) (celdas-en fila lugares))
                         (tabla-filas tabla)))))))

; Las filas proyectadas, con la cuenta: un plegado que lleva el par
; (filas . cuantas) y le suma lo de cada fila.
; firma: (lista-de simbolo) (lista-de simbolo) (lista-de fila) -> (par-de (lista-de fila) natural)
(define (filas-contadas columnas esquema filas)
  (plegar-derecha
   (lambda (fila resto)
     (let ((pedido (posiciones-contadas columnas esquema)))
       (cons (cons (celdas-en fila (car pedido)) (car resto))
             (+ (cdr pedido) (cdr resto)))))
   (cons '() 0)
   filas))

; firma: (lista-de simbolo) tabla -> (par-de tabla natural)
(define (fila-por-fila-contada nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (let ((resultado (filas-contadas columnas esquema (tabla-filas tabla))))
        (cons (crea-tabla columnas (car resultado)) (cdr resultado))))))

; firma: (lista-de simbolo) tabla -> (par-de tabla natural)
(define (con-posiciones-contada nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (let ((columnas (columnas-que-quedan nombres esquema)))
      (let ((pedido (posiciones-contadas columnas esquema)))
        (cons (crea-tabla columnas
                          (map (lambda (fila) (celdas-en fila (car pedido)))
                               (tabla-filas tabla)))
              (cdr pedido))))))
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
; La proyección fila por fila, como referencia, y tablas de n filas.
(define (prueba-proyeccion nombres tabla)
  (let ((esquema (car tabla)))
    (let ((columnas (prueba-filtrar (lambda (c) (memq c nombres)) esquema)))
      (cons columnas
            (map (lambda (fila)
                   (map (lambda (c) (list-ref fila (prueba-posicion c esquema 0))) columnas))
                 (cdr tabla))))))
(define (prueba-filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (prueba-filtrar p (cdr l))))
        (else (prueba-filtrar p (cdr l)))))
(define (prueba-posicion c esquema k)
  (if (eq? (car esquema) c) k (prueba-posicion c (cdr esquema) (+ k 1))))
(define (prueba-filas-desde i n)
  (if (> i n)
      '()
      (cons (list i (* 2 i) (* i i)) (prueba-filas-desde (+ i 1) n))))
(define (prueba-tabla-de n)
  (cons '(n doble cuadrado) (prueba-filas-desde 1 n)))
(probar "proyeccion-con-posiciones: el título y el año del barrio" (proyeccion-con-posiciones '(anio titulo) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((titulo anio) ("El faro de arena" 1987) ("Cuentos del río Salado" 1979) ("La casa de los jacarandás" 1995) ("Poemas para leer en el colectivo" 2003) ("Historia de un puerto" 1968) ("Las islas de enfrente" 2011) ("Noches de laguna" 1984) ("El jardín de los números" 1999)))
(probar "proyeccion-con-posiciones: los nombres y barrios de los socios de la escolar" (proyeccion-con-posiciones '(barrio nombre) (tabla-de-socios (base-socios biblioteca-escolar))) '((nombre barrio) ("Emilia Torres" centro) ("Facundo Gil" barranquitas) ("Gabriela Ruiz" guadalupe) ("Hernán Ortiz" barranquitas) ("Inés Medina" centro) ("Julián Vera" guadalupe) ("Karen Sosa" barranquitas)))
(probar "proyeccion-con-posiciones da lo mismo que la referencia, con (devolucion codigo)" (proyeccion-con-posiciones '(devolucion codigo) (tabla-de-prestamos (base-prestamos biblioteca-popular))) (prueba-proyeccion '(devolucion codigo) (tabla-de-prestamos (base-prestamos biblioteca-popular))))
(probar "proyeccion-con-posiciones da lo mismo que la referencia, con (genero autor titulo)" (proyeccion-con-posiciones '(genero autor titulo) (tabla-de-libros (base-libros biblioteca-popular))) (prueba-proyeccion '(genero autor titulo) (tabla-de-libros (base-libros biblioteca-popular))))
(probar "proyeccion-con-posiciones da lo mismo que la referencia, con (cuadrado n)" (proyeccion-con-posiciones '(cuadrado n) (prueba-tabla-de 10)) (prueba-proyeccion '(cuadrado n) (prueba-tabla-de 10)))
(probar "proyeccion-con-posiciones de una tabla sin filas" (proyeccion-con-posiciones '(codigo) (crea-tabla esquema-de-prestamos '())) '((codigo)))
(probar "fila-por-fila-contada: la tabla es la proyección" (car (fila-por-fila-contada '(titulo anio) (tabla-de-libros (base-libros biblioteca-del-barrio)))) '((titulo anio) ("El faro de arena" 1987) ("Cuentos del río Salado" 1979) ("La casa de los jacarandás" 1995) ("Poemas para leer en el colectivo" 2003) ("Historia de un puerto" 1968) ("Las islas de enfrente" 2011) ("Noches de laguna" 1984) ("El jardín de los números" 1999)))
(probar "fila-por-fila-contada: 8 filas por 2 columnas en el barrio" (cdr (fila-por-fila-contada '(titulo anio) (tabla-de-libros (base-libros biblioteca-del-barrio)))) 16)
(probar "con-posiciones-contada: la tabla es la proyección" (car (con-posiciones-contada '(titulo anio) (tabla-de-libros (base-libros biblioteca-del-barrio)))) '((titulo anio) ("El faro de arena" 1987) ("Cuentos del río Salado" 1979) ("La casa de los jacarandás" 1995) ("Poemas para leer en el colectivo" 2003) ("Historia de un puerto" 1968) ("Las islas de enfrente" 2011) ("Noches de laguna" 1984) ("El jardín de los números" 1999)))
(probar "con-posiciones-contada: 2 columnas, una vez, en el barrio" (cdr (con-posiciones-contada '(titulo anio) (tabla-de-libros (base-libros biblioteca-del-barrio)))) 2)
(probar "fila-por-fila-contada en una tabla de 10 filas" (cdr (fila-por-fila-contada '(n cuadrado) (prueba-tabla-de 10))) 20)
(probar "fila-por-fila-contada en una tabla de 100 filas" (cdr (fila-por-fila-contada '(n cuadrado) (prueba-tabla-de 100))) 200)
(probar "con-posiciones-contada en una tabla de 10 filas" (cdr (con-posiciones-contada '(n cuadrado) (prueba-tabla-de 10))) 2)
(probar "con-posiciones-contada en una tabla de 100 filas" (cdr (con-posiciones-contada '(n cuadrado) (prueba-tabla-de 100))) 2)
(probar "las dos contadas dan la misma tabla de 100 filas" (equal? (car (fila-por-fila-contada '(cuadrado doble) (prueba-tabla-de 100))) (car (con-posiciones-contada '(cuadrado doble) (prueba-tabla-de 100)))) #t)
(probar "fila-por-fila-contada da la referencia en la tabla de 100 filas" (car (fila-por-fila-contada '(cuadrado n) (prueba-tabla-de 100))) (prueba-proyeccion '(cuadrado n) (prueba-tabla-de 100)))
(probar "fila-por-fila-contada: 15 libros por 3 columnas en la escolar" (cdr (fila-por-fila-contada '(titulo autor anio) (tabla-de-libros (base-libros biblioteca-escolar)))) 45)
(probar "con-posiciones-contada: 3 columnas en la escolar" (cdr (con-posiciones-contada '(titulo autor anio) (tabla-de-libros (base-libros biblioteca-escolar)))) 3)
(probar "fila-por-fila-contada: 18 préstamos por 1 columna en la popular" (cdr (fila-por-fila-contada '(numero) (tabla-de-prestamos (base-prestamos biblioteca-popular)))) 18)
(probar "fila-por-fila-contada de una tabla sin filas no calcula ninguna posición" (fila-por-fila-contada '(codigo numero) (crea-tabla esquema-de-prestamos '())) '(((codigo numero)) . 0))
(probar "con-posiciones-contada de una tabla sin filas calcula las posiciones igual" (con-posiciones-contada '(codigo numero) (crea-tabla esquema-de-prestamos '())) '(((codigo numero)) . 2))
