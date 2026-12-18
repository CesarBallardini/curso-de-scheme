; fuentes: —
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

; filtrar y todos?, de la sección 5.4, plegar-derecha, de la 5.6, y
; componer, de la 5.5 (dadas). R5RS trae map, pero no estas.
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Las fábricas de criterios del ejemplo 8-3-fabricas-de-consultas
; (dadas), y prestamo-abierto?, de la etapa 8.1 (dada).
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Las cinco devuelven una función.

; A. seleccion: recibe un criterio y devuelve la función que, aplicada a
;    una lista de registros, da los que lo cumplen, en su orden.
;    (map libro-codigo ((seleccion (del-genero 'novela))
;                       (base-libros biblioteca-del-barrio)))
;    ; ⇒ (101 103 106)
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (seleccion criterio)
  ...)

; B. proyeccion: recibe un selector y devuelve la función que, aplicada
;    a una lista de registros, da el valor del selector en cada uno.
;    ((proyeccion libro-anio) (base-libros biblioteca-del-barrio))
;    ; ⇒ (1987 1979 1995 2003 1968 2011 1984 1999)
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (proyeccion selector)
  ...)

; C. y-tambien: el criterio que cumplen los registros que cumplen los
;    dos.
;    (map libro-codigo ((seleccion (y-tambien (del-genero 'novela)
;                                             (publicado-antes-de 2000)))
;                       (base-libros biblioteca-del-barrio)))
;    ; ⇒ (101 103)
; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  ...)

; D. todos-los-criterios: recibe una lista de criterios y devuelve el
;    criterio que cumplen los registros que los cumplen todos. Con la
;    lista vacía, lo cumple cualquier registro.
;    ((todos-los-criterios '()) (car (base-libros biblioteca-del-barrio)))
;    ; ⇒ #t
; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  ...)

; E. consulta: recibe la función que saca de la base la lista que se
;    consulta (base-libros, base-socios o base-prestamos), un criterio,
;    un selector y un resumen, y devuelve la función que, aplicada a una
;    base, elige las filas, elige la columna y resume.
;    ((consulta base-prestamos prestamo-abierto? prestamo-codigo length)
;     biblioteca-escolar)
;    ; ⇒ 6
;    ((consulta base-libros (con-autor 'ferreyra) libro-titulo
;               (lambda (titulos) titulos))
;     biblioteca-escolar)
;    ; ⇒ ("La escuela flotante" "Aventuras en el delta" "La sombra del sauce")
; firma: (base -> (lista-de a)) (a -> booleano) (a -> b) ((lista-de b) -> c)
;        -> (base -> c)
(define (consulta registros-de criterio selector resumen)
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

; filtrar y todos?, de la sección 5.4, plegar-derecha, de la 5.6, y
; componer, de la 5.5 (dadas). R5RS trae map, pero no estas.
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Las fábricas de criterios del ejemplo 8-3-fabricas-de-consultas
; (dadas), y prestamo-abierto?, de la etapa 8.1 (dada).
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas: la función que filtra con el criterio.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (seleccion criterio)
  (lambda (registros) (filtrar criterio registros)))

; Elegir una columna: la función que aplica el selector a cada registro.
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (proyeccion selector)
  (lambda (registros) (map selector registros)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; Un registro cumple la lista si cumple todos sus criterios: todos?
; recorre los criterios, y a cada uno le pasa el registro. Con la lista
; vacía, todos? da #t: acepta cualquier registro.
; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))

; La tubería entera: sacar la lista de la base, elegir las filas, elegir
; la columna y resumir. componer aplica primero la de la derecha.
; firma: (base -> (lista-de a)) (a -> booleano) (a -> b) ((lista-de b) -> c)
;        -> (base -> c)
(define (consulta registros-de criterio selector resumen)
  (componer resumen
            (componer (proyeccion selector)
                      (componer (seleccion criterio) registros-de))))
;;; alternativa sin-componer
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

; filtrar y todos?, de la sección 5.4, plegar-derecha, de la 5.6, y
; componer, de la 5.5 (dadas). R5RS trae map, pero no estas.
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Las fábricas de criterios del ejemplo 8-3-fabricas-de-consultas
; (dadas), y prestamo-abierto?, de la etapa 8.1 (dada).
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas: la función que filtra con el criterio.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (seleccion criterio)
  (lambda (registros) (filtrar criterio registros)))

