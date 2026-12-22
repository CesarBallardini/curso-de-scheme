; fuentes: CA-7.31, CA-7.32, CA-7.33, CA-7.36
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

; filtrar, de la sección 5.4, y con-autor, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion.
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

; coincide? y sustituciones, de la solución del ejercicio 8-7-02
; (dadas): palabras, _, listas de palabras, predicados y ... al final.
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

; Las palabras de un título, como las de una pregunta: en minúsculas,
; separadas por los espacios, y un número si la palabra es un número.
; firma: cadena -> (lista-de palabra)
(define (palabras-del-titulo titulo)
  (map palabra-de-caracteres
       (trozos (map char-downcase (string->list titulo)))))

; Los trozos de una lista de caracteres que separan los espacios.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (trozos caracteres)
  (cond ((null? caracteres) (list '()))
        ((char=? (car caracteres) #\space)
         (cons '() (trozos (cdr caracteres))))
        (else (let ((resto (trozos (cdr caracteres))))
                (cons (cons (car caracteres) (car resto)) (cdr resto))))))

; firma: (lista-de caracter) -> palabra
(define (palabra-de-caracteres caracteres)
  (let ((texto (list->string caracteres)))
    (or (string->number texto) (string->symbol texto))))

; A. comparacion-de: el procedimiento que compara dos años según una
;    palabra: en es =, desde es >=, hasta es <=, antes es < y despues
;    es >.
;    ((comparacion-de 'antes) 1979 1980)  ; ⇒ #t
;    reglas-por-comparacion: dos reglas con la misma acción, que recibe
;    cuatro sustituciones y devuelve los títulos de los libros cuyo año
;    se compara con el año pedido, en el orden de la base:
;    - (list 'que '(libro libros) '(salio salieron) '(en desde hasta) number?)
;    - (list 'que '(libro libros) '(salio salieron) '(antes despues) 'de number?)
;    (respuesta '(que libros salieron antes de 1980)
;               (reglas-por-comparacion biblioteca-del-barrio))
;    ; ⇒ ("Cuentos del río Salado" "Historia de un puerto")
; firma: simbolo -> (numero numero -> booleano)
(define (comparacion-de palabra)
  ...)

; firma: base -> (lista-de regla)
(define (reglas-por-comparacion b)
  ...)

; B. regla-entre: una regla para
;    (list 'que '(libro libros) '(salio salieron) 'entre number? 'y number?)
;    con los títulos de los libros de un año entre los dos, con los dos
;    incluidos, en el orden de la base. Los años pueden venir en
;    cualquier orden.
;    (respuesta '(que libros salieron entre 1980 y 1990)
;               (list (regla-entre biblioteca-del-barrio)))
;    ; ⇒ ("El faro de arena" "Noches de laguna")
; firma: base -> regla
(define (regla-entre b)
  ...)

; C. mismo-titulo?: si las palabras de una pregunta nombran un título,
;    sin mirar los artículos el, la, los, las, un, una, unos y unas, en
;    ningún lugar de los dos. Usa palabras-del-titulo.
;    (mismo-titulo? '(faro de arena) "El faro de arena")   ; ⇒ #t
;    regla-quien-escribio: una regla para (quien escribio ...), con los
;    autores de los libros cuyo título nombran esas palabras.
;    (respuesta '(quien escribio islas de enfrente)
;               (list (regla-quien-escribio biblioteca-del-barrio)))
;    ; ⇒ (quintana)
; firma: (lista-de palabra) cadena -> booleano
(define (mismo-titulo? palabras titulo)
  ...)

; firma: base -> regla
(define (regla-quien-escribio b)
  ...)

; D. reglas-propias: las reglas que hagan falta para que estas
;    preguntas, con cualquier autor y cualquier barrio de una sola
;    palabra, tengan su respuesta:
;    - (que libro escribio molina), (que libros escribio molina),
;      (que libros escribe molina) y (cuales son los libros de molina):
;      los títulos de ese autor, en el orden de la base, o no-se;
;    - (cuantos libros hay), (cuantos libros tiene la biblioteca) y
;      (cuantos libros tienen): la cantidad de libros;
;    - (que socio es de centro), (que socios son de centro) y
;      (quienes son los socios de centro): los nombres de los socios
;      de ese barrio, en el orden de la base, o no-se.
;    (respuesta '(cuales son los libros de molina)
;               (reglas-propias biblioteca-del-barrio))
;    ; ⇒ ("Historia de un puerto" "El jardín de los números")
; firma: base -> (lista-de regla)
(define (reglas-propias b)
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

; filtrar, de la sección 5.4, y con-autor, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion.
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

; coincide? y sustituciones, de la solución del ejercicio 8-7-02
; (dadas): palabras, _, listas de palabras, predicados y ... al final.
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

; Las palabras de un título, como las de una pregunta: en minúsculas,
; separadas por los espacios, y un número si la palabra es un número.
; firma: cadena -> (lista-de palabra)
(define (palabras-del-titulo titulo)
  (map palabra-de-caracteres
       (trozos (map char-downcase (string->list titulo)))))

; Los trozos de una lista de caracteres que separan los espacios.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (trozos caracteres)
  (cond ((null? caracteres) (list '()))
        ((char=? (car caracteres) #\space)
         (cons '() (trozos (cdr caracteres))))
        (else (let ((resto (trozos (cdr caracteres))))
                (cons (cons (car caracteres) (car resto)) (cdr resto))))))

; firma: (lista-de caracter) -> palabra
(define (palabra-de-caracteres caracteres)
  (let ((texto (list->string caracteres)))
    (or (string->number texto) (string->symbol texto))))

; A. comparacion-de: el procedimiento que compara dos años según una
;    palabra: en es =, desde es >=, hasta es <=, antes es < y despues
;    es >.
;    ((comparacion-de 'antes) 1979 1980)  ; ⇒ #t
;    reglas-por-comparacion: dos reglas con la misma acción, que recibe
;    cuatro sustituciones y devuelve los títulos de los libros cuyo año
;    se compara con el año pedido, en el orden de la base:
;    - (list 'que '(libro libros) '(salio salieron) '(en desde hasta) number?)
;    - (list 'que '(libro libros) '(salio salieron) '(antes despues) 'de number?)
;    (respuesta '(que libros salieron antes de 1980)
;               (reglas-por-comparacion biblioteca-del-barrio))
;    ; ⇒ ("Cuentos del río Salado" "Historia de un puerto")
; firma: simbolo -> (numero numero -> booleano)
(define (comparacion-de palabra)
  (case palabra
    ((en) =)
    ((desde) >=)
    ((hasta) <=)
    ((antes) <)
    ((despues) >)))

; firma: base -> (lista-de regla)
(define (reglas-por-comparacion b)
  (let ((titulos-segun
         (lambda (sustantivo verbo palabra anio)
           (map libro-titulo
                (filtrar (lambda (l) ((comparacion-de palabra) (libro-anio l) anio))
                         (base-libros b))))))
    (list (crea-regla (list 'que '(libro libros) '(salio salieron)
                            '(en desde hasta) number?)
                      titulos-segun)
          (crea-regla (list 'que '(libro libros) '(salio salieron)
                            '(antes despues) 'de number?)
                      titulos-segun))))

; B. regla-entre: una regla para
;    (list 'que '(libro libros) '(salio salieron) 'entre number? 'y number?)
;    con los títulos de los libros de un año entre los dos, con los dos
;    incluidos, en el orden de la base. Los años pueden venir en
;    cualquier orden.
;    (respuesta '(que libros salieron entre 1980 y 1990)
;               (list (regla-entre biblioteca-del-barrio)))
;    ; ⇒ ("El faro de arena" "Noches de laguna")
; firma: base -> regla
(define (regla-entre b)
  (crea-regla (list 'que '(libro libros) '(salio salieron)
                    'entre number? 'y number?)
              (lambda (sustantivo verbo desde hasta)
                (map libro-titulo
                     (filtrar (lambda (l)
                                (or (<= desde (libro-anio l) hasta)
                                    (<= hasta (libro-anio l) desde)))
                              (base-libros b))))))

; C. mismo-titulo?: si las palabras de una pregunta nombran un título,
;    sin mirar los artículos el, la, los, las, un, una, unos y unas, en
;    ningún lugar de los dos. Usa palabras-del-titulo.
;    (mismo-titulo? '(faro de arena) "El faro de arena")   ; ⇒ #t
;    regla-quien-escribio: una regla para (quien escribio ...), con los
;    autores de los libros cuyo título nombran esas palabras.
;    (respuesta '(quien escribio islas de enfrente)
;               (list (regla-quien-escribio biblioteca-del-barrio)))
;    ; ⇒ (quintana)
; firma: (lista-de palabra) cadena -> booleano
; Los artículos que no cuentan.
(define articulos '(el la los las un una unos unas))

; firma: (lista-de palabra) -> (lista-de palabra)
(define (sin-articulos palabras)
  (filtrar (lambda (p) (not (member p articulos))) palabras))

(define (mismo-titulo? palabras titulo)
  (equal? (sin-articulos palabras)
          (sin-articulos (palabras-del-titulo titulo))))

; firma: base -> regla
(define (regla-quien-escribio b)
  (crea-regla '(quien escribio ...)
              (lambda (palabras)
                (map libro-autor
                     (filtrar (lambda (l) (mismo-titulo? palabras (libro-titulo l)))
                              (base-libros b))))))

; D. reglas-propias: las reglas que hagan falta para que estas
;    preguntas, con cualquier autor y cualquier barrio de una sola
;    palabra, tengan su respuesta:
;    - (que libro escribio molina), (que libros escribio molina),
;      (que libros escribe molina) y (cuales son los libros de molina):
;      los títulos de ese autor, en el orden de la base, o no-se;
;    - (cuantos libros hay), (cuantos libros tiene la biblioteca) y
;      (cuantos libros tienen): la cantidad de libros;
;    - (que socio es de centro), (que socios son de centro) y
;      (quienes son los socios de centro): los nombres de los socios
;      de ese barrio, en el orden de la base, o no-se.
;    (respuesta '(cuales son los libros de molina)
;               (reglas-propias biblioteca-del-barrio))
;    ; ⇒ ("Historia de un puerto" "El jardín de los números")
; firma: base -> (lista-de regla)
(define (reglas-propias b)
  (let ((titulos-de (lambda (autor)
                      (map libro-titulo (filtrar (con-autor autor) (base-libros b)))))
        (cantidad (lambda () (length (base-libros b))))
        (socios-de (lambda (barrio)
                     (map socio-nombre
                          (filtrar (lambda (s) (eq? (socio-barrio s) barrio))
                                   (base-socios b))))))
    (list (crea-regla '(que (libro libros) (escribio escribe) _)
                      (lambda (sustantivo verbo autor) (titulos-de autor)))
          (crea-regla '(cuales son los libros de _) titulos-de)
          (crea-regla '(cuantos libros hay) cantidad)
          (crea-regla '(cuantos libros tiene la biblioteca) cantidad)
          (crea-regla '(cuantos libros tienen) cantidad)
          (crea-regla '(que (socio socios) (es son) de _)
                      (lambda (sustantivo verbo barrio) (socios-de barrio)))
          (crea-regla '(quienes son los socios de _) socios-de))))
;;; alternativa con-tabla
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

; filtrar, de la sección 5.4, y con-autor, de la etapa 8.3 (dadas).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; Del ejemplo 8-7-patrones (dadas): la barrera de las reglas, respuesta
; y sesion.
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

; coincide? y sustituciones, de la solución del ejercicio 8-7-02
; (dadas): palabras, _, listas de palabras, predicados y ... al final.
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

; Las palabras de un título, como las de una pregunta: en minúsculas,
; separadas por los espacios, y un número si la palabra es un número.
; firma: cadena -> (lista-de palabra)
(define (palabras-del-titulo titulo)
  (map palabra-de-caracteres
       (trozos (map char-downcase (string->list titulo)))))

; Los trozos de una lista de caracteres que separan los espacios.
; firma: (lista-de caracter) -> (lista-de (lista-de caracter))
(define (trozos caracteres)
  (cond ((null? caracteres) (list '()))
        ((char=? (car caracteres) #\space)
         (cons '() (trozos (cdr caracteres))))
        (else (let ((resto (trozos (cdr caracteres))))
                (cons (cons (car caracteres) (car resto)) (cdr resto))))))

; firma: (lista-de caracter) -> palabra
(define (palabra-de-caracteres caracteres)
  (let ((texto (list->string caracteres)))
    (or (string->number texto) (string->symbol texto))))

; A. comparacion-de: el procedimiento que compara dos años según una
;    palabra: en es =, desde es >=, hasta es <=, antes es < y despues
;    es >.
;    ((comparacion-de 'antes) 1979 1980)  ; ⇒ #t
;    reglas-por-comparacion: dos reglas con la misma acción, que recibe
;    cuatro sustituciones y devuelve los títulos de los libros cuyo año
;    se compara con el año pedido, en el orden de la base:
;    - (list 'que '(libro libros) '(salio salieron) '(en desde hasta) number?)
;    - (list 'que '(libro libros) '(salio salieron) '(antes despues) 'de number?)
;    (respuesta '(que libros salieron antes de 1980)
;               (reglas-por-comparacion biblioteca-del-barrio))
;    ; ⇒ ("Cuentos del río Salado" "Historia de un puerto")
; firma: simbolo -> (numero numero -> booleano)
; Una tabla de asociación, como las de la sección 1.6: cada palabra con
; su comparación.
(define comparaciones
  (list (cons 'en =) (cons 'desde >=) (cons 'hasta <=)
        (cons 'antes <) (cons 'despues >)))

(define (comparacion-de palabra)
  (cdr (assq palabra comparaciones)))

; firma: base -> (lista-de regla)
(define (reglas-por-comparacion b)
  (let ((titulos-segun
         (lambda (sustantivo verbo palabra anio)
           (map libro-titulo
                (filtrar (lambda (l) ((comparacion-de palabra) (libro-anio l) anio))
                         (base-libros b))))))
    (list (crea-regla (list 'que '(libro libros) '(salio salieron)
                            '(en desde hasta) number?)
                      titulos-segun)
          (crea-regla (list 'que '(libro libros) '(salio salieron)
                            '(antes despues) 'de number?)
                      titulos-segun))))

; B. regla-entre: una regla para
;    (list 'que '(libro libros) '(salio salieron) 'entre number? 'y number?)
;    con los títulos de los libros de un año entre los dos, con los dos
;    incluidos, en el orden de la base. Los años pueden venir en
;    cualquier orden.
;    (respuesta '(que libros salieron entre 1980 y 1990)
;               (list (regla-entre biblioteca-del-barrio)))
;    ; ⇒ ("El faro de arena" "Noches de laguna")
; firma: base -> regla
(define (regla-entre b)
  (crea-regla (list 'que '(libro libros) '(salio salieron)
                    'entre number? 'y number?)
              (lambda (sustantivo verbo uno otro)
                (map libro-titulo
                     (filtrar (lambda (l)
                                (<= (min uno otro) (libro-anio l) (max uno otro)))
                              (base-libros b))))))

; C. mismo-titulo?: si las palabras de una pregunta nombran un título,
;    sin mirar los artículos el, la, los, las, un, una, unos y unas, en
;    ningún lugar de los dos. Usa palabras-del-titulo.
;    (mismo-titulo? '(faro de arena) "El faro de arena")   ; ⇒ #t
;    regla-quien-escribio: una regla para (quien escribio ...), con los
;    autores de los libros cuyo título nombran esas palabras.
;    (respuesta '(quien escribio islas de enfrente)
;               (list (regla-quien-escribio biblioteca-del-barrio)))
;    ; ⇒ (quintana)
; firma: (lista-de palabra) cadena -> booleano
; Recorre las dos listas a la vez y salta los artículos de cada una.
(define (articulo? p)
  (if (member p '(el la los las un una unos unas)) #t #f))

; firma: (lista-de palabra) (lista-de palabra) -> booleano
(define (mismas-palabras? unas otras)
  (cond ((and (pair? unas) (articulo? (car unas)))
         (mismas-palabras? (cdr unas) otras))
        ((and (pair? otras) (articulo? (car otras)))
         (mismas-palabras? unas (cdr otras)))
        ((or (null? unas) (null? otras)) (and (null? unas) (null? otras)))
        (else (and (equal? (car unas) (car otras))
                   (mismas-palabras? (cdr unas) (cdr otras))))))

(define (mismo-titulo? palabras titulo)
  (mismas-palabras? palabras (palabras-del-titulo titulo)))

; firma: base -> regla
(define (regla-quien-escribio b)
  (crea-regla '(quien escribio ...)
              (lambda (palabras)
                (map libro-autor
                     (filtrar (lambda (l) (mismo-titulo? palabras (libro-titulo l)))
                              (base-libros b))))))

; D. reglas-propias: las reglas que hagan falta para que estas
;    preguntas, con cualquier autor y cualquier barrio de una sola
;    palabra, tengan su respuesta:
;    - (que libro escribio molina), (que libros escribio molina),
;      (que libros escribe molina) y (cuales son los libros de molina):
;      los títulos de ese autor, en el orden de la base, o no-se;
;    - (cuantos libros hay), (cuantos libros tiene la biblioteca) y
;      (cuantos libros tienen): la cantidad de libros;
;    - (que socio es de centro), (que socios son de centro) y
;      (quienes son los socios de centro): los nombres de los socios
;      de ese barrio, en el orden de la base, o no-se.
;    (respuesta '(cuales son los libros de molina)
;               (reglas-propias biblioteca-del-barrio))
;    ; ⇒ ("Historia de un puerto" "El jardín de los números")
; firma: base -> (lista-de regla)
; Otras reglas: una por pregunta, con _ para el autor y el barrio.
(define (reglas-propias b)
  (define (titulos-de autor)
    (map libro-titulo (filtrar (con-autor autor) (base-libros b))))
  (define (cantidad)
    (length (base-libros b)))
  (define (socios-de barrio)
    (map socio-nombre
         (filtrar (lambda (s) (eq? (socio-barrio s) barrio)) (base-socios b))))
  (list (crea-regla '(que libro escribio _) titulos-de)
        (crea-regla '(que libros escribio _) titulos-de)
        (crea-regla '(que libros escribe _) titulos-de)
        (crea-regla '(cuales son los libros de _) titulos-de)
        (crea-regla '(cuantos libros ...) (lambda (resto) (cantidad)))
        (crea-regla '(que socio es de _) socios-de)
        (crea-regla '(que socios son de _) socios-de)
        (crea-regla '(quienes son los socios de _) socios-de)))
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
(probar "A: antes es <" (list ((comparacion-de 'antes) 1979 1980) ((comparacion-de 'antes) 1980 1980)) '(#t #f))
(probar "A: despues es >" (list ((comparacion-de 'despues) 1981 1980) ((comparacion-de 'despues) 1980 1980)) '(#t #f))
(probar "A: desde es >=" (list ((comparacion-de 'desde) 1980 1980) ((comparacion-de 'desde) 1979 1980)) '(#t #f))
(probar "A: hasta es <=" (list ((comparacion-de 'hasta) 1980 1980) ((comparacion-de 'hasta) 1981 1980)) '(#t #f))
(probar "A: en es =" (list ((comparacion-de 'en) 1980 1980) ((comparacion-de 'en) 1981 1980)) '(#t #f))
(probar "A: antes de 1980" (respuesta '(que libros salieron antes de 1980) (reglas-por-comparacion biblioteca-del-barrio)) '("Cuentos del río Salado" "Historia de un puerto"))
(probar "A: después de 2000" (respuesta '(que libros salieron despues de 2000) (reglas-por-comparacion biblioteca-del-barrio)) '("Poemas para leer en el colectivo" "Las islas de enfrente"))
(probar "A: desde 2003" (respuesta '(que libros salieron desde 2003) (reglas-por-comparacion biblioteca-del-barrio)) '("Poemas para leer en el colectivo" "Las islas de enfrente"))
(probar "A: hasta 1979" (respuesta '(que libros salieron hasta 1979) (reglas-por-comparacion biblioteca-del-barrio)) '("Cuentos del río Salado" "Historia de un puerto"))
(probar "A: en 1984, en singular" (respuesta '(que libro salio en 1984) (reglas-por-comparacion biblioteca-del-barrio)) '("Noches de laguna"))
(probar "A: ninguno antes de 1900" (respuesta '(que libro salio antes de 1900) (reglas-por-comparacion biblioteca-del-barrio)) 'no-se)
(probar "A: antes sin de" (respuesta '(que libros salieron antes 1980) (reglas-por-comparacion biblioteca-del-barrio)) 'no-entiendo)
(probar "A: desde con de" (respuesta '(que libros salieron desde de 2000) (reglas-por-comparacion biblioteca-del-barrio)) 'no-entiendo)
(probar "A: en la escolar, después de 2010" (respuesta '(que libros salieron despues de 2010) (reglas-por-comparacion biblioteca-escolar)) '("Dragones de papel" "El club de los planetas" "Viñetas de la plaza"))
(probar "A: en la popular, hasta 1956" (respuesta '(que libros salieron hasta 1956) (reglas-por-comparacion biblioteca-popular)) '("La vuelta del ferrocarril" "Diez cuentos de invierno"))
(probar "B: entre 1980 y 1990" (respuesta '(que libros salieron entre 1980 y 1990) (list (regla-entre biblioteca-del-barrio))) '("El faro de arena" "Noches de laguna"))
(probar "B: los años al revés" (respuesta '(que libros salieron entre 1990 y 1980) (list (regla-entre biblioteca-del-barrio))) '("El faro de arena" "Noches de laguna"))
(probar "B: los extremos cuentan" (respuesta '(que libro salio entre 1987 y 1987) (list (regla-entre biblioteca-del-barrio))) '("El faro de arena"))
(probar "B: ninguno" (respuesta '(que libros salieron entre 2020 y 2030) (list (regla-entre biblioteca-del-barrio))) 'no-se)
(probar "B: en la escolar" (respuesta '(que libros salieron entre 1960 y 1975) (list (regla-entre biblioteca-escolar))) '("El reloj del abuelo" "La obra de fin de año" "Cartas desde la isla"))
(probar "B: en la popular" (respuesta '(que libros salieron entre 1960 y 1950) (list (regla-entre biblioteca-popular))) '("La vuelta del ferrocarril" "Diez cuentos de invierno"))
(probar "B: un año que no es número" (respuesta '(que libros salieron entre 1980 y hoy) (list (regla-entre biblioteca-del-barrio))) 'no-entiendo)
(probar "C: sin el artículo" (mismo-titulo? '(faro de arena) "El faro de arena") #t)
(probar "C: con el artículo" (mismo-titulo? '(el faro de arena) "El faro de arena") #t)
(probar "C: un artículo en el medio" (mismo-titulo? '(el faro de la arena) "El faro de arena") #t)
(probar "C: otro artículo" (mismo-titulo? '(un faro de arena) "El faro de arena") #t)
(probar "C: falta una palabra" (mismo-titulo? '(faro) "El faro de arena") #f)
(probar "C: sobra una palabra" (mismo-titulo? '(faro de arena fina) "El faro de arena") #f)
(probar "C: otro orden" (mismo-titulo? '(arena de faro) "El faro de arena") #f)
(probar "C: al y del no son artículos" (mismo-titulo? '(viaje centro barrio) "Viaje al centro del barrio") #f)
(probar "C: con al y del" (mismo-titulo? '(viaje al centro del barrio) "Viaje al centro del barrio") #t)
(probar "C: los y las" (mismo-titulo? '(club de planetas) "El club de los planetas") #t)
(probar "C: un título con un número" (mismo-titulo? '(diez cuentos de invierno) "Diez cuentos de invierno") #t)
(probar "C: quién escribió, sin artículo" (respuesta '(quien escribio islas de enfrente) (list (regla-quien-escribio biblioteca-del-barrio))) '(quintana))
(probar "C: quién escribió, con el artículo" (respuesta '(quien escribio el faro de arena) (list (regla-quien-escribio biblioteca-del-barrio))) '(ferreyra))
(probar "C: quién escribió, en la escolar" (respuesta '(quien escribio club de planetas) (list (regla-quien-escribio biblioteca-escolar))) '(quintana))
(probar "C: quién escribió, en la popular" (respuesta '(quien escribio inventario de cosas) (list (regla-quien-escribio biblioteca-popular))) '(luna))
(probar "C: un título que no está" (respuesta '(quien escribio faro) (list (regla-quien-escribio biblioteca-del-barrio))) 'no-se)
(probar "D: que libro escribio" (respuesta '(que libro escribio molina) (reglas-propias biblioteca-del-barrio)) '("Historia de un puerto" "El jardín de los números"))
(probar "D: que libros escribio" (respuesta '(que libros escribio molina) (reglas-propias biblioteca-del-barrio)) '("Historia de un puerto" "El jardín de los números"))
(probar "D: que libros escribe" (respuesta '(que libros escribe molina) (reglas-propias biblioteca-del-barrio)) '("Historia de un puerto" "El jardín de los números"))
(probar "D: cuales son los libros de" (respuesta '(cuales son los libros de molina) (reglas-propias biblioteca-del-barrio)) '("Historia de un puerto" "El jardín de los números"))
(probar "D: un autor sin libros" (respuesta '(que libros escribio paz) (reglas-propias biblioteca-del-barrio)) 'no-se)
(probar "D: los libros de paz en la escolar" (sesion '((que libro escribio paz) (cuales son los libros de paz)) (reglas-propias biblioteca-escolar)) '(("El reloj del abuelo" "La obra de fin de año") ("El reloj del abuelo" "La obra de fin de año")))
(probar "D: los libros de aguirre en la popular" (respuesta '(que libros escribe aguirre) (reglas-propias biblioteca-popular)) '("Crónicas del mercado" "La vuelta del ferrocarril" "Manual del buen vecino"))
(probar "D: cuántos libros, de tres maneras" (sesion '((cuantos libros hay) (cuantos libros tiene la biblioteca) (cuantos libros tienen)) (reglas-propias biblioteca-del-barrio)) '(8 8 8))
(probar "D: cuántos libros en la escolar y en la popular" (list (respuesta '(cuantos libros tienen) (reglas-propias biblioteca-escolar)) (respuesta '(cuantos libros hay) (reglas-propias biblioteca-popular))) '(15 12))
(probar "D: que socio es de" (respuesta '(que socio es de centro) (reglas-propias biblioteca-del-barrio)) '("Carla Benítez"))
(probar "D: que socios son de" (respuesta '(que socios son de candioti) (reglas-propias biblioteca-del-barrio)) '("Ana Lucero" "Diego Funes"))
(probar "D: quienes son los socios de" (respuesta '(quienes son los socios de barranquitas) (reglas-propias biblioteca-escolar)) '("Facundo Gil" "Hernán Ortiz" "Karen Sosa"))
(probar "D: un barrio sin socios" (respuesta '(que socios son de centro) (reglas-propias (crea-base '() '() '()))) 'no-se)
(probar "D: en la popular" (sesion '((que socio es de alto-verde) (quienes son los socios de guadalupe)) (reglas-propias biblioteca-popular)) '(("Oscar Peralta") ("Martín Rojas" "Paula Giménez")))
