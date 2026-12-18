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

; filtrar y todos?, de la sección 5.4, y componer, de la 5.5.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; Las fábricas de criterios del ejemplo 8-3-fabricas-de-consultas.
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))

; firma: simbolo -> (libro -> booleano)
(define (con-autor autor)
  (lambda (l) (eq? (libro-autor l) autor)))

; firma: natural -> (libro -> booleano)
(define (publicado-antes-de anio)
  (lambda (l) (< (libro-anio l) anio)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (o-bien criterio-1 criterio-2)
  (lambda (r) (or (criterio-1 r) (criterio-2 r))))

; Las fábricas de consultas del ejercicio 8-3-01, en su solución de
; referencia.
; Elegir filas: la función que filtra con el criterio.
; firma: (a -> booleano) -> ((lista-de a) -> (lista-de a))
(define (seleccion criterio)
  (lambda (registros) (filtrar criterio registros)))

; Elegir una columna: la función que aplica el selector a cada registro.
; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (proyeccion selector)
  (lambda (registros) (map selector registros)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (y-tambien criterio-1 criterio-2)
  (lambda (r) (and (criterio-1 r) (criterio-2 r))))

; Un registro cumple la lista si cumple todos sus criterios: todos?
; recorre los criterios, y a cada uno le pasa el registro. Con la lista
; vacía, todos? da #t: acepta cualquier registro.
; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))

; La tubería entera: sacar la lista de la base, elegir las filas, elegir
; la columna y resumir. componer aplica primero la de la derecha.
; firma: (base -> (lista-de a)) (a -> booleano) (a -> b) ((lista-de b) -> c)
;        -> (base -> c)
(define (consulta registros-de criterio selector resumen)
  (componer resumen
            (componer (proyeccion selector)
                      (componer (seleccion criterio) registros-de))))

(define libros (base-libros biblioteca-del-barrio))
;;; predecir
(del-genero 'novela)                           ; ⇒ procedimiento
; La fábrica recibió el género y devolvió el criterio: una lambda que
; todavía no se aplicó a ningún libro. El intérprete escribe un
; procedimiento, no #t ni #f.
(seleccion (del-genero 'novela))               ; ⇒ procedimiento
; seleccion tampoco elige nada todavía: devuelve la función que va a
; filtrar la lista que reciba.
(map libro-codigo ((seleccion (del-genero 'novela)) libros)) ; ⇒ (101 103 106)
; Ahora sí: el operador, (seleccion (del-genero 'novela)), da una
; función, y esa función se aplica a libros. map deja solo los códigos.
((proyeccion libro-anio) ((seleccion (con-autor 'ibarra)) libros)) ; ⇒ (1979 1984)
; Se lee de adentro hacia afuera: primero los dos libros de ibarra,
; después el año de cada uno.
((componer (proyeccion libro-titulo) (seleccion (publicado-antes-de 1980))) libros)
; ⇒ ("Cuentos del río Salado" "Historia de un puerto")
; La misma tubería escrita con componer: la función de la derecha,
; seleccion, se aplica primero. Antes de 1980 hay dos libros, el 102
; (1979) y el 105 (1968).
((componer (seleccion (publicado-antes-de 1980)) (proyeccion libro-titulo)) libros)
; ⇒ error
; Las piezas en el orden equivocado: proyectar primero deja una lista de
; cadenas, y el criterio le pide el año a una cadena. libro-anio hace
; cadddr sobre "El faro de arena", que no es un par: un error. El
; criterio habla de registros, así que se elige mientras todavía hay
; registros.
((y-tambien (del-genero 'novela) (del-genero 'cuentos)) (car libros)) ; ⇒ #f
; Un libro tiene un solo género: ninguno es novela y también cuentos.
; Esta combinación no la cumple nadie; la que se quería es o-bien.
(map libro-codigo ((seleccion (o-bien (del-genero 'novela) (del-genero 'cuentos))) libros))
; ⇒ (101 102 103 106 107)
; Con o-bien, los que son de alguno de los dos géneros, en el orden de
; la lista.
((todos-los-criterios '()) (car libros))       ; ⇒ #t
; La lista vacía de criterios no le pone ninguna condición al libro:
; todos? de una lista vacía es #t.
(length ((seleccion (todos-los-criterios (list (con-autor 'ferreyra) (publicado-antes-de 1990)))) libros))
; ⇒ 1
; ferreyra tiene dos libros, de 1987 y de 1995: solo el primero es
; anterior a 1990.
(consulta base-libros (con-autor 'molina) libro-anio length) ; ⇒ procedimiento
; consulta arma la tubería, pero no la aplica: falta la base.
((consulta base-libros (con-autor 'molina) libro-anio length) biblioteca-del-barrio) ; ⇒ 2
; La tubería aplicada a la base: los libros, los dos de molina, sus
; años, y cuántos son.
((consulta base-libros (con-autor 'molina) libro-anio length) libros) ; ⇒ error
; La consulta espera la base, y recibió la lista de libros. base-libros
; de esa lista da su car, el primer libro, y el criterio se aplica a
; cada campo de ese libro: libro-autor de 101 pide el caddr de un
; número, y es un error.
((consulta base-prestamos (lambda (p) (not (prestamo-devolucion p))) prestamo-codigo (lambda (codigos) codigos)) biblioteca-del-barrio)
; ⇒ (106 104 102)
; La misma consulta sirve para los préstamos: los abiertos, sus códigos
; y, como resumen, la lista tal como está.
((proyeccion libro-titulo) '())                ; ⇒ ()
; map de la lista vacía es la lista vacía.
;;; escribir
; ? Los títulos de los libros de ferreyra: seleccion, proyeccion y
;   componer, aplicados a libros.
((componer (proyeccion libro-titulo) (seleccion (con-autor 'ferreyra))) libros)
; Primero se eligen los libros de ferreyra, y después su título. Da
; ("El faro de arena" "La casa de los jacarandás").
; ? Cuántos ensayos tiene la base del barrio, con consulta.
((consulta base-libros (del-genero 'ensayo) libro-codigo length) biblioteca-del-barrio)
; El selector no importa, porque el resumen solo cuenta: cualquiera da
; 2. Se puede escribir otro resumen equivalente, como el largo de una
; selección.
; ? Los años de las novelas anteriores a 2000, con todos-los-criterios.
((proyeccion libro-anio) ((seleccion (todos-los-criterios (list (del-genero 'novela) (publicado-antes-de 2000)))) libros))
; Las novelas son 101, 103 y 106; la de 2011 queda afuera: (1987 1995).
