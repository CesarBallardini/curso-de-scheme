; fuentes: P3-6a, P3-6b, P3-6c
;;; propuesto
; El sitio de una biblioteca de barrio: una tabla de la sección 3.9, con
; una fila (pagina enlace ...) por página. Los enlaces tienen dirección:
; inicio enlaza a socios, y cuotas no enlaza a ninguna.
(define sitio
  '((inicio estantes actividades socios)
    (estantes novelas ciencia infantiles)
    (actividades taller ajedrez inicio)
    (socios cuotas inicio)
    (novelas estantes)
    (ciencia estantes novedades)
    (infantiles taller)
    (taller actividades)
    (ajedrez torneo)
    (torneo ajedrez socios)
    (cuotas)
    (novedades ciencia inicio)
    (archivo inventario)
    (inventario archivo)))

; Las palabras de cada página: otra tabla, (pagina palabra ...).
(define textos
  '((inicio biblioteca barrio horario)
    (estantes libros buscar retiro)
    (actividades agenda horario cupos)
    (socios carnet cuota retiro)
    (novelas libros autores retiro)
    (ciencia libros planetas revistas)
    (infantiles libros cuentos dibujos)
    (taller cuentos cupos horario)
    (ajedrez tablero cupos partidas)
    (torneo partidas fechas premio)
    (cuotas cuota pago fechas)
    (novedades revistas planetas fechas)
    (archivo libros cajas)
    (inventario cajas fechas)))

