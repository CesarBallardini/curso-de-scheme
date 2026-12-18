; fuentes: —
; Criterios y consultas como valores: funciones que reciben un dato y
; devuelven la pregunta que lo usa, funciones que juntan dos preguntas en
; una, y una consulta entera armada con componer, sin nombrar la lista.
; Los títulos, los autores y los socios son inventados.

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

; filtrar, de la sección 5.4; seccion-izquierda, de la 5.3; componer, de
; la 5.5. R5RS trae map, pero no estas.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

(define libros (base-libros biblioteca-del-barrio))

; Dos preguntas escritas a mano, como en la sección 8.2: solo cambia el
; género.
(map libro-codigo (filtrar (lambda (l) (eq? (libro-genero l) 'novela)) libros))
; ⇒ (101 103 106)
(map libro-codigo (filtrar (lambda (l) (eq? (libro-genero l) 'cuentos)) libros))
; ⇒ (102 107)

; Una fábrica de criterios: recibe el género y devuelve la pregunta que
; se le hace a un libro. Como mayor-que, de la sección 5.3, el nombre no
; lleva ?, porque del-genero no es un predicado: devuelve uno.
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

(procedure? (del-genero 'novela))              ; ⇒ #t
((del-genero 'novela) (car libros))            ; ⇒ #t
((del-genero 'poemas) (car libros))            ; ⇒ #f
(map libro-codigo (filtrar (del-genero 'novela) libros))
; ⇒ (101 103 106)

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; Antes de un año, sin contarlo.
; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

(map libro-codigo (filtrar (con-autor 'ibarra) libros))
; ⇒ (102 107)
(map libro-codigo (filtrar (publicado-antes-de 1985) libros))
; ⇒ (102 105 107)

; Un criterio es un valor: se puede guardar en una lista y aplicar a un
; libro cada uno de los que hay en ella.
(map (lambda (criterio) (criterio (car libros)))
     (list (del-genero 'novela) (con-autor 'ibarra) (publicado-antes-de 1990)))
; ⇒ (#t #f #t)

; o-bien junta dos criterios en uno: el que cumple quien cumple alguno
; de los dos.
; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (o-bien criterio-1 criterio-2)
  (lambda (r) (or (criterio-1 r) (criterio-2 r))))

(map libro-codigo (filtrar (o-bien (del-genero 'poemas) (del-genero 'ensayo)) libros))
; ⇒ (104 105 108)

; La misma consulta, de tres maneras: los títulos de los libros de
; ibarra o de molina.
; 1. A mano, con la pregunta escrita en una lambda.
(map libro-titulo
     (filtrar (lambda (l) (or (eq? (libro-autor l) 'ibarra)
                              (eq? (libro-autor l) 'molina)))
              libros))
; ⇒ ("Cuentos del río Salado" "Historia de un puerto" "Noches de laguna" "El jardín de los números")

; 2. Con la pregunta armada por las fábricas.
(map libro-titulo (filtrar (o-bien (con-autor 'ibarra) (con-autor 'molina)) libros))
; ⇒ ("Cuentos del río Salado" "Historia de un puerto" "Noches de laguna" "El jardín de los números")

; 3. Como una tubería de funciones, sin nombrar la lista: primero elegir
;    las filas, después la columna. componer aplica primero la de la
;    derecha.
; firma: (lista-de libro) -> (lista-de cadena)
(define titulos-de-ibarra-o-molina
  (componer (seccion-izquierda map libro-titulo)
            (seccion-izquierda filtrar (o-bien (con-autor 'ibarra) (con-autor 'molina)))))

(titulos-de-ibarra-o-molina libros)
; ⇒ ("Cuentos del río Salado" "Historia de un puerto" "Noches de laguna" "El jardín de los números")

; La tubería crece por los dos extremos: adelante, la lista que sale de
; la base; atrás, un resumen.
((componer titulos-de-ibarra-o-molina base-libros) biblioteca-del-barrio)
; ⇒ ("Cuentos del río Salado" "Historia de un puerto" "Noches de laguna" "El jardín de los números")
((componer length (componer titulos-de-ibarra-o-molina base-libros)) biblioteca-del-barrio)
; ⇒ 4

; Otra tubería, sobre los préstamos: cuántos tiene el socio 1. La
; fábrica del-socio da el criterio de un préstamo.
; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; firma: base -> natural
(define prestamos-del-socio-1
  (componer length
            (componer (seccion-izquierda filtrar (del-socio 1))
                      base-prestamos)))

(prestamos-del-socio-1 biblioteca-del-barrio)  ; ⇒ 4
