; fuentes: —
;;; contexto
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

; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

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

(define libros (base-libros biblioteca-del-barrio))
(define socios (base-socios biblioteca-del-barrio))
(define prestamos (base-prestamos biblioteca-del-barrio))
;;; predecir
(libro-titulo (car libros))                    ; ⇒ "El faro de arena"
; El primer libro de la lista, y su título con el selector: una cadena,
; que se escribe entre comillas.
(car libros)                                   ; ⇒ (101 "El faro de arena" ferreyra 1987 novela)
; El registro entero es una lista de cinco campos: el código, el título,
; el autor, el año y el género.
(socio-nombre (socio-de-numero 2 socios))      ; ⇒ "Bruno Acosta"
; socio-de-numero encuentra el registro, y el selector lee un campo.
(socio-de-numero 7 socios)                     ; ⇒ #f
; No hay socio 7: la búsqueda llega a la lista vacía y devuelve #f.
(socio-nombre (socio-de-numero 7 socios))      ; ⇒ error
; socio-nombre recibe #f y le pide el cadr: un error. Antes de leer un
; campo hay que preguntar si se encontró el registro, como nota-de-legajo
; de la sección 3.2.
(libro-titulo (libro-de-codigo 150 libros))    ; ⇒ error
; Lo mismo con un código que no está.
(socio-nombre (car libros))                    ; ⇒ "El faro de arena"
; La trampa de la regla de oro: socio-nombre aplicado a un libro no da
; error, da su segundo campo, el título. Sin etiqueta, nada impide
; aplicarle a un registro el selector de otro; solo el nombre del
; selector dice si tiene sentido.
(base-libros socios)                           ; ⇒ (1 "Ana Lucero" candioti)
; base-libros es car: aplicado a la lista de socios da el primer socio,
; no una lista de libros.
(prestamo-codigo (car (prestamos-abiertos prestamos))) ; ⇒ 106
; El primer préstamo abierto es el del libro 106, que salió el día 41.
(prestamo-devolucion (car (prestamos-abiertos prestamos))) ; ⇒ #f
; Todo préstamo abierto tiene #f en la devolución.
(length (prestamos-abiertos prestamos))        ; ⇒ 3
; Los libros 106, 104 y 102 no volvieron.
(prestado? 105 prestamos)                      ; ⇒ #f
; El 105 salió el día 26 y volvió el 33.
(socio-barrio (socio-de-numero (prestamo-numero (car (prestamos-abiertos prestamos))) socios)) ; ⇒ centro
; El primer préstamo abierto es de la socia 3, Carla Benítez, que vive en
; el centro: una consulta que cruza dos listas por el número del socio.
(libro-titulo (el-mas-antiguo (libros-de-autor 'ibarra libros))) ; ⇒ "Cuentos del río Salado"
; De los dos libros de ibarra, el de 1979 es más antiguo que el de 1984.
(el-mas-antiguo (libros-de-autor 'paz libros)) ; ⇒ #f
; No hay libros de paz en esta base: la lista es vacía, y el más antiguo,
; #f.
