; fuentes: —
; Los pedidos de préstamo no se terminan: un flujo de pedidos, uno por
; día, sorteados con aleatorio y una semilla. Las consultas que terminan
; miran un principio del flujo; las que necesitan verlo entero, no.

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

; Los flujos de la sección 6.3: cabeza, cola, primeros y mapa-flujo (ejemplo
; 6-3-flujos), y filtrar-flujo (ejercicio 6-3-07). Un flujo es
; (cons a (delay resto)).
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

; elegido-al-azar, de la sección 3.7: un elemento de una lista no vacía,
; al azar, y la semilla que sigue. (aleatorio semilla n) es de la
; biblioteca del curso; list-ref cuenta desde 0, como aleatorio.
; firma: (lista-no-vacia-de a) semilla -> (par-de a semilla)
(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

; Un pedido es un préstamo que sale ese día y todavía no volvió:
; (crea-prestamo codigo numero dia #f). pedidos-desde sortea el socio
; con la semilla, y el libro con la semilla que dejó ese sorteo; la
; promesa guarda el día siguiente y la última semilla. Sin caso base:
; los pedidos no se acaban.
; firma: dia semilla base -> (flujo-de prestamo)
(define (pedidos-desde dia semilla b)
  (let* ((socio (elegido-al-azar (base-socios b) semilla))
         (libro (elegido-al-azar (base-libros b) (cdr socio))))
    (cons (crea-prestamo (libro-codigo (car libro))
                         (socio-numero (car socio))
                         dia
                         #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro) b)))))

; Los pedidos del barrio desde el día 61, el siguiente al del último
; préstamo de la base, con la semilla 2026.
(define pedidos
  (pedidos-desde 61 2026 biblioteca-del-barrio))

(cabeza pedidos)                    ; ⇒ (105 2 61 #f)
(primeros 5 pedidos)
; ⇒ ((105 2 61 #f) (102 3 62 #f) (103 3 63 #f) (102 3 64 #f) (108 4 65 #f))

; La misma semilla da los mismos pedidos: el flujo es un valor, y cada
; vez que se pide, es el mismo. Otra semilla da otros.
(equal? (primeros 5 pedidos)
        (primeros 5 (pedidos-desde 61 2026 biblioteca-del-barrio)))
                                    ; ⇒ #t
(primeros 3 (pedidos-desde 61 7 biblioteca-del-barrio))
; ⇒ ((101 1 61 #f) (106 3 62 #f) (101 1 63 #f))

; Elegir una columna de cada pedido es mapa-flujo con un selector: los
; socios que piden, día por día.
(primeros 12 (mapa-flujo prestamo-numero pedidos))
; ⇒ (2 3 3 3 4 1 2 2 1 1 4 2)

; La clave de la sección 8.5 que busca el dato del libro prestado sirve
; igual: el género de lo que se pide cada día. libro-de-codigo es del
; ejemplo 8-1-biblioteca, y del-libro-prestado, del 8-5-agrupar.
; firma: natural (lista-de libro) -> (o-falso libro)
(define (libro-de-codigo codigo libros)
  (cond ((null? libros) #f)
        ((= (libro-codigo (car libros)) codigo) (car libros))
        (else (libro-de-codigo codigo (cdr libros)))))

; firma: (libro -> a) base -> (prestamo -> a)
(define (del-libro-prestado selector b)
  (lambda (p)
    (selector (libro-de-codigo (prestamo-codigo p) (base-libros b)))))

(primeros 6 (mapa-flujo (del-libro-prestado libro-genero biblioteca-del-barrio)
                        pedidos))
; ⇒ (ensayo cuentos novela cuentos ensayo poemas)

; Elegir filas es filtrar-flujo con un criterio. del-socio es la fábrica
; de criterios de préstamos del ejemplo 8-3-fabricas-de-consultas.
; firma: natural -> (prestamo -> booleano)
(define (del-socio numero)
  (lambda (p) (= (prestamo-numero p) numero)))

; El primer pedido de Ana Lucero, la socia 1: el filtro salta los cinco
; pedidos de otros socios y se detiene en el sexto.
(cabeza (filtrar-flujo (del-socio 1) pedidos))   ; ⇒ (104 1 66 #f)
(primeros 3 (filtrar-flujo (del-socio 1) pedidos))
; ⇒ ((104 1 66 #f) (102 1 69 #f) (104 1 70 #f))

; El primer pedido del libro 101, uno de los que más salieron en la
; base: tarda veintidós días.
(cabeza (filtrar-flujo (lambda (p) (= (prestamo-codigo p) 101)) pedidos))
                                    ; ⇒ (101 4 82 #f)
