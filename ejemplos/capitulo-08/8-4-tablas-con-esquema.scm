; fuentes: HtDP2e-ej-403, DP-ej-funciones-como-relaciones
; La biblioteca como tablas con esquema: una tabla es la lista de los
; nombres de sus columnas seguida de sus filas. Pasar de los registros
; a las tablas, buscar una celda por el nombre de su columna, revisar
; el tipo de cada celda, y una función definida por extensión vista
; como una relación. Los títulos, los autores y los socios son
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

; todos?, de la sección 5.4. R5RS no la trae.
; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; Es la forma de la tabla del ejercicio 5-6-35: el encabezado primero.
; La barrera de una tabla: el esquema adelante, las filas detrás.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: tabla -> (lista-de simbolo)
(define (tabla-esquema t) (car t))
; firma: tabla -> (lista-de fila)
(define (tabla-filas t) (cdr t))

; El esquema de cada tabla: los nombres de sus columnas, en orden.
(define esquema-de-libros '(codigo titulo autor anio genero))
(define esquema-de-socios '(numero nombre barrio))
(define esquema-de-prestamos '(codigo numero salida devolucion))

; Una fila por libro, armada con los selectores, en el orden del esquema.
; firma: (lista-de libro) -> tabla
(define (tabla-de-libros libros)
  (crea-tabla esquema-de-libros
              (map (lambda (l)
                     (list (libro-codigo l) (libro-titulo l) (libro-autor l)
                           (libro-anio l) (libro-genero l)))
                   libros)))

(define libros (tabla-de-libros (base-libros biblioteca-del-barrio)))

(tabla-esquema libros)            ; ⇒ (codigo titulo autor anio genero)
(length (tabla-filas libros))     ; ⇒ 8
(car (tabla-filas libros))        ; ⇒ (101 "El faro de arena" ferreyra 1987 novela)

; Los socios y los préstamos, igual: un selector por columna.
; firma: (lista-de socio) -> tabla
(define (tabla-de-socios socios)
  (crea-tabla esquema-de-socios
              (map (lambda (s)
                     (list (socio-numero s) (socio-nombre s) (socio-barrio s)))
                   socios)))

; firma: (lista-de prestamo) -> tabla
(define (tabla-de-prestamos prestamos)
  (crea-tabla esquema-de-prestamos
              (map (lambda (p)
                     (list (prestamo-codigo p) (prestamo-numero p)
                           (prestamo-salida p) (prestamo-devolucion p)))
                   prestamos)))

(define socios (tabla-de-socios (base-socios biblioteca-del-barrio)))
(define prestamos (tabla-de-prestamos (base-prestamos biblioteca-del-barrio)))

(tabla-esquema socios)            ; ⇒ (numero nombre barrio)
(cadr (tabla-filas socios))       ; ⇒ (2 "Bruno Acosta" guadalupe)
(list-ref (tabla-filas prestamos) 5) ; ⇒ (106 3 41 #f)

; Dónde está una columna en el esquema, contando desde 0, o #f si no
; está.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (posicion-de-columna nombre esquema)
  (cond ((null? esquema) #f)
        ((eq? (car esquema) nombre) 0)
        (else (let ((en-el-resto (posicion-de-columna nombre (cdr esquema))))
                (if en-el-resto
                    (+ en-el-resto 1)
                    #f)))))

(posicion-de-columna 'codigo esquema-de-libros)    ; ⇒ 0
(posicion-de-columna 'autor esquema-de-libros)     ; ⇒ 2
(posicion-de-columna 'editorial esquema-de-libros) ; ⇒ #f

; La celda de una fila en la columna de ese nombre.
; firma: simbolo (lista-de simbolo) fila -> valor
(define (valor-en-columna nombre esquema fila)
  (list-ref fila (posicion-de-columna nombre esquema)))

(valor-en-columna 'titulo esquema-de-libros (car (tabla-filas libros)))
; ⇒ "El faro de arena"
(valor-en-columna 'anio esquema-de-libros (cadr (tabla-filas libros)))
; ⇒ 1979
(valor-en-columna 'barrio esquema-de-socios (cadr (tabla-filas socios)))
; ⇒ guadalupe

; Con los nombres, una pregunta sobre una fila no depende del lugar de
; la columna: el mismo criterio sirve en cualquier tabla que tenga una
; columna con ese nombre.
; Una fábrica de criterios de fila: el criterio recibe el esquema y la
; fila, y pregunta si la celda de esa columna es igual al valor.
; firma: simbolo valor -> ((lista-de simbolo) fila -> booleano)
(define (columna-igual-a nombre valor)
  (lambda (esquema fila)
    (equal? (valor-en-columna nombre esquema fila) valor)))

((columna-igual-a 'genero 'novela) esquema-de-libros (car (tabla-filas libros)))
; ⇒ #t
((columna-igual-a 'numero 3) esquema-de-prestamos (car (tabla-filas prestamos)))
; ⇒ #f
((columna-igual-a 'numero 3) esquema-de-socios (caddr (tabla-filas socios)))
; ⇒ #t

; El tipo de cada columna: un predicado por columna, en el orden del
; esquema. celdas-validas? recorre la fila y los predicados a la vez; si
; una de las dos listas se termina antes, la fila no tiene una celda por
; columna.
; firma: fila (lista-de (valor -> booleano)) -> booleano
(define (celdas-validas? fila tipos)
  (cond ((null? fila) (null? tipos))
        ((null? tipos) #f)
        (else (and ((car tipos) (car fila))
                   (celdas-validas? (cdr fila) (cdr tipos))))))

; firma: tabla (lista-de (valor -> booleano)) -> booleano
(define (filas-validas? tabla tipos)
  (todos? (lambda (fila) (celdas-validas? fila tipos)) (tabla-filas tabla)))

(define tipos-de-libros (list number? string? symbol? number? symbol?))

(filas-validas? libros tipos-de-libros)            ; ⇒ #t
; El autor y el título cambiados de lugar.
(filas-validas? (crea-tabla esquema-de-libros
                            (list '(109 ferreyra "El puerto de noche" 2001 novela)))
                tipos-de-libros)
; ⇒ #f
; Una fila sin autor: le falta una celda.
(filas-validas? (crea-tabla esquema-de-libros
                            (list '(110 "Sin firma" 2001 novela)))
                tipos-de-libros)
; ⇒ #f

; Una función definida por extensión, con la tabla de pares de la
; sección 3.9: los precios de un almacén.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define precio-de '((yerba . 2400) (azucar . 1300) (fideos . 1500) (aceite . 3900)))

(valor-de 'fideos precio-de 'sin-precio)          ; ⇒ 1500

; De la función a la relación: cada par (clave . valor) es una fila de
; dos celdas, y el esquema nombra las dos columnas.
; firma: (lista-de simbolo) (tabla-de a b) -> tabla
(define (tabla-de-funcion esquema funcion)
  (crea-tabla esquema
              (map (lambda (par) (list (car par) (cdr par))) funcion)))

(define precios (tabla-de-funcion '(producto precio) precio-de))

precios
; ⇒ ((producto precio) (yerba 2400) (azucar 1300) (fideos 1500) (aceite 3900))

; Y de vuelta: la primera columna es la clave, la segunda el valor.
; firma: tabla -> (tabla-de a b)
(define (funcion-de-tabla tabla)
  (map (lambda (fila) (cons (car fila) (cadr fila))) (tabla-filas tabla)))

(funcion-de-tabla precios)
; ⇒ ((yerba . 2400) (azucar . 1300) (fideos . 1500) (aceite . 3900))
(valor-de 'aceite (funcion-de-tabla precios) 'sin-precio) ; ⇒ 3900

; Una fila de libros también es un par: su car es el código y su cdr,
; el resto de la fila. Las filas de la tabla de libros ya son una tabla
; de 3.9: la función que va del código a las otras cuatro columnas.
(valor-de 103 (tabla-filas libros) 'no-esta)
; ⇒ ("La casa de los jacarandás" ferreyra 1995 novela)
(valor-de 109 (tabla-filas libros) 'no-esta)       ; ⇒ no-esta

; Con los préstamos no: el libro 101 salió dos veces, así que el código
; no es una clave, y valor-de da solo el primer préstamo. La relación
; de préstamos no es una función del código.
(valor-de 101 (tabla-filas prestamos) 'no-esta)    ; ⇒ (1 10 24)
