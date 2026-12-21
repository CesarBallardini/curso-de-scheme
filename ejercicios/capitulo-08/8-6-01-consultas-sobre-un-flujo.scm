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

; Los flujos de la sección 6.3 (dados): cabeza, cola, primeros y
; mapa-flujo, del ejemplo 6-3-flujos, y filtrar-flujo, del ejercicio
; 6-3-07.
; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; elegido-al-azar, de la sección 3.7, y pedidos-desde, del ejemplo
; 8-6-pedidos-sin-fin (dados). Un pedido es un préstamo que sale ese
; día y todavía no volvió: (crea-prestamo codigo numero dia #f).
; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

; firma: dia semilla base -> (flujo-de prestamo)
(define (pedidos-desde dia semilla b)
  (let* ((socio (elegido-al-azar (base-socios b) semilla))
         (libro (elegido-al-azar (base-libros b) (cdr socio))))
    (cons (crea-prestamo (libro-codigo (car libro))
                         (socio-numero (car socio))
                         dia
                         #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro) b)))))

; De las etapas anteriores (dadas): libro-de-codigo, del ejemplo
; 8-1-biblioteca; del-socio, del ejemplo 8-3-fabricas-de-consultas, y
; y-tambien, de la etapa 8.3; del-libro-prestado, del ejemplo
; 8-5-agrupar; plegar-derecha, de la sección 5.6, valor-de y
; sobrescrita, de la 3.9, y conteo-por, de la etapa 8.5.
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; Los pedidos de la base del barrio desde el día 61, con la semilla
; 2026, como en el ejemplo.
(define pedidos
  (pedidos-desde 61 2026 biblioteca-del-barrio))

; A. pedidos-que-cumplen: el flujo de los pedidos que cumplen el
;    criterio, en su orden. Es la selección de la etapa 8.3, sobre un
;    flujo.
;    (primeros 3 (pedidos-que-cumplen (del-socio 1) pedidos))
;    ; ⇒ ((104 1 66 #f) (102 1 69 #f) (104 1 70 #f))
; firma: (prestamo -> booleano) (flujo-de prestamo) -> (flujo-de prestamo)
(define (pedidos-que-cumplen criterio pedidos)
  ...)

; B. primer-dia-en-que: el día del primer pedido que cumple el criterio.
;    (primer-dia-en-que (del-socio 4) pedidos)
;    ; ⇒ 65
; firma: (prestamo -> booleano) (flujo-de prestamo) -> dia
(define (primer-dia-en-que criterio pedidos)
  ...)

; C. primeros-pedidos-de: los primeros n pedidos del socio numero, en
;    una lista.
;    (primeros-pedidos-de 2 3 pedidos)
;    ; ⇒ ((102 3 62 #f) (103 3 63 #f))
; firma: natural natural (flujo-de prestamo) -> (lista-de prestamo)
(define (primeros-pedidos-de n numero pedidos)
  ...)

; D. pedidos-hasta: los pedidos que salen hasta el día dado, incluido, en
;    una lista. Los días del flujo crecen: se detiene en el primer pedido
;    de un día posterior, sin mirar los que siguen.
;    (pedidos-hasta 63 pedidos)
;    ; ⇒ ((105 2 61 #f) (102 3 62 #f) (103 3 63 #f))
; firma: dia (flujo-de prestamo) -> (lista-de prestamo)
(define (pedidos-hasta dia pedidos)
  ...)

; E. conteo-hasta: el conteo de la etapa 8.5 de los pedidos que salen
;    hasta el día dado, con la clave que da clave-de. Los pares, en
;    cualquier orden.
;    (conteo-hasta 70 prestamo-numero pedidos)
;    ; ⇒ ((1 . 3) (2 . 3) (4 . 1) (3 . 3)), con los pares en cualquier orden
; firma: dia (prestamo -> c) (flujo-de prestamo) -> (tabla-de c natural)
(define (conteo-hasta dia clave-de pedidos)
  ...)
;;; solucion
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

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

; firma: dia semilla base -> (flujo-de prestamo)
(define (pedidos-desde dia semilla b)
  (let* ((socio (elegido-al-azar (base-socios b) semilla))
         (libro (elegido-al-azar (base-libros b) (cdr socio))))
    (cons (crea-prestamo (libro-codigo (car libro))
                         (socio-numero (car socio))
                         dia
                         #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro) b)))))

; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

(define pedidos
  (pedidos-desde 61 2026 biblioteca-del-barrio))

; A. Elegir filas de un flujo es filtrar-flujo.
; firma: (prestamo -> booleano) (flujo-de prestamo) -> (flujo-de prestamo)
(define (pedidos-que-cumplen criterio pedidos)
  (filtrar-flujo criterio pedidos))

; B. El día del primero de los que cumplen.
; firma: (prestamo -> booleano) (flujo-de prestamo) -> dia
(define (primer-dia-en-que criterio pedidos)
  (prestamo-salida (cabeza (pedidos-que-cumplen criterio pedidos))))

; C. Los primeros n de los pedidos del socio.
; firma: natural natural (flujo-de prestamo) -> (lista-de prestamo)
(define (primeros-pedidos-de n numero pedidos)
  (primeros n (pedidos-que-cumplen (del-socio numero) pedidos)))

; D. Mientras el día no pase del dado, el pedido entra; el primero que
;    pasa termina la lista.
; firma: dia (flujo-de prestamo) -> (lista-de prestamo)
(define (pedidos-hasta dia pedidos)
  (if (> (prestamo-salida (cabeza pedidos)) dia)
      '()
      (cons (cabeza pedidos) (pedidos-hasta dia (cola pedidos)))))

; E. Un principio finito del flujo, y el conteo de la etapa 8.5.
; firma: dia (prestamo -> c) (flujo-de prestamo) -> (tabla-de c natural)
(define (conteo-hasta dia clave-de pedidos)
  (conteo-por clave-de (pedidos-hasta dia pedidos)))
;;; alternativa con-recursion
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

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

; firma: dia semilla base -> (flujo-de prestamo)
(define (pedidos-desde dia semilla b)
  (let* ((socio (elegido-al-azar (base-socios b) semilla))
         (libro (elegido-al-azar (base-libros b) (cdr socio))))
    (cons (crea-prestamo (libro-codigo (car libro))
                         (socio-numero (car socio))
                         dia
                         #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro) b)))))

; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

(define pedidos
  (pedidos-desde 61 2026 biblioteca-del-barrio))

; A. El filtro escrito de nuevo, como en el ejercicio 6-3-07.
; firma: (prestamo -> booleano) (flujo-de prestamo) -> (flujo-de prestamo)
(define (pedidos-que-cumplen criterio pedidos)
  (if (criterio (cabeza pedidos))
      (cons (cabeza pedidos)
            (delay (pedidos-que-cumplen criterio (cola pedidos))))
      (pedidos-que-cumplen criterio (cola pedidos))))

; B. Una búsqueda: si el primero cumple, su día; si no, la del resto.
; firma: (prestamo -> booleano) (flujo-de prestamo) -> dia
(define (primer-dia-en-que criterio pedidos)
  (if (criterio (cabeza pedidos))
      (prestamo-salida (cabeza pedidos))
      (primer-dia-en-que criterio (cola pedidos))))

; C. Una recursión sobre n y sobre el flujo a la vez: un pedido del
;    socio cuenta uno; uno de otro socio se salta. Con n = 0 se detiene
;    sin buscar el siguiente.
; firma: natural natural (flujo-de prestamo) -> (lista-de prestamo)
(define (primeros-pedidos-de n numero pedidos)
  (cond ((= n 0) '())
        ((= (prestamo-numero (cabeza pedidos)) numero)
         (cons (cabeza pedidos)
               (primeros-pedidos-de (- n 1) numero (cola pedidos))))
        (else (primeros-pedidos-de n numero (cola pedidos)))))

; firma: dia (flujo-de prestamo) -> (lista-de prestamo)
(define (pedidos-hasta dia pedidos)
  (if (> (prestamo-salida (cabeza pedidos)) dia)
      '()
      (cons (cabeza pedidos) (pedidos-hasta dia (cola pedidos)))))

; E. El conteo, sumado mientras se recorre el principio del flujo, sin
;    armar la lista.
; firma: dia (prestamo -> c) (flujo-de prestamo) -> (tabla-de c natural)
(define (conteo-hasta dia clave-de pedidos)
  (if (> (prestamo-salida (cabeza pedidos)) dia)
      '()
      (let ((tabla (conteo-hasta dia clave-de (cola pedidos)))
            (clave (clave-de (cabeza pedidos))))
        (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla))))
;;; alternativa con-primeros-mientras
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

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

; firma: dia semilla base -> (flujo-de prestamo)
(define (pedidos-desde dia semilla b)
  (let* ((socio (elegido-al-azar (base-socios b) semilla))
         (libro (elegido-al-azar (base-libros b) (cdr socio))))
    (cons (crea-prestamo (libro-codigo (car libro))
                         (socio-numero (car socio))
                         dia
                         #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro) b)))))

; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

(define pedidos
  (pedidos-desde 61 2026 biblioteca-del-barrio))

; firma: (prestamo -> booleano) (flujo-de prestamo) -> (flujo-de prestamo)
(define (pedidos-que-cumplen criterio pedidos)
  (filtrar-flujo criterio pedidos))

; firma: (prestamo -> booleano) (flujo-de prestamo) -> dia
(define (primer-dia-en-que criterio pedidos)
  (prestamo-salida (cabeza (pedidos-que-cumplen criterio pedidos))))

; firma: natural natural (flujo-de prestamo) -> (lista-de prestamo)
(define (primeros-pedidos-de n numero pedidos)
  (primeros n (pedidos-que-cumplen (del-socio numero) pedidos)))

; primeros-mientras, del ejemplo 6-3-criba: los primeros elementos,
; mientras cumplan p.
; firma: (a -> booleano) (flujo-de a) -> (lista-de a)
(define (primeros-mientras p s)
  (if (p (cabeza s))
      (cons (cabeza s) (primeros-mientras p (cola s)))
      '()))

; D. Los primeros, mientras salgan hasta el día dado.
; firma: dia (flujo-de prestamo) -> (lista-de prestamo)
(define (pedidos-hasta dia pedidos)
  (primeros-mientras (lambda (p) (<= (prestamo-salida p) dia)) pedidos))

; firma: dia (prestamo -> c) (flujo-de prestamo) -> (tabla-de c natural)
(define (conteo-hasta dia clave-de pedidos)
  (conteo-por clave-de (pedidos-hasta dia pedidos)))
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
; Los primeros n de un flujo, sin pedir la cola del último.
(define (prueba-primeros n s)
  (if (= n 1)
      (list (car s))
      (cons (car s) (prueba-primeros (- n 1) (force (cdr s))))))
; Un flujo corto cuyo tercer elemento es un error: una consulta que lo
; pide calcula de más.
(define prueba-corto
  (cons (crea-prestamo 101 1 5 #f)
        (delay (cons (crea-prestamo 102 2 9 #f)
                     (delay (car '()))))))
(probar "A: los primeros 3 pedidos del socio 1" (prueba-primeros 3 (pedidos-que-cumplen (del-socio 1) (pedidos-desde 61 2026 biblioteca-del-barrio))) '((104 1 66 #f) (102 1 69 #f) (104 1 70 #f)))
(probar "A: los primeros 4 pedidos del socio 15" (prueba-primeros 4 (pedidos-que-cumplen (del-socio 15) (pedidos-desde 67 7 biblioteca-escolar))) '((203 15 84 #f) (202 15 95 #f) (203 15 120 #f) (210 15 125 #f)))
(probar "A: los primeros 5 pedidos del socio 51" (prueba-primeros 5 (pedidos-que-cumplen (del-socio 51) (pedidos-desde 1 1234 biblioteca-popular))) '((301 51 1 #f) (303 51 2 #f) (303 51 12 #f) (304 51 22 #f) (306 51 40 #f)))
(probar "A: los primeros 2 pedidos del socio 4" (prueba-primeros 2 (pedidos-que-cumplen (del-socio 4) (pedidos-desde 61 2026 biblioteca-del-barrio))) '((108 4 65 #f) (107 4 71 #f)))
(probar "A: los primeros 3 pedidos de poemas de la escolar" (prueba-primeros 3 (pedidos-que-cumplen (lambda (p) (eq? ((del-libro-prestado libro-genero biblioteca-escolar) p) 'poemas)) (pedidos-desde 67 7 biblioteca-escolar))) '((204 17 70 #f) (204 16 74 #f) (204 16 78 #f)))
(probar "A: con dos criterios juntos, en la popular" (prueba-primeros 2 (pedidos-que-cumplen (y-tambien (del-socio 53) (lambda (p) (= (prestamo-codigo p) 311))) (pedidos-desde 1 1234 biblioteca-popular))) '((311 53 9 #f) (311 53 74 #f)))
(probar "A: no calcula de más" (car (pedidos-que-cumplen (del-socio 1) prueba-corto)) '(101 1 5 #f))
(probar "A: el flujo de un criterio que cumplen todos es el mismo" (prueba-primeros 4 (pedidos-que-cumplen (lambda (p) #t) (pedidos-desde 61 2026 biblioteca-del-barrio))) '((105 2 61 #f) (102 3 62 #f) (103 3 63 #f) (102 3 64 #f)))
(probar "B: el primer día del socio 4" (primer-dia-en-que (del-socio 4) (pedidos-desde 61 2026 biblioteca-del-barrio)) 65)
(probar "B: el primer día del socio 1" (primer-dia-en-que (del-socio 1) (pedidos-desde 61 2026 biblioteca-del-barrio)) 66)
(probar "B: el primer día del socio 15" (primer-dia-en-que (del-socio 15) (pedidos-desde 67 7 biblioteca-escolar)) 84)
(probar "B: el primer día del socio 16" (primer-dia-en-que (del-socio 16) (pedidos-desde 67 7 biblioteca-escolar)) 74)
(probar "B: el primer día del socio 52" (primer-dia-en-que (del-socio 52) (pedidos-desde 1 1234 biblioteca-popular)) 7)
(probar "B: el primer día del socio 54" (primer-dia-en-que (del-socio 54) (pedidos-desde 1 1234 biblioteca-popular)) 8)
(probar "B: el primer día en que se pide el libro 101" (primer-dia-en-que (lambda (p) (= (prestamo-codigo p) 101)) (pedidos-desde 61 2026 biblioteca-del-barrio)) 82)
(probar "B: el primer día en que se pide el libro 209" (primer-dia-en-que (lambda (p) (= (prestamo-codigo p) 209)) (pedidos-desde 67 7 biblioteca-escolar)) 76)
(probar "B: el primer día en que se pide el libro 306" (primer-dia-en-que (lambda (p) (= (prestamo-codigo p) 306)) (pedidos-desde 1 1234 biblioteca-popular)) 40)
(probar "B: si el primero cumple, su día" (primer-dia-en-que (del-socio 55) (pedidos-desde 1 1234 biblioteca-popular)) 3)
(probar "B: no calcula de más" (primer-dia-en-que (del-socio 2) prueba-corto) 9)
(probar "C: los primeros 2 pedidos del socio 3" (primeros-pedidos-de 2 3 (pedidos-desde 61 2026 biblioteca-del-barrio)) '((102 3 62 #f) (103 3 63 #f)))
(probar "C: los primeros 4 pedidos del socio 4" (primeros-pedidos-de 4 4 (pedidos-desde 61 2026 biblioteca-del-barrio)) '((108 4 65 #f) (107 4 71 #f) (105 4 73 #f) (104 4 75 #f)))
(probar "C: los primeros 3 pedidos del socio 17" (primeros-pedidos-de 3 17 (pedidos-desde 67 7 biblioteca-escolar)) '((204 17 70 #f) (208 17 75 #f) (202 17 87 #f)))
(probar "C: los primeros 6 pedidos del socio 51" (primeros-pedidos-de 6 51 (pedidos-desde 1 1234 biblioteca-popular)) '((301 51 1 #f) (303 51 2 #f) (303 51 12 #f) (304 51 22 #f) (306 51 40 #f) (306 51 47 #f)))
(probar "C: el primer pedido del socio 53" (primeros-pedidos-de 1 53 (pedidos-desde 1 1234 biblioteca-popular)) '((309 53 6 #f)))
(probar "C: cero pedidos" (primeros-pedidos-de 0 2 (pedidos-desde 61 2026 biblioteca-del-barrio)) '())
(probar "D: los pedidos hasta el día 63" (pedidos-hasta 63 (pedidos-desde 61 2026 biblioteca-del-barrio)) '((105 2 61 #f) (102 3 62 #f) (103 3 63 #f)))
(probar "D: los pedidos hasta el día 75" (pedidos-hasta 75 (pedidos-desde 61 2026 biblioteca-del-barrio)) '((105 2 61 #f) (102 3 62 #f) (103 3 63 #f) (102 3 64 #f) (108 4 65 #f) (104 1 66 #f) (107 2 67 #f) (106 2 68 #f) (102 1 69 #f) (104 1 70 #f) (107 4 71 #f) (108 2 72 #f) (105 4 73 #f) (102 3 74 #f) (104 4 75 #f)))
(probar "D: los pedidos hasta el día 80" (pedidos-hasta 80 (pedidos-desde 67 7 biblioteca-escolar)) '((203 11 67 #f) (211 14 68 #f) (203 13 69 #f) (204 17 70 #f) (212 13 71 #f) (208 14 72 #f) (215 12 73 #f) (204 16 74 #f) (208 17 75 #f) (209 13 76 #f) (205 12 77 #f) (204 16 78 #f) (208 13 79 #f) (206 13 80 #f)))
(probar "D: los pedidos hasta el día 10" (pedidos-hasta 10 (pedidos-desde 1 1234 biblioteca-popular)) '((301 51 1 #f) (303 51 2 #f) (310 55 3 #f) (308 55 4 #f) (311 55 5 #f) (309 53 6 #f) (303 52 7 #f) (311 54 8 #f) (311 53 9 #f) (311 54 10 #f)))
(probar "D: un día anterior al primero da la lista vacía" (pedidos-hasta 60 (pedidos-desde 61 2026 biblioteca-del-barrio)) '())
(probar "D: el mismo día del primero da uno" (pedidos-hasta 67 (pedidos-desde 67 7 biblioteca-escolar)) '((203 11 67 #f)))
(probar "D: cuántos hasta el día 200 de la popular" (length (pedidos-hasta 200 (pedidos-desde 1 1234 biblioteca-popular))) 200)
(probar "D: no mira más allá del primer día posterior" (pedidos-hasta 7 prueba-corto) '((101 1 5 #f)))
(probar "D: sobre los pedidos de un socio, que también van por día" (pedidos-hasta 90 (pedidos-que-cumplen (del-socio 4) (pedidos-desde 61 2026 biblioteca-del-barrio))) '((108 4 65 #f) (107 4 71 #f) (105 4 73 #f) (104 4 75 #f) (101 4 82 #f)))
(define prueba-esperada-1 '((1 . 3) (2 . 3) (4 . 1) (3 . 3)))
(probar "E: el conteo por socio hasta el día 70" (prueba-mismos-pares (conteo-hasta 70 prestamo-numero (pedidos-desde 61 2026 biblioteca-del-barrio)) prueba-esperada-1) prueba-esperada-1)
(define prueba-esperada-2 '((poemas . 5) (ensayo . 9) (novela . 5) (cuentos . 11)))
(probar "E: el conteo por género hasta el día 90" (prueba-mismos-pares (conteo-hasta 90 (del-libro-prestado libro-genero biblioteca-del-barrio) (pedidos-desde 61 2026 biblioteca-del-barrio)) prueba-esperada-2) prueba-esperada-2)
(define prueba-esperada-3 '((11 . 3) (13 . 10) (16 . 4) (15 . 2) (12 . 9) (14 . 3) (17 . 3)))
(probar "E: el conteo por socio hasta el día 100" (prueba-mismos-pares (conteo-hasta 100 prestamo-numero (pedidos-desde 67 7 biblioteca-escolar)) prueba-esperada-3) prueba-esperada-3)
(define prueba-esperada-4 '((quintana . 3) (paz . 6) (soria . 4) (ibarra . 2) (ferreyra . 5) (rivas . 1) (molina . 3)))
(probar "E: el conteo por autor hasta el día 90" (prueba-mismos-pares (conteo-hasta 90 (del-libro-prestado libro-autor biblioteca-escolar) (pedidos-desde 67 7 biblioteca-escolar)) prueba-esperada-4) prueba-esperada-4)
(define prueba-esperada-5 '((308 . 3) (305 . 2) (301 . 4) (312 . 4) (302 . 1) (309 . 3) (304 . 1) (310 . 3) (311 . 6) (303 . 3)))
(probar "E: el conteo por libro hasta el día 30" (prueba-mismos-pares (conteo-hasta 30 prestamo-codigo (pedidos-desde 1 1234 biblioteca-popular)) prueba-esperada-5) prueba-esperada-5)
(define prueba-esperada-6 '((novela . 11) (ensayo . 14) (historieta . 10) (cuentos . 7) (poemas . 13) (teatro . 5)))
(probar "E: el conteo por género hasta el día 60" (prueba-mismos-pares (conteo-hasta 60 (del-libro-prestado libro-genero biblioteca-popular) (pedidos-desde 1 1234 biblioteca-popular)) prueba-esperada-6) prueba-esperada-6)
(probar "E: antes del primer día, la tabla vacía" (conteo-hasta 50 prestamo-numero (pedidos-desde 61 2026 biblioteca-del-barrio)) '())
(probar "E: no mira más allá del primer día posterior" (conteo-hasta 7 prestamo-numero prueba-corto) '((1 . 1)))
;;; contexto
; Las bases, lo de las etapas anteriores, los flujos, pedidos-desde, la
; solución de este ejercicio y los pedidos del barrio desde el día 61
; con la semilla 2026.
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

; firma: (flujo-de a) -> a
(define (cabeza s)
  (car s))

; firma: (flujo-de a) -> (flujo-de a)
(define (cola s)
  (force (cdr s)))

; firma: natural (flujo-de a) -> (lista-de a)
(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

; firma: (a -> b) (flujo-de a) -> (flujo-de b)
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; firma: (a -> booleano) (flujo-de a) -> (flujo-de a)
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))

; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

; firma: dia semilla base -> (flujo-de prestamo)
(define (pedidos-desde dia semilla b)
  (let* ((socio (elegido-al-azar (base-socios b) semilla))
         (libro (elegido-al-azar (base-libros b) (cdr socio))))
    (cons (crea-prestamo (libro-codigo (car libro))
                         (socio-numero (car socio))
                         dia
                         #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro) b)))))

; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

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

; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; A. Elegir filas de un flujo es filtrar-flujo.
; firma: (prestamo -> booleano) (flujo-de prestamo) -> (flujo-de prestamo)
(define (pedidos-que-cumplen criterio pedidos)
  (filtrar-flujo criterio pedidos))

; B. El día del primero de los que cumplen.
; firma: (prestamo -> booleano) (flujo-de prestamo) -> dia
(define (primer-dia-en-que criterio pedidos)
  (prestamo-salida (cabeza (pedidos-que-cumplen criterio pedidos))))

; C. Los primeros n de los pedidos del socio.
; firma: natural natural (flujo-de prestamo) -> (lista-de prestamo)
(define (primeros-pedidos-de n numero pedidos)
  (primeros n (pedidos-que-cumplen (del-socio numero) pedidos)))

; D. Mientras el día no pase del dado, el pedido entra; el primero que
;    pasa termina la lista.
; firma: dia (flujo-de prestamo) -> (lista-de prestamo)
(define (pedidos-hasta dia pedidos)
  (if (> (prestamo-salida (cabeza pedidos)) dia)
      '()
      (cons (cabeza pedidos) (pedidos-hasta dia (cola pedidos)))))

; E. Un principio finito del flujo, y el conteo de la etapa 8.5.
; firma: dia (prestamo -> c) (flujo-de prestamo) -> (tabla-de c natural)
(define (conteo-hasta dia clave-de pedidos)
  (conteo-por clave-de (pedidos-hasta dia pedidos)))

(define pedidos
  (pedidos-desde 61 2026 biblioteca-del-barrio))
;;; clasificar
; Sobre el flujo pedidos, que no se acaba, ¿cuáles de estas consultas
; terminan? Ninguna se ejecuta: se clasifica cada una pensando qué parte
; del flujo necesita ver.
; opciones: termina, no-termina
(primeros 10 pedidos)                                         ; ⇒ termina
; Pide diez pedidos, y primeros se detiene con n = 0.
(mapa-flujo prestamo-numero pedidos)                          ; ⇒ termina
; mapa-flujo calcula el primer socio y deja prometido el resto: el valor es un flujo, que todavía no se recorrió.
(pedidos-que-cumplen (del-socio 9) pedidos)                   ; ⇒ no-termina
; filtrar-flujo tiene que encontrar el primer pedido que cumple antes de armar el par, y el socio 9 no existe: lo busca para siempre. Que el resultado sea un flujo no alcanza: su cabeza se calcula ya.
(primer-dia-en-que (del-socio 3) pedidos)                     ; ⇒ termina
; Carla Benítez, el socio 3, pide el día 62: la búsqueda se detiene al encontrarla. Cualquier socio de la base pide alguna vez, porque cada día se sortea uno de los cuatro.
(primer-dia-en-que (del-socio 9) pedidos)                     ; ⇒ no-termina
; La misma búsqueda, de un socio que no está en la base: ningún pedido la detiene.
(pedidos-hasta 90 pedidos)                                    ; ⇒ termina
; Los días crecen, y el pedido del día 91 detiene la lista: el principio del flujo es finito.
(conteo-hasta 90 prestamo-numero pedidos)                     ; ⇒ termina
; Cuenta treinta pedidos, los de pedidos-hasta.
(pedidos-hasta 90 (pedidos-que-cumplen (del-socio 4) pedidos)) ; ⇒ termina
; Los pedidos del socio 4 también van por día, y el socio 4 sigue pidiendo después del día 90: el primero que pasa ese día detiene la lista.
(pedidos-hasta 90 (pedidos-que-cumplen (del-socio 9) pedidos)) ; ⇒ no-termina
; Antes de mirar ningún día, el filtro tiene que encontrar el primer pedido del socio 9, y no hay.
"El ranking de los socios de todos los pedidos."               ; ⇒ no-termina
; Para contar hay que ver todos los pedidos, y no se terminan. El ranking de los pedidos hasta un día, en cambio, sí termina.
"Saber si algún pedido es del libro 108."                      ; ⇒ termina
; Hay uno, el día 65, y la búsqueda se detiene en él. «¿Hay alguno?» termina cuando la respuesta es sí.
"Saber si todos los pedidos son de socios de la base."         ; ⇒ no-termina
; La respuesta es sí, pero ningún pedido lo demuestra: siempre falta ver el siguiente. «¿Son todos?» solo termina cuando la respuesta es no.
;;; predecir
(cabeza pedidos)                                               ; ⇒ (105 2 61 #f)
; El primer pedido: el libro 105, para el socio 2, el día 61, abierto.
(cdr pedidos)                                                  ; ⇒ promesa
; La cola de un flujo es una promesa: el resto de los pedidos, que nadie pidió todavía.
(prestamo-salida (cabeza (cola (cola pedidos))))               ; ⇒ 63
; Un pedido por día: el tercero sale el día 63.
(primer-dia-en-que (del-socio 4) pedidos)                      ; ⇒ 65
; Diego Funes pide por primera vez el quinto día.
(length (pedidos-hasta 90 pedidos))                            ; ⇒ 30
; Del día 61 al 90 hay treinta días, y un pedido por día.
(pedidos-hasta 50 pedidos)                                     ; ⇒ ()
; El primer pedido ya es posterior al día 50: la lista se termina antes de empezar.
(primer-dia-en-que (del-socio 9) (pedidos-desde 61 2026 biblioteca-del-barrio)) ; ⇒ no-termina
; No hay socio 9: el filtro busca para siempre. Sobre una lista, la respuesta sería un error al llegar al final; sobre un flujo no hay final.
(primeros 2 (pedidos-que-cumplen (lambda (p) (< (prestamo-salida p) 62)) (pedidos-desde 61 2026 biblioteca-del-barrio))) ; ⇒ no-termina
; Solo el pedido del día 61 sale antes del 62. Para el segundo, el filtro sigue mirando días cada vez más lejanos: el flujo no sabe que los días crecen. pedidos-hasta sí lo sabe, y se detiene.
