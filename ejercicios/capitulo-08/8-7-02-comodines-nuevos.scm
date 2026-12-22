; fuentes: CA-7.29, CA-7.30, CA-7.37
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

; filtrar, de la sección 5.4, y del-genero, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion. respuesta usa el coincide? y el sustituciones de este
; ejercicio.
; firma: patron procedimiento -> regla
(define (crea-regla patron accion)
  (list patron accion))

; firma: regla -> patron
(define (regla-patron r) (car r))

; firma: regla -> procedimiento
(define (regla-accion r) (cadr r))

; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (cond ((null? reglas) 'no-entiendo)
        ((coincide? (regla-patron (car reglas)) pregunta)
         (let ((resultado
                (apply (regla-accion (car reglas))
                       (sustituciones (regla-patron (car reglas)) pregunta))))
           (if (null? resultado) 'no-se resultado)))
        (else (respuesta pregunta (cdr reglas)))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; Un patrón es una lista cuyos elementos son:
;  - una palabra, que cubre esa misma palabra;
;  - el comodín _, que cubre una palabra cualquiera;
;  - una lista de palabras, como (libro libros), que cubre una palabra
;    de la lista;
;  - un predicado, como number?, que cubre una palabra que lo cumple;
;  - el comodín ..., solo al final, que cubre una palabra o más.
; Un patrón con un predicado se arma con list:
;    (list 'que '(libro libros) '(salio salieron) 'en number?)

; A. coincide?: si la pregunta coincide con el patrón.
;    (coincide? '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ #t
;    (coincide? (list 'que '(libro libros) '(salio salieron) 'en number?)
;               '(que libros salieron en marzo))
;    ; ⇒ #f
; firma: patron (lista-de palabra) -> booleano
(define (coincide? patron pregunta)
  ...)

; B. sustituciones: la lista de lo que cubre cada comodín, en el orden
;    del patrón: la palabra, para _, una lista de palabras o un
;    predicado, y la lista de las palabras, para .... Se llama solo si
;    la pregunta coincide.
;    (sustituciones (list 'que '(libro libros) '(salio salieron) 'en number?)
;                   '(que libros salieron en 1984))
;    ; ⇒ (libros salieron 1984)
;    (sustituciones '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ (quien (noches de laguna))
; firma: patron (lista-de palabra) -> (lista-de (o palabra (lista-de palabra)))
(define (sustituciones patron pregunta)
  ...)

; C. reglas-por-anio: dos reglas para una base.
;    - (list 'que '(libro libros) '(salio salieron) 'en number?): los
;      títulos de los libros de ese año, en el orden de la base;
;    - '(cuantos libros de _ hay): cuántos libros hay de ese género.
;    (respuesta '(que libros salieron en 1984)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ ("Noches de laguna")
;    (respuesta '(cuantos libros de novela hay)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ 3
; firma: base -> (lista-de regla)
(define (reglas-por-anio b)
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

; filtrar, de la sección 5.4, y del-genero, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion. respuesta usa el coincide? y el sustituciones de este
; ejercicio.
; firma: patron procedimiento -> regla
(define (crea-regla patron accion)
  (list patron accion))

; firma: regla -> patron
(define (regla-patron r) (car r))

; firma: regla -> procedimiento
(define (regla-accion r) (cadr r))

; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (cond ((null? reglas) 'no-entiendo)
        ((coincide? (regla-patron (car reglas)) pregunta)
         (let ((resultado
                (apply (regla-accion (car reglas))
                       (sustituciones (regla-patron (car reglas)) pregunta))))
           (if (null? resultado) 'no-se resultado)))
        (else (respuesta pregunta (cdr reglas)))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; Un patrón es una lista cuyos elementos son:
;  - una palabra, que cubre esa misma palabra;
;  - el comodín _, que cubre una palabra cualquiera;
;  - una lista de palabras, como (libro libros), que cubre una palabra
;    de la lista;
;  - un predicado, como number?, que cubre una palabra que lo cumple;
;  - el comodín ..., solo al final, que cubre una palabra o más.
; Un patrón con un predicado se arma con list:
;    (list 'que '(libro libros) '(salio salieron) 'en number?)

; A. coincide?: si la pregunta coincide con el patrón.
;    (coincide? '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ #t
;    (coincide? (list 'que '(libro libros) '(salio salieron) 'en number?)
;               '(que libros salieron en marzo))
;    ; ⇒ #f
; firma: patron (lista-de palabra) -> booleano
; Si un elemento del patrón que no es ... cubre una palabra.
; firma: elemento palabra -> booleano
(define (cubre? elemento palabra)
  (cond ((eq? elemento '_) #t)
        ((pair? elemento) (if (member palabra elemento) #t #f))
        ((procedure? elemento) (if (elemento palabra) #t #f))
        (else (equal? elemento palabra))))

(define (coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) #t)
        ((cubre? (car patron) (car pregunta))
         (coincide? (cdr patron) (cdr pregunta)))
        (else #f)))

; B. sustituciones: la lista de lo que cubre cada comodín, en el orden
;    del patrón: la palabra, para _, una lista de palabras o un
;    predicado, y la lista de las palabras, para .... Se llama solo si
;    la pregunta coincide.
;    (sustituciones (list 'que '(libro libros) '(salio salieron) 'en number?)
;                   '(que libros salieron en 1984))
;    ; ⇒ (libros salieron 1984)
;    (sustituciones '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ (quien (noches de laguna))
; firma: patron (lista-de palabra) -> (lista-de (o palabra (lista-de palabra)))
; Si un elemento del patrón es un comodín de una palabra.
; firma: elemento -> booleano
(define (comodin? elemento)
  (or (eq? elemento '_) (pair? elemento) (procedure? elemento)))

(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        ((comodin? (car patron))
         (cons (car pregunta) (sustituciones (cdr patron) (cdr pregunta))))
        (else (sustituciones (cdr patron) (cdr pregunta)))))

; C. reglas-por-anio: dos reglas para una base.
;    - (list 'que '(libro libros) '(salio salieron) 'en number?): los
;      títulos de los libros de ese año, en el orden de la base;
;    - '(cuantos libros de _ hay): cuántos libros hay de ese género.
;    (respuesta '(que libros salieron en 1984)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ ("Noches de laguna")
;    (respuesta '(cuantos libros de novela hay)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ 3
; firma: base -> (lista-de regla)
(define (reglas-por-anio b)
  (list (crea-regla (list 'que '(libro libros) '(salio salieron) 'en number?)
                    (lambda (sustantivo verbo anio)
                      (map libro-titulo
                           (filtrar (lambda (l) (= (libro-anio l) anio))
                                    (base-libros b)))))
        (crea-regla '(cuantos libros de _ hay)
                    (lambda (genero)
                      (length (filtrar (del-genero genero) (base-libros b)))))))
;;; alternativa sin-auxiliares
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

; filtrar, de la sección 5.4, y del-genero, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion. respuesta usa el coincide? y el sustituciones de este
; ejercicio.
; firma: patron procedimiento -> regla
(define (crea-regla patron accion)
  (list patron accion))

; firma: regla -> patron
(define (regla-patron r) (car r))

; firma: regla -> procedimiento
(define (regla-accion r) (cadr r))

; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (cond ((null? reglas) 'no-entiendo)
        ((coincide? (regla-patron (car reglas)) pregunta)
         (let ((resultado
                (apply (regla-accion (car reglas))
                       (sustituciones (regla-patron (car reglas)) pregunta))))
           (if (null? resultado) 'no-se resultado)))
        (else (respuesta pregunta (cdr reglas)))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; Un patrón es una lista cuyos elementos son:
;  - una palabra, que cubre esa misma palabra;
;  - el comodín _, que cubre una palabra cualquiera;
;  - una lista de palabras, como (libro libros), que cubre una palabra
;    de la lista;
;  - un predicado, como number?, que cubre una palabra que lo cumple;
;  - el comodín ..., solo al final, que cubre una palabra o más.
; Un patrón con un predicado se arma con list:
;    (list 'que '(libro libros) '(salio salieron) 'en number?)

; A. coincide?: si la pregunta coincide con el patrón.
;    (coincide? '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ #t
;    (coincide? (list 'que '(libro libros) '(salio salieron) 'en number?)
;               '(que libros salieron en marzo))
;    ; ⇒ #f
; firma: patron (lista-de palabra) -> booleano
(define (coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) #t)
        ((or (eq? (car patron) '_)
             (and (pair? (car patron)) (member (car pregunta) (car patron)))
             (and (procedure? (car patron)) ((car patron) (car pregunta)))
             (equal? (car patron) (car pregunta)))
         (coincide? (cdr patron) (cdr pregunta)))
        (else #f)))

; B. sustituciones: la lista de lo que cubre cada comodín, en el orden
;    del patrón: la palabra, para _, una lista de palabras o un
;    predicado, y la lista de las palabras, para .... Se llama solo si
;    la pregunta coincide.
;    (sustituciones (list 'que '(libro libros) '(salio salieron) 'en number?)
;                   '(que libros salieron en 1984))
;    ; ⇒ (libros salieron 1984)
;    (sustituciones '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ (quien (noches de laguna))
; firma: patron (lista-de palabra) -> (lista-de (o palabra (lista-de palabra)))
(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        ((or (eq? (car patron) '_) (pair? (car patron)) (procedure? (car patron)))
         (cons (car pregunta) (sustituciones (cdr patron) (cdr pregunta))))
        (else (sustituciones (cdr patron) (cdr pregunta)))))

; C. reglas-por-anio: dos reglas para una base.
;    - (list 'que '(libro libros) '(salio salieron) 'en number?): los
;      títulos de los libros de ese año, en el orden de la base;
;    - '(cuantos libros de _ hay): cuántos libros hay de ese género.
;    (respuesta '(que libros salieron en 1984)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ ("Noches de laguna")
;    (respuesta '(cuantos libros de novela hay)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ 3
; firma: base -> (lista-de regla)
(define (reglas-por-anio b)
  (list (crea-regla (list 'que '(libro libros) '(salio salieron) 'en number?)
                    (lambda (sustantivo verbo anio)
                      (map libro-titulo
                           (filtrar (lambda (l) (= (libro-anio l) anio))
                                    (base-libros b)))))
        (crea-regla '(cuantos libros de _ hay)
                    (lambda (genero)
                      (length (filtrar (del-genero genero) (base-libros b)))))))
;;; alternativa un-recorrido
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

; filtrar, de la sección 5.4, y del-genero, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion. respuesta usa el coincide? y el sustituciones de este
; ejercicio.
; firma: patron procedimiento -> regla
(define (crea-regla patron accion)
  (list patron accion))

; firma: regla -> patron
(define (regla-patron r) (car r))

; firma: regla -> procedimiento
(define (regla-accion r) (cadr r))

; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (cond ((null? reglas) 'no-entiendo)
        ((coincide? (regla-patron (car reglas)) pregunta)
         (let ((resultado
                (apply (regla-accion (car reglas))
                       (sustituciones (regla-patron (car reglas)) pregunta))))
           (if (null? resultado) 'no-se resultado)))
        (else (respuesta pregunta (cdr reglas)))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; Un patrón es una lista cuyos elementos son:
;  - una palabra, que cubre esa misma palabra;
;  - el comodín _, que cubre una palabra cualquiera;
;  - una lista de palabras, como (libro libros), que cubre una palabra
;    de la lista;
;  - un predicado, como number?, que cubre una palabra que lo cumple;
;  - el comodín ..., solo al final, que cubre una palabra o más.
; Un patrón con un predicado se arma con list:
;    (list 'que '(libro libros) '(salio salieron) 'en number?)

; A. coincide?: si la pregunta coincide con el patrón.
;    (coincide? '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ #t
;    (coincide? (list 'que '(libro libros) '(salio salieron) 'en number?)
;               '(que libros salieron en marzo))
;    ; ⇒ #f
; firma: patron (lista-de palabra) -> booleano
; Un solo recorrido, como coincidencia de 8-7-01: #f si no coinciden,
; o la lista de sustituciones.
; firma: patron (lista-de palabra) -> (o-falso (lista-de (o palabra (lista-de palabra))))
(define (coincidencia patron pregunta)
  (cond ((null? patron) (if (null? pregunta) '() #f))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) (list pregunta))
        ((eq? (car patron) '_) (con-sustitucion patron pregunta))
        ((pair? (car patron))
         (and (member (car pregunta) (car patron))
              (con-sustitucion patron pregunta)))
        ((procedure? (car patron))
         (and ((car patron) (car pregunta))
              (con-sustitucion patron pregunta)))
        ((equal? (car patron) (car pregunta))
         (coincidencia (cdr patron) (cdr pregunta)))
        (else #f)))

; La palabra que cubre el primer comodín, delante de las sustituciones
; del resto, si el resto coincide.
; firma: patron (lista-de palabra) -> (o-falso (lista-de (o palabra (lista-de palabra))))
(define (con-sustitucion patron pregunta)
  (let ((resto (coincidencia (cdr patron) (cdr pregunta))))
    (and resto (cons (car pregunta) resto))))

(define (coincide? patron pregunta)
  (if (coincidencia patron pregunta) #t #f))

; B. sustituciones: la lista de lo que cubre cada comodín, en el orden
;    del patrón: la palabra, para _, una lista de palabras o un
;    predicado, y la lista de las palabras, para .... Se llama solo si
;    la pregunta coincide.
;    (sustituciones (list 'que '(libro libros) '(salio salieron) 'en number?)
;                   '(que libros salieron en 1984))
;    ; ⇒ (libros salieron 1984)
;    (sustituciones '(_ escribio ...) '(quien escribio noches de laguna))
;    ; ⇒ (quien (noches de laguna))
; firma: patron (lista-de palabra) -> (lista-de (o palabra (lista-de palabra)))
(define (sustituciones patron pregunta)
  (coincidencia patron pregunta))

; C. reglas-por-anio: dos reglas para una base.
;    - (list 'que '(libro libros) '(salio salieron) 'en number?): los
;      títulos de los libros de ese año, en el orden de la base;
;    - '(cuantos libros de _ hay): cuántos libros hay de ese género.
;    (respuesta '(que libros salieron en 1984)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ ("Noches de laguna")
;    (respuesta '(cuantos libros de novela hay)
;               (reglas-por-anio biblioteca-del-barrio))
;    ; ⇒ 3
; firma: base -> (lista-de regla)
(define (reglas-por-anio b)
  (list (crea-regla (list 'que '(libro libros) '(salio salieron) 'en number?)
                    (lambda (sustantivo verbo anio)
                      (map libro-titulo
                           (filtrar (lambda (l) (= (libro-anio l) anio))
                                    (base-libros b)))))
        (crea-regla '(cuantos libros de _ hay)
                    (lambda (genero)
                      (length (filtrar (del-genero genero) (base-libros b)))))))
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
(define prueba-anio (list 'que '(libro libros) '(salio salieron) 'en number?))
(define (prueba-dia? p) (memq p '(lunes martes miercoles)))
(probar "A: _ cubre la primera palabra" (coincide? '(_ escribio ...) '(quien escribio noches de laguna)) #t)
(probar "A: _ cubre una sola palabra" (coincide? '(_ escribio ...) '(quien no escribio noches)) #f)
(probar "A: dos _" (coincide? '(_ _ hay) '(cuantos libros hay)) #t)
(probar "A: _ al final" (coincide? '(cuantos libros de _ hay) '(cuantos libros de novela hay)) #t)
(probar "A: _ no cubre cero palabras" (coincide? '(cuantos libros de _ hay) '(cuantos libros de hay)) #f)
(probar "A: _ no cubre dos palabras" (coincide? '(cuantos libros de _ hay) '(cuantos libros de ciencia ficcion hay)) #f)
(probar "A: una lista y un predicado" (coincide? prueba-anio '(que libros salieron en 1984)) #t)
(probar "A: el singular también" (coincide? prueba-anio '(que libro salio en 1987)) #t)
(probar "A: una palabra que no está en la lista" (coincide? prueba-anio '(que revistas salieron en 1984)) #f)
(probar "A: un año que no es número" (coincide? prueba-anio '(que libros salieron en marzo)) #f)
(probar "A: falta el año" (coincide? prueba-anio '(que libros salieron en)) #f)
(probar "A: un predicado que no devuelve #t" (coincide? (list 'abre 'el prueba-dia?) '(abre el martes)) #t)
(probar "A: un predicado que no se cumple" (coincide? (list 'abre 'el prueba-dia?) '(abre el domingo)) #f)
(probar "A: con un predicado y ... al final" (coincide? (list 'libros 'de symbol? '...) '(libros de ibarra y molina)) #t)
(probar "A: sigue andando el ... del ejemplo" (coincide? '(quien escribio ...) '(quien escribio)) #f)
(probar "A: sigue andando un patrón sin comodines" (coincide? '(cuantos libros hay) '(cuantos libros hay)) #t)
(probar "A: una pregunta más larga que el patrón" (coincide? '(cuantos libros hay) '(cuantos libros hay hoy)) #f)
(probar "B: una lista, otra y un predicado" (sustituciones prueba-anio '(que libros salieron en 1984)) '(libros salieron 1984))
(probar "B: en singular" (sustituciones prueba-anio '(que libro salio en 1987)) '(libro salio 1987))
(probar "B: _ y ..." (sustituciones '(_ escribio ...) '(quien escribio noches de laguna)) '(quien (noches de laguna)))
(probar "B: dos _" (sustituciones '(_ _ hay) '(cuantos libros hay)) '(cuantos libros))
(probar "B: _ en el medio" (sustituciones '(cuantos libros de _ hay) '(cuantos libros de novela hay)) '(novela))
(probar "B: solo ..." (sustituciones '(quien escribio ...) '(quien escribio el faro de arena)) '((el faro de arena)))
(probar "B: sin comodines" (sustituciones '(cuantos libros hay) '(cuantos libros hay)) '())
(probar "B: un predicado y ..." (sustituciones (list 'libros 'de symbol? '...) '(libros de ibarra y molina)) '(ibarra (y molina)))
(probar "B: un predicado propio" (sustituciones (list 'abre 'el prueba-dia?) '(abre el martes)) '(martes))
(probar "C: los libros de 1984" (respuesta '(que libros salieron en 1984) (reglas-por-anio biblioteca-del-barrio)) '("Noches de laguna"))
(probar "C: en singular" (respuesta '(que libro salio en 1987) (reglas-por-anio biblioteca-del-barrio)) '("El faro de arena"))
(probar "C: un año sin libros" (respuesta '(que libros salieron en 1990) (reglas-por-anio biblioteca-del-barrio)) 'no-se)
(probar "C: un año que no es número no llega a =" (respuesta '(que libros salieron en marzo) (reglas-por-anio biblioteca-del-barrio)) 'no-entiendo)
(probar "C: otra forma de preguntar" (respuesta '(que libros se publicaron en 1984) (reglas-por-anio biblioteca-del-barrio)) 'no-entiendo)
(probar "C: dos libros del mismo año, en la escolar" (respuesta '(que libros salieron en 1990) (reglas-por-anio biblioteca-escolar)) '("La escuela flotante" "La sombra del sauce"))
(probar "C: en la popular" (respuesta '(que libros salieron en 1956) (reglas-por-anio biblioteca-popular)) '("La vuelta del ferrocarril" "Diez cuentos de invierno"))
(probar "C: cuántas novelas hay en el barrio" (respuesta '(cuantos libros de novela hay) (reglas-por-anio biblioteca-del-barrio)) 3)
(probar "C: cuántas novelas hay en la escolar" (respuesta '(cuantos libros de novela hay) (reglas-por-anio biblioteca-escolar)) 5)
(probar "C: un género sin libros" (respuesta '(cuantos libros de teatro hay) (reglas-por-anio biblioteca-del-barrio)) 0)
(probar "C: cuántos ensayos hay en la popular" (respuesta '(cuantos libros de ensayo hay) (reglas-por-anio biblioteca-popular)) 3)
(probar "C: un género de dos palabras" (respuesta '(cuantos libros de ciencia ficcion hay) (reglas-por-anio biblioteca-del-barrio)) 'no-entiendo)
(probar "C: una sesión" (sesion '((que libro salio en 1979) (cuantos libros de poemas hay) (que libros salieron en 2020) (que libros salieron en 1984)) (reglas-por-anio biblioteca-escolar)) '(("El zorro y la luna") 2 no-se no-se))
