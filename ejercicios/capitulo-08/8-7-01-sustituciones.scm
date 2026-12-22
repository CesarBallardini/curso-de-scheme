; fuentes: CA-7.26, CA-7.27, CA-7.25, CA-7.28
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

; filtrar, de la sección 5.4, libros-de-autores, del ejemplo
; 8-2-consultas, y socio-de-numero, de la etapa 8.1 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de simbolo) (lista-de libro) -> (lista-de libro)
(define (libros-de-autores autores libros)
  (filtrar (lambda (l) (memq (libro-autor l) autores)) libros))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (cond ((null? socios) #f)
        ((= (socio-numero (car socios)) numero) (car socios))
        (else (socio-de-numero numero (cdr socios)))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, la fábrica con-titulo, la barrera de las reglas y las tres
; reglas de una base.
; firma: (o simbolo numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (o simbolo numero)) -> cadena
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

; firma: base -> (lista-de regla)
(define (reglas-de b)
  (list (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (map libro-autor
                           (filtrar (con-titulo titulo) (base-libros b)))))
        (crea-regla '(que libros escribio ...)
                    (lambda (autores)
                      (map libro-titulo
                           (libros-de-autores autores (base-libros b)))))
        (crea-regla '(cuantos libros hay)
                    (lambda ()
                      (length (base-libros b))))))

; A. coincidencia: recibe un patrón, que puede terminar con el comodín
;    ..., y una pregunta. Si no coinciden, devuelve #f; si coinciden,
;    la lista de sustituciones, como sustituciones del ejemplo, en un
;    solo recorrido.
;    (coincidencia '(quien escribio ...) '(quien escribio el faro de arena))
;    ; ⇒ ((el faro de arena))
;    (coincidencia '(quien escribio ...) '(quien escribio))
;    ; ⇒ #f
;    (coincidencia '(cuantos libros hay) '(cuantos libros hay))
;    ; ⇒ ()
; firma: patron (lista-de palabra) -> (o-falso (lista-de (lista-de palabra)))
(define (coincidencia patron pregunta)
  ...)

; B. respuesta: prueba las reglas en orden, con coincidencia. La
;    primera regla que coincide responde: su acción, aplicada a las
;    sustituciones, da la respuesta, o no-se si da la lista vacía.
;    Si ninguna coincide, la respuesta es no-entiendo.
;    sesion: la lista de las respuestas a una lista de preguntas.
;    (sesion '((quien escribio el faro de arena) (cuando abre))
;            (reglas-de biblioteca-del-barrio))
;    ; ⇒ ((ferreyra) no-entiendo)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  ...)

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  ...)

; C. reglas-ampliadas: las reglas de reglas-de y una más, para
;    (quien se llevo ...): los nombres de los socios que se llevaron
;    un libro con ese título, uno por préstamo, en el orden de los
;    préstamos.
;    (respuesta '(quien se llevo el faro de arena)
;               (reglas-ampliadas biblioteca-del-barrio))
;    ; ⇒ ("Ana Lucero" "Bruno Acosta")
; firma: base -> (lista-de regla)
(define (reglas-ampliadas b)
  ...)

