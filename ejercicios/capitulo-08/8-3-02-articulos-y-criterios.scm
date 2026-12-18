; fuentes: FRBA08-G5-3
;;; propuesto
; Un artículo: (titulo seccion texto). El título es una cadena, la
; sección un símbolo, y el texto, la lista de sus palabras, cada una un
; símbolo.
; firma: cadena simbolo (lista-de simbolo) -> articulo
(define (crea-articulo titulo seccion texto)
  (list titulo seccion texto))

; firma: articulo -> cadena
(define (articulo-titulo a) (car a))
; firma: articulo -> simbolo
(define (articulo-seccion a) (cadr a))
; firma: articulo -> (lista-de simbolo)
(define (articulo-texto a) (caddr a))

; Los artículos del diario del lunes. Los títulos y los textos son
; inventados.
(define diario-del-lunes
  (list (crea-articulo "Llueve en la costa" 'clima
                       '(la lluvia sigue sobre la costa y el arroyo crece cada noche))
        (crea-articulo "Abre la feria del libro" 'cultura
                       '(la feria del libro abre hoy con cien puestos y talleres para chicos))
        (crea-articulo "Gana el club del puerto" 'deportes
                       '(el club del puerto gana el partido con dos goles en el segundo tiempo))
        (crea-articulo "Otra feria en la costa" 'cultura
                       '(la costa tiene otra feria del libro con cien puestos y talleres para chicos))
        (crea-articulo "Sube el arroyo" 'clima
                       '(el arroyo sube y la lluvia sigue))))

; filtrar y todos?, de la sección 5.4, y todos-los-criterios, del
; ejercicio 8-3-01 (dadas).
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

; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))

; pertenece? e interseccion, del ejemplo 3-8-interseccion, y sin-repetidos,
; del 3-9-frecuencias (dadas).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; A. Tres fábricas de criterios: de-la-seccion (los artículos de esa
;    sección), con-la-palabra (los que tienen esa palabra en el texto) y
;    con-mas-palabras-que (los de más de n palabras).
;    (map articulo-titulo (filtrar (con-la-palabra 'arroyo) diario-del-lunes))
;    ; ⇒ ("Llueve en la costa" "Sube el arroyo")
; firma: simbolo -> (articulo -> booleano)
(define (de-la-seccion seccion)
  ...)

; firma: simbolo -> (articulo -> booleano)
(define (con-la-palabra palabra)
  ...)

; firma: natural -> (articulo -> booleano)
(define (con-mas-palabras-que n)
  ...)

; B. titulos-que-cumplen: los títulos de los artículos que cumplen un
;    criterio; titulos-que-cumplen-todos: los de los que cumplen todos los
;    criterios de una lista. En el orden del diario.
;    (titulos-que-cumplen-todos (list (de-la-seccion 'cultura)
;                                     (con-la-palabra 'costa))
;                               diario-del-lunes)
;    ; ⇒ ("Otra feria en la costa")
; firma: (articulo -> booleano) (lista-de articulo) -> (lista-de cadena)
(define (titulos-que-cumplen criterio articulos)
  ...)

; firma: (lista-de (articulo -> booleano)) (lista-de articulo)
;        -> (lista-de cadena)
(define (titulos-que-cumplen-todos criterios articulos)
  ...)

; C. articulo-sin-palabra: el mismo artículo, sin ninguna aparición de
;    la palabra en su texto.
;    (articulo-sin-palabra 'la (list-ref diario-del-lunes 4))
;    ; ⇒ ("Sube el arroyo" clima (el arroyo sube y lluvia sigue))
; firma: simbolo articulo -> articulo
(define (articulo-sin-palabra palabra articulo)
  ...)

; D. articulo-truncado: el mismo artículo, con solo las primeras n
;    palabras de su texto (todas, si tiene menos).
;    (articulo-truncado 3 (list-ref diario-del-lunes 4))
;    ; ⇒ ("Sube el arroyo" clima (el arroyo sube))
; firma: natural articulo -> articulo
(define (articulo-truncado n articulo)
  ...)

; E. plagio?: si los dos artículos tienen al menos n palabras en común,
;    contando cada palabra una sola vez aunque se repita.
;    (plagio? 10 (list-ref diario-del-lunes 1) (list-ref diario-del-lunes 3))
;    ; ⇒ #t
; firma: natural articulo articulo -> booleano
(define (plagio? n a b)
  ...)
;;; solucion
; Un artículo: (titulo seccion texto). El título es una cadena, la
; sección un símbolo, y el texto, la lista de sus palabras, cada una un
; símbolo.
; firma: cadena simbolo (lista-de simbolo) -> articulo
(define (crea-articulo titulo seccion texto)
  (list titulo seccion texto))

; firma: articulo -> cadena
(define (articulo-titulo a) (car a))
; firma: articulo -> simbolo
(define (articulo-seccion a) (cadr a))
; firma: articulo -> (lista-de simbolo)
(define (articulo-texto a) (caddr a))

; filtrar y todos?, de la sección 5.4, y todos-los-criterios, del
; ejercicio 8-3-01 (dadas).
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

; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))

; pertenece? e interseccion, del ejemplo 3-8-interseccion, y sin-repetidos,
; del 3-9-frecuencias (dadas).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: simbolo -> (articulo -> booleano)
(define (de-la-seccion seccion)
  (lambda (a) (eq? (articulo-seccion a) seccion)))

; memq devuelve una lista o #f: para filtrar, cualquier valor que no sea
; #f cuenta como verdadero.
; firma: simbolo -> (articulo -> booleano)
(define (con-la-palabra palabra)
  (lambda (a) (memq palabra (articulo-texto a))))

; firma: natural -> (articulo -> booleano)
(define (con-mas-palabras-que n)
  (lambda (a) (> (length (articulo-texto a)) n)))

; firma: (articulo -> booleano) (lista-de articulo) -> (lista-de cadena)
(define (titulos-que-cumplen criterio articulos)
  (map articulo-titulo (filtrar criterio articulos)))

; La lista de criterios se vuelve un solo criterio.
; firma: (lista-de (articulo -> booleano)) (lista-de articulo)
;        -> (lista-de cadena)
(define (titulos-que-cumplen-todos criterios articulos)
  (titulos-que-cumplen (todos-los-criterios criterios) articulos))

; Cambiar un campo es construir otro registro: el texto nuevo es el
; viejo sin las palabras iguales a la quitada, y el título y la sección
; se copian.
; firma: simbolo articulo -> articulo
(define (articulo-sin-palabra palabra articulo)
  (crea-articulo (articulo-titulo articulo)
                 (articulo-seccion articulo)
                 (filtrar (lambda (p) (not (eq? p palabra)))
                          (articulo-texto articulo))))

; primeras: las primeras n palabras, o todas si hay menos.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeras n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeras (- n 1) (cdr l)))))

; firma: natural articulo -> articulo
(define (articulo-truncado n articulo)
  (crea-articulo (articulo-titulo articulo)
                 (articulo-seccion articulo)
                 (primeras n (articulo-texto articulo))))

; Las palabras de a, cada una una vez, que también están en b.
; firma: natural articulo articulo -> booleano
(define (plagio? n a b)
  (>= (length (interseccion (sin-repetidos (articulo-texto a))
                            (articulo-texto b)))
      n))
;;; alternativa con-lo-dado
; Un artículo: (titulo seccion texto). El título es una cadena, la
; sección un símbolo, y el texto, la lista de sus palabras, cada una un
; símbolo.
; firma: cadena simbolo (lista-de simbolo) -> articulo
(define (crea-articulo titulo seccion texto)
  (list titulo seccion texto))

; firma: articulo -> cadena
(define (articulo-titulo a) (car a))
; firma: articulo -> simbolo
(define (articulo-seccion a) (cadr a))
; firma: articulo -> (lista-de simbolo)
(define (articulo-texto a) (caddr a))

; filtrar y todos?, de la sección 5.4, y todos-los-criterios, del
; ejercicio 8-3-01 (dadas).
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

; firma: (lista-de (a -> booleano)) -> (a -> booleano)
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))

; pertenece? e interseccion, del ejemplo 3-8-interseccion, y sin-repetidos,
; del 3-9-frecuencias (dadas).
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: simbolo -> (articulo -> booleano)
(define (de-la-seccion seccion)
  (lambda (a) (eq? (articulo-seccion a) seccion)))

; memq devuelve una lista o #f: para filtrar, cualquier valor que no sea
; #f cuenta como verdadero.
; firma: simbolo -> (articulo -> booleano)
(define (con-la-palabra palabra)
  (lambda (a) (memq palabra (articulo-texto a))))

; firma: natural -> (articulo -> booleano)
(define (con-mas-palabras-que n)
  (lambda (a) (> (length (articulo-texto a)) n)))

; firma: (articulo -> booleano) (lista-de articulo) -> (lista-de cadena)
(define (titulos-que-cumplen criterio articulos)
  (map articulo-titulo (filtrar criterio articulos)))

; Sin todos-los-criterios: un artículo pasa si todos? los criterios lo
; aceptan, pregunta escrita en el lugar.
; firma: (lista-de (articulo -> booleano)) (lista-de articulo)
;        -> (lista-de cadena)
(define (titulos-que-cumplen-todos criterios articulos)
  (titulos-que-cumplen (lambda (a) (todos? (lambda (c) (c a)) criterios))
                       articulos))

; El texto sin la palabra es sin-todos, del ejemplo 3-9-frecuencias, que
; ya está en el bloque.
; firma: simbolo articulo -> articulo
(define (articulo-sin-palabra palabra articulo)
  (crea-articulo (articulo-titulo articulo)
                 (articulo-seccion articulo)
                 (sin-todos palabra (articulo-texto articulo))))

; primeras: las primeras n palabras, o todas si hay menos.
; firma: natural (lista-de a) -> (lista-de a)
(define (primeras n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeras (- n 1) (cdr l)))))

; firma: natural articulo -> articulo
(define (articulo-truncado n articulo)
  (crea-articulo (articulo-titulo articulo)
                 (articulo-seccion articulo)
                 (primeras n (articulo-texto articulo))))

; Las palabras distintas de a que pertenecen a b, con filtrar.
; firma: natural articulo articulo -> booleano
(define (plagio? n a b)
  (>= (length (filtrar (lambda (p) (memq p (articulo-texto b)))
                       (sin-repetidos (articulo-texto a))))
      n))
;;; pruebas
(define diario-del-lunes
  (list (crea-articulo "Llueve en la costa" 'clima
                       '(la lluvia sigue sobre la costa y el arroyo crece cada noche))
        (crea-articulo "Abre la feria del libro" 'cultura
                       '(la feria del libro abre hoy con cien puestos y talleres para chicos))
        (crea-articulo "Gana el club del puerto" 'deportes
                       '(el club del puerto gana el partido con dos goles en el segundo tiempo))
        (crea-articulo "Otra feria en la costa" 'cultura
                       '(la costa tiene otra feria del libro con cien puestos y talleres para chicos))
        (crea-articulo "Sube el arroyo" 'clima
                       '(el arroyo sube y la lluvia sigue))))
(define diario-del-martes
  (list (crea-articulo "Vuelve el tren al puerto" 'ciudad
                       '(el tren vuelve al puerto y el barrio lo espera con una fiesta))
        (crea-articulo "Fe de erratas" 'avisos
                       '())
        (crea-articulo "Gana el club de la costa" 'deportes
                       '(el club de la costa gana el partido con un gol en el primer tiempo))
        (crea-articulo "Clima de la semana" 'clima
                       '(sigue la lluvia y el arroyo sube en la costa))
        (crea-articulo "Tren y fiesta" 'ciudad
                       '(una fiesta en el puerto para el tren que vuelve al barrio))))
(probar "de-la-seccion devuelve un procedimiento" (procedure? (de-la-seccion 'clima)) #t)
(probar "con-la-palabra devuelve un procedimiento" (procedure? (con-la-palabra 'arroyo)) #t)
(probar "con-mas-palabras-que devuelve un procedimiento" (procedure? (con-mas-palabras-que 3)) #t)
(probar "de-la-seccion clima, en diario-del-lunes" (map articulo-titulo (filtrar (de-la-seccion 'clima) diario-del-lunes)) '("Llueve en la costa" "Sube el arroyo"))
(probar "de-la-seccion cultura, en diario-del-lunes" (map articulo-titulo (filtrar (de-la-seccion 'cultura) diario-del-lunes)) '("Abre la feria del libro" "Otra feria en la costa"))
(probar "de-la-seccion deportes, en diario-del-lunes" (map articulo-titulo (filtrar (de-la-seccion 'deportes) diario-del-lunes)) '("Gana el club del puerto"))
(probar "con-la-palabra arroyo, en diario-del-lunes" (map articulo-titulo (filtrar (con-la-palabra 'arroyo) diario-del-lunes)) '("Llueve en la costa" "Sube el arroyo"))
(probar "con-la-palabra fiesta, en diario-del-lunes" (map articulo-titulo (filtrar (con-la-palabra 'fiesta) diario-del-lunes)) '())
(probar "con-la-palabra puerto, en diario-del-lunes" (map articulo-titulo (filtrar (con-la-palabra 'puerto) diario-del-lunes)) '("Gana el club del puerto"))
(probar "con-mas-palabras-que 0, en diario-del-lunes" (map articulo-titulo (filtrar (con-mas-palabras-que 0) diario-del-lunes)) '("Llueve en la costa" "Abre la feria del libro" "Gana el club del puerto" "Otra feria en la costa" "Sube el arroyo"))
(probar "con-mas-palabras-que 12, en diario-del-lunes" (map articulo-titulo (filtrar (con-mas-palabras-que 12) diario-del-lunes)) '("Abre la feria del libro" "Gana el club del puerto" "Otra feria en la costa"))
(probar "de-la-seccion clima, en diario-del-martes" (map articulo-titulo (filtrar (de-la-seccion 'clima) diario-del-martes)) '("Clima de la semana"))
(probar "de-la-seccion cultura, en diario-del-martes" (map articulo-titulo (filtrar (de-la-seccion 'cultura) diario-del-martes)) '())
(probar "de-la-seccion deportes, en diario-del-martes" (map articulo-titulo (filtrar (de-la-seccion 'deportes) diario-del-martes)) '("Gana el club de la costa"))
(probar "con-la-palabra arroyo, en diario-del-martes" (map articulo-titulo (filtrar (con-la-palabra 'arroyo) diario-del-martes)) '("Clima de la semana"))
(probar "con-la-palabra fiesta, en diario-del-martes" (map articulo-titulo (filtrar (con-la-palabra 'fiesta) diario-del-martes)) '("Vuelve el tren al puerto" "Tren y fiesta"))
(probar "con-la-palabra puerto, en diario-del-martes" (map articulo-titulo (filtrar (con-la-palabra 'puerto) diario-del-martes)) '("Vuelve el tren al puerto" "Tren y fiesta"))
(probar "con-mas-palabras-que 0, en diario-del-martes" (map articulo-titulo (filtrar (con-mas-palabras-que 0) diario-del-martes)) '("Vuelve el tren al puerto" "Gana el club de la costa" "Clima de la semana" "Tren y fiesta"))
(probar "con-mas-palabras-que 12, en diario-del-martes" (map articulo-titulo (filtrar (con-mas-palabras-que 12) diario-del-martes)) '("Vuelve el tren al puerto" "Gana el club de la costa"))
(probar "con-mas-palabras-que: un texto de 7 palabras no tiene más de 7" (if ((con-mas-palabras-que 7) '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue))) #t #f) #f)
(probar "con-la-palabra en un texto vacío" (if ((con-la-palabra 'el) '("Fe de erratas" avisos ())) #t #f) #f)
(probar "titulos-que-cumplen con la palabra lluvia, en diario-del-lunes" (titulos-que-cumplen (con-la-palabra 'lluvia) diario-del-lunes) '("Llueve en la costa" "Sube el arroyo"))
(probar "titulos-que-cumplen-todos sin criterios da todos, en diario-del-lunes" (titulos-que-cumplen-todos '() diario-del-lunes) '("Llueve en la costa" "Abre la feria del libro" "Gana el club del puerto" "Otra feria en la costa" "Sube el arroyo"))
(probar "titulos-que-cumplen-todos con tres criterios, en diario-del-lunes" (titulos-que-cumplen-todos (list (con-la-palabra 'el) (con-la-palabra 'la) (con-mas-palabras-que 8)) diario-del-lunes) '("Llueve en la costa"))
(probar "titulos-que-cumplen con la palabra lluvia, en diario-del-martes" (titulos-que-cumplen (con-la-palabra 'lluvia) diario-del-martes) '("Clima de la semana"))
(probar "titulos-que-cumplen-todos sin criterios da todos, en diario-del-martes" (titulos-que-cumplen-todos '() diario-del-martes) '("Vuelve el tren al puerto" "Fe de erratas" "Gana el club de la costa" "Clima de la semana" "Tren y fiesta"))
(probar "titulos-que-cumplen-todos con tres criterios, en diario-del-martes" (titulos-que-cumplen-todos (list (con-la-palabra 'el) (con-la-palabra 'la) (con-mas-palabras-que 8)) diario-del-martes) '("Gana el club de la costa" "Clima de la semana"))
(probar "titulos-que-cumplen-todos: cultura y costa, el lunes" (titulos-que-cumplen-todos (list (de-la-seccion 'cultura) (con-la-palabra 'costa)) diario-del-lunes) '("Otra feria en la costa"))
(probar "titulos-que-cumplen-todos con criterios que no se cumplen juntos" (titulos-que-cumplen-todos (list (de-la-seccion 'clima) (de-la-seccion 'cultura)) diario-del-lunes) '())
(probar "titulos-que-cumplen-todos de un diario vacío" (titulos-que-cumplen-todos (list (de-la-seccion 'clima)) '()) '())
(probar "articulo-sin-palabra la, que está dos veces" (articulo-sin-palabra 'la '("Llueve en la costa" clima (la lluvia sigue sobre la costa y el arroyo crece cada noche))) '("Llueve en la costa" clima (lluvia sigue sobre costa y el arroyo crece cada noche)))
(probar "articulo-sin-palabra el, el martes" (articulo-sin-palabra 'el '("Vuelve el tren al puerto" ciudad (el tren vuelve al puerto y el barrio lo espera con una fiesta))) '("Vuelve el tren al puerto" ciudad (tren vuelve al puerto y barrio lo espera con una fiesta)))
(probar "articulo-sin-palabra de una palabra que no está" (articulo-sin-palabra 'tren '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue))) '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue)))
(probar "articulo-sin-palabra de un texto vacío" (articulo-sin-palabra 'el '("Fe de erratas" avisos ())) '("Fe de erratas" avisos ()))
(probar "articulo-sin-palabra conserva título y sección" (list (articulo-titulo (articulo-sin-palabra 'club '("Gana el club del puerto" deportes (el club del puerto gana el partido con dos goles en el segundo tiempo)))) (articulo-seccion (articulo-sin-palabra 'club '("Gana el club del puerto" deportes (el club del puerto gana el partido con dos goles en el segundo tiempo))))) '("Gana el club del puerto" deportes))
(probar "articulo-truncado a 3 palabras" (articulo-truncado 3 '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue))) '("Sube el arroyo" clima (el arroyo sube)))
(probar "articulo-truncado a 5 palabras, el martes" (articulo-truncado 5 '("Clima de la semana" clima (sigue la lluvia y el arroyo sube en la costa))) '("Clima de la semana" clima (sigue la lluvia y el)))
(probar "articulo-truncado a 0 palabras" (articulo-truncado 0 '("Gana el club del puerto" deportes (el club del puerto gana el partido con dos goles en el segundo tiempo))) '("Gana el club del puerto" deportes ()))
(probar "articulo-truncado a más palabras de las que tiene" (articulo-truncado 20 '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue))) '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue)))
(probar "articulo-truncado de un texto vacío" (articulo-truncado 4 '("Fe de erratas" avisos ())) '("Fe de erratas" avisos ()))
(probar "plagio? 11: las dos ferias" (plagio? 11 '("Abre la feria del libro" cultura (la feria del libro abre hoy con cien puestos y talleres para chicos)) '("Otra feria en la costa" cultura (la costa tiene otra feria del libro con cien puestos y talleres para chicos))) #t)
(probar "plagio? 12: las dos ferias" (plagio? 12 '("Abre la feria del libro" cultura (la feria del libro abre hoy con cien puestos y talleres para chicos)) '("Otra feria en la costa" cultura (la costa tiene otra feria del libro con cien puestos y talleres para chicos))) #f)
(probar "plagio? 6: la lluvia, con la palabra la dos veces" (plagio? 6 '("Llueve en la costa" clima (la lluvia sigue sobre la costa y el arroyo crece cada noche)) '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue))) #t)
(probar "plagio? 7: la lluvia, con la palabra la dos veces" (plagio? 7 '("Llueve en la costa" clima (la lluvia sigue sobre la costa y el arroyo crece cada noche)) '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue))) #f)
(probar "plagio? 8: los dos trenes" (plagio? 8 '("Vuelve el tren al puerto" ciudad (el tren vuelve al puerto y el barrio lo espera con una fiesta)) '("Tren y fiesta" ciudad (una fiesta en el puerto para el tren que vuelve al barrio))) #t)
(probar "plagio? 9: los dos trenes" (plagio? 9 '("Vuelve el tren al puerto" ciudad (el tren vuelve al puerto y el barrio lo espera con una fiesta)) '("Tren y fiesta" ciudad (una fiesta en el puerto para el tren que vuelve al barrio))) #f)
(probar "plagio? 7: los dos partidos" (plagio? 7 '("Gana el club del puerto" deportes (el club del puerto gana el partido con dos goles en el segundo tiempo)) '("Gana el club de la costa" deportes (el club de la costa gana el partido con un gol en el primer tiempo))) #t)
(probar "plagio? 8: los dos partidos" (plagio? 8 '("Gana el club del puerto" deportes (el club del puerto gana el partido con dos goles en el segundo tiempo)) '("Gana el club de la costa" deportes (el club de la costa gana el partido con un gol en el primer tiempo))) #f)
(probar "plagio? es simétrico" (plagio? 6 '("Sube el arroyo" clima (el arroyo sube y la lluvia sigue)) '("Llueve en la costa" clima (la lluvia sigue sobre la costa y el arroyo crece cada noche))) #t)
(probar "plagio? con un texto vacío y n positivo" (plagio? 1 '("Fe de erratas" avisos ()) '("Vuelve el tren al puerto" ciudad (el tren vuelve al puerto y el barrio lo espera con una fiesta))) #f)
(probar "plagio? con n cero" (plagio? 0 '("Fe de erratas" avisos ()) '("Vuelve el tren al puerto" ciudad (el tren vuelve al puerto y el barrio lo espera con una fiesta))) #t)
