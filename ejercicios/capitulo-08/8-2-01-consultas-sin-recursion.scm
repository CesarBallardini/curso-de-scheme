; fuentes: CA-7.24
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

; filtrar y alguno?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; prestamo-abierto?, de la etapa 8.1 (dada): si el libro del préstamo
; todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Las cinco, sin recursión explícita: con filtrar, map, alguno? y los
; plegados.

; A. atributo-de-los-que-cumplen: el campo que da el selector, de cada
;    registro que cumple el criterio, en el orden de la lista.
;    (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-genero l) 'ensayo))
;                                 libro-titulo
;                                 (base-libros biblioteca-del-barrio))
;    ; ⇒ ("Historia de un puerto" "El jardín de los números")
; firma: (a -> booleano) (a -> b) (lista-de a) -> (lista-de b)
(define (atributo-de-los-que-cumplen criterio selector registros)
  ...)

; B. cantidad-que-cumplen: cuántos registros cumplen el criterio.
;    (cantidad-que-cumplen prestamo-abierto? (base-prestamos biblioteca-escolar))
;    ; ⇒ 6
; firma: (a -> booleano) (lista-de a) -> natural
(define (cantidad-que-cumplen criterio registros)
  ...)

; C. promedio-de-anios: el promedio exacto de los años de los libros, o
;    #f si la lista está vacía.
;    (promedio-de-anios (base-libros biblioteca-del-barrio)) ; ⇒ 7963/4
; firma: (lista-de libro) -> (o-falso numero)
(define (promedio-de-anios libros)
  ...)

; D. el-mayor-segun: el registro para el que el criterio, una función
;    del registro a un número, da el valor más grande; si hay varios, el
;    primero de la lista; #f si la lista está vacía.
;    (el-mayor-segun libro-anio (base-libros biblioteca-del-barrio))
;    ; ⇒ (106 "Las islas de enfrente" quintana 2011 novela)
; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  ...)

