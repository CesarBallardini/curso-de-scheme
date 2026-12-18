; fuentes: FRSF-tp3-2C2025-C-1..9, FRSF-parcial-1C2026-biblioteca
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

; A. socio-de-numero: el socio con ese número, o #f si no hay ninguno.
;    (socio-de-numero 3 (base-socios biblioteca-del-barrio))
;    ; ⇒ (3 "Carla Benítez" centro)
; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  ...)

; B. prestamos-abiertos: los préstamos cuyo libro todavía no volvió (la
;    devolución es #f), en el orden de la lista.
;    (prestamos-abiertos (base-prestamos biblioteca-del-barrio))
;    ; ⇒ ((106 3 41 #f) (104 1 52 #f) (102 2 60 #f))
; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  ...)

; C. libros-de-autor: los libros de un autor, en el orden de la lista.
;    (libros-de-autor 'molina (base-libros biblioteca-del-barrio))
;    ; ⇒ ((105 "Historia de un puerto" molina 1968 ensayo)
;    ;    (108 "El jardín de los números" molina 1999 ensayo))
; firma: simbolo (lista-de libro) -> (lista-de libro)
(define (libros-de-autor autor libros)
  ...)

; D. prestado?: #t si el libro de ese código tiene un préstamo abierto,
;    #f si no.
;    (prestado? 106 (base-prestamos biblioteca-del-barrio)) ; ⇒ #t
;    (prestado? 101 (base-prestamos biblioteca-del-barrio)) ; ⇒ #f
; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  ...)

; E. el-mas-antiguo: el libro de menor año; si hay varios, el primero de
;    la lista; #f si la lista está vacía.
;    (el-mas-antiguo (base-libros biblioteca-del-barrio))
;    ; ⇒ (105 "Historia de un puerto" molina 1968 ensayo)
; firma: (lista-de libro) -> (o-falso libro)
(define (el-mas-antiguo libros)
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

; prestamo-abierto?: si el libro del préstamo todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (cond ((null? socios) #f)
        ((= (socio-numero (car socios)) numero) (car socios))
        (else (socio-de-numero numero (cdr socios)))))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

; firma: simbolo (lista-de libro) -> (lista-de libro)
(define (libros-de-autor autor libros)
  (cond ((null? libros) '())
        ((eq? (libro-autor (car libros)) autor)
         (cons (car libros) (libros-de-autor autor (cdr libros))))
        (else (libros-de-autor autor (cdr libros)))))

; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (cond ((null? prestamos) #f)
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         #t)
        (else (prestado? codigo (cdr prestamos)))))

; El molde «máximo» de la cátedra: el más antiguo del resto, guardado con
; let, se compara con el primero; con <=, un empate se queda con el
; primero.
; firma: (lista-de libro) -> (o-falso libro)
(define (el-mas-antiguo libros)
  (cond ((null? libros) #f)
        ((null? (cdr libros)) (car libros))
        (else (let ((del-resto (el-mas-antiguo (cdr libros))))
                (if (<= (libro-anio (car libros)) (libro-anio del-resto))
                    (car libros)
                    del-resto)))))
;;; alternativa con-acumulador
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

; prestamo-abierto?: si el libro del préstamo todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (cond ((null? socios) #f)
        ((= (socio-numero (car socios)) numero) (car socios))
        (else (socio-de-numero numero (cdr socios)))))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

; firma: simbolo (lista-de libro) -> (lista-de libro)
(define (libros-de-autor autor libros)
  (cond ((null? libros) '())
        ((eq? (libro-autor (car libros)) autor)
         (cons (car libros) (libros-de-autor autor (cdr libros))))
        (else (libros-de-autor autor (cdr libros)))))

; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (cond ((null? prestamos) #f)
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         #t)
        (else (prestado? codigo (cdr prestamos)))))

; mas-antiguo-desde: el más antiguo entre el candidato y los libros de la
; lista. El candidato cambia solo si aparece uno estrictamente anterior,
; así que en un empate se queda el que vino primero.
; firma: libro (lista-de libro) -> libro
(define (mas-antiguo-desde candidato libros)
  (cond ((null? libros) candidato)
        ((< (libro-anio (car libros)) (libro-anio candidato))
         (mas-antiguo-desde (car libros) (cdr libros)))
        (else (mas-antiguo-desde candidato (cdr libros)))))

; firma: (lista-de libro) -> (o-falso libro)
(define (el-mas-antiguo libros)
  (if (null? libros)
      #f
      (mas-antiguo-desde (car libros) (cdr libros))))
;;; alternativa con-and-y-or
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

; prestamo-abierto?: si el libro del préstamo todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: natural (lista-de socio) -> (o-falso socio)
(define (socio-de-numero numero socios)
  (and (pair? socios)
       (if (= (socio-numero (car socios)) numero)
           (car socios)
           (socio-de-numero numero (cdr socios)))))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

; firma: simbolo (lista-de libro) -> (lista-de libro)
(define (libros-de-autor autor libros)
  (cond ((null? libros) '())
        ((eq? (libro-autor (car libros)) autor)
         (cons (car libros) (libros-de-autor autor (cdr libros))))
        (else (libros-de-autor autor (cdr libros)))))

; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (and (pair? prestamos)
       (or (and (= (prestamo-codigo (car prestamos)) codigo)
                (prestamo-abierto? (car prestamos)))
           (prestado? codigo (cdr prestamos)))))

; El molde «máximo» de la cátedra: el más antiguo del resto, guardado con
; let, se compara con el primero; con <=, un empate se queda con el
; primero.
; firma: (lista-de libro) -> (o-falso libro)
(define (el-mas-antiguo libros)
  (cond ((null? libros) #f)
        ((null? (cdr libros)) (car libros))
        (else (let ((del-resto (el-mas-antiguo (cdr libros))))
                (if (<= (libro-anio (car libros)) (libro-anio del-resto))
                    (car libros)
                    del-resto)))))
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
(probar "socio-de-numero en el barrio" (socio-de-numero 3 (base-socios biblioteca-del-barrio)) (crea-socio 3 "Carla Benítez" 'centro))
(probar "socio-de-numero el primero de la lista" (socio-de-numero 1 (base-socios biblioteca-del-barrio)) (crea-socio 1 "Ana Lucero" 'candioti))
(probar "socio-de-numero que no está" (socio-de-numero 9 (base-socios biblioteca-del-barrio)) #f)
(probar "socio-de-numero sin préstamos" (socio-de-numero 17 (base-socios biblioteca-escolar)) (crea-socio 17 "Karen Sosa" 'barranquitas))
(probar "socio-de-numero en la escolar" (socio-de-numero 14 (base-socios biblioteca-escolar)) (crea-socio 14 "Hernán Ortiz" 'barranquitas))
(probar "socio-de-numero de otra base" (socio-de-numero 3 (base-socios biblioteca-escolar)) #f)
(probar "socio-de-numero el último de la lista" (socio-de-numero 55 (base-socios biblioteca-popular)) (crea-socio 55 "Paula Giménez" 'guadalupe))
(probar "socio-de-numero de otra base, en la popular" (socio-de-numero 11 (base-socios biblioteca-popular)) #f)
(probar "socio-de-numero en una lista vacía" (socio-de-numero 1 '()) #f)
(probar "prestamos-abiertos en el barrio" (prestamos-abiertos (base-prestamos biblioteca-del-barrio)) (list (crea-prestamo 106 3 41 #f) (crea-prestamo 104 1 52 #f) (crea-prestamo 102 2 60 #f)))
(probar "prestamos-abiertos en la escolar" (prestamos-abiertos (base-prestamos biblioteca-escolar)) (list (crea-prestamo 207 14 27 #f) (crea-prestamo 215 11 41 #f) (crea-prestamo 205 12 50 #f) (crea-prestamo 210 13 55 #f) (crea-prestamo 212 14 64 #f) (crea-prestamo 201 16 66 #f)))
(probar "prestamos-abiertos en la popular" (prestamos-abiertos (base-prestamos biblioteca-popular)) (list (crea-prestamo 301 53 9 #f) (crea-prestamo 310 52 28 #f) (crea-prestamo 305 52 40 #f) (crea-prestamo 307 51 45 #f) (crea-prestamo 304 54 52 #f)))
(probar "prestamos-abiertos sin préstamos" (prestamos-abiertos '()) '())
(probar "prestamos-abiertos con todos devueltos" (prestamos-abiertos (list (crea-prestamo 101 1 10 24) (crea-prestamo 104 2 12 20))) '())
(probar "prestamos-abiertos con todos abiertos" (prestamos-abiertos (list (crea-prestamo 106 3 41 #f) (crea-prestamo 104 1 52 #f))) (list (crea-prestamo 106 3 41 #f) (crea-prestamo 104 1 52 #f)))
(probar "libros-de-autor ferreyra en el barrio" (libros-de-autor 'ferreyra (base-libros biblioteca-del-barrio)) (list (crea-libro 101 "El faro de arena" 'ferreyra 1987 'novela) (crea-libro 103 "La casa de los jacarandás" 'ferreyra 1995 'novela)))
(probar "libros-de-autor quintana en el barrio" (libros-de-autor 'quintana (base-libros biblioteca-del-barrio)) (list (crea-libro 106 "Las islas de enfrente" 'quintana 2011 'novela)))
(probar "libros-de-autor paz en el barrio" (libros-de-autor 'paz (base-libros biblioteca-del-barrio)) '())
(probar "libros-de-autor ferreyra en la escolar" (libros-de-autor 'ferreyra (base-libros biblioteca-escolar)) (list (crea-libro 203 "La escuela flotante" 'ferreyra 1990 'novela) (crea-libro 206 "Aventuras en el delta" 'ferreyra 1997 'novela) (crea-libro 215 "La sombra del sauce" 'ferreyra 1990 'novela)))
(probar "libros-de-autor rivas en la escolar" (libros-de-autor 'rivas (base-libros biblioteca-escolar)) (list (crea-libro 210 "Dragones de papel" 'rivas 2015 'historieta) (crea-libro 214 "Viñetas de la plaza" 'rivas 2018 'historieta)))
(probar "libros-de-autor aguirre en la popular" (libros-de-autor 'aguirre (base-libros biblioteca-popular)) (list (crea-libro 301 "Crónicas del mercado" 'aguirre 1981 'ensayo) (crea-libro 302 "La vuelta del ferrocarril" 'aguirre 1956 'novela) (crea-libro 306 "Manual del buen vecino" 'aguirre 1999 'ensayo)))
(probar "libros-de-autor ferreyra en la popular" (libros-de-autor 'ferreyra (base-libros biblioteca-popular)) '())
(probar "libros-de-autor en una lista vacía" (libros-de-autor 'soria '()) '())
(probar "prestado? abierto" (prestado? 106 (base-prestamos biblioteca-del-barrio)) #t)
(probar "prestado? devuelto dos veces" (prestado? 101 (base-prestamos biblioteca-del-barrio)) #f)
(probar "prestado? devuelto y prestado otra vez" (prestado? 102 (base-prestamos biblioteca-del-barrio)) #t)
(probar "prestado? nunca prestado" (prestado? 108 (base-prestamos biblioteca-del-barrio)) #f)
(probar "prestado? que no está" (prestado? 150 (base-prestamos biblioteca-del-barrio)) #f)
(probar "prestado? con tres préstamos cerrados antes del abierto" (prestado? 201 (base-prestamos biblioteca-escolar)) #t)
(probar "prestado? con tres préstamos cerrados" (prestado? 203 (base-prestamos biblioteca-escolar)) #f)
(probar "prestado? nunca prestado, en la escolar" (prestado? 213 (base-prestamos biblioteca-escolar)) #f)
(probar "prestado? abierto, en la popular" (prestado? 305 (base-prestamos biblioteca-popular)) #t)
(probar "prestado? cerrado, en la popular" (prestado? 302 (base-prestamos biblioteca-popular)) #f)
(probar "prestado? de otra base" (prestado? 106 (base-prestamos biblioteca-popular)) #f)
(probar "prestado? sin préstamos" (prestado? 101 '()) #f)
(probar "el-mas-antiguo en el barrio" (el-mas-antiguo (base-libros biblioteca-del-barrio)) (crea-libro 105 "Historia de un puerto" 'molina 1968 'ensayo))
(probar "el-mas-antiguo en la escolar" (el-mas-antiguo (base-libros biblioteca-escolar)) (crea-libro 205 "El reloj del abuelo" 'paz 1962 'novela))
(probar "el-mas-antiguo en la popular" (el-mas-antiguo (base-libros biblioteca-popular)) (crea-libro 302 "La vuelta del ferrocarril" 'aguirre 1956 'novela))
(probar "el-mas-antiguo de una lista vacía" (el-mas-antiguo '()) #f)
(probar "el-mas-antiguo de un solo libro" (el-mas-antiguo (list (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos))) (crea-libro 107 "Noches de laguna" 'ibarra 1984 'cuentos))
(probar "el-mas-antiguo con un empate: el primero" (libro-codigo (el-mas-antiguo (list (crea-libro 7 "B" 'b 1990 'novela) (crea-libro 5 "A" 'a 1980 'novela) (crea-libro 6 "C" 'c 1980 'novela)))) 5)
(probar "el-mas-antiguo al final de la lista" (libro-codigo (el-mas-antiguo (cdr (base-libros biblioteca-escolar)))) 205)