; Elegir una columna: la función que aplica el selector a cada registro.
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (proyeccion selector)
  (lambda (registros) (map selector registros)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; Un registro cumple la lista si cumple todos sus criterios: todos?
; recorre los criterios, y a cada uno le pasa el registro. Con la lista
; vacía, todos? da #t: acepta cualquier registro.
; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))

; La tubería escrita como una lambda que recibe la base: se lee de
; adentro hacia afuera.
; firma: (base -> (lista-de a)) (a -> booleano) (a -> b) ((lista-de b) -> c)
;        -> (base -> c)
(define (consulta registros-de criterio selector resumen)
  (lambda (b)
    (resumen ((proyeccion selector) ((seleccion criterio) (registros-de b))))))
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

; filtrar y todos?, de la sección 5.4, plegar-derecha, de la 5.6, y
; componer, de la 5.5 (dadas). R5RS trae map, pero no estas.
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Las fábricas de criterios del ejemplo 8-3-fabricas-de-consultas
; (dadas), y prestamo-abierto?, de la etapa 8.1 (dada).
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas: la función que filtra con el criterio.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (seleccion criterio)
  (lambda (registros) (filtrar criterio registros)))

; Elegir una columna: la función que aplica el selector a cada registro.
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (proyeccion selector)
  (lambda (registros) (map selector registros)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; La lista de criterios plegada con y-tambien: el criterio de la lista
; vacía acepta todo, y cada criterio se junta con el del resto.
; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (plegar-derecha y-tambien (lambda (r) #t) criterios))

; La tubería entera: sacar la lista de la base, elegir las filas, elegir
; la columna y resumir. componer aplica primero la de la derecha.
; firma: (base -> (lista-de a)) (a -> booleano) (a -> b) ((lista-de b) -> c)
;        -> (base -> c)
(define (consulta registros-de criterio selector resumen)
  (componer resumen
            (componer (proyeccion selector)
                      (componer (seleccion criterio) registros-de))))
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

; filtrar y todos?, de la sección 5.4, plegar-derecha, de la 5.6, y
; componer, de la 5.5 (dadas). R5RS trae map, pero no estas.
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

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Las fábricas de criterios del ejemplo 8-3-fabricas-de-consultas
; (dadas), y prestamo-abierto?, de la etapa 8.1 (dada).
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas: la función que filtra con el criterio.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (seleccion criterio)
  (lambda (registros) (filtrar criterio registros)))

; Elegir una columna: la función que aplica el selector a cada registro.
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (proyeccion selector)
  (lambda (registros) (map selector registros)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; Con recursión sobre la lista de criterios: el criterio se arma antes
; de ver ningún registro.
; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (if (null? criterios)
      (lambda (r) #t)
      (y-tambien (car criterios) (todos-los-criterios (cdr criterios)))))

; La tubería entera: sacar la lista de la base, elegir las filas, elegir
; la columna y resumir. componer aplica primero la de la derecha.
; firma: (base -> (lista-de a)) (a -> booleano) (a -> b) ((lista-de b) -> c)
;        -> (base -> c)
(define (consulta registros-de criterio selector resumen)
  (componer resumen
            (componer (proyeccion selector)
                      (componer (seleccion criterio) registros-de))))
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
; Las consultas escritas a mano del ejercicio 8-2-01, como referencia.
(define (prueba-filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (prueba-filtrar p (cdr l))))
        (else (prueba-filtrar p (cdr l)))))
(define (prueba-atributo-de-los-que-cumplen criterio selector registros)
  (map selector (prueba-filtrar criterio registros)))
(define (prueba-cantidad-que-cumplen criterio registros)
  (length (prueba-filtrar criterio registros)))
(define (prueba-suma l) (if (null? l) 0 (+ (car l) (prueba-suma (cdr l)))))
(define (prueba-promedio-de-anios libros)
  (if (null? libros) #f (/ (prueba-suma (map libro-anio libros)) (length libros))))
(define (prueba-el-mayor-segun criterio registros)
  (cond ((null? registros) #f)
        ((null? (cdr registros)) (car registros))
        (else (let ((r (prueba-el-mayor-segun criterio (cdr registros))))
                (if (>= (criterio (car registros)) (criterio r)) (car registros) r)))))
(define (prueba-mismos l) l)
(probar "seleccion devuelve un procedimiento" (procedure? (seleccion (del-genero 'novela))) #t)
(probar "proyeccion devuelve un procedimiento" (procedure? (proyeccion libro-titulo)) #t)
(probar "y-tambien devuelve un procedimiento" (procedure? (y-tambien (del-genero 'novela) (con-autor 'paz))) #t)
(probar "todos-los-criterios devuelve un procedimiento" (procedure? (todos-los-criterios (list (del-genero 'novela) (con-autor 'paz)))) #t)
(probar "todos-los-criterios de la lista vacía devuelve un procedimiento" (procedure? (todos-los-criterios '())) #t)
(probar "consulta devuelve un procedimiento" (procedure? (consulta base-libros (del-genero 'novela) libro-titulo length)) #t)
(probar "seleccion de las novelas del barrio" (map libro-codigo ((seleccion (del-genero 'novela)) (base-libros biblioteca-del-barrio))) '(101 103 106))
(probar "seleccion de los préstamos abiertos de la escolar" (map prestamo-codigo ((seleccion prestamo-abierto?) (base-prestamos biblioteca-escolar))) '(207 215 205 210 212 201))
(probar "seleccion da lo mismo que la consulta de 8-2-01, en el barrio" ((seleccion (con-autor 'ibarra)) (base-libros biblioteca-del-barrio)) (prueba-atributo-de-los-que-cumplen (con-autor 'ibarra) prueba-mismos (base-libros biblioteca-del-barrio)))
(probar "seleccion da lo mismo que la consulta de 8-2-01, en la escolar" ((seleccion (con-autor 'ibarra)) (base-libros biblioteca-escolar)) (prueba-atributo-de-los-que-cumplen (con-autor 'ibarra) prueba-mismos (base-libros biblioteca-escolar)))
(probar "seleccion da lo mismo que la consulta de 8-2-01, en la popular" ((seleccion (con-autor 'ibarra)) (base-libros biblioteca-popular)) (prueba-atributo-de-los-que-cumplen (con-autor 'ibarra) prueba-mismos (base-libros biblioteca-popular)))
(probar "seleccion cuando ninguno cumple" ((seleccion (con-autor 'paz)) (base-libros biblioteca-del-barrio)) '())
(probar "seleccion de una lista vacía" ((seleccion prestamo-abierto?) '()) '())
(probar "proyeccion de los años del barrio" ((proyeccion libro-anio) (base-libros biblioteca-del-barrio)) '(1987 1979 1995 2003 1968 2011 1984 1999))
(probar "proyeccion de los nombres de los socios de la escolar" ((proyeccion socio-nombre) (base-socios biblioteca-escolar)) '("Emilia Torres" "Facundo Gil" "Gabriela Ruiz" "Hernán Ortiz" "Inés Medina" "Julián Vera" "Karen Sosa"))
(probar "proyeccion de una lista vacía" ((proyeccion libro-titulo) '()) '())
(probar "proyeccion después de seleccion da lo mismo que la consulta de 8-2-01, en la popular" ((componer (proyeccion libro-titulo) (seleccion (del-genero 'ensayo))) (base-libros biblioteca-popular)) (prueba-atributo-de-los-que-cumplen (del-genero 'ensayo) libro-titulo (base-libros biblioteca-popular)))
(probar "y-tambien: novelas de antes de 2000 en el barrio" (map libro-codigo ((seleccion (y-tambien (del-genero 'novela) (publicado-antes-de 2000))) (base-libros biblioteca-del-barrio))) '(101 103))
(probar "y-tambien: ferreyra antes de 1995 en la escolar" (map libro-codigo ((seleccion (y-tambien (con-autor 'ferreyra) (publicado-antes-de 1995))) (base-libros biblioteca-escolar))) '(203 215))
(probar "y-tambien: aguirre y ensayo en la popular" (map libro-codigo ((seleccion (y-tambien (con-autor 'aguirre) (del-genero 'ensayo))) (base-libros biblioteca-popular))) '(301 306))
(probar "y-tambien con los dos verdaderos" ((y-tambien (del-genero 'novela) (con-autor 'ferreyra)) (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)) #t)
(probar "y-tambien con el primero falso" ((y-tambien (del-genero 'cuentos) (con-autor 'ferreyra)) (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)) #f)
(probar "y-tambien con el segundo falso" ((y-tambien (del-genero 'novela) (con-autor 'ibarra)) (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)) #f)
(probar "y-tambien de dos géneros distintos no lo cumple nadie" ((seleccion (y-tambien (del-genero 'novela) (del-genero 'cuentos))) (base-libros biblioteca-escolar)) '())
(probar "todos-los-criterios de la lista vacía acepta un libro" ((todos-los-criterios '()) (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela)) #t)
(probar "todos-los-criterios de la lista vacía acepta todos los libros de la escolar" (length ((seleccion (todos-los-criterios '())) (base-libros biblioteca-escolar))) 15)
(probar "todos-los-criterios de la lista vacía acepta todos los préstamos de la popular" (length ((seleccion (todos-los-criterios '())) (base-prestamos biblioteca-popular))) 18)
(probar "todos-los-criterios de un criterio" (map libro-codigo ((seleccion (todos-los-criterios (list (del-genero 'poemas)))) (base-libros biblioteca-escolar))) '(204 207))
(probar "todos-los-criterios de tres criterios en la escolar" (map libro-codigo ((seleccion (todos-los-criterios (list (del-genero 'novela) (con-autor 'ferreyra) (publicado-antes-de 1995)))) (base-libros biblioteca-escolar))) '(203 215))
(probar "todos-los-criterios de dos criterios en la popular" (map libro-codigo ((seleccion (todos-los-criterios (list (del-genero 'ensayo) (con-autor 'aguirre)))) (base-libros biblioteca-popular))) '(301 306))
(probar "todos-los-criterios con un criterio que nadie cumple" ((seleccion (todos-los-criterios (list (del-genero 'novela) (publicado-antes-de 1900)))) (base-libros biblioteca-popular)) '())
(probar "todos-los-criterios sobre socios" (map socio-numero ((seleccion (todos-los-criterios (list (lambda (s) (eq? (socio-barrio s) 'guadalupe)) (lambda (s) (> (socio-numero s) 13))))) (base-socios biblioteca-escolar))) '(16))
(probar "consulta de los códigos de los préstamos abiertos del barrio" ((consulta base-prestamos prestamo-abierto? prestamo-codigo (lambda (codigos) codigos)) biblioteca-del-barrio) '(106 104 102))
(probar "consulta que cuenta los préstamos abiertos de el barrio" ((consulta base-prestamos prestamo-abierto? prestamo-codigo length) biblioteca-del-barrio) 3)
(probar "consulta que cuenta los préstamos abiertos de la escolar" ((consulta base-prestamos prestamo-abierto? prestamo-codigo length) biblioteca-escolar) 6)
(probar "consulta que cuenta los préstamos abiertos de la popular" ((consulta base-prestamos prestamo-abierto? prestamo-codigo length) biblioteca-popular) 5)
(probar "consulta que cuenta da lo mismo que cantidad-que-cumplen de 8-2-01, en la popular" ((consulta base-libros (publicado-antes-de 1980) libro-codigo length) biblioteca-popular) (prueba-cantidad-que-cumplen (publicado-antes-de 1980) (base-libros biblioteca-popular)))
(probar "consulta de los títulos de ferreyra en la escolar" ((consulta base-libros (con-autor 'ferreyra) libro-titulo (lambda (titulos) titulos)) biblioteca-escolar) '("La escuela flotante" "Aventuras en el delta" "La sombra del sauce"))
(probar "consulta da lo mismo que atributo-de-los-que-cumplen de 8-2-01, en la popular" ((consulta base-libros (con-autor 'aguirre) libro-titulo (lambda (titulos) titulos)) biblioteca-popular) (prueba-atributo-de-los-que-cumplen (con-autor 'aguirre) libro-titulo (base-libros biblioteca-popular)))
(probar "consulta con promedio-de-anios de 8-2-01 como resumen, en la escolar" ((consulta base-libros (del-genero 'novela) (lambda (l) l) prueba-promedio-de-anios) biblioteca-escolar) 9951/5)
(probar "consulta de los títulos de las novelas de la popular" ((consulta base-libros (del-genero 'novela) libro-titulo (lambda (ls) ls)) biblioteca-popular) '("La vuelta del ferrocarril" "El inventario de las cosas" "La isla del tesoro escondido"))
(probar "consulta: el resumen recibe la columna, no los registros" ((consulta base-libros (del-genero 'novela) libro-anio (lambda (anios) (prueba-el-mayor-segun (lambda (a) a) anios))) biblioteca-popular) 2010)
(probar "consulta sobre los socios de la popular" ((consulta base-socios (lambda (s) (eq? (socio-barrio s) 'guadalupe)) socio-nombre (lambda (nombres) nombres)) biblioteca-popular) '("Martín Rojas" "Paula Giménez"))
(probar "consulta con todos-los-criterios en la escolar" ((consulta base-libros (todos-los-criterios (list (del-genero 'novela) (publicado-antes-de 1995))) libro-codigo (lambda (codigos) codigos)) biblioteca-escolar) '(203 205 215))
(probar "consulta sobre una base vacía" ((consulta base-prestamos prestamo-abierto? prestamo-codigo length) (crea-base '() '() '())) 0)
