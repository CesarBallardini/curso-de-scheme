; fuentes: HtDP2e-ej-409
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

; Se supone que la lista de nombres no repite ninguno.

; A. reordenada: recibe una lista con los nombres de las columnas de la
;    tabla en otro orden, y devuelve la tabla con ese esquema y cada
;    fila en ese orden. Si algún nombre no es una columna de la tabla,
;    el símbolo columna-inexistente; si no, si a la lista le falta
;    alguna columna, el símbolo faltan-columnas.
;    (reordenada '(barrio numero nombre)
;                (tabla-de-socios (base-socios biblioteca-del-barrio)))
;    ; ⇒ ((barrio numero nombre) (candioti 1 "Ana Lucero")
;    ;    (guadalupe 2 "Bruno Acosta") (centro 3 "Carla Benítez")
;    ;    (candioti 4 "Diego Funes"))
;    (reordenada '(barrio nombre)
;                (tabla-de-socios (base-socios biblioteca-del-barrio)))
;    ; ⇒ faltan-columnas
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (reordenada nombres tabla)
  ...)

; B. proyeccion-en-orden: como reordenada, pero la lista puede nombrar
;    solo algunas columnas, y las otras se dejan afuera: la tabla con
;    las columnas nombradas, en el orden de la lista. Si algún nombre no
;    es una columna de la tabla, el símbolo columna-inexistente.
;    (proyeccion-en-orden '(nombre numero)
;                         (tabla-de-socios (base-socios biblioteca-del-barrio)))
;    ; ⇒ ((nombre numero) ("Ana Lucero" 1) ("Bruno Acosta" 2)
;    ;    ("Carla Benítez" 3) ("Diego Funes" 4))
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-en-orden nombres tabla)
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

; Las columnas nombradas, en el orden de la lista. Las posiciones se
; buscan una vez, antes de recorrer las filas (ejercicio 8-4-03).
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-en-orden nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((lugares (map (lambda (nombre) (posicion-de-columna nombre esquema))
                            nombres)))
          (crea-tabla nombres
                      (map (lambda (fila)
                             (map (lambda (k) (list-ref fila k)) lugares))
                           (tabla-filas tabla))))
        'columna-inexistente)))

