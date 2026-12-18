; fuentes: CA-7.22, CA-7.23
; Las consultas de la sección 8.1, escritas otra vez sin recursión:
; elegir filas es filtrar, elegir columnas es map con un selector, y
; resumir es un plegado. Los títulos, los autores y los socios son
; inventados.

; Las barreras de los tres registros y de la base (ejemplo
; 8-1-biblioteca).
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

; filtrar y alguno?, de la sección 5.4, y los dos plegados, de la 5.6.
; R5RS trae map, pero no estos.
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

; Las tres listas de la base, con nombre, para escribir menos.
(define libros (base-libros biblioteca-del-barrio))
(define prestamos (base-prestamos biblioteca-del-barrio))

; Elegir filas: filtrar hace la pregunta a cada libro. La pregunta es
; una lambda que recibe un libro y ve el año que recibió la consulta.
; firma: natural (lista-de libro) -> (lista-de libro)
(define (libros-del-anio anio libros)
  (filtrar (lambda (l) (= (libro-anio l) anio)) libros))

(libros-del-anio 1984 libros)        ; ⇒ ((107 "Noches de laguna" ibarra 1984 cuentos))
(libros-del-anio 1990 libros)        ; ⇒ ()

; libros-de-autor, de la sección 8.1, en una línea.
; firma: simbolo (lista-de libro) -> (lista-de libro)
(define (libros-de-autor autor libros)
  (filtrar (lambda (l) (eq? (libro-autor l) autor)) libros))

(libros-de-autor 'molina libros)
; ⇒ ((105 "Historia de un puerto" molina 1968 ensayo) (108 "El jardín de los números" molina 1999 ensayo))

; firma: simbolo (lista-de libro) -> (lista-de libro)
(define (libros-del-genero genero libros)
  (filtrar (lambda (l) (eq? (libro-genero l) genero)) libros))

(libros-del-genero 'cuentos libros)
; ⇒ ((102 "Cuentos del río Salado" ibarra 1979 cuentos) (107 "Noches de laguna" ibarra 1984 cuentos))

; Los libros de cualquiera de varios autores: memq, de la sección 1.6,
; busca el autor en la lista. Devuelve una lista o #f, y filtrar solo
; pregunta si es falso.
; firma: (lista-de simbolo) (lista-de libro) -> (lista-de libro)
(define (libros-de-autores autores libros)
  (filtrar (lambda (l) (memq (libro-autor l) autores)) libros))

(map libro-codigo (libros-de-autores '(soria quintana) libros)) ; ⇒ (104 106)

; Elegir columnas: map aplica un selector a cada registro.
(map libro-titulo (libros-de-autor 'ferreyra libros))
; ⇒ ("El faro de arena" "La casa de los jacarandás")

; Las dos cosas juntas, con la pregunta como argumento: los títulos de
; los libros que cumplen un criterio.
; firma: (libro -> booleano) (lista-de libro) -> (lista-de cadena)
(define (titulos-que-cumplen criterio libros)
  (map libro-titulo (filtrar criterio libros)))

(titulos-que-cumplen (lambda (l) (< (libro-anio l) 1985)) libros)
; ⇒ ("Cuentos del río Salado" "Historia de un puerto" "Noches de laguna")
(titulos-que-cumplen (lambda (l) (eq? (libro-genero l) 'teatro)) libros) ; ⇒ ()

; Las otras consultas de la sección 8.1. prestamo-abierto? es la
; auxiliar del ejercicio 8-1-01.
; firma: prestamo -> booleano
(define (prestamo-abierto? p)
  (not (prestamo-devolucion p)))

; firma: (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-abiertos prestamos)
  (filtrar prestamo-abierto? prestamos))

(prestamos-abiertos prestamos)       ; ⇒ ((106 3 41 #f) (104 1 52 #f) (102 2 60 #f))

; firma: natural (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-de-socio numero prestamos)
  (filtrar (lambda (p) (= (prestamo-numero p) numero)) prestamos))

(prestamos-de-socio 1 prestamos)
; ⇒ ((101 1 10 24) (105 1 26 33) (103 1 44 58) (104 1 52 #f))

; Buscar: los libros con ese código, y el primero, si hay alguno.
; filtrar recorre la lista entera aunque el buscado sea el primero.
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (let ((encontrados (filtrar (lambda (l) (= (libro-codigo l) codigo)) libros)))
    (if (null? encontrados)
        #f
        (car encontrados))))

(libro-de-codigo 103 libros)         ; ⇒ (103 "La casa de los jacarandás" ferreyra 1995 novela)
(libro-de-codigo 150 libros)         ; ⇒ #f

; prestado?: si alguno de los préstamos es de ese libro y está abierto.
; firma: natural (lista-de prestamo) -> booleano
(define (prestado? codigo prestamos)
  (alguno? (lambda (p) (and (= (prestamo-codigo p) codigo)
                            (prestamo-abierto? p)))
           prestamos))

(prestado? 102 prestamos)            ; ⇒ #t
(prestado? 101 prestamos)            ; ⇒ #f

; titulos-prestados-a, de la sección 8.1: los préstamos del socio, y
; map cambia cada uno por el título de su libro.
; firma: natural base -> (lista-de cadena)
(define (titulos-prestados-a numero b)
  (map (lambda (p) (libro-titulo (libro-de-codigo (prestamo-codigo p) (base-libros b))))
       (prestamos-de-socio numero (base-prestamos b))))

(titulos-prestados-a 3 biblioteca-del-barrio)
; ⇒ ("Cuentos del río Salado" "Las islas de enfrente")
(titulos-prestados-a 4 biblioteca-del-barrio) ; ⇒ ()

; Resumir: un plegado junta los valores de una columna en uno. Los días
; que estuvo afuera cada libro devuelto, y su total: elegir filas, elegir
; una columna calculada y sumar.
; firma: prestamo -> natural
(define (dias-afuera p)
  (- (prestamo-devolucion p) (prestamo-salida p)))

(map dias-afuera (filtrar (lambda (p) (not (prestamo-abierto? p))) prestamos))
; ⇒ (14 8 25 7 15 14 8)
(plegar-derecha + 0 (map dias-afuera (filtrar (lambda (p) (not (prestamo-abierto? p))) prestamos)))
; ⇒ 91

; Contar es otro resumen: length, o un plegado que suma 1 por fila.
(length (prestamos-abiertos prestamos)) ; ⇒ 3
(plegar-derecha (lambda (p cuantos) (+ cuantos 1)) 0 (prestamos-abiertos prestamos)) ; ⇒ 3

; El año del libro más nuevo: max no tiene neutro, así que el plegado
; parte del primer año, como maximo en el ejemplo 5-6-registros.
(let ((anios (map libro-anio libros)))
  (plegar-izquierda max (car anios) (cdr anios))) ; ⇒ 2011