; E. socios-con-prestamos-abiertos: los socios que tienen al menos un
;    préstamo abierto, cada uno una vez, en el orden de la lista de socios.
;    (socios-con-prestamos-abiertos biblioteca-del-barrio)
;    ; ⇒ ((1 "Ana Lucero" candioti) (2 "Bruno Acosta" guadalupe)
;    ;    (3 "Carla Benítez" centro))
; firma: base -> (lista-de socio)
(define (socios-con-prestamos-abiertos b)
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

; filtrar y alguno?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; prestamo-abierto?, de la etapa 8.1 (dada): si el libro del préstamo
; todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas y después columnas.
; firma: (a -> booleano) (a -> b) (lista-de a) -> (lista-de b)
(define (atributo-de-los-que-cumplen criterio selector registros)
  (map selector (filtrar criterio registros)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cantidad-que-cumplen criterio registros)
  (length (filtrar criterio registros)))

; La suma de los años, con un plegado, dividida por la cantidad.
; firma: (lista-de libro) -> (o-falso numero)
(define (promedio-de-anios libros)
  (if (null? libros)
      #f
      (/ (plegar-derecha + 0 (map libro-anio libros))
         (length libros))))

; El primero es el candidato, y cada registro del resto lo reemplaza solo
; si es estrictamente mayor: un empate se queda con el que vino antes.
; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; Se filtran los socios, no los préstamos: así cada socio aparece una
; vez y en su orden. La pregunta a cada socio es un alguno? sobre los
; préstamos.
; firma: base -> (lista-de socio)
(define (socios-con-prestamos-abiertos b)
  (filtrar (lambda (s)
             (alguno? (lambda (p)
                        (and (prestamo-abierto? p)
                             (= (prestamo-numero p) (socio-numero s))))
                      (base-prestamos b)))
           (base-socios b)))
;;; alternativa en-una-pasada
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

; filtrar y alguno?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; prestamo-abierto?, de la etapa 8.1 (dada): si el libro del préstamo
; todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas y después columnas.
; firma: (a -> booleano) (a -> b) (lista-de a) -> (lista-de b)
(define (atributo-de-los-que-cumplen criterio selector registros)
  (map selector (filtrar criterio registros)))

; Contar con un plegado: cada registro que cumple suma 1.
; firma: (a -> booleano) (lista-de a) -> natural
(define (cantidad-que-cumplen criterio registros)
  (plegar-derecha (lambda (r cuantos) (if (criterio r) (+ cuantos 1) cuantos))
                  0
                  registros))

; Un solo recorrido, que acumula el par (cantidad . total), como el
; promedio del ejemplo 5-6-registros.
; firma: (lista-de libro) -> (o-falso numero)
(define (promedio-de-anios libros)
  (if (null? libros)
      #f
      (let ((par (plegar-izquierda (lambda (par l)
                                     (cons (+ (car par) 1) (+ (cdr par) (libro-anio l))))
                                   (cons 0 0)
                                   libros)))
        (/ (cdr par) (car par)))))

; El primero es el candidato, y cada registro del resto lo reemplaza solo
; si es estrictamente mayor: un empate se queda con el que vino antes.
; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; Se filtran los socios, no los préstamos: así cada socio aparece una
; vez y en su orden. La pregunta a cada socio es un alguno? sobre los
; préstamos.
; firma: base -> (lista-de socio)
(define (socios-con-prestamos-abiertos b)
  (filtrar (lambda (s)
             (alguno? (lambda (p)
                        (and (prestamo-abierto? p)
                             (= (prestamo-numero p) (socio-numero s))))
                      (base-prestamos b)))
           (base-socios b)))
;;; alternativa con-plegar-derecha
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

; filtrar y alguno?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; prestamo-abierto?, de la etapa 8.1 (dada): si el libro del préstamo
; todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas y después columnas.
; firma: (a -> booleano) (a -> b) (lista-de a) -> (lista-de b)
(define (atributo-de-los-que-cumplen criterio selector registros)
  (map selector (filtrar criterio registros)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cantidad-que-cumplen criterio registros)
  (length (filtrar criterio registros)))

; La suma de los años, con un plegado, dividida por la cantidad.
; firma: (lista-de libro) -> (o-falso numero)
(define (promedio-de-anios libros)
  (if (null? libros)
      #f
      (/ (plegar-derecha + 0 (map libro-anio libros))
         (length libros))))

; Con plegar-derecha, la combinación recibe un registro y el mayor del
; resto, que está más atrás; con >=, un empate se queda con el de
; adelante. El valor inicial, #f, es la respuesta para la lista vacía, y
; la combinación lo reemplaza por el último registro.
; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (plegar-derecha (lambda (r mejor-del-resto)
                    (if (or (not mejor-del-resto)
                            (>= (criterio r) (criterio mejor-del-resto)))
                        r
                        mejor-del-resto))
                  #f
                  registros))

; Se filtran los socios, no los préstamos: así cada socio aparece una
; vez y en su orden. La pregunta a cada socio es un alguno? sobre los
; préstamos.
; firma: base -> (lista-de socio)
(define (socios-con-prestamos-abiertos b)
  (filtrar (lambda (s)
             (alguno? (lambda (p)
                        (and (prestamo-abierto? p)
                             (= (prestamo-numero p) (socio-numero s))))
                      (base-prestamos b)))
           (base-socios b)))
;;; alternativa numeros-primero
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

; filtrar y alguno?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estos.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; prestamo-abierto?, de la etapa 8.1 (dada): si el libro del préstamo
; todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; Elegir filas y después columnas.
; firma: (a -> booleano) (a -> b) (lista-de a) -> (lista-de b)
(define (atributo-de-los-que-cumplen criterio selector registros)
  (map selector (filtrar criterio registros)))

; firma: (a -> booleano) (lista-de a) -> natural
(define (cantidad-que-cumplen criterio registros)
  (length (filtrar criterio registros)))

; La suma de los años, con un plegado, dividida por la cantidad.
; firma: (lista-de libro) -> (o-falso numero)
(define (promedio-de-anios libros)
  (if (null? libros)
      #f
      (/ (plegar-derecha + 0 (map libro-anio libros))
         (length libros))))