; Reordenar es proyectar en orden cuando la lista nombra todas las
; columnas.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (reordenada nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (cond ((not (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres))
           'columna-inexistente)
          ((not (todos? (lambda (columna) (pertenece? columna nombres)) esquema))
           'faltan-columnas)
          (else (proyeccion-en-orden nombres tabla)))))
;;; alternativa con-valor-en-columna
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

; Cada fila nueva pregunta por cada nombre con valor-en-columna: más
; corta, y busca las posiciones una vez por fila.
; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (proyeccion-en-orden nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (crea-tabla nombres
                    (map (lambda (fila)
                           (map (lambda (nombre) (valor-en-columna nombre esquema fila))
                                nombres))
                         (tabla-filas tabla)))
        'columna-inexistente)))

; firma: (lista-de simbolo) tabla -> (tabla o simbolo)
(define (reordenada nombres tabla)
  (let ((resultado (proyeccion-en-orden nombres tabla)))
    (cond ((symbol? resultado) resultado)
          ((= (length nombres) (length (tabla-esquema tabla))) resultado)
          (else 'faltan-columnas))))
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
(probar "reordenada: los libros del barrio" (reordenada '(titulo codigo genero autor anio) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((titulo codigo genero autor anio) ("El faro de arena" 101 novela ferreyra 1987) ("Cuentos del río Salado" 102 cuentos ibarra 1979) ("La casa de los jacarandás" 103 novela ferreyra 1995) ("Poemas para leer en el colectivo" 104 poemas soria 2003) ("Historia de un puerto" 105 ensayo molina 1968) ("Las islas de enfrente" 106 novela quintana 2011) ("Noches de laguna" 107 cuentos ibarra 1984) ("El jardín de los números" 108 ensayo molina 1999)))
(probar "reordenada: los socios de la escolar" (reordenada '(barrio nombre numero) (tabla-de-socios (base-socios biblioteca-escolar))) '((barrio nombre numero) (centro "Emilia Torres" 11) (barranquitas "Facundo Gil" 12) (guadalupe "Gabriela Ruiz" 13) (barranquitas "Hernán Ortiz" 14) (centro "Inés Medina" 15) (guadalupe "Julián Vera" 16) (barranquitas "Karen Sosa" 17)))
(probar "reordenada: los préstamos de la popular" (reordenada '(numero codigo devolucion salida) (tabla-de-prestamos (base-prestamos biblioteca-popular))) '((numero codigo devolucion salida) (52 302 17 3) (51 305 11 4) (53 301 #f 9) (54 309 24 10) (52 303 25 18) (55 307 34 20) (54 305 29 22) (51 302 39 25) (52 310 #f 28) (53 308 44 30) (55 309 40 33) (51 304 50 36) (52 305 #f 40) (54 312 49 42) (51 307 #f 45) (55 308 62 48) (54 304 #f 52) (55 302 69 55)))
(probar "reordenada en el mismo orden da la misma tabla" (reordenada '(codigo titulo autor anio genero) (tabla-de-libros (base-libros biblioteca-popular))) '((codigo titulo autor anio genero) (301 "Crónicas del mercado" aguirre 1981 ensayo) (302 "La vuelta del ferrocarril" aguirre 1956 novela) (303 "Canciones de la ribera" soria 1970 poemas) (304 "El inventario de las cosas" luna 2010 novela) (305 "Diez cuentos de invierno" ibarra 1956 cuentos) (306 "Manual del buen vecino" aguirre 1999 ensayo) (307 "Los pájaros del parque" luna 2014 cuentos) (308 "Teatro de títeres" paz 1988 teatro) (309 "La isla del tesoro escondido" quintana 2002 novela) (310 "Viaje al centro del barrio" rivas 2020 historieta) (311 "Poemas de la línea 9" soria 1977 poemas) (312 "El último tranvía" molina 1963 ensayo)))
(probar "reordenada: los libros de la popular al revés" (reordenada '(genero anio autor titulo codigo) (tabla-de-libros (base-libros biblioteca-popular))) '((genero anio autor titulo codigo) (ensayo 1981 aguirre "Crónicas del mercado" 301) (novela 1956 aguirre "La vuelta del ferrocarril" 302) (poemas 1970 soria "Canciones de la ribera" 303) (novela 2010 luna "El inventario de las cosas" 304) (cuentos 1956 ibarra "Diez cuentos de invierno" 305) (ensayo 1999 aguirre "Manual del buen vecino" 306) (cuentos 2014 luna "Los pájaros del parque" 307) (teatro 1988 paz "Teatro de títeres" 308) (novela 2002 quintana "La isla del tesoro escondido" 309) (historieta 2020 rivas "Viaje al centro del barrio" 310) (poemas 1977 soria "Poemas de la línea 9" 311) (ensayo 1963 molina "El último tranvía" 312)))
(probar "reordenar y volver al orden del esquema da la tabla del principio" (equal? (reordenada esquema-de-libros (reordenada '(anio genero codigo titulo autor) (tabla-de-libros (base-libros biblioteca-escolar)))) (tabla-de-libros (base-libros biblioteca-escolar))) #t)
(probar "reordenada de una tabla chica" (reordenada '(c a b) (crea-tabla '(a b c) '((1 2 3) (4 5 6)))) '((c a b) (3 1 2) (6 4 5)))
(probar "reordenada de una tabla sin filas" (reordenada '(b a) (crea-tabla '(a b) '())) '((b a)))
(probar "reordenada con una columna que no está" (reordenada '(numero nombre barrio telefono) (tabla-de-socios (base-socios biblioteca-del-barrio))) 'columna-inexistente)
(probar "reordenada cuando faltan columnas" (reordenada '(salida codigo) (tabla-de-prestamos (base-prestamos biblioteca-escolar))) 'faltan-columnas)
(probar "reordenada con una columna que no está y otras que faltan: columna-inexistente" (reordenada '(titulo editorial) (tabla-de-libros (base-libros biblioteca-del-barrio))) 'columna-inexistente)
(probar "reordenada con la lista vacía: faltan todas" (reordenada '() (tabla-de-socios (base-socios biblioteca-popular))) 'faltan-columnas)
(probar "proyeccion-en-orden: el año y el título del barrio" (proyeccion-en-orden '(anio titulo) (tabla-de-libros (base-libros biblioteca-del-barrio))) '((anio titulo) (1987 "El faro de arena") (1979 "Cuentos del río Salado") (1995 "La casa de los jacarandás") (2003 "Poemas para leer en el colectivo") (1968 "Historia de un puerto") (2011 "Las islas de enfrente") (1984 "Noches de laguna") (1999 "El jardín de los números")))
(probar "proyeccion-en-orden: el barrio y el nombre de los socios de la popular" (proyeccion-en-orden '(barrio nombre) (tabla-de-socios (base-socios biblioteca-popular))) '((barrio nombre) (centro "Lorena Díaz") (guadalupe "Martín Rojas") (candioti "Nora Castro") (alto-verde "Oscar Peralta") (guadalupe "Paula Giménez")))
(probar "proyeccion-en-orden: el género y el código de la escolar" (proyeccion-en-orden '(genero codigo) (tabla-de-libros (base-libros biblioteca-escolar))) '((genero codigo) (cuentos 201) (ensayo 202) (novela 203) (poemas 204) (novela 205) (novela 206) (poemas 207) (ensayo 208) (teatro 209) (historieta 210) (cuentos 211) (novela 212) (ensayo 213) (historieta 214) (novela 215)))
(probar "proyeccion-en-orden: la devolución de los préstamos de la escolar" (proyeccion-en-orden '(devolucion) (tabla-de-prestamos (base-prestamos biblioteca-escolar))) '((devolucion) (12) (19) (13) (22) (26) (21) (18) (32) (27) (40) (#f) (37) (47) (49) (45) (#f) (58) (54) (#f) (66) (#f) (72) (75) (#f) (#f)))
(probar "proyeccion-en-orden con todas las columnas es reordenada" (proyeccion-en-orden '(devolucion salida numero codigo) (tabla-de-prestamos (base-prestamos biblioteca-popular))) '((devolucion salida numero codigo) (17 3 52 302) (11 4 51 305) (#f 9 53 301) (24 10 54 309) (25 18 52 303) (34 20 55 307) (29 22 54 305) (39 25 51 302) (#f 28 52 310) (44 30 53 308) (40 33 55 309) (50 36 51 304) (#f 40 52 305) (49 42 54 312) (#f 45 51 307) (62 48 55 308) (#f 52 54 304) (69 55 55 302)))
(probar "proyeccion-en-orden con una columna que no está" (proyeccion-en-orden '(titulo editorial) (tabla-de-libros (base-libros biblioteca-escolar))) 'columna-inexistente)
(probar "proyeccion-en-orden de una tabla sin filas" (proyeccion-en-orden '(c a) (crea-tabla '(a b c) '())) '((c a)))
