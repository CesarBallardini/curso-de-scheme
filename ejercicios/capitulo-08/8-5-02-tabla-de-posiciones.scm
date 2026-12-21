; fuentes: FRSF-recup-2C2022-ej4
;;; propuesto
; La barrera de un partido (dada).
; Un partido: su número, el día del año en que se jugó, el equipo local
; y sus goles, y el visitante y los suyos.
; firma: natural dia simbolo natural simbolo natural -> partido
(define (crea-partido numero dia local goles-local visitante goles-visitante)
  (list numero dia local goles-local visitante goles-visitante))

; firma: partido -> natural
(define (partido-numero p) (car p))
; firma: partido -> dia
(define (partido-dia p) (cadr p))
; firma: partido -> simbolo
(define (partido-local p) (caddr p))
; firma: partido -> natural
(define (partido-goles-local p) (cadddr p))
; firma: partido -> simbolo
(define (partido-visitante p) (car (cddddr p)))
; firma: partido -> natural
(define (partido-goles-visitante p) (cadr (cddddr p)))

; El torneo apertura de una liga de barrio. Los equipos y los
; resultados son inventados.
(define torneo-apertura
  (list (crea-partido 11 24 'pumas 1 'yaguaretes 2)
        (crea-partido 10 24 'aguilas 3 'zorros 1)
        (crea-partido 4 10 'halcones 2 'pumas 2)
        (crea-partido 7 17 'aguilas 0 'pumas 1)
        (crea-partido 1 3 'aguilas 2 'halcones 1)
        (crea-partido 9 17 'teros 2 'yaguaretes 2)
        (crea-partido 2 3 'pumas 0 'teros 0)
        (crea-partido 8 17 'halcones 3 'zorros 0)
        (crea-partido 5 10 'teros 1 'zorros 0)
        (crea-partido 3 3 'zorros 1 'yaguaretes 3)
        (crea-partido 6 10 'yaguaretes 1 'aguilas 1)
        (crea-partido 12 24 'teros 0 'halcones 1)))

; filtrar, alguno? y todos?, de la sección 5.4, y plegar-derecha, de
; la 5.6 (dadas). R5RS trae map, pero no estas.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; valor-de y sobrescrita, de la sección 3.9, conteo-por, de la etapa
; 8.5, y antes-por-cantidad?, del ejemplo 8-5-agrupar (dadas).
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

; La cuenta de cada clave se suma de a uno, como en anotada, de la
; sección 3.9, con la clave sacada de cada registro.
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cantidad? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

; Un partido ganado da 3 puntos; un empate, 1, y uno perdido, 0. La
; diferencia de goles de un equipo es la suma, en sus partidos, de los
; goles que hizo menos los que le hicieron.

