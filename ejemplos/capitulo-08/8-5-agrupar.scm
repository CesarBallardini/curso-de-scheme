; fuentes: —
; Resumir la biblioteca: agrupar los préstamos por una clave con un
; plegado, contar, sumar y promediar por grupo, y ordenar los grupos con
; un desempate fijado. Los títulos, los autores y los socios son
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

; filtrar, de la sección 5.4, y plegar-derecha, de la 5.6. R5RS no las
; trae.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; valor-de y sobrescrita, las tablas de pares de la sección 3.9.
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

; libro-de-codigo, del ejemplo 8-1-biblioteca.
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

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

(define prestamos (base-prestamos biblioteca-del-barrio))

; Los préstamos agrupados por socio: tres grupos, porque el socio 4 no
; se llevó ningún libro.
(define por-socio (agrupados-por prestamo-numero prestamos))

(map car por-socio)                ; ⇒ (2 1 3)
(valor-de 1 por-socio '())
; ⇒ ((101 1 10 24) (105 1 26 33) (103 1 44 58) (104 1 52 #f))
(valor-de 4 por-socio '())         ; ⇒ ()

; Con los tres últimos préstamos se ve cómo crece la tabla: el plegado
; empieza por el último, y cada préstamo va adelante de su grupo.
(agrupados-por prestamo-numero
               (list (crea-prestamo 104 1 52 #f)
                     (crea-prestamo 107 2 55 63)
                     (crea-prestamo 102 2 60 #f)))
; ⇒ ((2 (107 2 55 63) (102 2 60 #f)) (1 (104 1 52 #f)))

; La clave es cualquier función del registro. Un préstamo no tiene
; género: lo tiene su libro, que se busca por el código.
; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

((del-libro-prestado libro-genero biblioteca-del-barrio) (car prestamos))
; ⇒ novela

(define por-genero
  (agrupados-por (del-libro-prestado libro-genero biblioteca-del-barrio)
                 prestamos))

(map car por-genero)               ; ⇒ (cuentos poemas novela ensayo)

; Cada grupo cambiado por su resumen: la tabla (clave . resumen).
; firma: ((lista-de a) -> b) (tabla-de c (lista-de a)) -> (tabla-de c b)
(define (resumen-por-grupo resumen grupos)
  (map (lambda (grupo) (cons (car grupo) (resumen (cdr grupo)))) grupos))

; Contar es resumir cada grupo con length.
(define cantidad-por-genero (resumen-por-grupo length por-genero))

cantidad-por-genero
; ⇒ ((cuentos . 3) (poemas . 2) (novela . 4) (ensayo . 1))

; Sumar y promediar: los días que duró cada préstamo cerrado, por socio.
; firma: prestamo -> booleano
(define (prestamo-cerrado? p)
  (number? (prestamo-devolucion p)))

; firma: prestamo -> natural
(define (dias-de-prestamo p)
  (- (prestamo-devolucion p) (prestamo-salida p)))

; firma: (lista-de prestamo) -> natural
(define (dias-en-total ps)
  (plegar-derecha + 0 (map dias-de-prestamo ps)))

; firma: (lista-de prestamo) -> numero
(define (dias-en-promedio ps)
  (/ (dias-en-total ps) (length ps)))

(define cerrados-por-socio
  (agrupados-por prestamo-numero (filtrar prestamo-cerrado? prestamos)))

(resumen-por-grupo dias-en-total cerrados-por-socio)
; ⇒ ((2 . 31) (1 . 35) (3 . 25))
(resumen-por-grupo dias-en-promedio cerrados-por-socio)
; ⇒ ((2 . 31/3) (1 . 35/3) (3 . 25))

; El ranking de los géneros: de más préstamos a menos y, con la misma
; cantidad, en orden alfabético.
; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cantidad? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

(sort cantidad-por-genero antes-por-cantidad?)
; ⇒ ((novela . 4) (cuentos . 3) (poemas . 2) (ensayo . 1))

; Con los autores hay empates: ferreyra e ibarra tienen tres préstamos
; cada uno, molina y quintana uno.
(define cantidad-por-autor
  (resumen-por-grupo
   length
   (agrupados-por (del-libro-prestado libro-autor biblioteca-del-barrio)
                  prestamos)))

cantidad-por-autor
; ⇒ ((ibarra . 3) (soria . 2) (ferreyra . 3) (quintana . 1) (molina . 1))
(sort cantidad-por-autor antes-por-cantidad?)
; ⇒ ((ferreyra . 3) (ibarra . 3) (soria . 2) (molina . 1) (quintana . 1))

; Sin el desempate, los empatados quedan en el orden en que el plegado
; armó la tabla, porque sort no cambia el orden de dos elementos que el
; comparador no separa.
(sort cantidad-por-autor (lambda (a b) (> (cdr a) (cdr b))))
; ⇒ ((ibarra . 3) (ferreyra . 3) (soria . 2) (quintana . 1) (molina . 1))

; Un resumen también es una tabla con esquema de la sección 8.4: cada
; par es una fila de dos columnas.
; firma: (lista-de simbolo) (lista-de fila) -> tabla
(define (crea-tabla esquema filas)
  (cons esquema filas))

; firma: (lista-de simbolo) (tabla-de a b) -> tabla
(define (tabla-de-funcion esquema funcion)
  (crea-tabla esquema
              (map (lambda (par) (list (car par) (cdr par))) funcion)))

(tabla-de-funcion '(genero cantidad)
                  (sort cantidad-por-genero antes-por-cantidad?))
; ⇒ ((genero cantidad) (novela 4) (cuentos 3) (poemas 2) (ensayo 1))