; El primero es el candidato, y cada registro del resto lo reemplaza solo
; si es estrictamente mayor: un empate se queda con el que vino antes.
; firma: (a -> numero) (lista-de a) -> (o-falso a)
(define (el-mayor-segun criterio registros)
  (if (null? registros)
      #f
      (plegar-izquierda (lambda (mejor r)
                          (if (> (criterio r) (criterio mejor)) r mejor))
                        (car registros)
                        (cdr registros))))

; Primero, los números de socio de los préstamos abiertos (pueden
; repetirse); después, los socios cuyo número está entre ellos, con memv.
; Los préstamos se recorren una sola vez.
; firma: base -> (lista-de socio)
(define (socios-con-prestamos-abiertos b)
  (let ((numeros (map prestamo-numero (filtrar prestamo-abierto? (base-prestamos b)))))
    (filtrar (lambda (s) (memv (socio-numero s) numeros))
             (base-socios b))))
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
; Las consultas recursivas del ejercicio 8-1-01, como referencia.
(define (prueba-abierto? p) (not (prestamo-devolucion p)))
(define (prueba-prestamos-abiertos ps)
  (cond ((null? ps) '())
        ((prueba-abierto? (car ps)) (cons (car ps) (prueba-prestamos-abiertos (cdr ps))))
        (else (prueba-prestamos-abiertos (cdr ps)))))
(define (prueba-libros-de-autor autor ls)
  (cond ((null? ls) '())
        ((eq? (libro-autor (car ls)) autor) (cons (car ls) (prueba-libros-de-autor autor (cdr ls))))
        (else (prueba-libros-de-autor autor (cdr ls)))))
(define (prueba-el-mas-antiguo ls)
  (cond ((null? ls) #f)
        ((null? (cdr ls)) (car ls))
        (else (let ((r (prueba-el-mas-antiguo (cdr ls))))
                (if (<= (libro-anio (car ls)) (libro-anio r)) (car ls) r)))))
(define (prueba-socio-de-numero n ss)
  (cond ((null? ss) #f)
        ((= (socio-numero (car ss)) n) (car ss))
        (else (prueba-socio-de-numero n (cdr ss)))))
(define (prueba-sin-repetidos l)
  (cond ((null? l) '())
        ((memv (car l) (cdr l)) (prueba-sin-repetidos (cdr l)))
        (else (cons (car l) (prueba-sin-repetidos (cdr l))))))
(define (prueba-dias-afuera p) (- (prestamo-devolucion p) (prestamo-salida p)))
(define (prueba-cerrados ps)
  (cond ((null? ps) '())
        ((prueba-abierto? (car ps)) (prueba-cerrados (cdr ps)))
        (else (cons (car ps) (prueba-cerrados (cdr ps))))))
(probar "atributo: títulos de los ensayos del barrio" (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-genero l) 'ensayo)) libro-titulo (base-libros biblioteca-del-barrio)) '("Historia de un puerto" "El jardín de los números"))
(probar "atributo: códigos de ferreyra en la escolar" (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-autor l) 'ferreyra)) libro-codigo (base-libros biblioteca-escolar)) '(203 206 215))
(probar "atributo: códigos de los préstamos abiertos de la escolar" (atributo-de-los-que-cumplen prestamo-abierto? prestamo-codigo (base-prestamos biblioteca-escolar)) '(207 215 205 210 212 201))
(probar "atributo: nombres de los socios de candioti" (atributo-de-los-que-cumplen (lambda (s) (eq? (socio-barrio s) 'candioti)) socio-nombre (base-socios biblioteca-del-barrio)) '("Ana Lucero" "Diego Funes"))
(probar "atributo con el registro entero da libros-de-autor de 8.1, en el barrio" (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-autor l) 'ibarra)) (lambda (l) l) (base-libros biblioteca-del-barrio)) (prueba-libros-de-autor 'ibarra (base-libros biblioteca-del-barrio)))
(probar "atributo con el registro entero da libros-de-autor de 8.1, en la escolar" (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-autor l) 'ibarra)) (lambda (l) l) (base-libros biblioteca-escolar)) (prueba-libros-de-autor 'ibarra (base-libros biblioteca-escolar)))
(probar "atributo con el registro entero da libros-de-autor de 8.1, en la popular" (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-autor l) 'ibarra)) (lambda (l) l) (base-libros biblioteca-popular)) (prueba-libros-de-autor 'ibarra (base-libros biblioteca-popular)))
(probar "atributo da los códigos de prestamos-abiertos de 8.1, en la popular" (atributo-de-los-que-cumplen prestamo-abierto? prestamo-codigo (base-prestamos biblioteca-popular)) (map prestamo-codigo (prueba-prestamos-abiertos (base-prestamos biblioteca-popular))))
(probar "atributo cuando ninguno cumple" (atributo-de-los-que-cumplen (lambda (l) (eq? (libro-genero l) 'teatro)) libro-titulo (base-libros biblioteca-del-barrio)) '())
(probar "atributo de una lista vacía" (atributo-de-los-que-cumplen prestamo-abierto? prestamo-codigo '()) '())
(probar "cantidad de préstamos abiertos en el barrio" (cantidad-que-cumplen prestamo-abierto? (base-prestamos biblioteca-del-barrio)) 3)
(probar "cantidad de préstamos abiertos en la escolar" (cantidad-que-cumplen prestamo-abierto? (base-prestamos biblioteca-escolar)) 6)
(probar "cantidad de préstamos abiertos en la popular" (cantidad-que-cumplen prestamo-abierto? (base-prestamos biblioteca-popular)) 5)
(probar "cantidad da el largo de prestamos-abiertos de 8.1, en la popular" (cantidad-que-cumplen prestamo-abierto? (base-prestamos biblioteca-popular)) (length (prueba-prestamos-abiertos (base-prestamos biblioteca-popular))))
(probar "cantidad de novelas en la escolar" (cantidad-que-cumplen (lambda (l) (eq? (libro-genero l) 'novela)) (base-libros biblioteca-escolar)) 5)
(probar "cantidad cuando ninguno cumple" (cantidad-que-cumplen (lambda (s) (eq? (socio-barrio s) 'alto-verde)) (base-socios biblioteca-escolar)) 0)
(probar "cantidad en una lista vacía" (cantidad-que-cumplen prestamo-abierto? '()) 0)
(probar "promedio de años en el barrio" (promedio-de-anios (base-libros biblioteca-del-barrio)) 7963/4)
(probar "promedio de años en la escolar" (promedio-de-anios (base-libros biblioteca-escolar)) 29891/15)
(probar "promedio de años en la popular" (promedio-de-anios (base-libros biblioteca-popular)) 5959/3)
(probar "promedio de una lista vacía" (promedio-de-anios '()) #f)
(probar "promedio de un solo libro" (promedio-de-anios (list (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos))) 1984)
(probar "promedio entero de dos libros" (promedio-de-anios (prueba-libros-de-autor 'ferreyra (base-libros biblioteca-del-barrio))) 1991)
(probar "promedio que es una fracción" (promedio-de-anios (prueba-libros-de-autor 'ibarra (base-libros biblioteca-del-barrio))) 3963/2)
(probar "el-mayor-segun el año en el barrio" (el-mayor-segun libro-anio (base-libros biblioteca-del-barrio)) (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela))
(probar "el-mayor-segun el año en la escolar" (el-mayor-segun libro-anio (base-libros biblioteca-escolar)) (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta))
(probar "el-mayor-segun el año en la popular" (el-mayor-segun libro-anio (base-libros biblioteca-popular)) (crea-libro 310 "Viaje al centro del barrio" 'rivas 2020 'historieta))
(probar "el-mayor-segun el año negado da el-mas-antiguo de 8.1, en el barrio" (el-mayor-segun (lambda (l) (- (libro-anio l))) (base-libros biblioteca-del-barrio)) (prueba-el-mas-antiguo (base-libros biblioteca-del-barrio)))
(probar "el-mayor-segun el año negado da el-mas-antiguo de 8.1, en la escolar" (el-mayor-segun (lambda (l) (- (libro-anio l))) (base-libros biblioteca-escolar)) (prueba-el-mas-antiguo (base-libros biblioteca-escolar)))
(probar "el-mayor-segun el año negado da el-mas-antiguo de 8.1, en la popular" (el-mayor-segun (lambda (l) (- (libro-anio l))) (base-libros biblioteca-popular)) (prueba-el-mas-antiguo (base-libros biblioteca-popular)))
(probar "el-mayor-segun los días afuera, con empates, en la escolar" (el-mayor-segun prueba-dias-afuera (prueba-cerrados (base-prestamos biblioteca-escolar))) (crea-prestamo 203 12 5 19))
(probar "el-mayor-segun los días afuera, con empates, en la popular" (el-mayor-segun prueba-dias-afuera (prueba-cerrados (base-prestamos biblioteca-popular))) (crea-prestamo 302 52 3 17))
(probar "el-mayor-segun de una lista vacía" (el-mayor-segun libro-anio '()) #f)
(probar "el-mayor-segun de un solo registro" (el-mayor-segun socio-numero (list (crea-socio 4 "Diego Funes" 'candioti))) (crea-socio 4 "Diego Funes" 'candioti))
(probar "el-mayor-segun con un empate que no está al principio" (el-mayor-segun cdr '((a . 3) (b . 9) (c . 4) (d . 9) (e . 1))) '(b . 9))
(probar "el-mayor-segun con el mayor al final" (el-mayor-segun cdr '((a . 3) (b . 2) (c . 7))) '(c . 7))
(probar "socios con préstamos abiertos en el barrio" (socios-con-prestamos-abiertos biblioteca-del-barrio) (list (crea-socio 1 "Ana Lucero" 'candioti) (crea-socio 2 "Bruno Acosta" 'guadalupe) (crea-socio 3 "Carla Benítez" 'centro)))
(probar "socios con préstamos abiertos en la escolar" (socios-con-prestamos-abiertos biblioteca-escolar) (list (crea-socio 11 "Emilia Torres" 'centro) (crea-socio 12 "Facundo Gil" 'barranquitas) (crea-socio 13 "Gabriela Ruiz" 'guadalupe) (crea-socio 14 "Hernán Ortiz" 'barranquitas) (crea-socio 16 "Julián Vera" 'guadalupe)))
(probar "socios con préstamos abiertos en la popular" (socios-con-prestamos-abiertos biblioteca-popular) (list (crea-socio 51 "Lorena Díaz" 'centro) (crea-socio 52 "Martín Rojas" 'guadalupe) (crea-socio 53 "Nora Castro" 'candioti) (crea-socio 54 "Oscar Peralta" 'alto-verde)))
(probar "socios con préstamos abiertos: uno con dos abiertos aparece una vez" (map socio-numero (socios-con-prestamos-abiertos biblioteca-escolar)) '(11 12 13 14 16))
(probar "socios con préstamos abiertos da lo mismo que las consultas de 8.1, en la popular" (socios-con-prestamos-abiertos biblioteca-popular) (map (lambda (n) (prueba-socio-de-numero n (base-socios biblioteca-popular))) (sort (prueba-sin-repetidos (map prestamo-numero (prueba-prestamos-abiertos (base-prestamos biblioteca-popular)))) <)))
(probar "socios con préstamos abiertos en una base sin préstamos" (socios-con-prestamos-abiertos (crea-base (base-libros biblioteca-del-barrio) (base-socios biblioteca-del-barrio) '())) '())
(probar "socios con préstamos abiertos con todos devueltos" (socios-con-prestamos-abiertos (crea-base '() (base-socios biblioteca-del-barrio) (list (crea-prestamo 101 1 10 24) (crea-prestamo 104 2 12 20)))) '())
(probar "socios con préstamos abiertos sin socios" (socios-con-prestamos-abiertos (crea-base '() '() (base-prestamos biblioteca-del-barrio))) '())