; A. puntos-de: los puntos de un equipo en los partidos de la lista; 0
;    si no jugó ninguno.
;    (puntos-de 'aguilas torneo-apertura) ; ⇒ 7
; firma: simbolo (lista-de partido) -> natural
(define (puntos-de equipo partidos)
  ...)

; B. partidos-ganados: los números de los partidos que ganó un equipo,
;    del que se jugó primero al último. Ningún equipo juega dos partidos
;    el mismo día.
;    (partidos-ganados 'aguilas torneo-apertura) ; ⇒ (1 10)
; firma: simbolo (lista-de partido) -> (lista-de natural)
(define (partidos-ganados equipo partidos)
  ...)

; C. tabla-de-posiciones: una fila (equipo puntos diferencia) por cada
;    equipo que jugó, de más puntos a menos; con los mismos puntos, la
;    mayor diferencia de goles primero, y con la misma diferencia, en
;    orden alfabético.
;    (tabla-de-posiciones torneo-apertura)
;    ; ⇒ ((yaguaretes 8 3) (halcones 7 3) (aguilas 7 2) (pumas 5 0)
;    ;    (teros 5 0) (zorros 0 -8))
; firma: (lista-de partido) -> (lista-de (lista simbolo natural entero))
(define (tabla-de-posiciones partidos)
  ...)

; D. mas-partidos-sin-perder: el equipo que ganó o empató más partidos;
;    con un empate, el primero en orden alfabético; #f si la lista no
;    tiene partidos.
;    (mas-partidos-sin-perder torneo-apertura) ; ⇒ yaguaretes
; firma: (lista-de partido) -> (o-falso simbolo)
(define (mas-partidos-sin-perder partidos)
  ...)

; E. invictos: los equipos que no perdieron ningún partido, en orden
;    alfabético.
;    (invictos torneo-apertura) ; ⇒ (yaguaretes)
; firma: (lista-de partido) -> (lista-de simbolo)
(define (invictos partidos)
  ...)
;;; solucion
; La barrera de un partido (dada).
; Un partido: su número, el día del año en que se jugó, el equipo local
; y sus goles, y el visitante y los suyos.
; firma: natural dia simbolo natural simbolo natural -> partido
(define (crea-partido numero dia local goles-local visitante goles-visitante)
  (list numero dia local goles-local visitante goles-visitante))

; firma: partido -> natural
(define (partido-numero p) (car p))
; firma: partido -> dia
(define (partido-dia p) (cadr p))
; firma: partido -> simbolo
(define (partido-local p) (caddr p))
; firma: partido -> natural
(define (partido-goles-local p) (cadddr p))
; firma: partido -> simbolo
(define (partido-visitante p) (car (cddddr p)))
; firma: partido -> natural
(define (partido-goles-visitante p) (cadr (cddddr p)))

; El torneo apertura de una liga de barrio. Los equipos y los
; resultados son inventados.
(define torneo-apertura
  (list (crea-partido 11 24 'pumas 1 'yaguaretes 2)
        (crea-partido 10 24 'aguilas 3 'zorros 1)
        (crea-partido 4 10 'halcones 2 'pumas 2)
        (crea-partido 7 17 'aguilas 0 'pumas 1)
        (crea-partido 1 3 'aguilas 2 'halcones 1)
        (crea-partido 9 17 'teros 2 'yaguaretes 2)
        (crea-partido 2 3 'pumas 0 'teros 0)
        (crea-partido 8 17 'halcones 3 'zorros 0)
        (crea-partido 5 10 'teros 1 'zorros 0)
        (crea-partido 3 3 'zorros 1 'yaguaretes 3)
        (crea-partido 6 10 'yaguaretes 1 'aguilas 1)
        (crea-partido 12 24 'teros 0 'halcones 1)))

; filtrar, alguno? y todos?, de la sección 5.4, y plegar-derecha, de
; la 5.6 (dadas). R5RS trae map, pero no estas.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; valor-de y sobrescrita, de la sección 3.9, conteo-por, de la etapa
; 8.5, y antes-por-cantidad?, del ejemplo 8-5-agrupar (dadas).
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

; La cuenta de cada clave se suma de a uno, como en anotada, de la
; sección 3.9, con la clave sacada de cada registro.
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cantidad? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

; Lo que un partido le deja a un equipo: (equipo puntos diferencia).
; Una fila de la tabla de posiciones tiene la misma forma: es la suma de
; los resultados de un equipo.
; firma: simbolo natural entero -> resultado
(define (crea-resultado equipo puntos diferencia)
  (list equipo puntos diferencia))

; firma: resultado -> simbolo
(define (resultado-equipo r) (car r))
; firma: resultado -> natural
(define (resultado-puntos r) (cadr r))
; firma: resultado -> entero
(define (resultado-diferencia r) (caddr r))

; firma: natural natural -> natural
(define (puntos-por-goles a-favor en-contra)
  (cond ((> a-favor en-contra) 3)
        ((= a-favor en-contra) 1)
        (else 0)))

; Los dos resultados de un partido, el del local y el del visitante.
; firma: partido -> (lista-de resultado)
(define (resultados p)
  (let ((gl (partido-goles-local p))
        (gv (partido-goles-visitante p)))
    (list (crea-resultado (partido-local p) (puntos-por-goles gl gv) (- gl gv))
          (crea-resultado (partido-visitante p) (puntos-por-goles gv gl) (- gv gl)))))

; Todos los resultados del torneo, dos por partido.
; firma: (lista-de partido) -> (lista-de resultado)
(define (todos-los-resultados partidos)
  (plegar-derecha (lambda (p resto) (append (resultados p) resto))
                  '()
                  partidos))

; Los resultados de un equipo.
; firma: simbolo (lista-de partido) -> (lista-de resultado)
(define (resultados-de equipo partidos)
  (filtrar (lambda (r) (eq? (resultado-equipo r) equipo))
           (todos-los-resultados partidos)))

; firma: simbolo (lista-de partido) -> natural
(define (puntos-de equipo partidos)
  (plegar-derecha + 0 (map resultado-puntos (resultados-de equipo partidos))))

; firma: simbolo partido -> booleano
(define (gano? equipo p)
  (alguno? (lambda (r)
             (and (eq? (resultado-equipo r) equipo)
                  (= (resultado-puntos r) 3)))
           (resultados p)))

; firma: simbolo (lista-de partido) -> (lista-de natural)
(define (partidos-ganados equipo partidos)
  (map partido-numero
       (sort (filtrar (lambda (p) (gano? equipo p)) partidos)
             (lambda (a b) (< (partido-dia a) (partido-dia b))))))

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Más puntos; con los mismos, más diferencia; con la misma, el nombre.
; firma: resultado resultado -> booleano
(define (antes-en-la-tabla? a b)
  (cond ((not (= (resultado-puntos a) (resultado-puntos b)))
         (> (resultado-puntos a) (resultado-puntos b)))
        ((not (= (resultado-diferencia a) (resultado-diferencia b)))
         (> (resultado-diferencia a) (resultado-diferencia b)))
        (else (anterior-en-el-alfabeto? (resultado-equipo a) (resultado-equipo b)))))

; Cada resultado se suma al acumulado de su equipo, en una tabla de 3.9
; que va del equipo al par (puntos . diferencia).
; firma: resultado (tabla-de simbolo (par-de natural entero))
;        -> (tabla-de simbolo (par-de natural entero))
(define (acumulado r tabla)
  (let ((antes (valor-de (resultado-equipo r) tabla (cons 0 0))))
    (sobrescrita (resultado-equipo r)
                 (cons (+ (car antes) (resultado-puntos r))
                       (+ (cdr antes) (resultado-diferencia r)))
                 tabla)))

; firma: (lista-de partido) -> (lista-de resultado)
(define (tabla-de-posiciones partidos)
  (sort (map (lambda (par)
               (crea-resultado (car par) (car (cdr par)) (cdr (cdr par))))
             (plegar-derecha acumulado '() (todos-los-resultados partidos)))
        antes-en-la-tabla?))

; Se cuentan, por equipo, los resultados que no son derrotas.
; firma: (lista-de partido) -> (o-falso simbolo)
(define (mas-partidos-sin-perder partidos)
  (let ((ranking (sort (conteo-por resultado-equipo
                                   (filtrar (lambda (r) (> (resultado-puntos r) 0))
                                            (todos-los-resultados partidos)))
                       antes-por-cantidad?)))
    (if (null? ranking)
        #f
        (car (car ranking)))))

; Un equipo es invicto si ninguno de sus resultados vale 0 puntos.
; firma: (lista-de partido) -> (lista-de simbolo)
(define (invictos partidos)
  (let ((todos-los (todos-los-resultados partidos)))
    (sort (filtrar (lambda (e)
                     (todos? (lambda (r)
                               (or (not (eq? (resultado-equipo r) e))
                                   (> (resultado-puntos r) 0)))
                             todos-los))
                   (map car (conteo-por resultado-equipo todos-los)))
          anterior-en-el-alfabeto?)))
;;; alternativa equipo-por-equipo
; La barrera de un partido (dada).
; Un partido: su número, el día del año en que se jugó, el equipo local
; y sus goles, y el visitante y los suyos.
; firma: natural dia simbolo natural simbolo natural -> partido
(define (crea-partido numero dia local goles-local visitante goles-visitante)
  (list numero dia local goles-local visitante goles-visitante))

; firma: partido -> natural
(define (partido-numero p) (car p))
; firma: partido -> dia
(define (partido-dia p) (cadr p))
; firma: partido -> simbolo
(define (partido-local p) (caddr p))
; firma: partido -> natural
(define (partido-goles-local p) (cadddr p))
; firma: partido -> simbolo
(define (partido-visitante p) (car (cddddr p)))
; firma: partido -> natural
(define (partido-goles-visitante p) (cadr (cddddr p)))

; El torneo apertura de una liga de barrio. Los equipos y los
; resultados son inventados.
(define torneo-apertura
  (list (crea-partido 11 24 'pumas 1 'yaguaretes 2)
        (crea-partido 10 24 'aguilas 3 'zorros 1)
        (crea-partido 4 10 'halcones 2 'pumas 2)
        (crea-partido 7 17 'aguilas 0 'pumas 1)
        (crea-partido 1 3 'aguilas 2 'halcones 1)
        (crea-partido 9 17 'teros 2 'yaguaretes 2)
        (crea-partido 2 3 'pumas 0 'teros 0)
        (crea-partido 8 17 'halcones 3 'zorros 0)
        (crea-partido 5 10 'teros 1 'zorros 0)
        (crea-partido 3 3 'zorros 1 'yaguaretes 3)
        (crea-partido 6 10 'yaguaretes 1 'aguilas 1)
        (crea-partido 12 24 'teros 0 'halcones 1)))

; filtrar, alguno? y todos?, de la sección 5.4, y plegar-derecha, de
; la 5.6 (dadas). R5RS trae map, pero no estas.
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

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; valor-de y sobrescrita, de la sección 3.9, conteo-por, de la etapa
; 8.5, y antes-por-cantidad?, del ejemplo 8-5-agrupar (dadas).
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

; La cuenta de cada clave se suma de a uno, como en anotada, de la
; sección 3.9, con la clave sacada de cada registro.
; firma: (a -> c) (lista-de a) -> (tabla-de c natural)
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))

; firma: (par-de simbolo natural) (par-de simbolo natural) -> booleano
(define (antes-por-cantidad? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (string<? (symbol->string (car a)) (symbol->string (car b))))))

; Lo que un partido le deja a un equipo: (equipo puntos diferencia).
; Una fila de la tabla de posiciones tiene la misma forma: es la suma de
; los resultados de un equipo.
; firma: simbolo natural entero -> resultado
(define (crea-resultado equipo puntos diferencia)
  (list equipo puntos diferencia))

; firma: resultado -> simbolo
(define (resultado-equipo r) (car r))
; firma: resultado -> natural
(define (resultado-puntos r) (cadr r))
; firma: resultado -> entero
(define (resultado-diferencia r) (caddr r))

; firma: natural natural -> natural
(define (puntos-por-goles a-favor en-contra)
  (cond ((> a-favor en-contra) 3)
        ((= a-favor en-contra) 1)
        (else 0)))

; Los dos resultados de un partido, el del local y el del visitante.
; firma: partido -> (lista-de resultado)
(define (resultados p)
  (let ((gl (partido-goles-local p))
        (gv (partido-goles-visitante p)))
    (list (crea-resultado (partido-local p) (puntos-por-goles gl gv) (- gl gv))
          (crea-resultado (partido-visitante p) (puntos-por-goles gv gl) (- gv gl)))))

; Todos los resultados del torneo, dos por partido.
; firma: (lista-de partido) -> (lista-de resultado)
(define (todos-los-resultados partidos)
  (plegar-derecha (lambda (p resto) (append (resultados p) resto))
                  '()
                  partidos))

; Los resultados de un equipo.
; firma: simbolo (lista-de partido) -> (lista-de resultado)
(define (resultados-de equipo partidos)
  (filtrar (lambda (r) (eq? (resultado-equipo r) equipo))
           (todos-los-resultados partidos)))

; firma: simbolo (lista-de partido) -> natural
(define (puntos-de equipo partidos)
  (plegar-derecha + 0 (map resultado-puntos (resultados-de equipo partidos))))

; firma: simbolo partido -> booleano
(define (gano? equipo p)
  (alguno? (lambda (r)
             (and (eq? (resultado-equipo r) equipo)
                  (= (resultado-puntos r) 3)))
           (resultados p)))

; firma: simbolo (lista-de partido) -> (lista-de natural)
(define (partidos-ganados equipo partidos)
  (map partido-numero
       (sort (filtrar (lambda (p) (gano? equipo p)) partidos)
             (lambda (a b) (< (partido-dia a) (partido-dia b))))))

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Más puntos; con los mismos, más diferencia; con la misma, el nombre.
; firma: resultado resultado -> booleano
(define (antes-en-la-tabla? a b)
  (cond ((not (= (resultado-puntos a) (resultado-puntos b)))
         (> (resultado-puntos a) (resultado-puntos b)))
        ((not (= (resultado-diferencia a) (resultado-diferencia b)))
         (> (resultado-diferencia a) (resultado-diferencia b)))
        (else (anterior-en-el-alfabeto? (resultado-equipo a) (resultado-equipo b)))))

; firma: simbolo (lista-de partido) -> entero
(define (diferencia-de equipo partidos)
  (plegar-derecha + 0 (map resultado-diferencia (resultados-de equipo partidos))))

; Los equipos sin repetir: las claves del conteo por equipo.
; firma: (lista-de partido) -> (lista-de simbolo)
(define (equipos partidos)
  (map car (conteo-por resultado-equipo (todos-los-resultados partidos))))

; Una fila por equipo, con sus puntos y su diferencia: recorre los
; partidos una vez por equipo, y otra para la lista de equipos.
; firma: (lista-de partido) -> (lista-de resultado)
(define (tabla-de-posiciones partidos)
  (sort (map (lambda (e)
               (crea-resultado e (puntos-de e partidos) (diferencia-de e partidos)))
             (equipos partidos))
        antes-en-la-tabla?))

; Se cuentan, por equipo, los resultados que no son derrotas.
; firma: (lista-de partido) -> (o-falso simbolo)
(define (mas-partidos-sin-perder partidos)
  (let ((ranking (sort (conteo-por resultado-equipo
                                   (filtrar (lambda (r) (> (resultado-puntos r) 0))
                                            (todos-los-resultados partidos)))
                       antes-por-cantidad?)))
    (if (null? ranking)
        #f
        (car (car ranking)))))

; Un equipo es invicto si ninguno de sus resultados vale 0 puntos.
; firma: (lista-de partido) -> (lista-de simbolo)
(define (invictos partidos)
  (let ((todos-los (todos-los-resultados partidos)))
    (sort (filtrar (lambda (e)
                     (todos? (lambda (r)
                               (or (not (eq? (resultado-equipo r) e))
                                   (> (resultado-puntos r) 0)))
                             todos-los))
                   (map car (conteo-por resultado-equipo todos-los)))
          anterior-en-el-alfabeto?)))
;;; pruebas
(define torneo-apertura
  (list (crea-partido 11 24 'pumas 1 'yaguaretes 2)
        (crea-partido 10 24 'aguilas 3 'zorros 1)
        (crea-partido 4 10 'halcones 2 'pumas 2)
        (crea-partido 7 17 'aguilas 0 'pumas 1)
        (crea-partido 1 3 'aguilas 2 'halcones 1)
        (crea-partido 9 17 'teros 2 'yaguaretes 2)
        (crea-partido 2 3 'pumas 0 'teros 0)
        (crea-partido 8 17 'halcones 3 'zorros 0)
        (crea-partido 5 10 'teros 1 'zorros 0)
        (crea-partido 3 3 'zorros 1 'yaguaretes 3)
        (crea-partido 6 10 'yaguaretes 1 'aguilas 1)
        (crea-partido 12 24 'teros 0 'halcones 1)))
(define torneo-clausura
  (list (crea-partido 12 9 'ciervos 1 'lobos 0)
        (crea-partido 11 2 'lobos 2 'osos 0)
        (crea-partido 13 9 'osos 3 'carpinchos 1)
        (crea-partido 10 2 'carpinchos 2 'ciervos 1)
        (crea-partido 14 16 'ciervos 0 'osos 0)
        (crea-partido 15 16 'carpinchos 1 'lobos 1)
        (crea-partido 16 23 'garzas 2 'lobos 2)
        (crea-partido 17 23 'carpinchos 0 'garzas 0)
        (crea-partido 18 30 'osos 2 'garzas 1)
        (crea-partido 19 30 'lobos 1 'ciervos 3)))
(probar "puntos-de aguilas en el apertura" (puntos-de 'aguilas torneo-apertura) 7)
(probar "puntos-de pumas en el apertura" (puntos-de 'pumas torneo-apertura) 5)
(probar "puntos-de zorros en el apertura" (puntos-de 'zorros torneo-apertura) 0)
(probar "puntos-de ciervos en el clausura" (puntos-de 'ciervos torneo-clausura) 7)
(probar "puntos-de garzas en el clausura" (puntos-de 'garzas torneo-clausura) 2)
(probar "puntos-de lobos en el clausura" (puntos-de 'lobos torneo-clausura) 5)
(probar "puntos-de un equipo que no jugó" (puntos-de 'lobos torneo-apertura) 0)
(probar "puntos-de en una lista vacía" (puntos-de 'pumas '()) 0)
(probar "partidos-ganados por aguilas en el apertura, por día" (partidos-ganados 'aguilas torneo-apertura) '(1 10))
(probar "partidos-ganados por halcones en el apertura, por día" (partidos-ganados 'halcones torneo-apertura) '(8 12))
(probar "partidos-ganados por yaguaretes en el apertura, por día" (partidos-ganados 'yaguaretes torneo-apertura) '(3 11))
(probar "partidos-ganados por zorros en el apertura, por día" (partidos-ganados 'zorros torneo-apertura) '())
(probar "partidos-ganados por ciervos en el clausura, por día" (partidos-ganados 'ciervos torneo-clausura) '(12 19))
(probar "partidos-ganados por osos en el clausura, por día" (partidos-ganados 'osos torneo-clausura) '(13 18))
(probar "partidos-ganados por garzas en el clausura, por día" (partidos-ganados 'garzas torneo-clausura) '())
(probar "partidos-ganados en una lista vacía" (partidos-ganados 'osos '()) '())
(probar "tabla-de-posiciones del apertura" (tabla-de-posiciones torneo-apertura) '((yaguaretes 8 3) (halcones 7 3) (aguilas 7 2) (pumas 5 0) (teros 5 0) (zorros 0 -8)))
(probar "tabla-de-posiciones del clausura" (tabla-de-posiciones torneo-clausura) '((ciervos 7 2) (osos 7 1) (carpinchos 5 -1) (lobos 5 -1) (garzas 2 -1)))
(probar "tabla-de-posiciones de las tres primeras fechas del apertura" (tabla-de-posiciones (filtrar (lambda (p) (< (partido-dia p) 20)) torneo-apertura)) '((yaguaretes 5 2) (pumas 5 1) (teros 5 1) (halcones 4 2) (aguilas 4 0) (zorros 0 -6)))
(probar "tabla-de-posiciones de un solo empate: los dos con 1 punto, por nombre" (tabla-de-posiciones (list (crea-partido 1 5 'zorros 1 'aguilas 1))) '((aguilas 1 0) (zorros 1 0)))
(probar "tabla-de-posiciones de una lista vacía" (tabla-de-posiciones '()) '())
(probar "mas-partidos-sin-perder del apertura" (mas-partidos-sin-perder torneo-apertura) 'yaguaretes)
(probar "mas-partidos-sin-perder del clausura" (mas-partidos-sin-perder torneo-clausura) 'carpinchos)
(probar "mas-partidos-sin-perder de las tres primeras fechas del apertura: un empate, por nombre" (mas-partidos-sin-perder (filtrar (lambda (p) (< (partido-dia p) 20)) torneo-apertura)) 'pumas)
(probar "mas-partidos-sin-perder de una lista vacía" (mas-partidos-sin-perder '()) #f)
(probar "invictos del apertura" (invictos torneo-apertura) '(yaguaretes))
(probar "invictos del clausura" (invictos torneo-clausura) '())
(probar "invictos de las tres primeras fechas del apertura" (invictos (filtrar (lambda (p) (< (partido-dia p) 20)) torneo-apertura)) '(pumas teros yaguaretes))
(probar "invictos de una lista vacía" (invictos '()) '())
