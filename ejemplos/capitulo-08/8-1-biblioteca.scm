; fuentes: CA-ej-movie-database
; Una biblioteca popular: libros, socios y préstamos, tres clases de
; registro, cada una detrás de su barrera de la sección 4.1. Los títulos,
; los autores y los socios son inventados.

; Un libro: (codigo titulo autor anio genero).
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

; Un socio: (numero nombre barrio).
; firma: natural cadena simbolo -> socio
(define (crea-socio numero nombre barrio)
  (list numero nombre barrio))

; firma: socio -> natural
(define (socio-numero s) (car s))
; firma: socio -> cadena
(define (socio-nombre s) (cadr s))
; firma: socio -> simbolo
(define (socio-barrio s) (caddr s))

; Un préstamo: (codigo numero salida devolucion), el código del libro, el
; número del socio y dos días del año; la devolución es #f mientras el
; libro no volvió.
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

; La base: un registro con las tres listas.
; firma: (lista-de libro) (lista-de socio) (lista-de prestamo) -> base
(define (crea-base libros socios prestamos)
  (list libros socios prestamos))

; firma: base -> (lista-de libro)
(define (base-libros b) (car b))
; firma: base -> (lista-de socio)
(define (base-socios b) (cadr b))
; firma: base -> (lista-de prestamo)
(define (base-prestamos b) (caddr b))

; La base del texto, escrita con los constructores: ningún dato depende
; de en qué lugar de la lista va cada campo.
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

(length (base-libros biblioteca-del-barrio))   ; ⇒ 8
(car (base-socios biblioteca-del-barrio))      ; ⇒ (1 "Ana Lucero" candioti)
(libro-titulo (car (base-libros biblioteca-del-barrio))) ; ⇒ "El faro de arena"
(prestamo-devolucion (car (base-prestamos biblioteca-del-barrio))) ; ⇒ 24

; libro-de-codigo: el libro con ese código, o #f si no hay ninguno. Es
; el molde «buscar» de la cátedra, como alumno-con-legajo de la 3.2.
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

(libro-de-codigo 103 (base-libros biblioteca-del-barrio))
; ⇒ (103 "La casa de los jacarandás" ferreyra 1995 novela)
(libro-de-codigo 150 (base-libros biblioteca-del-barrio)) ; ⇒ #f

; prestamos-de-socio: los préstamos de un socio, en el orden de la lista.
; Es el molde «filtrar»: cada préstamo se agrega o se saltea.
; firma: natural (lista-de prestamo) -> (lista-de prestamo)
(define (prestamos-de-socio numero prestamos)
  (cond ((null? prestamos) '())
        ((= (prestamo-numero (car prestamos)) numero)
         (cons (car prestamos) (prestamos-de-socio numero (cdr prestamos))))
        (else (prestamos-de-socio numero (cdr prestamos)))))

(prestamos-de-socio 1 (base-prestamos biblioteca-del-barrio))
; ⇒ ((101 1 10 24) (105 1 26 33) (103 1 44 58) (104 1 52 #f))
(prestamos-de-socio 4 (base-prestamos biblioteca-del-barrio)) ; ⇒ ()

; titulos-de-prestamos: el título del libro de cada préstamo, buscado
; por su código. Es el molde «transformar».
; firma: (lista-de prestamo) (lista-de libro) -> (lista-de cadena)
(define (titulos-de-prestamos prestamos libros)
  (if (null? prestamos)
      '()
      (cons (libro-titulo (libro-de-codigo (prestamo-codigo (car prestamos)) libros))
            (titulos-de-prestamos (cdr prestamos) libros))))

; titulos-prestados-a: los títulos de todos los libros que se le
; prestaron a un socio. Cruza dos listas de la base: los préstamos dicen
; qué códigos, y los libros, qué títulos.
; firma: natural base -> (lista-de cadena)
(define (titulos-prestados-a numero b)
  (titulos-de-prestamos (prestamos-de-socio numero (base-prestamos b))
                        (base-libros b)))

(titulos-prestados-a 3 biblioteca-del-barrio)
; ⇒ ("Cuentos del río Salado" "Las islas de enfrente")
(titulos-prestados-a 4 biblioteca-del-barrio)  ; ⇒ ()

; La traza de (libro-de-codigo 102 l), con l los libros de la base: el
; primero tiene el código 101, y la búsqueda sigue en el resto, cuyo
; primero es el buscado.
(libro-de-codigo 102 (cdr (base-libros biblioteca-del-barrio)))
; ⇒ (102 "Cuentos del río Salado" ibarra 1979 cuentos)
(libro-codigo (car (cdr (base-libros biblioteca-del-barrio)))) ; ⇒ 102
