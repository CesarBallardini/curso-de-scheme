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

; filtrar y alguno?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; valor-de y sobrescrita, las tablas de pares de la sección 3.9
; (dadas).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; libro-de-codigo, del ejemplo 8-1-biblioteca, y prestamo-abierto?, de
; la etapa 8.1 (dadas).
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; agrupados-por y resumen-por-grupo, del ejemplo 8-5-agrupar (dadas).
; Los registros agrupados por su clave: una tabla de pares de la sección
; 3.9, cada par (clave . registros de esa clave). Cada registro se
; agrega adelante de su grupo; el plegado va de derecha a izquierda, así
; que cada grupo queda en el orden de la lista.
; firma: (a -> c) (lista-de a) -> (tabla-de c (lista-de a))
(define (agrupados-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (cons r (valor-de clave tabla '())) tabla)))
   '()
   registros))

; Cada grupo cambiado por su resumen: la tabla (clave . resumen).
; firma: ((lista-de a) -> b) (tabla-de c (lista-de a)) -> (tabla-de c b)
(define (resumen-por-grupo resumen grupos)
  (map (lambda (grupo) (cons (car grupo) (resumen (cdr grupo)))) grupos))

; A. conteo-por: la tabla de pares (clave . cantidad), con un par por
;    cada clave que aparece y la cantidad de registros que la tienen. La
;    clave de cada registro la da clave-de. Los pares, en cualquier
;    orden.
;    (conteo-por prestamo-numero (base-prestamos biblioteca-del-barrio))
;    ; ⇒ ((2 . 4) (1 . 4) (3 . 2)), con los pares en cualquier orden
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  ...)

; B. ranking-de-socios: los pares (numero . cantidad de préstamos), uno
;    por cada socio que aparece en la lista, de más préstamos a menos;
;    con la misma cantidad, el número de socio menor primero.
;    (ranking-de-socios (base-prestamos biblioteca-del-barrio))
;    ; ⇒ ((1 . 4) (2 . 4) (3 . 2))
; firma: (lista-de prestamo) -> (lista-de (par-de natural natural))
(define (ranking-de-socios prestamos)
  ...)

; C. libros-nunca-prestados: los códigos de los libros que no aparecen
;    en ningún préstamo de la lista, en el orden de la lista de libros.
;    (libros-nunca-prestados (base-libros biblioteca-del-barrio)
;                            (base-prestamos biblioteca-del-barrio))
;    ; ⇒ (108)
; firma: (lista-de libro) (lista-de prestamo) -> (lista-de natural)
(define (libros-nunca-prestados libros prestamos)
  ...)

; D. vencidos: los préstamos abiertos que salieron hace más de plazo
;    días, contados hasta el día hoy, en el orden de la lista.
;    (vencidos 7 60 (base-prestamos biblioteca-del-barrio))
;    ; ⇒ ((106 3 41 #f) (104 1 52 #f))
; firma: natural dia (lista-de prestamo) -> (lista-de prestamo)
(define (vencidos plazo hoy prestamos)
  ...)

; E. informe-del-mes: el informe de los días desde a hasta, incluidos,
;    hecho el día hasta. Es una lista de cuatro resultados:
;    1. el conteo por género de los préstamos que salieron en el período
;       (los pares, en cualquier orden);
;    2. el ranking de los socios en esos préstamos;
;    3. los códigos de los libros que no salieron en el período;
;    4. los préstamos de la base vencidos el día hasta con ese plazo,
;       también los que salieron antes del período.
;    (informe-del-mes 31 60 14 biblioteca-del-barrio)
;    ; ⇒ (((cuentos . 2) (poemas . 1) (novela . 2))
;    ;    ((1 . 2) (2 . 2) (3 . 1))
;    ;    (101 105 108)
;    ;    ((106 3 41 #f))),
;    ;   con los pares del conteo en cualquier orden
; firma: dia dia natural base -> (lista-de valor)
(define (informe-del-mes desde hasta plazo b)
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

; filtrar y alguno?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; valor-de y sobrescrita, las tablas de pares de la sección 3.9
; (dadas).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; libro-de-codigo, del ejemplo 8-1-biblioteca, y prestamo-abierto?, de
; la etapa 8.1 (dadas).
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; agrupados-por y resumen-por-grupo, del ejemplo 8-5-agrupar (dadas).
; Los registros agrupados por su clave: una tabla de pares de la sección
; 3.9, cada par (clave . registros de esa clave). Cada registro se
; agrega adelante de su grupo; el plegado va de derecha a izquierda, así
; que cada grupo queda en el orden de la lista.
; firma: (a -> c) (lista-de a) -> (tabla-de c (lista-de a))
(define (agrupados-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (cons r (valor-de clave tabla '())) tabla)))
   '()
   registros))

; Cada grupo cambiado por su resumen: la tabla (clave . resumen).
; firma: ((lista-de a) -> b) (tabla-de c (lista-de a)) -> (tabla-de c b)
(define (resumen-por-grupo resumen grupos)
  (map (lambda (grupo) (cons (car grupo) (resumen (cdr grupo)))) grupos))

; La cuenta de cada clave se suma de a uno, como en anotada, de la
; sección 3.9, con la clave sacada de cada registro.
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; De más préstamos a menos; con la misma cantidad, el número menor
; primero.
; firma: (par-de natural natural) (par-de natural natural) -> booleano
(define (antes-en-el-ranking? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (< (car a) (car b)))))

; firma: (lista-de prestamo) -> (lista-de (par-de natural natural))
(define (ranking-de-socios prestamos)
  (sort (conteo-por prestamo-numero prestamos) antes-en-el-ranking?))

; firma: (lista-de libro) (lista-de prestamo) -> (lista-de natural)
(define (libros-nunca-prestados libros prestamos)
  (map libro-codigo
       (filtrar (lambda (l)
                  (not (alguno? (lambda (p) (= (prestamo-codigo p) (libro-codigo l)))
                                prestamos)))
                libros)))

; firma: natural dia (lista-de prestamo) -> (lista-de prestamo)
(define (vencidos plazo hoy prestamos)
  (filtrar (lambda (p)
             (and (prestamo-abierto? p)
                  (> (- hoy (prestamo-salida p)) plazo)))
           prestamos))

; Los préstamos que salieron entre los días desde y hasta, incluidos.
; firma: dia dia (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-del-periodo desde hasta prestamos)
  (filtrar (lambda (p)
             (<= desde (prestamo-salida p) hasta))
           prestamos))

; firma: dia dia natural base -> (lista-de valor)
(define (informe-del-mes desde hasta plazo b)
  (let ((del-periodo (prestamos-del-periodo desde hasta (base-prestamos b))))
    (list (conteo-por (lambda (p)
                        (libro-genero (libro-de-codigo (prestamo-codigo p)
                                                       (base-libros b))))
                      del-periodo)
          (ranking-de-socios del-periodo)
          (libros-nunca-prestados (base-libros b) del-periodo)
          (vencidos plazo hasta (base-prestamos b)))))
;;; alternativa con-grupos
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

; filtrar y alguno?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; valor-de y sobrescrita, las tablas de pares de la sección 3.9
; (dadas).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; libro-de-codigo, del ejemplo 8-1-biblioteca, y prestamo-abierto?, de
; la etapa 8.1 (dadas).
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; agrupados-por y resumen-por-grupo, del ejemplo 8-5-agrupar (dadas).
; Los registros agrupados por su clave: una tabla de pares de la sección
; 3.9, cada par (clave . registros de esa clave). Cada registro se
; agrega adelante de su grupo; el plegado va de derecha a izquierda, así
; que cada grupo queda en el orden de la lista.
; firma: (a -> c) (lista-de a) -> (tabla-de c (lista-de a))
(define (agrupados-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (cons r (valor-de clave tabla '())) tabla)))
   '()
   registros))

; Cada grupo cambiado por su resumen: la tabla (clave . resumen).
; firma: ((lista-de a) -> b) (tabla-de c (lista-de a)) -> (tabla-de c b)
(define (resumen-por-grupo resumen grupos)
  (map (lambda (grupo) (cons (car grupo) (resumen (cdr grupo)))) grupos))

; Contar es agrupar y resumir cada grupo con length.
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (resumen-por-grupo length (agrupados-por clave-de registros)))

; De más préstamos a menos; con la misma cantidad, el número menor
; primero.
; firma: (par-de natural natural) (par-de natural natural) -> booleano
(define (antes-en-el-ranking? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (< (car a) (car b)))))

; firma: (lista-de prestamo) -> (lista-de (par-de natural natural))
(define (ranking-de-socios prestamos)
  (sort (conteo-por prestamo-numero prestamos) antes-en-el-ranking?))

; Los préstamos contados por código: un libro que no tiene cuenta no
; salió nunca.
; firma: (lista-de libro) (lista-de prestamo) -> (lista-de natural)
(define (libros-nunca-prestados libros prestamos)
  (let ((veces (conteo-por prestamo-codigo prestamos)))
    (map libro-codigo
         (filtrar (lambda (l) (= 0 (valor-de (libro-codigo l) veces 0)))
                  libros))))

; firma: natural dia (lista-de prestamo) -> (lista-de prestamo)
(define (vencidos plazo hoy prestamos)
  (filtrar (lambda (p)
             (and (prestamo-abierto? p)
                  (> (- hoy (prestamo-salida p)) plazo)))
           prestamos))

; Los préstamos que salieron entre los días desde y hasta, incluidos.
; firma: dia dia (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-del-periodo desde hasta prestamos)
  (filtrar (lambda (p)
             (<= desde (prestamo-salida p) hasta))
           prestamos))

; firma: dia dia natural base -> (lista-de valor)
(define (informe-del-mes desde hasta plazo b)
  (let ((del-periodo (prestamos-del-periodo desde hasta (base-prestamos b))))
    (list (conteo-por (lambda (p)
                        (libro-genero (libro-de-codigo (prestamo-codigo p)
                                                       (base-libros b))))
                      del-periodo)
          (ranking-de-socios del-periodo)
          (libros-nunca-prestados (base-libros b) del-periodo)
          (vencidos plazo hasta (base-prestamos b)))))
;;; alternativa dos-ordenamientos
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

; filtrar y alguno?, de la sección 5.4, y plegar-derecha, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; valor-de y sobrescrita, las tablas de pares de la sección 3.9
; (dadas).
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: c v (tabla-de c v) -> (tabla-de c v)
(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; libro-de-codigo, del ejemplo 8-1-biblioteca, y prestamo-abierto?, de
; la etapa 8.1 (dadas).
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; agrupados-por y resumen-por-grupo, del ejemplo 8-5-agrupar (dadas).
; Los registros agrupados por su clave: una tabla de pares de la sección
; 3.9, cada par (clave . registros de esa clave). Cada registro se
; agrega adelante de su grupo; el plegado va de derecha a izquierda, así
; que cada grupo queda en el orden de la lista.
; firma: (a -> c) (lista-de a) -> (tabla-de c (lista-de a))
(define (agrupados-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (cons r (valor-de clave tabla '())) tabla)))
   '()
   registros))

; Cada grupo cambiado por su resumen: la tabla (clave . resumen).
; firma: ((lista-de a) -> b) (tabla-de c (lista-de a)) -> (tabla-de c b)
(define (resumen-por-grupo resumen grupos)
  (map (lambda (grupo) (cons (car grupo) (resumen (cdr grupo)))) grupos))

; La cuenta de cada clave se suma de a uno, como en anotada, de la
; sección 3.9, con la clave sacada de cada registro.
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; Dos ordenamientos: primero por número de socio y después por cantidad.
; sort es estable: el segundo no cambia el orden de dos socios con la
; misma cantidad, que ya quedaron por número.
; firma: (lista-de prestamo) -> (lista-de (par-de natural natural))
(define (ranking-de-socios prestamos)
  (sort (sort (conteo-por prestamo-numero prestamos)
              (lambda (a b) (< (car a) (car b))))
        (lambda (a b) (> (cdr a) (cdr b)))))

; firma: (lista-de libro) (lista-de prestamo) -> (lista-de natural)
(define (libros-nunca-prestados libros prestamos)
  (map libro-codigo
       (filtrar (lambda (l)
                  (not (alguno? (lambda (p) (= (prestamo-codigo p) (libro-codigo l)))
                                prestamos)))
                libros)))

; firma: natural dia (lista-de prestamo) -> (lista-de prestamo)
(define (vencidos plazo hoy prestamos)
  (filtrar (lambda (p)
             (and (prestamo-abierto? p)
                  (> (- hoy (prestamo-salida p)) plazo)))
           prestamos))

; Los préstamos que salieron entre los días desde y hasta, incluidos.
; firma: dia dia (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-del-periodo desde hasta prestamos)
  (filtrar (lambda (p)
             (<= desde (prestamo-salida p) hasta))
           prestamos))

; firma: dia dia natural base -> (lista-de valor)
(define (informe-del-mes desde hasta plazo b)
  (let ((del-periodo (prestamos-del-periodo desde hasta (base-prestamos b))))
    (list (conteo-por (lambda (p)
                        (libro-genero (libro-de-codigo (prestamo-codigo p)
                                                       (base-libros b))))
                      del-periodo)
          (ranking-de-socios del-periodo)
          (libros-nunca-prestados (base-libros b) del-periodo)
          (vencidos plazo hasta (base-prestamos b)))))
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
; Comparar dos tablas de pares como conjuntos: si la obtenida tiene los
; mismos pares que la esperada, en cualquier orden, devuelve la
; esperada; si no, la obtenida.
(define (prueba-contenidos? pares otros)
  (cond ((null? pares) #t)
        ((member (car pares) otros) (prueba-contenidos? (cdr pares) otros))
        (else #f)))
(define (prueba-mismos-pares obtenida esperada)
  (if (and (list? obtenida)
           (= (length obtenida) (length esperada))
           (prueba-contenidos? obtenida esperada)
           (prueba-contenidos? esperada obtenida))
      esperada
      obtenida))
; El informe: el conteo como conjunto, el resto exacto.
(define (prueba-informe obtenido esperado)
  (if (and (list? obtenido)
           (= (length obtenido) 4)
           (equal? (prueba-mismos-pares (car obtenido) (car esperado))
                   (car esperado))
           (equal? (cdr obtenido) (cdr esperado)))
      esperado
      obtenido))
(define prueba-esperada-1 '((2 . 4) (1 . 4) (3 . 2)))
(probar "conteo-por: los préstamos de cada socio del barrio" (prueba-mismos-pares (conteo-por prestamo-numero (base-prestamos biblioteca-del-barrio)) prueba-esperada-1) prueba-esperada-1)
(define prueba-esperada-2 '((16 . 4) (14 . 4) (11 . 5) (15 . 4) (13 . 4) (12 . 4)))
(probar "conteo-por: los préstamos de cada socio de la escolar" (prueba-mismos-pares (conteo-por prestamo-numero (base-prestamos biblioteca-escolar)) prueba-esperada-2) prueba-esperada-2)
(define prueba-esperada-3 '((55 . 4) (54 . 4) (51 . 4) (52 . 4) (53 . 2)))
(probar "conteo-por: los préstamos de cada socio de la popular" (prueba-mismos-pares (conteo-por prestamo-numero (base-prestamos biblioteca-popular)) prueba-esperada-3) prueba-esperada-3)
(define prueba-esperada-4 '((cuentos . 5) (novela . 11) (poemas . 4) (historieta . 3) (ensayo . 2)))
(probar "conteo-por: los préstamos de cada género de la escolar" (prueba-mismos-pares (conteo-por (lambda (p) (libro-genero (libro-de-codigo (prestamo-codigo p) (base-libros biblioteca-escolar)))) (base-prestamos biblioteca-escolar)) prueba-esperada-4) prueba-esperada-4)
(define prueba-esperada-5 '((molina . 1) (soria . 2) (rivas . 1) (quintana . 1) (paz . 1) (luna . 2) (aguirre . 3) (ibarra . 1)))
(probar "conteo-por: los libros de cada autor de la popular" (prueba-mismos-pares (conteo-por libro-autor (base-libros biblioteca-popular)) prueba-esperada-5) prueba-esperada-5)
(define prueba-esperada-6 '((barranquitas . 3) (guadalupe . 2) (centro . 2)))
(probar "conteo-por: los socios de cada barrio de la escolar" (prueba-mismos-pares (conteo-por socio-barrio (base-socios biblioteca-escolar)) prueba-esperada-6) prueba-esperada-6)
(define prueba-esperada-7 '((#f . 13) (#t . 5)))
(probar "conteo-por: los préstamos abiertos y cerrados de la popular" (prueba-mismos-pares (conteo-por prestamo-abierto? (base-prestamos biblioteca-popular)) prueba-esperada-7) prueba-esperada-7)
(probar "conteo-por de una lista vacía" (conteo-por libro-autor '()) '())
(probar "conteo-por: un par por cada libro prestado de la escolar" (length (conteo-por prestamo-codigo (base-prestamos biblioteca-escolar))) 11)
(probar "ranking-de-socios del barrio" (ranking-de-socios (base-prestamos biblioteca-del-barrio)) '((1 . 4) (2 . 4) (3 . 2)))
(probar "ranking-de-socios de la escolar" (ranking-de-socios (base-prestamos biblioteca-escolar)) '((11 . 5) (12 . 4) (13 . 4) (14 . 4) (15 . 4) (16 . 4)))
(probar "ranking-de-socios de la popular" (ranking-de-socios (base-prestamos biblioteca-popular)) '((51 . 4) (52 . 4) (54 . 4) (55 . 4) (53 . 2)))
(probar "ranking-de-socios de los préstamos abiertos de la popular: el 53 aparece antes que el 51, y va después" (ranking-de-socios (filtrar prestamo-abierto? (base-prestamos biblioteca-popular))) '((52 . 2) (51 . 1) (53 . 1) (54 . 1)))
(probar "ranking-de-socios de los préstamos de la escolar desde el día 40" (ranking-de-socios (filtrar (lambda (p) (>= (prestamo-salida p) 40)) (base-prestamos biblioteca-escolar))) '((11 . 2) (14 . 2) (15 . 2) (16 . 2) (12 . 1) (13 . 1)))
(probar "ranking-de-socios de un solo préstamo" (ranking-de-socios (list (crea-prestamo 108 4 70 #f))) '((4 . 1)))
(probar "ranking-de-socios de una lista vacía" (ranking-de-socios '()) '())
(probar "libros-nunca-prestados del barrio" (libros-nunca-prestados (base-libros biblioteca-del-barrio) (base-prestamos biblioteca-del-barrio)) '(108))
(probar "libros-nunca-prestados de la escolar" (libros-nunca-prestados (base-libros biblioteca-escolar) (base-prestamos biblioteca-escolar)) '(208 209 213 214))
(probar "libros-nunca-prestados de la popular" (libros-nunca-prestados (base-libros biblioteca-popular) (base-prestamos biblioteca-popular)) '(306 311))
(probar "libros-nunca-prestados sin préstamos: todos los libros, en su orden" (libros-nunca-prestados (base-libros biblioteca-del-barrio) '()) '(101 102 103 104 105 106 107 108))
(probar "libros-nunca-prestados con los préstamos de otra base" (libros-nunca-prestados (base-libros biblioteca-popular) (base-prestamos biblioteca-escolar)) '(301 302 303 304 305 306 307 308 309 310 311 312))
(probar "libros-nunca-prestados con los préstamos abiertos de la escolar" (libros-nunca-prestados (base-libros biblioteca-escolar) (filtrar prestamo-abierto? (base-prestamos biblioteca-escolar))) '(202 203 204 206 208 209 211 213 214))
(probar "libros-nunca-prestados de una lista de libros vacía" (libros-nunca-prestados '() (base-prestamos biblioteca-escolar)) '())
(probar "vencidos con plazo 7 el día 60, en la del-barrio" (vencidos 7 60 (base-prestamos biblioteca-del-barrio)) '((106 3 41 #f) (104 1 52 #f)))
(probar "vencidos con plazo 14 el día 60, en la del-barrio" (vencidos 14 60 (base-prestamos biblioteca-del-barrio)) '((106 3 41 #f)))
(probar "vencidos con plazo 14 el día 70, en la escolar" (vencidos 14 70 (base-prestamos biblioteca-escolar)) '((207 14 27 #f) (215 11 41 #f) (205 12 50 #f) (210 13 55 #f)))
(probar "vencidos con plazo 20 el día 60, en la popular" (vencidos 20 60 (base-prestamos biblioteca-popular)) '((301 53 9 #f) (310 52 28 #f)))
(probar "vencidos con plazo 0 el día 80, en la escolar" (vencidos 0 80 (base-prestamos biblioteca-escolar)) '((207 14 27 #f) (215 11 41 #f) (205 12 50 #f) (210 13 55 #f) (212 14 64 #f) (201 16 66 #f)))
(probar "vencidos con plazo 1000 el día 80, en la escolar" (vencidos 1000 80 (base-prestamos biblioteca-escolar)) '())
(probar "vencidos con plazo 5 el día 40, en la popular" (vencidos 5 40 (base-prestamos biblioteca-popular)) '((301 53 9 #f) (310 52 28 #f)))
(probar "vencidos: un préstamo que salió hace justo el plazo no vence" (vencidos 19 60 (base-prestamos biblioteca-del-barrio)) '())
(probar "vencidos de una lista vacía" (vencidos 10 100 '()) '())
(define prueba-esperada-8 '(((novela . 2) (ensayo . 1) (cuentos . 1) (poemas . 1)) ((1 . 2) (2 . 2) (3 . 1)) (103 106 107 108) ()))
(probar "informe-del-mes del día 1 al 30, plazo 14, en la del-barrio" (prueba-informe (informe-del-mes 1 30 14 biblioteca-del-barrio) prueba-esperada-8) prueba-esperada-8)
(define prueba-esperada-9 '(((cuentos . 2) (poemas . 1) (novela . 2)) ((1 . 2) (2 . 2) (3 . 1)) (101 105 108) ((106 3 41 #f))))
(probar "informe-del-mes del día 31 al 60, plazo 14, en la del-barrio" (prueba-informe (informe-del-mes 31 60 14 biblioteca-del-barrio) prueba-esperada-9) prueba-esperada-9)
(define prueba-esperada-10 '(((historieta . 2) (poemas . 2) (novela . 5) (cuentos . 2) (ensayo . 1)) ((11 . 3) (12 . 2) (13 . 2) (14 . 2) (15 . 2) (16 . 1)) (208 209 211 213 214 215) ()))
(probar "informe-del-mes del día 1 al 31, plazo 7, en la escolar" (prueba-informe (informe-del-mes 1 31 7 biblioteca-escolar) prueba-esperada-10) prueba-esperada-10)
(define prueba-esperada-11 '(((cuentos . 3) (novela . 6) (poemas . 2) (historieta . 1) (ensayo . 1)) ((16 . 3) (11 . 2) (12 . 2) (13 . 2) (14 . 2) (15 . 2)) (207 208 209 213 214) ((207 14 27 #f) (215 11 41 #f) (205 12 50 #f) (210 13 55 #f))))
(probar "informe-del-mes del día 32 al 66, plazo 10, en la escolar" (prueba-informe (informe-del-mes 32 66 10 biblioteca-escolar) prueba-esperada-11) prueba-esperada-11)
(define prueba-esperada-12 '(((teatro . 1) (historieta . 1) (novela . 3) (cuentos . 3) (poemas . 1) (ensayo . 1)) ((52 . 3) (51 . 2) (53 . 2) (54 . 2) (55 . 1)) (304 306 311 312) ((301 53 9 #f))))
(probar "informe-del-mes del día 1 al 30, plazo 10, en la popular" (prueba-informe (informe-del-mes 1 30 10 biblioteca-popular) prueba-esperada-12) prueba-esperada-12)
(define prueba-esperada-13 '(((novela . 4) (teatro . 1) (cuentos . 2) (ensayo . 1)) ((55 . 3) (51 . 2) (54 . 2) (52 . 1)) (301 303 306 310 311) ((301 53 9 #f) (310 52 28 #f) (305 52 40 #f) (307 51 45 #f) (304 54 52 #f))))
(probar "informe-del-mes del día 31 al 60, plazo 5, en la popular" (prueba-informe (informe-del-mes 31 60 5 biblioteca-popular) prueba-esperada-13) prueba-esperada-13)
(define prueba-esperada-14 '(((novela . 7) (teatro . 2) (cuentos . 5) (ensayo . 2) (historieta . 1) (poemas . 1)) ((51 . 4) (52 . 4) (54 . 4) (55 . 4) (53 . 2)) (306 311) ()))
(probar "informe-del-mes del día 1 al 365, plazo 1000, en la popular" (prueba-informe (informe-del-mes 1 365 1000 biblioteca-popular) prueba-esperada-14) prueba-esperada-14)
(define prueba-esperada-15 '(() () (101 102 103 104 105 106 107 108) ((106 3 41 #f) (104 1 52 #f) (102 2 60 #f))))
(probar "informe-del-mes de un período sin préstamos: todos los libros sin salir, todos los abiertos vencidos" (prueba-informe (informe-del-mes 61 90 14 biblioteca-del-barrio) prueba-esperada-15) prueba-esperada-15)
(define prueba-esperada-16 '(((cuentos . 1) (novela . 1) (poemas . 1)) ((11 . 1) (14 . 1) (16 . 1)) (202 203 205 206 207 208 209 210 211 213 214 215) ((207 14 27 #f) (215 11 41 #f) (205 12 50 #f) (210 13 55 #f) (212 14 64 #f) (201 16 66 #f))))
(probar "informe-del-mes con plazo 0, cuando el último préstamo salió antes: todos los abiertos vencidos" (prueba-informe (informe-del-mes 60 70 0 biblioteca-escolar) prueba-esperada-16) prueba-esperada-16)
(define prueba-esperada-17 '(((novela . 1) (cuentos . 1)) ((11 . 1) (12 . 1)) (202 204 205 206 207 208 209 210 211 212 213 214 215) ()))
(probar "informe-del-mes de un solo día" (prueba-informe (informe-del-mes 5 5 3 biblioteca-escolar) prueba-esperada-17) prueba-esperada-17)
(probar "informe-del-mes es una lista de cuatro resultados" (length (informe-del-mes 1 30 7 biblioteca-escolar)) 4)
