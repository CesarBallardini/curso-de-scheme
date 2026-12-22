; fuentes: CA-7.34, CA-7.35, CA-7.38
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

; filtrar, de la sección 5.4, y primeros y sin-los-primeros, del
; ejemplo 3-3-barajado (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, con-titulo, la barrera de las reglas, respuesta y sesion.
; firma: (simbolo o numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (simbolo o numero)) -> cadena
(define (texto-de palabras)
  (if (null? (cdr palabras))
      (texto-de-palabra (car palabras))
      (string-append (texto-de-palabra (car palabras))
                     " "
                     (texto-de (cdr palabras)))))

; firma: (lista-de simbolo) -> (libro -> booleano)
(define (con-titulo palabras)
  (lambda (l) (string-ci=? (libro-titulo l) (texto-de palabras))))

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

; De la solución del ejercicio 8-7-02 (dadas): si un elemento que no
; es ... cubre una palabra, y si es un comodín de una palabra.
; Si un elemento del patrón que no es ... cubre una palabra.
; firma: elemento palabra -> booleano
(define (cubre? elemento palabra)
  (cond ((eq? elemento '_) #t)
        ((pair? elemento) (if (member palabra elemento) #t #f))
        ((procedure? elemento) (if (elemento palabra) #t #f))
        (else (equal? elemento palabra))))

; Si un elemento del patrón es un comodín de una palabra.
; firma: elemento -> booleano
(define (comodin? elemento)
  (or (eq? elemento '_) (pair? elemento) (procedure? elemento)))

; A. coincide? y sustituciones, con los mismos elementos de patrón que
;    en el ejercicio 8-7-02, pero con un ... que puede estar en
;    cualquier lugar del patrón, y que sigue cubriendo una palabra o
;    más. Hay a lo sumo un ... por patrón. El bloque trae las versiones
;    de 8-7-02, que lo aceptan solo al final: cambiarlas.
;    (coincide? '(cuantas veces salio ... de la biblioteca)
;               '(cuantas veces salio historia de un puerto de la biblioteca))
;    ; ⇒ #t
;    (sustituciones '(cuantas veces salio ... de la biblioteca)
;                   '(cuantas veces salio historia de un puerto de la biblioteca))
;    ; ⇒ ((historia de un puerto))
; firma: patron (lista-de palabra) -> booleano
(define (coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) #t)
        ((cubre? (car patron) (car pregunta))
         (coincide? (cdr patron) (cdr pregunta)))
        (else #f)))

; firma: patron (lista-de palabra) -> (lista-de (palabra o (lista-de palabra)))
(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        ((comodin? (car patron))
         (cons (car pregunta) (sustituciones (cdr patron) (cdr pregunta))))
        (else (sustituciones (cdr patron) (cdr pregunta)))))

;    regla-veces: una regla para (cuantas veces salio ... de la biblioteca),
;    con la cantidad de préstamos de los libros con ese título, o la
;    lista vacía si no hay ningún libro con ese título.
;    (respuesta '(cuantas veces salio el faro de arena de la biblioteca)
;               (list (regla-veces biblioteca-del-barrio)))
;    ; ⇒ 2
; firma: base -> regla
(define (regla-veces b)
  ...)

; B. juegos-de-sustituciones: con varios ... en el patrón, una pregunta
;    puede coincidir de varias maneras. Devuelve la lista de todos los
;    juegos de sustituciones con los que coincide, en cualquier orden;
;    cada juego, como lo devuelve sustituciones. Si no coincide, la
;    lista vacía. Cada ... cubre una palabra o más.
;    (juegos-de-sustituciones '(tienen ... de ...)
;                             '(tienen noches de laguna de ibarra))
;    ; ⇒ (((noches) (laguna de ibarra)) ((noches de laguna) (ibarra)))
;    (juegos-de-sustituciones '(tienen ... de ...) '(tienen noches))
;    ; ⇒ ()
;
; C. Agregar a juegos-de-sustituciones un comodín de frases: una lista
;    de listas de palabras, como ((libro fue escrito) (libros fueron escritos)),
;    que cubre las palabras de una de esas listas, seguidas. Su
;    sustitución es la lista elegida.
;    (juegos-de-sustituciones '(que ((libro fue escrito) (libros fueron escritos)) por ...)
;                             '(que libros fueron escritos por ibarra))
;    ; ⇒ (((libros fueron escritos) (ibarra)))
; firma: patron (lista-de palabra) -> (lista-de (lista-de (palabra o (lista-de palabra))))
(define (juegos-de-sustituciones patron pregunta)
  ...)

; D. respuesta-por-juegos: como respuesta, pero sin coincide?: la
;    primera regla que tiene algún juego de sustituciones responde. Las
;    acciones de estas reglas devuelven listas; la respuesta junta, con
;    append, lo que da la acción con cada juego, en cualquier orden, y
;    es no-se si queda la lista vacía. Si ninguna regla tiene juegos, la
;    respuesta es no-entiendo.
;    reglas-con-frases: dos reglas para una base:
;    - (tienen ... de ...): los códigos de los libros con ese título y
;      cuyo autor es una de las palabras del segundo comodín;
;    - (que ((libro fue escrito) (libros fueron escritos)) por ...): los
;      títulos de los libros de los autores nombrados, en el orden de la
;      base.
;    (respuesta-por-juegos '(tienen noches de laguna de ibarra)
;                          (reglas-con-frases biblioteca-del-barrio))
;    ; ⇒ (107)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta-por-juegos pregunta reglas)
  ...)

; firma: base -> (lista-de regla)
(define (reglas-con-frases b)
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

; filtrar, de la sección 5.4, y primeros y sin-los-primeros, del
; ejemplo 3-3-barajado (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, con-titulo, la barrera de las reglas, respuesta y sesion.
; firma: (simbolo o numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (simbolo o numero)) -> cadena
(define (texto-de palabras)
  (if (null? (cdr palabras))
      (texto-de-palabra (car palabras))
      (string-append (texto-de-palabra (car palabras))
                     " "
                     (texto-de (cdr palabras)))))

; firma: (lista-de simbolo) -> (libro -> booleano)
(define (con-titulo palabras)
  (lambda (l) (string-ci=? (libro-titulo l) (texto-de palabras))))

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

; De la solución del ejercicio 8-7-02 (dadas): si un elemento que no
; es ... cubre una palabra, y si es un comodín de una palabra.
; Si un elemento del patrón que no es ... cubre una palabra.
; firma: elemento palabra -> booleano
(define (cubre? elemento palabra)
  (cond ((eq? elemento '_) #t)
        ((pair? elemento) (if (member palabra elemento) #t #f))
        ((procedure? elemento) (if (elemento palabra) #t #f))
        (else (equal? elemento palabra))))

; Si un elemento del patrón es un comodín de una palabra.
; firma: elemento -> booleano
(define (comodin? elemento)
  (or (eq? elemento '_) (pair? elemento) (procedure? elemento)))

; A. coincide? y sustituciones, con los mismos elementos de patrón que
;    en el ejercicio 8-7-02, pero con un ... que puede estar en
;    cualquier lugar del patrón, y que sigue cubriendo una palabra o
;    más. Hay a lo sumo un ... por patrón. El bloque trae las versiones
;    de 8-7-02, que lo aceptan solo al final: cambiarlas.
;    (coincide? '(cuantas veces salio ... de la biblioteca)
;               '(cuantas veces salio historia de un puerto de la biblioteca))
;    ; ⇒ #t
;    (sustituciones '(cuantas veces salio ... de la biblioteca)
;                   '(cuantas veces salio historia de un puerto de la biblioteca))
;    ; ⇒ ((historia de un puerto))
; firma: patron (lista-de palabra) -> booleano
; El ... cubre lo que sobra: las palabras de la pregunta menos las que
; cubre el resto del patrón, una por elemento.
(define (coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((eq? (car patron) '...)
         (let ((cuantas (- (length pregunta) (length (cdr patron)))))
           (and (>= cuantas 1)
                (coincide? (cdr patron) (sin-los-primeros cuantas pregunta)))))
        ((null? pregunta) #f)
        ((cubre? (car patron) (car pregunta))
         (coincide? (cdr patron) (cdr pregunta)))
        (else #f)))

; firma: patron (lista-de palabra) -> (lista-de (palabra o (lista-de palabra)))
(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...)
         (let ((cuantas (- (length pregunta) (length (cdr patron)))))
           (cons (primeros cuantas pregunta)
                 (sustituciones (cdr patron) (sin-los-primeros cuantas pregunta)))))
        ((comodin? (car patron))
         (cons (car pregunta) (sustituciones (cdr patron) (cdr pregunta))))
        (else (sustituciones (cdr patron) (cdr pregunta)))))

;    regla-veces: una regla para (cuantas veces salio ... de la biblioteca),
;    con la cantidad de préstamos de los libros con ese título, o la
;    lista vacía si no hay ningún libro con ese título.
;    (respuesta '(cuantas veces salio el faro de arena de la biblioteca)
;               (list (regla-veces biblioteca-del-barrio)))
;    ; ⇒ 2
; firma: base -> regla
(define (regla-veces b)
  (crea-regla '(cuantas veces salio ... de la biblioteca)
              (lambda (titulo)
                (let ((codigos (map libro-codigo
                                    (filtrar (con-titulo titulo) (base-libros b)))))
                  (if (null? codigos)
                      '()
                      (length (filtrar (lambda (p) (memv (prestamo-codigo p) codigos))
                                       (base-prestamos b))))))))

; B. juegos-de-sustituciones: con varios ... en el patrón, una pregunta
;    puede coincidir de varias maneras. Devuelve la lista de todos los
;    juegos de sustituciones con los que coincide, en cualquier orden;
;    cada juego, como lo devuelve sustituciones. Si no coincide, la
;    lista vacía. Cada ... cubre una palabra o más.
;    (juegos-de-sustituciones '(tienen ... de ...)
;                             '(tienen noches de laguna de ibarra))
;    ; ⇒ (((noches) (laguna de ibarra)) ((noches de laguna) (ibarra)))
;    (juegos-de-sustituciones '(tienen ... de ...) '(tienen noches))
;    ; ⇒ ()
;
; C. Agregar a juegos-de-sustituciones un comodín de frases: una lista
;    de listas de palabras, como ((libro fue escrito) (libros fueron escritos)),
;    que cubre las palabras de una de esas listas, seguidas. Su
;    sustitución es la lista elegida.
;    (juegos-de-sustituciones '(que ((libro fue escrito) (libros fueron escritos)) por ...)
;                             '(que libros fueron escritos por ibarra))
;    ; ⇒ (((libros fueron escritos) (ibarra)))
; firma: patron (lista-de palabra) -> (lista-de (lista-de (palabra o (lista-de palabra))))
; Si un elemento es un comodín de frases: una lista de listas.
; firma: elemento -> booleano
(define (frase? elemento)
  (and (pair? elemento) (pair? (car elemento))))

; Si las palabras de una frase están al principio de la pregunta.
; firma: (lista-de palabra) (lista-de palabra) -> booleano
(define (al-principio? frase pregunta)
  (cond ((null? frase) #t)
        ((null? pregunta) #f)
        (else (and (equal? (car frase) (car pregunta))
                   (al-principio? (cdr frase) (cdr pregunta))))))

(define (juegos-de-sustituciones patron pregunta)
  (cond ((null? patron) (if (null? pregunta) (list '()) '()))
        ((eq? (car patron) '...) (juegos-del-comodin 1 patron pregunta))
        ((frase? (car patron)) (juegos-de-frases (car patron) patron pregunta))
        ((null? pregunta) '())
        ((cubre? (car patron) (car pregunta))
         (let ((resto (juegos-de-sustituciones (cdr patron) (cdr pregunta))))
           (if (comodin? (car patron))
               (map (lambda (juego) (cons (car pregunta) juego)) resto)
               resto)))
        (else '())))

; Los juegos en los que el ... del principio del patrón cubre k
; palabras, k + 1, y así hasta todas las de la pregunta.
; firma: natural patron (lista-de palabra) -> (lista-de juego)
(define (juegos-del-comodin k patron pregunta)
  (if (> k (length pregunta))
      '()
      (append (map (lambda (juego) (cons (primeros k pregunta) juego))
                   (juegos-de-sustituciones (cdr patron)
                                            (sin-los-primeros k pregunta)))
              (juegos-del-comodin (+ k 1) patron pregunta))))

; Los juegos en los que el comodín de frases del principio del patrón
; cubre cada una de sus frases que está al principio de la pregunta.
; firma: (lista-de (lista-de palabra)) patron (lista-de palabra) -> (lista-de juego)
(define (juegos-de-frases frases patron pregunta)
  (cond ((null? frases) '())
        ((al-principio? (car frases) pregunta)
         (append (map (lambda (juego) (cons (car frases) juego))
                      (juegos-de-sustituciones
                       (cdr patron)
                       (sin-los-primeros (length (car frases)) pregunta)))
                 (juegos-de-frases (cdr frases) patron pregunta)))
        (else (juegos-de-frases (cdr frases) patron pregunta))))

; D. respuesta-por-juegos: como respuesta, pero sin coincide?: la
;    primera regla que tiene algún juego de sustituciones responde. Las
;    acciones de estas reglas devuelven listas; la respuesta junta, con
;    append, lo que da la acción con cada juego, en cualquier orden, y
;    es no-se si queda la lista vacía. Si ninguna regla tiene juegos, la
;    respuesta es no-entiendo.
;    reglas-con-frases: dos reglas para una base:
;    - (tienen ... de ...): los códigos de los libros con ese título y
;      cuyo autor es una de las palabras del segundo comodín;
;    - (que ((libro fue escrito) (libros fueron escritos)) por ...): los
;      títulos de los libros de los autores nombrados, en el orden de la
;      base.
;    (respuesta-por-juegos '(tienen noches de laguna de ibarra)
;                          (reglas-con-frases biblioteca-del-barrio))
;    ; ⇒ (107)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta-por-juegos pregunta reglas)
  (if (null? reglas)
      'no-entiendo
      (let ((juegos (juegos-de-sustituciones (regla-patron (car reglas)) pregunta)))
        (if (null? juegos)
            (respuesta-por-juegos pregunta (cdr reglas))
            (let ((resultado
                   (apply append
                          (map (lambda (juego) (apply (regla-accion (car reglas)) juego))
                               juegos))))
              (if (null? resultado) 'no-se resultado))))))

; firma: base -> (lista-de regla)
(define (reglas-con-frases b)
  (list (crea-regla '(tienen ... de ...)
                    (lambda (titulo autores)
                      (map libro-codigo
                           (filtrar (lambda (l)
                                      (and ((con-titulo titulo) l)
                                           (memq (libro-autor l) autores)))
                                    (base-libros b)))))
        (crea-regla '(que ((libro fue escrito) (libros fueron escritos)) por ...)
                    (lambda (frase autores)
                      (map libro-titulo
                           (filtrar (lambda (l) (memq (libro-autor l) autores))
                                    (base-libros b)))))))
;;; alternativa con-juegos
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

; filtrar, de la sección 5.4, y primeros y sin-los-primeros, del
; ejemplo 3-3-barajado (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, con-titulo, la barrera de las reglas, respuesta y sesion.
; firma: (simbolo o numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (simbolo o numero)) -> cadena
(define (texto-de palabras)
  (if (null? (cdr palabras))
      (texto-de-palabra (car palabras))
      (string-append (texto-de-palabra (car palabras))
                     " "
                     (texto-de (cdr palabras)))))

; firma: (lista-de simbolo) -> (libro -> booleano)
(define (con-titulo palabras)
  (lambda (l) (string-ci=? (libro-titulo l) (texto-de palabras))))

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

; De la solución del ejercicio 8-7-02 (dadas): si un elemento que no
; es ... cubre una palabra, y si es un comodín de una palabra.
; Si un elemento del patrón que no es ... cubre una palabra.
; firma: elemento palabra -> booleano
(define (cubre? elemento palabra)
  (cond ((eq? elemento '_) #t)
        ((pair? elemento) (if (member palabra elemento) #t #f))
        ((procedure? elemento) (if (elemento palabra) #t #f))
        (else (equal? elemento palabra))))

; Si un elemento del patrón es un comodín de una palabra.
; firma: elemento -> booleano
(define (comodin? elemento)
  (or (eq? elemento '_) (pair? elemento) (procedure? elemento)))

; A. coincide? y sustituciones, con los mismos elementos de patrón que
;    en el ejercicio 8-7-02, pero con un ... que puede estar en
;    cualquier lugar del patrón, y que sigue cubriendo una palabra o
;    más. Hay a lo sumo un ... por patrón. El bloque trae las versiones
;    de 8-7-02, que lo aceptan solo al final: cambiarlas.
;    (coincide? '(cuantas veces salio ... de la biblioteca)
;               '(cuantas veces salio historia de un puerto de la biblioteca))
;    ; ⇒ #t
;    (sustituciones '(cuantas veces salio ... de la biblioteca)
;                   '(cuantas veces salio historia de un puerto de la biblioteca))
;    ; ⇒ ((historia de un puerto))
; firma: patron (lista-de palabra) -> booleano
; Con juegos-de-sustituciones: coincide si hay algún juego. Con un solo
; ..., hay a lo sumo uno.
(define (coincide? patron pregunta)
  (pair? (juegos-de-sustituciones patron pregunta)))

; firma: patron (lista-de palabra) -> (lista-de (palabra o (lista-de palabra)))
(define (sustituciones patron pregunta)
  (car (juegos-de-sustituciones patron pregunta)))

;    regla-veces: una regla para (cuantas veces salio ... de la biblioteca),
;    con la cantidad de préstamos de los libros con ese título, o la
;    lista vacía si no hay ningún libro con ese título.
;    (respuesta '(cuantas veces salio el faro de arena de la biblioteca)
;               (list (regla-veces biblioteca-del-barrio)))
;    ; ⇒ 2
; firma: base -> regla
(define (regla-veces b)
  (crea-regla '(cuantas veces salio ... de la biblioteca)
              (lambda (titulo)
                (let ((codigos (map libro-codigo
                                    (filtrar (con-titulo titulo) (base-libros b)))))
                  (if (null? codigos)
                      '()
                      (length (filtrar (lambda (p) (memv (prestamo-codigo p) codigos))
                                       (base-prestamos b))))))))

; B. juegos-de-sustituciones: con varios ... en el patrón, una pregunta
;    puede coincidir de varias maneras. Devuelve la lista de todos los
;    juegos de sustituciones con los que coincide, en cualquier orden;
;    cada juego, como lo devuelve sustituciones. Si no coincide, la
;    lista vacía. Cada ... cubre una palabra o más.
;    (juegos-de-sustituciones '(tienen ... de ...)
;                             '(tienen noches de laguna de ibarra))
;    ; ⇒ (((noches) (laguna de ibarra)) ((noches de laguna) (ibarra)))
;    (juegos-de-sustituciones '(tienen ... de ...) '(tienen noches))
;    ; ⇒ ()
;
; C. Agregar a juegos-de-sustituciones un comodín de frases: una lista
;    de listas de palabras, como ((libro fue escrito) (libros fueron escritos)),
;    que cubre las palabras de una de esas listas, seguidas. Su
;    sustitución es la lista elegida.
;    (juegos-de-sustituciones '(que ((libro fue escrito) (libros fueron escritos)) por ...)
;                             '(que libros fueron escritos por ibarra))
;    ; ⇒ (((libros fueron escritos) (ibarra)))
; firma: patron (lista-de palabra) -> (lista-de (lista-de (palabra o (lista-de palabra))))
; Sin auxiliares para el ... y las frases: un plegado sobre las
; maneras de cubrir el principio de la pregunta. Cada manera es un par
; (sustitución . resto de la pregunta); sustitución es #f para una
; palabra que no es comodín.
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; Los números de 1 a n.
(define (de-uno-a n)
  (if (= n 0) '() (append (de-uno-a (- n 1)) (list n))))

; firma: elemento (lista-de palabra) -> (lista-de manera)
(define (maneras elemento pregunta)
  (cond ((eq? elemento '...)
         (map (lambda (k) (cons (primeros k pregunta) (sin-los-primeros k pregunta)))
              (de-uno-a (length pregunta))))
        ((and (pair? elemento) (pair? (car elemento)))
         (map (lambda (frase) (cons frase (sin-los-primeros (length frase) pregunta)))
              (filtrar (lambda (frase) (equal? frase (primeros (length frase) pregunta)))
                       elemento)))
        ((null? pregunta) '())
        ((cubre? elemento (car pregunta))
         (list (cons (if (comodin? elemento) (car pregunta) #f) (cdr pregunta))))
        (else '())))

(define (juegos-de-sustituciones patron pregunta)
  (if (null? patron)
      (if (null? pregunta) (list '()) '())
      (plegar-derecha
       (lambda (manera juegos)
         (append (map (lambda (juego)
                        (if (and (not (car manera)) (not (eq? (car patron) '...)))
                            juego
                            (cons (car manera) juego)))
                      (juegos-de-sustituciones (cdr patron) (cdr manera)))
                 juegos))
       '()
       (maneras (car patron) pregunta))))

; D. respuesta-por-juegos: como respuesta, pero sin coincide?: la
;    primera regla que tiene algún juego de sustituciones responde. Las
;    acciones de estas reglas devuelven listas; la respuesta junta, con
;    append, lo que da la acción con cada juego, en cualquier orden, y
;    es no-se si queda la lista vacía. Si ninguna regla tiene juegos, la
;    respuesta es no-entiendo.
;    reglas-con-frases: dos reglas para una base:
;    - (tienen ... de ...): los códigos de los libros con ese título y
;      cuyo autor es una de las palabras del segundo comodín;
;    - (que ((libro fue escrito) (libros fueron escritos)) por ...): los
;      títulos de los libros de los autores nombrados, en el orden de la
;      base.
;    (respuesta-por-juegos '(tienen noches de laguna de ibarra)
;                          (reglas-con-frases biblioteca-del-barrio))
;    ; ⇒ (107)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta-por-juegos pregunta reglas)
  (if (null? reglas)
      'no-entiendo
      (let ((juegos (juegos-de-sustituciones (regla-patron (car reglas)) pregunta)))
        (if (null? juegos)
            (respuesta-por-juegos pregunta (cdr reglas))
            (let ((resultado
                   (apply append
                          (map (lambda (juego) (apply (regla-accion (car reglas)) juego))
                               juegos))))
              (if (null? resultado) 'no-se resultado))))))

; firma: base -> (lista-de regla)
(define (reglas-con-frases b)
  (list (crea-regla '(tienen ... de ...)
                    (lambda (titulo autores)
                      (map libro-codigo
                           (filtrar (lambda (l)
                                      (and ((con-titulo titulo) l)
                                           (memq (libro-autor l) autores)))
                                    (base-libros b)))))
        (crea-regla '(que ((libro fue escrito) (libros fueron escritos)) por ...)
                    (lambda (frase autores)
                      (map libro-titulo
                           (filtrar (lambda (l) (memq (libro-autor l) autores))
                                    (base-libros b)))))))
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
; Si dos listas tienen los mismos elementos, sin mirar el orden.
(define (prueba-incluida? a b)
  (cond ((null? a) #t)
        ((member (car a) b) (prueba-incluida? (cdr a) b))
        (else #f)))
(define (prueba-mismos? a b)
  (and (list? a) (list? b) (= (length a) (length b))
       (prueba-incluida? a b) (prueba-incluida? b a)))
(define prueba-frase '(que ((libro fue escrito) (libros fueron escritos)) por ...))
(probar "A: ... en el medio" (coincide? '(cuantas veces salio ... de la biblioteca) '(cuantas veces salio historia de un puerto de la biblioteca)) #t)
(probar "A: ... en el medio cubre una palabra" (coincide? '(cuantas veces salio ... de la biblioteca) '(cuantas veces salio rayuela de la biblioteca)) #t)
(probar "A: ... en el medio no cubre cero palabras" (coincide? '(cuantas veces salio ... de la biblioteca) '(cuantas veces salio de la biblioteca)) #f)
(probar "A: el final no coincide" (coincide? '(cuantas veces salio ... de la biblioteca) '(cuantas veces salio rayuela de la escuela)) #f)
(probar "A: el principio no coincide" (coincide? '(cuantas veces salio ... de la biblioteca) '(cuantos dias salio rayuela de la biblioteca)) #f)
(probar "A: ... al principio" (coincide? '(... es de ibarra) '(noches de laguna es de ibarra)) #t)
(probar "A: ... al principio, sin palabras para él" (coincide? '(... es de ibarra) '(es de ibarra)) #f)
(probar "A: ... al final, como antes" (coincide? '(quien escribio ...) '(quien escribio el faro de arena)) #t)
(probar "A: ... al final, sin palabras" (coincide? '(quien escribio ...) '(quien escribio)) #f)
(probar "A: con _ y ... en el medio" (coincide? '(_ veces salio ... de _) '(cuantas veces salio el faro de arena de casa)) #t)
(probar "A: con un predicado después del ..." (coincide? (list 'salio '... 'en number?) '(salio el faro en 1987)) #t)
(probar "A: con un predicado que no se cumple" (coincide? (list 'salio '... 'en number?) '(salio el faro en marzo)) #f)
(probar "A: sin comodines" (coincide? '(cuantos libros hay) '(cuantos libros hay)) #t)
(probar "A: sin comodines, de otro largo" (coincide? '(cuantos libros hay) '(cuantos libros)) #f)
(probar "A: sustituciones con ... en el medio" (sustituciones '(cuantas veces salio ... de la biblioteca) '(cuantas veces salio historia de un puerto de la biblioteca)) '((historia de un puerto)))
(probar "A: sustituciones con ... al principio" (sustituciones '(... es de ibarra) '(noches de laguna es de ibarra)) '((noches de laguna)))
(probar "A: sustituciones con _ antes y después" (sustituciones '(_ veces salio ... de _) '(cuantas veces salio el faro de arena de casa)) '(cuantas (el faro de arena) casa))
(probar "A: sustituciones con un predicado" (sustituciones (list 'salio '... 'en number?) '(salio el faro en 1987)) '((el faro) 1987))
(probar "A: sustituciones con ... al final" (sustituciones '(quien escribio ...) '(quien escribio el faro de arena)) '((el faro de arena)))
(probar "A: cuántas veces salió El faro de arena" (respuesta '(cuantas veces salio el faro de arena de la biblioteca) (list (regla-veces biblioteca-del-barrio))) 2)
(probar "A: un título con de" (respuesta '(cuantas veces salio historia de un puerto de la biblioteca) (list (regla-veces biblioteca-del-barrio))) 1)
(probar "A: un título que no está" (respuesta '(cuantas veces salio la isla del tesoro de la biblioteca) (list (regla-veces biblioteca-del-barrio))) 'no-se)
(probar "A: un libro que nunca salió" (respuesta '(cuantas veces salio animales del monte de la biblioteca) (list (regla-veces biblioteca-escolar))) 0)
(probar "A: cuatro veces, en la escolar" (respuesta '(cuantas veces salio el zorro y la luna de la biblioteca) (list (regla-veces biblioteca-escolar))) 4)
(probar "A: en la popular" (respuesta '(cuantas veces salio la vuelta del ferrocarril de la biblioteca) (list (regla-veces biblioteca-popular))) 3)
(probar "A: otra pregunta" (respuesta '(cuantas veces abrio la biblioteca) (list (regla-veces biblioteca-del-barrio))) 'no-entiendo)
(probar "B: dos juegos" (prueba-mismos? (juegos-de-sustituciones '(tienen ... de ...) '(tienen noches de laguna de ibarra)) '(((noches) (laguna de ibarra)) ((noches de laguna) (ibarra)))) #t)
(probar "B: ningún juego" (juegos-de-sustituciones '(tienen ... de ...) '(tienen noches)) '())
(probar "B: falta el de" (juegos-de-sustituciones '(tienen ... de ...) '(tienen noches y ibarra)) '())
(probar "B: un solo juego" (juegos-de-sustituciones '(tienen ... de ...) '(tienen rayuela de cortazar)) '(((rayuela) (cortazar))))
(probar "B: dos ... seguidos" (prueba-mismos? (juegos-de-sustituciones '(... ...) '(a b c)) '(((a) (b c)) ((a b) (c)))) #t)
(probar "B: tres ... seguidos" (juegos-de-sustituciones '(... ... ...) '(a b c)) '(((a) (b) (c))))
(probar "B: tres ... y cuatro palabras" (prueba-mismos? (juegos-de-sustituciones '(... ... ...) '(a b c d)) '(((a) (b) (c d)) ((a) (b c) (d)) ((a b) (c) (d)))) #t)
(probar "B: un solo ..." (juegos-de-sustituciones '(quien escribio ...) '(quien escribio el faro)) '(((el faro))))
(probar "B: sin comodines, coincide" (juegos-de-sustituciones '(cuantos libros hay) '(cuantos libros hay)) '(()))
(probar "B: sin comodines, no coincide" (juegos-de-sustituciones '(cuantos libros hay) '(cuantos libros)) '())
(probar "B: con _ y una lista" (prueba-mismos? (juegos-de-sustituciones '(_ ... (de del) ...) '(hay libros de cuentos del sur)) '((hay (libros) de (cuentos del sur)) (hay (libros de cuentos) del (sur)))) #t)
(probar "B: con un predicado" (juegos-de-sustituciones (list 'libros '... 'de number?) '(libros de cuentos de 1979)) '(((de cuentos) 1979)))
(probar "B: patrón y pregunta vacíos" (juegos-de-sustituciones '() '()) '(()))
(probar "B: pregunta vacía" (juegos-de-sustituciones '(...) '()) '())
(probar "C: el plural" (juegos-de-sustituciones prueba-frase '(que libros fueron escritos por ibarra)) '(((libros fueron escritos) (ibarra))))
(probar "C: el singular" (juegos-de-sustituciones prueba-frase '(que libro fue escrito por quintana)) '(((libro fue escrito) (quintana))))
(probar "C: sin concordancia no coincide" (juegos-de-sustituciones prueba-frase '(que libro fueron escritos por ibarra)) '())
(probar "C: una frase incompleta" (juegos-de-sustituciones prueba-frase '(que libros fueron por ibarra)) '())
(probar "C: una frase al final" (juegos-de-sustituciones '(hay ((un libro) (dos libros))) '(hay dos libros)) '(((dos libros))))
(probar "C: una frase que sobrepasa la pregunta" (juegos-de-sustituciones '(hay ((un libro) (dos libros))) '(hay dos)) '())
(probar "C: dos frases de las que coinciden" (prueba-mismos? (juegos-de-sustituciones '(((a) (a b)) ...) '(a b c)) '(((a) (b c)) ((a b) (c)))) #t)
(probar "C: frases y ..." (prueba-mismos? (juegos-de-sustituciones '(... ((de) (del)) ...) '(cuentos del rio de enero)) '(((cuentos) (del) (rio de enero)) ((cuentos del rio) (de) (enero)))) #t)
(probar "D: tienen, con dos juegos" (respuesta-por-juegos '(tienen noches de laguna de ibarra) (reglas-con-frases biblioteca-del-barrio)) '(107))
(probar "D: tienen, con otro autor" (respuesta-por-juegos '(tienen noches de laguna de molina) (reglas-con-frases biblioteca-del-barrio)) 'no-se)
(probar "D: tienen, con varios autores" (respuesta-por-juegos '(tienen el faro de arena de ferreyra o ibarra) (reglas-con-frases biblioteca-del-barrio)) '(101))
(probar "D: un título con de" (respuesta-por-juegos '(tienen historia de un puerto de molina) (reglas-con-frases biblioteca-del-barrio)) '(105))
(probar "D: frases, en plural" (respuesta-por-juegos '(que libros fueron escritos por ibarra) (reglas-con-frases biblioteca-del-barrio)) '("Cuentos del río Salado" "Noches de laguna"))
(probar "D: frases, en singular" (respuesta-por-juegos '(que libro fue escrito por quintana) (reglas-con-frases biblioteca-del-barrio)) '("Las islas de enfrente"))
(probar "D: sin concordancia" (respuesta-por-juegos '(que libro fueron escritos por ibarra) (reglas-con-frases biblioteca-del-barrio)) 'no-entiendo)
(probar "D: sin reglas" (respuesta-por-juegos '(hola) '()) 'no-entiendo)
(probar "D: en la escolar" (respuesta-por-juegos '(tienen el club de los planetas de quintana) (reglas-con-frases biblioteca-escolar)) '(212))
(probar "D: en la escolar, varios autores" (prueba-mismos? (respuesta-por-juegos '(que libros fueron escritos por paz y rivas) (reglas-con-frases biblioteca-escolar)) '("El reloj del abuelo" "La obra de fin de año" "Dragones de papel" "Viñetas de la plaza")) #t)
(probar "D: en la popular" (respuesta-por-juegos '(tienen viaje al centro del barrio de rivas) (reglas-con-frases biblioteca-popular)) '(310))
(probar "D: las respuestas de todos los juegos" (prueba-mismos? (respuesta-por-juegos '(a b c) (list (crea-regla '(... ...) (lambda (x y) (list (length x)))))) '(1 2)) #t)
(probar "D: la primera regla con juegos responde" (respuesta-por-juegos '(a b) (list (crea-regla '(... ...) (lambda (x y) '())) (crea-regla '(...) (lambda (x) x)))) 'no-se)
(probar "D: si la primera no tiene juegos, la segunda" (respuesta-por-juegos '(a) (list (crea-regla '(... ...) (lambda (x y) '(1))) (crea-regla '(...) (lambda (x) x)))) '(a))