; D. unico-elemento: el único elemento de una lista que tiene uno solo.
;    Con la lista vacía devuelve la lista vacía, para que la respuesta
;    sea no-se, y con dos o más elementos, la lista entera.
;    (unico-elemento '(ferreyra))       ; ⇒ ferreyra
;    (unico-elemento '())               ; ⇒ ()
;    (unico-elemento '(ibarra molina))  ; ⇒ (ibarra molina)
; firma: (lista-de a) -> (o a (lista-de a))
(define (unico-elemento l)
  ...)

;    reglas-de-la-biblioteca: las de reglas-ampliadas, pero
;    (quien escribio ...) responde con unico-elemento.
;    (respuesta '(quien escribio el faro de arena)
;               (reglas-de-la-biblioteca biblioteca-del-barrio))
;    ; ⇒ ferreyra
; firma: base -> (lista-de regla)
(define (reglas-de-la-biblioteca b)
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

; filtrar, de la sección 5.4, libros-de-autores, del ejemplo
; 8-2-consultas, y socio-de-numero, de la etapa 8.1 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de simbolo) (lista-de libro) -> (lista-de libro)
(define (libros-de-autores autores libros)
  (filtrar (lambda (l) (memq (libro-autor l) autores)) libros))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (cond ((null? socios) #f)
        ((= (socio-numero (car socios)) numero) (car socios))
        (else (socio-de-numero numero (cdr socios)))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, la fábrica con-titulo, la barrera de las reglas y las tres
; reglas de una base.
; firma: (o simbolo numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (o simbolo numero)) -> cadena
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

; firma: base -> (lista-de regla)
(define (reglas-de b)
  (list (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (map libro-autor
                           (filtrar (con-titulo titulo) (base-libros b)))))
        (crea-regla '(que libros escribio ...)
                    (lambda (autores)
                      (map libro-titulo
                           (libros-de-autores autores (base-libros b)))))
        (crea-regla '(cuantos libros hay)
                    (lambda ()
                      (length (base-libros b))))))

; A. coincidencia: recibe un patrón, que puede terminar con el comodín
;    ..., y una pregunta. Si no coinciden, devuelve #f; si coinciden,
;    la lista de sustituciones, como sustituciones del ejemplo, en un
;    solo recorrido.
;    (coincidencia '(quien escribio ...) '(quien escribio el faro de arena))
;    ; ⇒ ((el faro de arena))
;    (coincidencia '(quien escribio ...) '(quien escribio))
;    ; ⇒ #f
;    (coincidencia '(cuantos libros hay) '(cuantos libros hay))
;    ; ⇒ ()
; firma: patron (lista-de palabra) -> (o-falso (lista-de (lista-de palabra)))
(define (coincidencia patron pregunta)
  (cond ((null? patron) (if (null? pregunta) '() #f))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) (list pregunta))
        ((equal? (car patron) (car pregunta))
         (coincidencia (cdr patron) (cdr pregunta)))
        (else #f)))

; B. respuesta: prueba las reglas en orden, con coincidencia. La
;    primera regla que coincide responde: su acción, aplicada a las
;    sustituciones, da la respuesta, o no-se si da la lista vacía.
;    Si ninguna coincide, la respuesta es no-entiendo.
;    sesion: la lista de las respuestas a una lista de preguntas.
;    (sesion '((quien escribio el faro de arena) (cuando abre))
;            (reglas-de biblioteca-del-barrio))
;    ; ⇒ ((ferreyra) no-entiendo)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (if (null? reglas)
      'no-entiendo
      (let ((subs (coincidencia (regla-patron (car reglas)) pregunta)))
        (if subs
            (let ((resultado (apply (regla-accion (car reglas)) subs)))
              (if (null? resultado) 'no-se resultado))
            (respuesta pregunta (cdr reglas))))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; C. reglas-ampliadas: las reglas de reglas-de y una más, para
;    (quien se llevo ...): los nombres de los socios que se llevaron
;    un libro con ese título, uno por préstamo, en el orden de los
;    préstamos.
;    (respuesta '(quien se llevo el faro de arena)
;               (reglas-ampliadas biblioteca-del-barrio))
;    ; ⇒ ("Ana Lucero" "Bruno Acosta")
; firma: base -> (lista-de regla)
(define (reglas-ampliadas b)
  (append (reglas-de b)
          (list (crea-regla
                 '(quien se llevo ...)
                 (lambda (titulo)
                   (let ((codigos (map libro-codigo
                                       (filtrar (con-titulo titulo)
                                                (base-libros b)))))
                     (map (lambda (p)
                            (socio-nombre
                             (socio-de-numero (prestamo-numero p)
                                              (base-socios b))))
                          (filtrar (lambda (p)
                                     (memv (prestamo-codigo p) codigos))
                                   (base-prestamos b)))))))))

; D. unico-elemento: el único elemento de una lista que tiene uno solo.
;    Con la lista vacía devuelve la lista vacía, para que la respuesta
;    sea no-se, y con dos o más elementos, la lista entera.
;    (unico-elemento '(ferreyra))       ; ⇒ ferreyra
;    (unico-elemento '())               ; ⇒ ()
;    (unico-elemento '(ibarra molina))  ; ⇒ (ibarra molina)
; firma: (lista-de a) -> (o a (lista-de a))
(define (unico-elemento l)
  (if (and (pair? l) (null? (cdr l)))
      (car l)
      l))

;    reglas-de-la-biblioteca: las de reglas-ampliadas, pero
;    (quien escribio ...) responde con unico-elemento.
;    (respuesta '(quien escribio el faro de arena)
;               (reglas-de-la-biblioteca biblioteca-del-barrio))
;    ; ⇒ ferreyra
; firma: base -> (lista-de regla)
(define (reglas-de-la-biblioteca b)
  (cons (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (unico-elemento
                       (map libro-autor
                            (filtrar (con-titulo titulo) (base-libros b))))))
        (cdr (reglas-ampliadas b))))
;;; alternativa con-coincide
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

; filtrar, de la sección 5.4, libros-de-autores, del ejemplo
; 8-2-consultas, y socio-de-numero, de la etapa 8.1 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de simbolo) (lista-de libro) -> (lista-de libro)
(define (libros-de-autores autores libros)
  (filtrar (lambda (l) (memq (libro-autor l) autores)) libros))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (cond ((null? socios) #f)
        ((= (socio-numero (car socios)) numero) (car socios))
        (else (socio-de-numero numero (cdr socios)))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, la fábrica con-titulo, la barrera de las reglas y las tres
; reglas de una base.
; firma: (o simbolo numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (o simbolo numero)) -> cadena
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

; firma: base -> (lista-de regla)
(define (reglas-de b)
  (list (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (map libro-autor
                           (filtrar (con-titulo titulo) (base-libros b)))))
        (crea-regla '(que libros escribio ...)
                    (lambda (autores)
                      (map libro-titulo
                           (libros-de-autores autores (base-libros b)))))
        (crea-regla '(cuantos libros hay)
                    (lambda ()
                      (length (base-libros b))))))

; A. coincidencia: recibe un patrón, que puede terminar con el comodín
;    ..., y una pregunta. Si no coinciden, devuelve #f; si coinciden,
;    la lista de sustituciones, como sustituciones del ejemplo, en un
;    solo recorrido.
;    (coincidencia '(quien escribio ...) '(quien escribio el faro de arena))
;    ; ⇒ ((el faro de arena))
;    (coincidencia '(quien escribio ...) '(quien escribio))
;    ; ⇒ #f
;    (coincidencia '(cuantos libros hay) '(cuantos libros hay))
;    ; ⇒ ()
; firma: patron (lista-de palabra) -> (o-falso (lista-de (lista-de palabra)))
; coincide? y sustituciones, del ejemplo 8-7-patrones.
; firma: patron (lista-de palabra) -> booleano
(define (coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) #t)
        ((equal? (car patron) (car pregunta))
         (coincide? (cdr patron) (cdr pregunta)))
        (else #f)))

; firma: patron (lista-de palabra) -> (lista-de (lista-de palabra))
(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        (else (sustituciones (cdr patron) (cdr pregunta)))))

(define (coincidencia patron pregunta)
  (if (coincide? patron pregunta)
      (sustituciones patron pregunta)
      #f))

; B. respuesta: prueba las reglas en orden, con coincidencia. La
;    primera regla que coincide responde: su acción, aplicada a las
;    sustituciones, da la respuesta, o no-se si da la lista vacía.
;    Si ninguna coincide, la respuesta es no-entiendo.
;    sesion: la lista de las respuestas a una lista de preguntas.
;    (sesion '((quien escribio el faro de arena) (cuando abre))
;            (reglas-de biblioteca-del-barrio))
;    ; ⇒ ((ferreyra) no-entiendo)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (cond ((null? reglas) 'no-entiendo)
        ((coincidencia (regla-patron (car reglas)) pregunta)
         => (lambda (subs)
              (let ((resultado (apply (regla-accion (car reglas)) subs)))
                (if (null? resultado) 'no-se resultado))))
        (else (respuesta pregunta (cdr reglas)))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; C. reglas-ampliadas: las reglas de reglas-de y una más, para
;    (quien se llevo ...): los nombres de los socios que se llevaron
;    un libro con ese título, uno por préstamo, en el orden de los
;    préstamos.
;    (respuesta '(quien se llevo el faro de arena)
;               (reglas-ampliadas biblioteca-del-barrio))
;    ; ⇒ ("Ana Lucero" "Bruno Acosta")
; firma: base -> (lista-de regla)
(define (reglas-ampliadas b)
  (append (reglas-de b)
          (list (crea-regla
                 '(quien se llevo ...)
                 (lambda (titulo)
                   (let ((codigos (map libro-codigo
                                       (filtrar (con-titulo titulo)
                                                (base-libros b)))))
                     (map (lambda (p)
                            (socio-nombre
                             (socio-de-numero (prestamo-numero p)
                                              (base-socios b))))
                          (filtrar (lambda (p)
                                     (memv (prestamo-codigo p) codigos))
                                   (base-prestamos b)))))))))

; D. unico-elemento: el único elemento de una lista que tiene uno solo.
;    Con la lista vacía devuelve la lista vacía, para que la respuesta
;    sea no-se, y con dos o más elementos, la lista entera.
;    (unico-elemento '(ferreyra))       ; ⇒ ferreyra
;    (unico-elemento '())               ; ⇒ ()
;    (unico-elemento '(ibarra molina))  ; ⇒ (ibarra molina)
; firma: (lista-de a) -> (o a (lista-de a))
(define (unico-elemento l)
  (if (and (pair? l) (null? (cdr l)))
      (car l)
      l))

;    reglas-de-la-biblioteca: las de reglas-ampliadas, pero
;    (quien escribio ...) responde con unico-elemento.
;    (respuesta '(quien escribio el faro de arena)
;               (reglas-de-la-biblioteca biblioteca-del-barrio))
;    ; ⇒ ferreyra
; firma: base -> (lista-de regla)
(define (reglas-de-la-biblioteca b)
  (cons (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (unico-elemento
                       (map libro-autor
                            (filtrar (con-titulo titulo) (base-libros b))))))
        (cdr (reglas-ampliadas b))))
;;; alternativa prestamo-por-prestamo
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

; filtrar, de la sección 5.4, libros-de-autores, del ejemplo
; 8-2-consultas, y socio-de-numero, de la etapa 8.1 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de simbolo) (lista-de libro) -> (lista-de libro)
(define (libros-de-autores autores libros)
  (filtrar (lambda (l) (memq (libro-autor l) autores)) libros))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (cond ((null? socios) #f)
        ((= (socio-numero (car socios)) numero) (car socios))
        (else (socio-de-numero numero (cdr socios)))))

; Del ejemplo 8-7-patrones (dadas): las palabras de un título como
; cadena, la fábrica con-titulo, la barrera de las reglas y las tres
; reglas de una base.
; firma: (o simbolo numero) -> cadena
(define (texto-de-palabra p)
  (if (number? p)
      (number->string p)
      (symbol->string p)))

; firma: (lista-de (o simbolo numero)) -> cadena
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

; firma: base -> (lista-de regla)
(define (reglas-de b)
  (list (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (map libro-autor
                           (filtrar (con-titulo titulo) (base-libros b)))))
        (crea-regla '(que libros escribio ...)
                    (lambda (autores)
                      (map libro-titulo
                           (libros-de-autores autores (base-libros b)))))
        (crea-regla '(cuantos libros hay)
                    (lambda ()
                      (length (base-libros b))))))

; A. coincidencia: recibe un patrón, que puede terminar con el comodín
;    ..., y una pregunta. Si no coinciden, devuelve #f; si coinciden,
;    la lista de sustituciones, como sustituciones del ejemplo, en un
;    solo recorrido.
;    (coincidencia '(quien escribio ...) '(quien escribio el faro de arena))
;    ; ⇒ ((el faro de arena))
;    (coincidencia '(quien escribio ...) '(quien escribio))
;    ; ⇒ #f
;    (coincidencia '(cuantos libros hay) '(cuantos libros hay))
;    ; ⇒ ()
; firma: patron (lista-de palabra) -> (o-falso (lista-de (lista-de palabra)))
(define (coincidencia patron pregunta)
  (cond ((null? patron) (if (null? pregunta) '() #f))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) (list pregunta))
        ((equal? (car patron) (car pregunta))
         (coincidencia (cdr patron) (cdr pregunta)))
        (else #f)))

; B. respuesta: prueba las reglas en orden, con coincidencia. La
;    primera regla que coincide responde: su acción, aplicada a las
;    sustituciones, da la respuesta, o no-se si da la lista vacía.
;    Si ninguna coincide, la respuesta es no-entiendo.
;    sesion: la lista de las respuestas a una lista de preguntas.
;    (sesion '((quien escribio el faro de arena) (cuando abre))
;            (reglas-de biblioteca-del-barrio))
;    ; ⇒ ((ferreyra) no-entiendo)
; firma: (lista-de palabra) (lista-de regla) -> respuesta
(define (respuesta pregunta reglas)
  (if (null? reglas)
      'no-entiendo
      (let ((subs (coincidencia (regla-patron (car reglas)) pregunta)))
        (if subs
            (let ((resultado (apply (regla-accion (car reglas)) subs)))
              (if (null? resultado) 'no-se resultado))
            (respuesta pregunta (cdr reglas))))))

; firma: (lista-de (lista-de palabra)) (lista-de regla) -> (lista-de respuesta)
(define (sesion preguntas reglas)
  (map (lambda (p) (respuesta p reglas)) preguntas))

; C. reglas-ampliadas: las reglas de reglas-de y una más, para
;    (quien se llevo ...): los nombres de los socios que se llevaron
;    un libro con ese título, uno por préstamo, en el orden de los
;    préstamos.
;    (respuesta '(quien se llevo el faro de arena)
;               (reglas-ampliadas biblioteca-del-barrio))
;    ; ⇒ ("Ana Lucero" "Bruno Acosta")
; firma: base -> (lista-de regla)
; El libro de un préstamo, por su código (el de la etapa 8.1).
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

(define (reglas-ampliadas b)
  (define (se-llevaron titulo)
    (map (lambda (p)
           (socio-nombre (socio-de-numero (prestamo-numero p) (base-socios b))))
         (filtrar (lambda (p)
                    ((con-titulo titulo)
                     (libro-de-codigo (prestamo-codigo p) (base-libros b))))
                  (base-prestamos b))))
  (append (reglas-de b)
          (list (crea-regla '(quien se llevo ...) se-llevaron))))

; D. unico-elemento: el único elemento de una lista que tiene uno solo.
;    Con la lista vacía devuelve la lista vacía, para que la respuesta
;    sea no-se, y con dos o más elementos, la lista entera.
;    (unico-elemento '(ferreyra))       ; ⇒ ferreyra
;    (unico-elemento '())               ; ⇒ ()
;    (unico-elemento '(ibarra molina))  ; ⇒ (ibarra molina)
; firma: (lista-de a) -> (o a (lista-de a))
(define (unico-elemento l)
  (cond ((null? l) l)
        ((null? (cdr l)) (car l))
        (else l)))

;    reglas-de-la-biblioteca: las de reglas-ampliadas, pero
;    (quien escribio ...) responde con unico-elemento.
;    (respuesta '(quien escribio el faro de arena)
;               (reglas-de-la-biblioteca biblioteca-del-barrio))
;    ; ⇒ ferreyra
; firma: base -> (lista-de regla)
(define (reglas-de-la-biblioteca b)
  (cons (crea-regla '(quien escribio ...)
                    (lambda (titulo)
                      (unico-elemento
                       (map libro-autor
                            (filtrar (con-titulo titulo) (base-libros b))))))
        (cdr (reglas-ampliadas b))))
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
; Referencia: coincide? y sustituciones del ejemplo.
(define (prueba-coincide? patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) #t)
        ((equal? (car patron) (car pregunta))
         (prueba-coincide? (cdr patron) (cdr pregunta)))
        (else #f)))
(define (prueba-sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        (else (prueba-sustituciones (cdr patron) (cdr pregunta)))))
(define (prueba-referencia patron pregunta)
  (if (prueba-coincide? patron pregunta) (prueba-sustituciones patron pregunta) #f))
(define prueba-casos
  '(((que libros escribio ...) (que libros escribio soria))
    ((que libros escribio ...) (que libros escribio))
    ((que libros escribio ...) (que libro escribio soria))
    ((quien se llevo ...) (quien se llevo la escuela flotante))
    ((hola) (hola))
    ((hola) (chau))
    ((a b ...) (a b c d e))
    ((a b ...) (a c d))))
(define (prueba-todos-coinciden casos)
  (cond ((null? casos) #t)
        ((equal? (coincidencia (car (car casos)) (cadr (car casos)))
                 (prueba-referencia (car (car casos)) (cadr (car casos))))
         (prueba-todos-coinciden (cdr casos)))
        (else #f)))
(define prueba-reglas-con-vacia
  (list (crea-regla '(hola ...) (lambda (x) '()))
        (crea-regla '(hola ...) (lambda (x) x))))
(define prueba-reglas-sin-comodin
  (list (crea-regla '(que hora es) (lambda () 18))
        (crea-regla '(que ...) (lambda (x) (length x)))))
(define prueba-base-con-repetido
  (crea-base (list (crea-libro 1 "Tres deseos" 'arce 2000 'novela)
                   (crea-libro 2 "Tres deseos" 'bravo 2010 'cuentos)
                   (crea-libro 3 "Otro libro" 'arce 2001 'ensayo))
             (list (crea-socio 7 "Eva Paz" 'centro))
             (list (crea-prestamo 1 7 3 9)
                   (crea-prestamo 2 7 10 #f))))
(probar "A: el comodín cubre el título" (coincidencia '(quien escribio ...) '(quien escribio el faro de arena)) '((el faro de arena)))
(probar "A: el comodín cubre una palabra" (coincidencia '(quien escribio ...) '(quien escribio noches)) '((noches)))
(probar "A: el comodín no cubre cero palabras" (coincidencia '(quien escribio ...) '(quien escribio)) #f)
(probar "A: otra palabra no coincide" (coincidencia '(quien escribio ...) '(quien presto el faro)) #f)
(probar "A: sin comodín, la misma pregunta da la lista vacía" (coincidencia '(cuantos libros hay) '(cuantos libros hay)) '())
(probar "A: la lista vacía no es falsa" (if (coincidencia '(cuantos libros hay) '(cuantos libros hay)) 'si 'no) 'si)
(probar "A: sin comodín, falta una palabra" (coincidencia '(cuantos libros hay) '(cuantos libros)) #f)
(probar "A: sin comodín, sobra una palabra" (coincidencia '(cuantos libros hay) '(cuantos libros hay hoy)) #f)
(probar "A: solo el comodín" (coincidencia '(...) '(a b)) '((a b)))
(probar "A: solo el comodín y la pregunta vacía" (coincidencia '(...) '()) #f)
(probar "A: patrón y pregunta vacíos" (coincidencia '() '()) '())
(probar "A: patrón vacío" (coincidencia '() '(a)) #f)
(probar "A: una palabra que es un número" (coincidencia '(que salio en ...) '(que salio en 1987)) '((1987)))
(probar "A: da lo mismo que coincide? y sustituciones del ejemplo" (prueba-todos-coinciden prueba-casos) #t)
(probar "B: quién escribió, en el barrio" (respuesta '(quien escribio el faro de arena) (reglas-de biblioteca-del-barrio)) '(ferreyra))
(probar "B: qué libros escribió, en la escolar" (respuesta '(que libros escribio ferreyra) (reglas-de biblioteca-escolar)) '("La escuela flotante" "Aventuras en el delta" "La sombra del sauce"))
(probar "B: qué libros escribió, en la popular" (respuesta '(que libros escribio aguirre) (reglas-de biblioteca-popular)) '("Crónicas del mercado" "La vuelta del ferrocarril" "Manual del buen vecino"))
(probar "B: quién escribió, en la popular" (respuesta '(quien escribio el inventario de las cosas) (reglas-de biblioteca-popular)) '(luna))
(probar "B: cuántos libros hay en la escolar" (respuesta '(cuantos libros hay) (reglas-de biblioteca-escolar)) 15)
(probar "B: cuántos libros hay en la popular" (respuesta '(cuantos libros hay) (reglas-de biblioteca-popular)) 12)
(probar "B: un título que no está" (respuesta '(quien escribio la isla del tesoro) (reglas-de biblioteca-del-barrio)) 'no-se)
(probar "B: un título con tilde no se puede nombrar" (respuesta '(quien escribio poemas de la linea 9) (reglas-de biblioteca-popular)) 'no-se)
(probar "B: un autor sin libros" (respuesta '(que libros escribio borges) (reglas-de biblioteca-escolar)) 'no-se)
(probar "B: falta el título" (respuesta '(quien escribio) (reglas-de biblioteca-del-barrio)) 'no-entiendo)
(probar "B: una pregunta sin regla" (respuesta '(cuando abre la biblioteca) (reglas-de biblioteca-escolar)) 'no-entiendo)
(probar "B: sin reglas" (respuesta '(hola) '()) 'no-entiendo)
(probar "B: responde la primera que coincide, aunque dé no-se" (respuesta '(hola mundo) prueba-reglas-con-vacia) 'no-se)
(probar "B: una regla sin comodín" (respuesta '(que hora es) prueba-reglas-sin-comodin) 18)
(probar "B: la segunda regla, si la primera no coincide" (respuesta '(que dia es hoy) prueba-reglas-sin-comodin) 3)
(probar "B: una sesión en la escolar" (sesion '((quien escribio dragones de papel) (que libros escribio soria) (que libros escribio luna) (por que llueve)) (reglas-de biblioteca-escolar)) '((rivas) ("Versos de recreo" "Rimas del patio") no-se no-entiendo))
(probar "B: una sesión en la popular" (sesion '((cuantos libros hay) (quien escribio la isla del tesoro escondido)) (reglas-de biblioteca-popular)) '(12 (quintana)))
(probar "B: una sesión vacía" (sesion '() (reglas-de biblioteca-del-barrio)) '())
(probar "C: quién se llevó El faro de arena" (respuesta '(quien se llevo el faro de arena) (reglas-ampliadas biblioteca-del-barrio)) '("Ana Lucero" "Bruno Acosta"))
(probar "C: quién se llevó Noches de laguna" (respuesta '(quien se llevo noches de laguna) (reglas-ampliadas biblioteca-del-barrio)) '("Bruno Acosta"))
(probar "C: tres préstamos, en su orden" (respuesta '(quien se llevo la escuela flotante) (reglas-ampliadas biblioteca-escolar)) '("Facundo Gil" "Emilia Torres" "Inés Medina"))
(probar "C: un libro que nunca salió" (respuesta '(quien se llevo animales del monte) (reglas-ampliadas biblioteca-escolar)) 'no-se)
(probar "C: en la popular" (respuesta '(quien se llevo la vuelta del ferrocarril) (reglas-ampliadas biblioteca-popular)) '("Martín Rojas" "Lorena Díaz" "Paula Giménez"))
(probar "C: un libro de la popular que nunca salió" (respuesta '(quien se llevo manual del buen vecino) (reglas-ampliadas biblioteca-popular)) 'no-se)
(probar "C: un título que no está" (respuesta '(quien se llevo la isla del tesoro) (reglas-ampliadas biblioteca-del-barrio)) 'no-se)
(probar "C: siguen las reglas de antes" (sesion '((cuantos libros hay) (quien escribio el faro de arena) (que libros escribio quintana)) (reglas-ampliadas biblioteca-del-barrio)) '(8 (ferreyra) ("Las islas de enfrente")))
(probar "C: con dos libros del mismo título" (respuesta '(quien se llevo tres deseos) (reglas-ampliadas prueba-base-con-repetido)) '("Eva Paz" "Eva Paz"))
(probar "D: un elemento" (unico-elemento '(ferreyra)) 'ferreyra)
(probar "D: un elemento que es una lista" (unico-elemento '((el faro))) '(el faro))
(probar "D: una cadena" (unico-elemento '("Eva Paz")) "Eva Paz")
(probar "D: la lista vacía" (unico-elemento '()) '())
(probar "D: dos elementos" (unico-elemento '(ibarra molina)) '(ibarra molina))
(probar "D: tres elementos" (unico-elemento '(1 2 3)) '(1 2 3))
(probar "D: quién escribió, sin paréntesis" (respuesta '(quien escribio el faro de arena) (reglas-de-la-biblioteca biblioteca-del-barrio)) 'ferreyra)
(probar "D: en la escolar" (respuesta '(quien escribio dragones de papel) (reglas-de-la-biblioteca biblioteca-escolar)) 'rivas)
(probar "D: en la popular" (respuesta '(quien escribio el inventario de las cosas) (reglas-de-la-biblioteca biblioteca-popular)) 'luna)
(probar "D: un título que no está" (respuesta '(quien escribio la isla del tesoro) (reglas-de-la-biblioteca biblioteca-del-barrio)) 'no-se)
(probar "D: dos libros con el mismo título" (respuesta '(quien escribio tres deseos) (reglas-de-la-biblioteca prueba-base-con-repetido)) '(arce bravo))
(probar "D: siguen las otras reglas" (sesion '((que libros escribio soria) (cuantos libros hay) (quien se llevo la vuelta del ferrocarril) (por que)) (reglas-de-la-biblioteca biblioteca-popular)) '(("Canciones de la ribera" "Poemas de la línea 9") 12 ("Martín Rojas" "Lorena Díaz" "Paula Giménez") no-entiendo))
