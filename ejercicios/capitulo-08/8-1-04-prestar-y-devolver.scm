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

; prestamo-abierto?, prestamos-abiertos y prestado?, del ejercicio
; 8-1-01 (dadas).
; prestamo-abierto?: si el libro del préstamo todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (cond ((null? prestamos) #f)
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         #t)
        (else (prestado? codigo (cdr prestamos)))))

; A. prestamo-devuelto: el mismo préstamo, devuelto el día dado.
;    (prestamo-devuelto (crea-prestamo 106 3 41 #f) 70) ; ⇒ (106 3 41 70)
; firma: prestamo dia -> prestamo
(define (prestamo-devuelto p dia)
  ...)

; B. con-prestamo: la base con un préstamo nuevo, abierto, del libro de
;    ese código al socio de ese número, que sale el día dado. Va al
;    final de la lista de préstamos. Si el libro ya está prestado,
;    devuelve el símbolo ya-estaba-prestado. Se supone que el libro y el
;    socio están en la base.
;    (prestado? 108 (base-prestamos (con-prestamo 108 4 70 biblioteca-del-barrio)))
;    ; ⇒ #t
;    (con-prestamo 106 4 70 biblioteca-del-barrio) ; ⇒ ya-estaba-prestado
; firma: natural natural dia base -> (base o simbolo)
(define (con-prestamo codigo numero dia b)
  ...)

; C. con-devolucion: la base con el préstamo abierto del libro de ese
;    código devuelto el día dado; los demás préstamos quedan como
;    estaban, en el mismo orden. Si el libro no tiene un préstamo
;    abierto, devuelve el símbolo no-estaba-prestado.
;    (prestado? 106 (base-prestamos (con-devolucion 106 70 biblioteca-del-barrio)))
;    ; ⇒ #f
;    (con-devolucion 101 70 biblioteca-del-barrio) ; ⇒ no-estaba-prestado
; firma: natural dia base -> (base o simbolo)
(define (con-devolucion codigo dia b)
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

; prestamo-abierto?, prestamos-abiertos y prestado?, del ejercicio
; 8-1-01 (dadas).
; prestamo-abierto?: si el libro del préstamo todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (cond ((null? prestamos) #f)
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         #t)
        (else (prestado? codigo (cdr prestamos)))))

; firma: prestamo dia -> prestamo
(define (prestamo-devuelto p dia)
  (crea-prestamo (prestamo-codigo p) (prestamo-numero p) (prestamo-salida p) dia))

; base-con-prestamos: la misma base con otra lista de préstamos.
; firma: base (lista-de prestamo) -> base
(define (base-con-prestamos b prestamos)
  (crea-base (base-libros b) (base-socios b) prestamos))

; firma: natural natural dia base -> (base o simbolo)
(define (con-prestamo codigo numero dia b)
  (if (prestado? codigo (base-prestamos b))
      'ya-estaba-prestado
      (base-con-prestamos b
                          (append (base-prestamos b)
                                  (list (crea-prestamo codigo numero dia #f))))))

; prestamos-con-devolucion: la lista con el préstamo abierto del código
; devuelto ese día. El molde «transformar»: cada préstamo se copia, salvo
; el que se cierra.
; firma: natural dia (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-con-devolucion codigo dia prestamos)
  (cond ((null? prestamos) '())
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         (cons (prestamo-devuelto (car prestamos) dia) (cdr prestamos)))
        (else (cons (car prestamos)
                    (prestamos-con-devolucion codigo dia (cdr prestamos))))))

; firma: natural dia base -> (base o simbolo)
(define (con-devolucion codigo dia b)
  (if (prestado? codigo (base-prestamos b))
      (base-con-prestamos b (prestamos-con-devolucion codigo dia (base-prestamos b)))
      'no-estaba-prestado))
;;; alternativa comparando-las-listas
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

; prestamo-abierto?, prestamos-abiertos y prestado?, del ejercicio
; 8-1-01 (dadas).
; prestamo-abierto?: si el libro del préstamo todavía no volvió.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (cond ((null? prestamos) #f)
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         #t)
        (else (prestado? codigo (cdr prestamos)))))

; firma: prestamo dia -> prestamo
(define (prestamo-devuelto p dia)
  (crea-prestamo (prestamo-codigo p) (prestamo-numero p) (prestamo-salida p) dia))

; base-con-prestamos: la misma base con otra lista de préstamos.
; firma: base (lista-de prestamo) -> base
(define (base-con-prestamos b prestamos)
  (crea-base (base-libros b) (base-socios b) prestamos))

; al-final: la lista con x agregado después del último.
; firma: a (lista-de a) -> (lista-de a)
(define (al-final x l)
  (if (null? l)
      (list x)
      (cons (car l) (al-final x (cdr l)))))

; firma: natural natural dia base -> (base o simbolo)
(define (con-prestamo codigo numero dia b)
  (if (prestado? codigo (base-prestamos b))
      'ya-estaba-prestado
      (base-con-prestamos b
                          (al-final (crea-prestamo codigo numero dia #f)
                                    (base-prestamos b)))))

; prestamos-con-devolucion, como en la solución.
; firma: natural dia (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-con-devolucion codigo dia prestamos)
  (cond ((null? prestamos) '())
        ((and (= (prestamo-codigo (car prestamos)) codigo)
              (prestamo-abierto? (car prestamos)))
         (cons (prestamo-devuelto (car prestamos) dia) (cdr prestamos)))
        (else (cons (car prestamos)
                    (prestamos-con-devolucion codigo dia (cdr prestamos))))))

; Sin preguntar antes: si la lista nueva es igual a la vieja, no había
; ningún préstamo abierto que cerrar.
; firma: natural dia base -> (base o simbolo)
(define (con-devolucion codigo dia b)
  (let ((nuevos (prestamos-con-devolucion codigo dia (base-prestamos b))))
    (if (equal? nuevos (base-prestamos b))
        'no-estaba-prestado
        (base-con-prestamos b nuevos))))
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
(probar "prestamo-devuelto" (prestamo-devuelto (crea-prestamo 106 3 41 #f) 70) (crea-prestamo 106 3 41 70))
(probar "prestamo-devuelto copia los otros campos" (prestamo-devuelto (crea-prestamo 215 11 41 #f) 52) (crea-prestamo 215 11 41 52))
(probar "con-prestamo un libro nunca prestado: los préstamos" (base-prestamos (con-prestamo 108 4 70 biblioteca-del-barrio)) (list (crea-prestamo 101 1 10 24) (crea-prestamo 104 2 12 20) (crea-prestamo 102 3 15 40) (crea-prestamo 105 1 26 33) (crea-prestamo 101 2 30 45) (crea-prestamo 106 3 41 #f) (crea-prestamo 103 1 44 58) (crea-prestamo 104 1 52 #f) (crea-prestamo 107 2 55 63) (crea-prestamo 102 2 60 #f) (crea-prestamo 108 4 70 #f)))
(probar "con-prestamo un libro devuelto: los préstamos" (base-prestamos (con-prestamo 101 3 66 biblioteca-del-barrio)) (list (crea-prestamo 101 1 10 24) (crea-prestamo 104 2 12 20) (crea-prestamo 102 3 15 40) (crea-prestamo 105 1 26 33) (crea-prestamo 101 2 30 45) (crea-prestamo 106 3 41 #f) (crea-prestamo 103 1 44 58) (crea-prestamo 104 1 52 #f) (crea-prestamo 107 2 55 63) (crea-prestamo 102 2 60 #f) (crea-prestamo 101 3 66 #f)))
(probar "con-prestamo en la escolar, al socio sin préstamos: los préstamos" (base-prestamos (con-prestamo 213 17 70 biblioteca-escolar)) (list (crea-prestamo 201 11 5 12) (crea-prestamo 203 12 5 19) (crea-prestamo 204 13 6 13) (crea-prestamo 202 14 8 22) (crea-prestamo 206 11 12 26) (crea-prestamo 201 15 14 21) (crea-prestamo 210 12 15 18) (crea-prestamo 205 16 18 32) (crea-prestamo 212 13 20 27) (crea-prestamo 203 11 26 40) (crea-prestamo 207 14 27 #f) (crea-prestamo 210 15 30 37) (crea-prestamo 211 12 33 47) (crea-prestamo 204 16 35 49) (crea-prestamo 206 13 38 45) (crea-prestamo 215 11 41 #f) (crea-prestamo 201 14 44 58) (crea-prestamo 212 15 47 54) (crea-prestamo 205 12 50 #f) (crea-prestamo 202 16 52 66) (crea-prestamo 210 13 55 #f) (crea-prestamo 203 15 58 72) (crea-prestamo 204 11 61 75) (crea-prestamo 212 14 64 #f) (crea-prestamo 201 16 66 #f) (crea-prestamo 213 17 70 #f)))
(probar "con-prestamo en la popular: los préstamos" (base-prestamos (con-prestamo 302 53 75 biblioteca-popular)) (list (crea-prestamo 302 52 3 17) (crea-prestamo 305 51 4 11) (crea-prestamo 301 53 9 #f) (crea-prestamo 309 54 10 24) (crea-prestamo 303 52 18 25) (crea-prestamo 307 55 20 34) (crea-prestamo 305 54 22 29) (crea-prestamo 302 51 25 39) (crea-prestamo 310 52 28 #f) (crea-prestamo 308 53 30 44) (crea-prestamo 309 55 33 40) (crea-prestamo 304 51 36 50) (crea-prestamo 305 52 40 #f) (crea-prestamo 312 54 42 49) (crea-prestamo 307 51 45 #f) (crea-prestamo 308 55 48 62) (crea-prestamo 304 54 52 #f) (crea-prestamo 302 55 55 69) (crea-prestamo 302 53 75 #f)))
(probar "con-prestamo deja los libros y los socios" (let ((nueva (con-prestamo 108 4 70 biblioteca-del-barrio))) (list (equal? (base-libros nueva) (base-libros biblioteca-del-barrio)) (equal? (base-socios nueva) (base-socios biblioteca-del-barrio)))) '(#t #t))
(probar "con-prestamo deja el libro prestado" (prestado? 108 (base-prestamos (con-prestamo 108 4 70 biblioteca-del-barrio))) #t)
(probar "con-prestamo no cambia la base vieja" (let ((nueva (con-prestamo 108 4 70 biblioteca-del-barrio))) (list (length (base-prestamos biblioteca-del-barrio)) (prestado? 108 (base-prestamos biblioteca-del-barrio)))) '(10 #f))
(probar "con-prestamo de un libro prestado" (con-prestamo 106 1 80 biblioteca-del-barrio) 'ya-estaba-prestado)
(probar "con-prestamo de un libro prestado, en la escolar" (con-prestamo 201 1 80 biblioteca-escolar) 'ya-estaba-prestado)
(probar "con-prestamo de un libro prestado, en la popular" (con-prestamo 305 1 80 biblioteca-popular) 'ya-estaba-prestado)
(probar "con-prestamo en una base sin préstamos" (base-prestamos (con-prestamo 101 1 3 (crea-base (base-libros biblioteca-del-barrio) (base-socios biblioteca-del-barrio) '()))) (list (crea-prestamo 101 1 3 #f)))
(probar "con-devolucion en el barrio: los préstamos" (base-prestamos (con-devolucion 106 70 biblioteca-del-barrio)) (list (crea-prestamo 101 1 10 24) (crea-prestamo 104 2 12 20) (crea-prestamo 102 3 15 40) (crea-prestamo 105 1 26 33) (crea-prestamo 101 2 30 45) (crea-prestamo 106 3 41 70) (crea-prestamo 103 1 44 58) (crea-prestamo 104 1 52 #f) (crea-prestamo 107 2 55 63) (crea-prestamo 102 2 60 #f)))
(probar "con-devolucion un libro prestado por segunda vez: los préstamos" (base-prestamos (con-devolucion 102 61 biblioteca-del-barrio)) (list (crea-prestamo 101 1 10 24) (crea-prestamo 104 2 12 20) (crea-prestamo 102 3 15 40) (crea-prestamo 105 1 26 33) (crea-prestamo 101 2 30 45) (crea-prestamo 106 3 41 #f) (crea-prestamo 103 1 44 58) (crea-prestamo 104 1 52 #f) (crea-prestamo 107 2 55 63) (crea-prestamo 102 2 60 61)))
(probar "con-devolucion con préstamos cerrados antes del abierto: los préstamos" (base-prestamos (con-devolucion 201 70 biblioteca-escolar)) (list (crea-prestamo 201 11 5 12) (crea-prestamo 203 12 5 19) (crea-prestamo 204 13 6 13) (crea-prestamo 202 14 8 22) (crea-prestamo 206 11 12 26) (crea-prestamo 201 15 14 21) (crea-prestamo 210 12 15 18) (crea-prestamo 205 16 18 32) (crea-prestamo 212 13 20 27) (crea-prestamo 203 11 26 40) (crea-prestamo 207 14 27 #f) (crea-prestamo 210 15 30 37) (crea-prestamo 211 12 33 47) (crea-prestamo 204 16 35 49) (crea-prestamo 206 13 38 45) (crea-prestamo 215 11 41 #f) (crea-prestamo 201 14 44 58) (crea-prestamo 212 15 47 54) (crea-prestamo 205 12 50 #f) (crea-prestamo 202 16 52 66) (crea-prestamo 210 13 55 #f) (crea-prestamo 203 15 58 72) (crea-prestamo 204 11 61 75) (crea-prestamo 212 14 64 #f) (crea-prestamo 201 16 66 70)))
(probar "con-devolucion el primero abierto de la escolar: los préstamos" (base-prestamos (con-devolucion 207 68 biblioteca-escolar)) (list (crea-prestamo 201 11 5 12) (crea-prestamo 203 12 5 19) (crea-prestamo 204 13 6 13) (crea-prestamo 202 14 8 22) (crea-prestamo 206 11 12 26) (crea-prestamo 201 15 14 21) (crea-prestamo 210 12 15 18) (crea-prestamo 205 16 18 32) (crea-prestamo 212 13 20 27) (crea-prestamo 203 11 26 40) (crea-prestamo 207 14 27 68) (crea-prestamo 210 15 30 37) (crea-prestamo 211 12 33 47) (crea-prestamo 204 16 35 49) (crea-prestamo 206 13 38 45) (crea-prestamo 215 11 41 #f) (crea-prestamo 201 14 44 58) (crea-prestamo 212 15 47 54) (crea-prestamo 205 12 50 #f) (crea-prestamo 202 16 52 66) (crea-prestamo 210 13 55 #f) (crea-prestamo 203 15 58 72) (crea-prestamo 204 11 61 75) (crea-prestamo 212 14 64 #f) (crea-prestamo 201 16 66 #f)))
(probar "con-devolucion el último abierto de la popular: los préstamos" (base-prestamos (con-devolucion 304 60 biblioteca-popular)) (list (crea-prestamo 302 52 3 17) (crea-prestamo 305 51 4 11) (crea-prestamo 301 53 9 #f) (crea-prestamo 309 54 10 24) (crea-prestamo 303 52 18 25) (crea-prestamo 307 55 20 34) (crea-prestamo 305 54 22 29) (crea-prestamo 302 51 25 39) (crea-prestamo 310 52 28 #f) (crea-prestamo 308 53 30 44) (crea-prestamo 309 55 33 40) (crea-prestamo 304 51 36 50) (crea-prestamo 305 52 40 #f) (crea-prestamo 312 54 42 49) (crea-prestamo 307 51 45 #f) (crea-prestamo 308 55 48 62) (crea-prestamo 304 54 52 60) (crea-prestamo 302 55 55 69)))
(probar "con-devolucion deja el libro sin prestar" (prestado? 106 (base-prestamos (con-devolucion 106 70 biblioteca-del-barrio))) #f)
(probar "con-devolucion deja los libros y los socios" (let ((nueva (con-devolucion 106 70 biblioteca-del-barrio))) (list (equal? (base-libros nueva) (base-libros biblioteca-del-barrio)) (equal? (base-socios nueva) (base-socios biblioteca-del-barrio)))) '(#t #t))
(probar "con-devolucion no cambia la base vieja" (let ((nueva (con-devolucion 106 70 biblioteca-del-barrio))) (prestado? 106 (base-prestamos biblioteca-del-barrio))) #t)
(probar "con-devolucion de un libro devuelto" (con-devolucion 101 80 biblioteca-del-barrio) 'no-estaba-prestado)
(probar "con-devolucion de un libro nunca prestado" (con-devolucion 108 80 biblioteca-del-barrio) 'no-estaba-prestado)
(probar "con-devolucion de un código que no está" (con-devolucion 150 80 biblioteca-del-barrio) 'no-estaba-prestado)
(probar "con-devolucion de un libro devuelto, en la escolar" (con-devolucion 203 80 biblioteca-escolar) 'no-estaba-prestado)
(probar "con-devolucion de un libro nunca prestado, en la popular" (con-devolucion 306 80 biblioteca-popular) 'no-estaba-prestado)
(probar "con-devolucion en una base sin préstamos" (con-devolucion 101 3 (crea-base (base-libros biblioteca-del-barrio) (base-socios biblioteca-del-barrio) '())) 'no-estaba-prestado)
(probar "prestar y devolver" (car (reverse (base-prestamos (con-devolucion 108 75 (con-prestamo 108 4 70 biblioteca-del-barrio))))) (crea-prestamo 108 4 70 75))
(probar "devolver y volver a prestar" (prestamos-abiertos (base-prestamos (con-prestamo 106 1 72 (con-devolucion 106 70 biblioteca-del-barrio)))) (list (crea-prestamo 104 1 52 #f) (crea-prestamo 102 2 60 #f) (crea-prestamo 106 1 72 #f)))
(probar "devolver dos veces" (con-devolucion 106 75 (con-devolucion 106 70 biblioteca-del-barrio)) 'no-estaba-prestado)