; La barrera de esta red. Las vecinas de una página son las páginas que
; enlaza.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: pagina sitio -> (lista-de pagina)
(define (vecinas pagina sitio)
  (valor-de pagina sitio '()))

; filtrar, de la sección 5.4 (dada).
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Del ejemplo 7-4-dos-busquedas y del ejercicio 7-4-01, dadas y sin
; cambiar una letra: extremo, extensiones, las dos combinaciones,
; busqueda y orden-de-visita. Llaman mapa a la red y ciudad a la página,
; pero de la red solo usan vecinas.
; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> (o-falso recorrido)
(define (busqueda-con-agenda agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (busqueda-con-agenda (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          objetivo?
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  (busqueda-con-agenda (list (list inicio)) objetivo? combinacion mapa '()))

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; A. menciona?: #t si la página tiene la palabra, y #f si no la tiene o
;    si la página no está en la tabla de textos.
;    (menciona? 'ciencia 'planetas textos) ; ⇒ #t
;    (menciona? 'ciencia 'cuentos textos)  ; ⇒ #f
; firma: pagina palabra (tabla-de pagina (lista-de palabra)) -> booleano
(define (menciona? pagina palabra textos)
  ...)

; B. camino-a-la-palabra: los enlaces que hay que seguir desde inicio
;    para llegar, con la menor cantidad de clics, a una página que
;    menciona la palabra: la lista de páginas, de inicio a esa página.
;    #f si ninguna página alcanzable la menciona.
;    (camino-a-la-palabra 'planetas 'inicio sitio textos)
;    ; ⇒ (inicio estantes ciencia)
;    (camino-a-la-palabra 'cajas 'inicio sitio textos) ; ⇒ #f
; firma: palabra pagina sitio (tabla-de pagina (lista-de palabra)) -> (o-falso (lista-de pagina))
(define (camino-a-la-palabra palabra inicio sitio textos)
  ...)

; C. paginas-con: todas las páginas que se alcanzan desde inicio y
;    mencionan la palabra, en el orden en que las visita la búsqueda en
;    anchura.
;    (paginas-con 'fechas 'inicio sitio textos) ; ⇒ (cuotas novedades torneo)
; firma: palabra pagina sitio (tabla-de pagina (lista-de palabra)) -> (lista-de pagina)
(define (paginas-con palabra inicio sitio textos)
  ...)
;;; solucion
(define sitio
  '((inicio estantes actividades socios)
    (estantes novelas ciencia infantiles)
    (actividades taller ajedrez inicio)
    (socios cuotas inicio)
    (novelas estantes)
    (ciencia estantes novedades)
    (infantiles taller)
    (taller actividades)
    (ajedrez torneo)
    (torneo ajedrez socios)
    (cuotas)
    (novedades ciencia inicio)
    (archivo inventario)
    (inventario archivo)))

(define textos
  '((inicio biblioteca barrio horario)
    (estantes libros buscar retiro)
    (actividades agenda horario cupos)
    (socios carnet cuota retiro)
    (novelas libros autores retiro)
    (ciencia libros planetas revistas)
    (infantiles libros cuentos dibujos)
    (taller cuentos cupos horario)
    (ajedrez tablero cupos partidas)
    (torneo partidas fechas premio)
    (cuotas cuota pago fechas)
    (novedades revistas planetas fechas)
    (archivo libros cajas)
    (inventario cajas fechas)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: pagina sitio -> (lista-de pagina)
(define (vecinas pagina sitio)
  (valor-de pagina sitio '()))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> (o-falso recorrido)
(define (busqueda-con-agenda agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (busqueda-con-agenda (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          objetivo?
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  (busqueda-con-agenda (list (list inicio)) objetivo? combinacion mapa '()))

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; Las palabras de la página salen de la tabla; si la página no está, la
; lista vacía. memq da una lista o #f, y el if lo convierte en #t o #f.
; firma: pagina palabra (tabla-de pagina (lista-de palabra)) -> booleano
(define (menciona? pagina palabra textos)
  (if (memq palabra (valor-de pagina textos '())) #t #f))

; El objetivo ya no es «ser tal página»: es «mencionar la palabra». La
; anchura da el camino con menos enlaces.
; firma: palabra pagina sitio (tabla-de pagina (lista-de palabra)) -> (o-falso (lista-de pagina))
(define (camino-a-la-palabra palabra inicio sitio textos)
  (busqueda inicio
            (lambda (pagina) (menciona? pagina palabra textos))
            en-anchura
            sitio))

; Recorrer todo lo que se alcanza y filtrar: orden-de-visita es la
; búsqueda con un objetivo que nunca se cumple.
; firma: palabra pagina sitio (tabla-de pagina (lista-de palabra)) -> (lista-de pagina)
(define (paginas-con palabra inicio sitio textos)
  (filtrar (lambda (pagina) (menciona? pagina palabra textos))
           (orden-de-visita inicio en-anchura sitio)))
;;; alternativa con-fabrica-de-predicados
(define sitio
  '((inicio estantes actividades socios)
    (estantes novelas ciencia infantiles)
    (actividades taller ajedrez inicio)
    (socios cuotas inicio)
    (novelas estantes)
    (ciencia estantes novedades)
    (infantiles taller)
    (taller actividades)
    (ajedrez torneo)
    (torneo ajedrez socios)
    (cuotas)
    (novedades ciencia inicio)
    (archivo inventario)
    (inventario archivo)))

(define textos
  '((inicio biblioteca barrio horario)
    (estantes libros buscar retiro)
    (actividades agenda horario cupos)
    (socios carnet cuota retiro)
    (novelas libros autores retiro)
    (ciencia libros planetas revistas)
    (infantiles libros cuentos dibujos)
    (taller cuentos cupos horario)
    (ajedrez tablero cupos partidas)
    (torneo partidas fechas premio)
    (cuotas cuota pago fechas)
    (novedades revistas planetas fechas)
    (archivo libros cajas)
    (inventario cajas fechas)))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: pagina sitio -> (lista-de pagina)
(define (vecinas pagina sitio)
  (valor-de pagina sitio '()))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de ciudad) -> ciudad
(define (extremo camino)
  (car camino))

; firma: (lista-de ciudad) mapa (lista-de ciudad) -> agenda
(define (extensiones camino mapa visitadas)
  (map (lambda (ciudad) (cons ciudad camino))
       (filtrar (lambda (ciudad) (not (memq ciudad visitadas)))
                (vecinas (extremo camino) mapa))))

; firma: agenda agenda -> agenda
(define (en-profundidad nuevos agenda)
  (append nuevos agenda))

; firma: agenda agenda -> agenda
(define (en-anchura nuevos agenda)
  (append agenda nuevos))

; firma: agenda (ciudad -> booleano) (agenda agenda -> agenda) mapa (lista-de ciudad) -> (o-falso recorrido)
(define (busqueda-con-agenda agenda objetivo? combinacion mapa visitadas)
  (cond ((null? agenda) #f)
        ((memq (extremo (car agenda)) visitadas)
         (busqueda-con-agenda (cdr agenda) objetivo? combinacion mapa visitadas))
        ((objetivo? (extremo (car agenda)))
         (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          objetivo?
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (ciudad -> booleano) (agenda agenda -> agenda) mapa -> (o-falso recorrido)
(define (busqueda inicio objetivo? combinacion mapa)
  (busqueda-con-agenda (list (list inicio)) objetivo? combinacion mapa '()))

; firma: agenda (agenda agenda -> agenda) mapa (lista-de ciudad) -> (lista-de ciudad)
(define (visitadas-con-agenda agenda combinacion mapa visitadas)
  (cond ((null? agenda) (reverse visitadas))
        ((memq (extremo (car agenda)) visitadas)
         (visitadas-con-agenda (cdr agenda) combinacion mapa visitadas))
        (else
         (visitadas-con-agenda
          (combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
          combinacion
          mapa
          (cons (extremo (car agenda)) visitadas)))))

; firma: ciudad (agenda agenda -> agenda) mapa -> (lista-de ciudad)
(define (orden-de-visita inicio combinacion mapa)
  (visitadas-con-agenda (list (list inicio)) combinacion mapa '()))

; que-menciona: recibe la palabra y la tabla de textos, y devuelve el
; predicado «la página menciona esa palabra». Es una fábrica, como
; pasa-por en el ejercicio 7-3-03. El mismo predicado sirve de objetivo
; para busqueda y de condición para filtrar.
; firma: palabra (tabla-de pagina (lista-de palabra)) -> (pagina -> booleano)
(define (que-menciona palabra textos)
  (lambda (pagina)
    (if (memq palabra (valor-de pagina textos '())) #t #f)))

; firma: pagina palabra (tabla-de pagina (lista-de palabra)) -> booleano
(define (menciona? pagina palabra textos)
  ((que-menciona palabra textos) pagina))

; firma: palabra pagina sitio (tabla-de pagina (lista-de palabra)) -> (o-falso (lista-de pagina))
(define (camino-a-la-palabra palabra inicio sitio textos)
  (busqueda inicio (que-menciona palabra textos) en-anchura sitio))

; firma: palabra pagina sitio (tabla-de pagina (lista-de palabra)) -> (lista-de pagina)
(define (paginas-con palabra inicio sitio textos)
  (filtrar (que-menciona palabra textos)
           (orden-de-visita inicio en-anchura sitio)))
;;; pruebas
(define prueba-sitio
  '((inicio estantes actividades socios)
    (estantes novelas ciencia infantiles)
    (actividades taller ajedrez inicio)
    (socios cuotas inicio)
    (novelas estantes)
    (ciencia estantes novedades)
    (infantiles taller)
    (taller actividades)
    (ajedrez torneo)
    (torneo ajedrez socios)
    (cuotas)
    (novedades ciencia inicio)
    (archivo inventario)
    (inventario archivo)))
(define prueba-textos
  '((inicio biblioteca barrio horario)
    (estantes libros buscar retiro)
    (actividades agenda horario cupos)
    (socios carnet cuota retiro)
    (novelas libros autores retiro)
    (ciencia libros planetas revistas)
    (infantiles libros cuentos dibujos)
    (taller cuentos cupos horario)
    (ajedrez tablero cupos partidas)
    (torneo partidas fechas premio)
    (cuotas cuota pago fechas)
    (novedades revistas planetas fechas)
    (archivo libros cajas)
    (inventario cajas fechas)))
(define prueba-sitio-2
  '((portada recetas huerta)
    (recetas sopas panes portada)
    (huerta semillas riego)
    (sopas recetas)
    (panes hornos)
    (semillas huerta panes)
    (riego)
    (hornos panes)
    (ferias portada)))
(define prueba-textos-2
  '((portada cocina huerta barrio)
    (recetas cocina fuego)
    (huerta tierra agua sol)
    (sopas agua fuego zapallo)
    (panes harina agua fuego)
    (semillas tierra zapallo)
    (riego agua)
    (hornos fuego barro)
    (ferias barrio fechas)))
(probar "A: la página tiene la palabra" (menciona? 'ciencia 'planetas prueba-textos) #t)
(probar "A: la palabra está primera" (menciona? 'inicio 'biblioteca prueba-textos) #t)
(probar "A: la palabra está última" (menciona? 'torneo 'premio prueba-textos) #t)
(probar "A: la página no tiene la palabra" (menciona? 'ciencia 'cuentos prueba-textos) #f)
(probar "A: la página no está en la tabla" (menciona? 'bar 'libros prueba-textos) #f)
(probar "A: la palabra no está en ninguna" (menciona? 'inicio 'piano prueba-textos) #f)
(probar "A: otra tabla de textos" (menciona? 'sopas 'zapallo prueba-textos-2) #t)
(probar "A: otra tabla, sin la palabra" (menciona? 'riego 'fuego prueba-textos-2) #f)
(probar "B: a dos clics" (camino-a-la-palabra 'planetas 'inicio prueba-sitio prueba-textos) '(inicio estantes ciencia))
(probar "B: la página de inicio ya la tiene" (camino-a-la-palabra 'horario 'inicio prueba-sitio prueba-textos) '(inicio))
(probar "B: a un clic" (camino-a-la-palabra 'libros 'inicio prueba-sitio prueba-textos) '(inicio estantes))
(probar "B: la más cercana, no la primera de la tabla" (camino-a-la-palabra 'fechas 'inicio prueba-sitio prueba-textos) '(inicio socios cuotas))
(probar "B: a tres clics" (camino-a-la-palabra 'premio 'inicio prueba-sitio prueba-textos) '(inicio actividades ajedrez torneo))
(probar "B: ninguna página alcanzable la tiene" (camino-a-la-palabra 'cajas 'inicio prueba-sitio prueba-textos) #f)
(probar "B: ninguna página la tiene" (camino-a-la-palabra 'piano 'inicio prueba-sitio prueba-textos) #f)
(probar "B: desde otra página" (camino-a-la-palabra 'cuentos 'ajedrez prueba-sitio prueba-textos) '(ajedrez torneo socios inicio estantes infantiles))
(probar "B: desde una página sin enlaces" (camino-a-la-palabra 'libros 'cuotas prueba-sitio prueba-textos) #f)
(probar "B: desde una página sin enlaces que la tiene" (camino-a-la-palabra 'pago 'cuotas prueba-sitio prueba-textos) '(cuotas))
(probar "B: desde el archivo" (camino-a-la-palabra 'fechas 'archivo prueba-sitio prueba-textos) '(archivo inventario))
(probar "B: los enlaces tienen dirección" (camino-a-la-palabra 'biblioteca 'novelas prueba-sitio prueba-textos) '(novelas estantes ciencia novedades inicio))
(probar "B: en otro sitio" (camino-a-la-palabra 'barro 'portada prueba-sitio-2 prueba-textos-2) '(portada recetas panes hornos))
(probar "B: en otro sitio, por el camino con menos clics" (camino-a-la-palabra 'zapallo 'portada prueba-sitio-2 prueba-textos-2) '(portada recetas sopas))
(probar "B: en otro sitio, una página a la que nadie enlaza no se alcanza" (camino-a-la-palabra 'fechas 'portada prueba-sitio-2 prueba-textos-2) #f)
(probar "C: tres páginas con fechas" (paginas-con 'fechas 'inicio prueba-sitio prueba-textos) '(cuotas novedades torneo))
(probar "C: las páginas con libros que se alcanzan" (paginas-con 'libros 'inicio prueba-sitio prueba-textos) '(estantes novelas ciencia infantiles))
(probar "C: la de inicio entra" (paginas-con 'horario 'inicio prueba-sitio prueba-textos) '(inicio actividades taller))
(probar "C: ninguna alcanzable" (paginas-con 'cajas 'inicio prueba-sitio prueba-textos) '())
(probar "C: desde el archivo" (paginas-con 'cajas 'archivo prueba-sitio prueba-textos) '(archivo inventario))
(probar "C: desde una página sin enlaces" (paginas-con 'fechas 'cuotas prueba-sitio prueba-textos) '(cuotas))
(probar "C: desde otra página, en su orden de visita" (paginas-con 'cupos 'torneo prueba-sitio prueba-textos) '(ajedrez actividades taller))
(probar "C: en otro sitio" (paginas-con 'fuego 'portada prueba-sitio-2 prueba-textos-2) '(recetas sopas panes hornos))
(probar "C: en otro sitio, desde otra página" (paginas-con 'agua 'semillas prueba-sitio-2 prueba-textos-2) '(huerta panes riego))
(probar "C: en otro sitio, una palabra que no está" (paginas-con 'piano 'portada prueba-sitio-2 prueba-textos-2) '())
;;; clasificar
; opciones: la búsqueda, el índice
"Se pregunta por una sola palabra, una sola vez, y alcanza con la primera página que la tenga." ; ⇒ la búsqueda
; La búsqueda se detiene en la primera página que cumple, y puede no visitar casi nada. Armar el índice obliga a recorrer todo el sitio y leer todas las palabras para responder una pregunta.
"Se pregunta por miles de palabras sobre un sitio que no cambia." ; ⇒ el índice
; El índice del ejercicio 5-6-22 recorre el sitio una vez y después cada consulta es mirar una tabla. Con la búsqueda, cada palabra vuelve a recorrer el sitio.
"Además de la página, hace falta saber qué enlaces seguir desde el inicio para llegar a ella." ; ⇒ la búsqueda
; El índice guarda qué páginas tienen cada palabra, no cómo se llega. El camino es justo lo que devuelve busqueda.
"El sitio cambia entre una consulta y la siguiente." ; ⇒ la búsqueda
; Un índice armado antes del cambio responde sobre un sitio que ya no existe, y rehacerlo para cada consulta cuesta más que buscar.
"Hacen falta todas las páginas que tienen la palabra, para cada una de las palabras de un texto largo." ; ⇒ el índice
; paginas-con recorre todo el sitio en cada llamada, porque no puede detenerse en la primera. El índice hace ese recorrido una sola vez para todas las palabras.
