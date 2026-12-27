; fuentes: FRBA-P (resto)
;;; propuesto
; Las barreras de las dos partes (dadas).
; Primera parte, la liga de fantasía. Un jugador: su nombre, su puesto
; (arquero, defensor, volante o delantero), su club y su precio, en
; millones.
; firma: simbolo simbolo simbolo natural -> jugador
(define (crea-jugador nombre puesto club precio)
  (list nombre puesto club precio))

; firma: jugador -> simbolo
(define (jugador-nombre j) (car j))
; firma: jugador -> simbolo
(define (jugador-puesto j) (cadr j))
; firma: jugador -> simbolo
(define (jugador-club j) (caddr j))
; firma: jugador -> natural
(define (jugador-precio j) (cadddr j))

; Un puntaje: los puntos que obtuvo un jugador en una fecha de la liga.
; firma: natural simbolo entero -> puntaje
(define (crea-puntaje fecha nombre puntos)
  (list fecha nombre puntos))

; firma: puntaje -> natural
(define (puntaje-fecha p) (car p))
; firma: puntaje -> simbolo
(define (puntaje-nombre p) (cadr p))
; firma: puntaje -> entero
(define (puntaje-puntos p) (caddr p))

; Segunda parte, la carrera de autos. Un auto: su nombre, su velocidad,
; en kilómetros por hora, y los litros de nafta que tiene.
; firma: simbolo natural natural -> auto
(define (crea-auto nombre velocidad nafta)
  (list nombre velocidad nafta))

; firma: auto -> simbolo
(define (auto-nombre a) (car a))
; firma: auto -> natural
(define (auto-velocidad a) (cadr a))
; firma: auto -> natural
(define (auto-nafta a) (caddr a))

; Los datos de las dos partes. Los nombres y los números son
; inventados.
(define jugadores-de-la-liga
  (list (crea-jugador 'arce 'arquero 'rojos 6)
        (crea-jugador 'bravo 'arquero 'azules 4)
        (crea-jugador 'cano 'defensor 'rojos 5)
        (crea-jugador 'diaz 'defensor 'verdes 3)
        (crea-jugador 'espina 'defensor 'azules 5)
        (crea-jugador 'farias 'volante 'rojos 7)
        (crea-jugador 'gomez 'volante 'verdes 6)
        (crea-jugador 'heredia 'volante 'azules 4)
        (crea-jugador 'iriarte 'delantero 'rojos 9)
        (crea-jugador 'juncos 'delantero 'verdes 8)
        (crea-jugador 'lagos 'delantero 'azules 6)
        (crea-jugador 'moyano 'volante 'rojos 5)))

(define puntajes-de-la-liga
  (list (crea-puntaje 2 'arce 3)
        (crea-puntaje 1 'arce 6)
        (crea-puntaje 3 'arce 5)
        (crea-puntaje 2 'bravo 7)
        (crea-puntaje 1 'bravo 4)
        (crea-puntaje 3 'bravo 3)
        (crea-puntaje 2 'cano 4)
        (crea-puntaje 1 'cano 7)
        (crea-puntaje 3 'cano 6)
        (crea-puntaje 2 'diaz 6)
        (crea-puntaje 1 'diaz 5)
        (crea-puntaje 3 'diaz 5)
        (crea-puntaje 2 'espina 5)
        (crea-puntaje 1 'espina 7)
        (crea-puntaje 3 'espina 3)
        (crea-puntaje 2 'farias 6)
        (crea-puntaje 1 'farias 8)
        (crea-puntaje 3 'farias 4)
        (crea-puntaje 2 'gomez 9)
        (crea-puntaje 1 'gomez 6)
        (crea-puntaje 3 'gomez 3)
        (crea-puntaje 2 'heredia 5)
        (crea-puntaje 1 'heredia 3)
        (crea-puntaje 3 'heredia 8)
        (crea-puntaje 2 'iriarte 2)
        (crea-puntaje 1 'iriarte 10)
        (crea-puntaje 3 'iriarte 7)
        (crea-puntaje 2 'juncos 8)
        (crea-puntaje 1 'juncos 4)
        (crea-puntaje 3 'juncos 7)
        (crea-puntaje 2 'lagos 6)
        (crea-puntaje 1 'lagos 7)
        (crea-puntaje 3 'lagos 4)
        (crea-puntaje 2 'moyano 6)
        (crea-puntaje 1 'moyano 5)
        (crea-puntaje 3 'moyano 7)))

(define autos-de-la-carrera
  (list (crea-auto 'rayo 120 30)
        (crea-auto 'centella 110 50)
        (crea-auto 'trueno 120 20)
        (crea-auto 'brisa 90 60)
        (crea-auto 'relampago 130 8)))

; filtrar y todos?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; valor-de y sobrescrita, de la sección 3.9, conteo-por, de la etapa
; 8.5, y anterior-en-el-alfabeto?, del ejercicio 8-5-02 (dadas).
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

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; Primera parte: la liga de fantasía.

; A. puntos-del-jugador: la suma de sus puntos en todas las fechas; 0 si
;    no tiene puntajes.
;    (puntos-del-jugador 'gomez puntajes-de-la-liga) ; ⇒ 18
; firma: simbolo (lista-de puntaje) -> entero
(define (puntos-del-jugador nombre puntajes)
  ...)

; B. equipo-valido?: #t si un equipo, dado por los nombres de sus
;    jugadores, no repite ningún jugador, no cuesta más que el
;    presupuesto y no tiene más de tres jugadores de un mismo club.
;    (equipo-valido? '(bravo diaz gomez juncos) 25 jugadores-de-la-liga)
;    ; ⇒ #t
;    (equipo-valido? '(arce cano farias iriarte) 40 jugadores-de-la-liga)
;    ; ⇒ #f, porque los cuatro son de rojos
; firma: (lista-de simbolo) natural (lista-de jugador) -> booleano
(define (equipo-valido? nombres presupuesto jugadores)
  ...)

; C. ranking-del-puesto: los nombres de los jugadores de un puesto, de más
;    puntos a menos; con los mismos puntos, el más barato primero, y con
;    el mismo precio, en orden alfabético.
;    (ranking-del-puesto 'volante jugadores-de-la-liga puntajes-de-la-liga)
;    ; ⇒ (moyano gomez farias heredia)
; firma: simbolo (lista-de jugador) (lista-de puntaje) -> (lista-de simbolo)
(define (ranking-del-puesto puesto jugadores puntajes)
  ...)

; D. mejor-fecha: la fecha en la que los jugadores de un equipo sumaron
;    más puntos entre todos; con un empate, la primera; #f si ninguno
;    tiene puntajes.
;    (mejor-fecha '(bravo diaz gomez juncos) puntajes-de-la-liga) ; ⇒ 2
; firma: (lista-de simbolo) (lista-de puntaje) -> (o-falso natural)
(define (mejor-fecha nombres puntajes)
  ...)

; Segunda parte: la carrera de autos. Un truco es una función que
; recibe un auto y devuelve el auto que queda después de usarlo.

; E. turbo y carga: (turbo n) es el truco que suma n a la velocidad y
;    gasta n litros de nafta, o deja el auto igual si no le alcanza la
;    nafta; (carga litros) es el truco que le agrega esos litros.
;    pinchadura, que ya está escrito, deja la mitad de la velocidad.
;    ((turbo 10) (crea-auto 'rayo 120 30)) ; ⇒ (rayo 130 20)
;    ((carga 15) (crea-auto 'rayo 120 30)) ; ⇒ (rayo 120 45)
; firma: natural -> (auto -> auto)
(define (turbo n)
  ...)

; firma: natural -> (auto -> auto)
(define (carga litros)
  ...)

; firma: auto -> auto
(define (pinchadura a)
  (crea-auto (auto-nombre a) (quotient (auto-velocidad a) 2) (auto-nafta a)))

; F. con-trucos: el auto después de usar los trucos de la lista, del
;    primero al último.
;    (con-trucos (list (turbo 10) pinchadura) (crea-auto 'rayo 120 30))
;    ; ⇒ (rayo 65 20)
; firma: (lista-de (auto -> auto)) auto -> auto
(define (con-trucos trucos a)
  ...)

; G. puede-correr?: #t si el auto tiene nafta para una carrera de ese
;    largo, a 10 kilómetros por litro.
;    (puede-correr? 250 (crea-auto 'trueno 120 20)) ; ⇒ #f
; firma: natural auto -> booleano
(define (puede-correr? largo a)
  ...)

; H. llegada: los nombres de los autos que pueden correr una carrera de
;    ese largo, del más rápido al más lento; con la misma velocidad, en
;    orden alfabético.
;    (llegada 200 autos-de-la-carrera) ; ⇒ (rayo trueno centella brisa)
; firma: natural (lista-de auto) -> (lista-de simbolo)
(define (llegada largo autos)
  ...)

; I. mejor-truco: el auto que queda con el truco de la lista que lo deja
;    más rápido y todavía puede correr la carrera; con un empate, el del
;    primero de esos trucos; #f si ninguno lo deja correr.
;    (mejor-truco (list (turbo 10) (carga 20) pinchadura) 200
;                 (crea-auto 'trueno 120 20))
;    ; ⇒ (trueno 120 40)
; firma: (lista-de (auto -> auto)) natural auto -> (o-falso auto)
(define (mejor-truco trucos largo a)
  ...)
;;; solucion
; Las barreras de las dos partes (dadas).
; Primera parte, la liga de fantasía. Un jugador: su nombre, su puesto
; (arquero, defensor, volante o delantero), su club y su precio, en
; millones.
; firma: simbolo simbolo simbolo natural -> jugador
(define (crea-jugador nombre puesto club precio)
  (list nombre puesto club precio))

; firma: jugador -> simbolo
(define (jugador-nombre j) (car j))
; firma: jugador -> simbolo
(define (jugador-puesto j) (cadr j))
; firma: jugador -> simbolo
(define (jugador-club j) (caddr j))
; firma: jugador -> natural
(define (jugador-precio j) (cadddr j))

; Un puntaje: los puntos que obtuvo un jugador en una fecha de la liga.
; firma: natural simbolo entero -> puntaje
(define (crea-puntaje fecha nombre puntos)
  (list fecha nombre puntos))

; firma: puntaje -> natural
(define (puntaje-fecha p) (car p))
; firma: puntaje -> simbolo
(define (puntaje-nombre p) (cadr p))
; firma: puntaje -> entero
(define (puntaje-puntos p) (caddr p))

; Segunda parte, la carrera de autos. Un auto: su nombre, su velocidad,
; en kilómetros por hora, y los litros de nafta que tiene.
; firma: simbolo natural natural -> auto
(define (crea-auto nombre velocidad nafta)
  (list nombre velocidad nafta))

; firma: auto -> simbolo
(define (auto-nombre a) (car a))
; firma: auto -> natural
(define (auto-velocidad a) (cadr a))
; firma: auto -> natural
(define (auto-nafta a) (caddr a))

; Los datos de las dos partes. Los nombres y los números son
; inventados.
(define jugadores-de-la-liga
  (list (crea-jugador 'arce 'arquero 'rojos 6)
        (crea-jugador 'bravo 'arquero 'azules 4)
        (crea-jugador 'cano 'defensor 'rojos 5)
        (crea-jugador 'diaz 'defensor 'verdes 3)
        (crea-jugador 'espina 'defensor 'azules 5)
        (crea-jugador 'farias 'volante 'rojos 7)
        (crea-jugador 'gomez 'volante 'verdes 6)
        (crea-jugador 'heredia 'volante 'azules 4)
        (crea-jugador 'iriarte 'delantero 'rojos 9)
        (crea-jugador 'juncos 'delantero 'verdes 8)
        (crea-jugador 'lagos 'delantero 'azules 6)
        (crea-jugador 'moyano 'volante 'rojos 5)))

(define puntajes-de-la-liga
  (list (crea-puntaje 2 'arce 3)
        (crea-puntaje 1 'arce 6)
        (crea-puntaje 3 'arce 5)
        (crea-puntaje 2 'bravo 7)
        (crea-puntaje 1 'bravo 4)
        (crea-puntaje 3 'bravo 3)
        (crea-puntaje 2 'cano 4)
        (crea-puntaje 1 'cano 7)
        (crea-puntaje 3 'cano 6)
        (crea-puntaje 2 'diaz 6)
        (crea-puntaje 1 'diaz 5)
        (crea-puntaje 3 'diaz 5)
        (crea-puntaje 2 'espina 5)
        (crea-puntaje 1 'espina 7)
        (crea-puntaje 3 'espina 3)
        (crea-puntaje 2 'farias 6)
        (crea-puntaje 1 'farias 8)
        (crea-puntaje 3 'farias 4)
        (crea-puntaje 2 'gomez 9)
        (crea-puntaje 1 'gomez 6)
        (crea-puntaje 3 'gomez 3)
        (crea-puntaje 2 'heredia 5)
        (crea-puntaje 1 'heredia 3)
        (crea-puntaje 3 'heredia 8)
        (crea-puntaje 2 'iriarte 2)
        (crea-puntaje 1 'iriarte 10)
        (crea-puntaje 3 'iriarte 7)
        (crea-puntaje 2 'juncos 8)
        (crea-puntaje 1 'juncos 4)
        (crea-puntaje 3 'juncos 7)
        (crea-puntaje 2 'lagos 6)
        (crea-puntaje 1 'lagos 7)
        (crea-puntaje 3 'lagos 4)
        (crea-puntaje 2 'moyano 6)
        (crea-puntaje 1 'moyano 5)
        (crea-puntaje 3 'moyano 7)))

(define autos-de-la-carrera
  (list (crea-auto 'rayo 120 30)
        (crea-auto 'centella 110 50)
        (crea-auto 'trueno 120 20)
        (crea-auto 'brisa 90 60)
        (crea-auto 'relampago 130 8)))

; filtrar y todos?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; valor-de y sobrescrita, de la sección 3.9, conteo-por, de la etapa
; 8.5, y anterior-en-el-alfabeto?, del ejercicio 8-5-02 (dadas).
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

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (lista-de puntaje) -> entero
(define (puntos-del-jugador nombre puntajes)
  (plegar-derecha + 0
                  (map puntaje-puntos
                       (filtrar (lambda (p) (eq? (puntaje-nombre p) nombre))
                                puntajes))))

; firma: simbolo (lista-de jugador) -> jugador
(define (jugador-de-nombre nombre jugadores)
  (cond ((null? jugadores) #f)
        ((eq? (jugador-nombre (car jugadores)) nombre) (car jugadores))
        (else (jugador-de-nombre nombre (cdr jugadores)))))

; Las tres condiciones: sin repetidos (cada nombre aparece una vez en el
; conteo), el precio y los clubes (ningún club cuenta más de 3).
; firma: (lista-de simbolo) natural (lista-de jugador) -> booleano
(define (equipo-valido? nombres presupuesto jugadores)
  (let ((del-equipo (map (lambda (n) (jugador-de-nombre n jugadores)) nombres)))
    (and (= (length (conteo-por (lambda (n) n) nombres)) (length nombres))
         (<= (plegar-derecha + 0 (map jugador-precio del-equipo)) presupuesto)
         (todos? (lambda (par) (<= (cdr par) 3))
                 (conteo-por jugador-club del-equipo)))))

; firma: simbolo (lista-de jugador) (lista-de puntaje) -> (lista-de simbolo)
(define (ranking-del-puesto puesto jugadores puntajes)
  (map jugador-nombre
       (sort (filtrar (lambda (j) (eq? (jugador-puesto j) puesto)) jugadores)
             (lambda (a b)
               (let ((pa (puntos-del-jugador (jugador-nombre a) puntajes))
                     (pb (puntos-del-jugador (jugador-nombre b) puntajes)))
                 (cond ((not (= pa pb)) (> pa pb))
                       ((not (= (jugador-precio a) (jugador-precio b)))
                        (< (jugador-precio a) (jugador-precio b)))
                       (else (anterior-en-el-alfabeto? (jugador-nombre a)
                                                       (jugador-nombre b)))))))))

; Los puntos del equipo se suman por fecha, en una tabla de 3.9 que va
; de la fecha a la suma; después, la fecha de la suma mayor.
; firma: (lista-de simbolo) (lista-de puntaje) -> (o-falso natural)
(define (mejor-fecha nombres puntajes)
  (let ((por-fecha
         (plegar-derecha
          (lambda (p tabla)
            (sobrescrita (puntaje-fecha p)
                         (+ (puntaje-puntos p) (valor-de (puntaje-fecha p) tabla 0))
                         tabla))
          '()
          (filtrar (lambda (p) (memq (puntaje-nombre p) nombres)) puntajes))))
    (if (null? por-fecha)
        #f
        (car (car (sort por-fecha
                        (lambda (a b)
                          (or (> (cdr a) (cdr b))
                              (and (= (cdr a) (cdr b)) (< (car a) (car b)))))))))))

; firma: natural -> (auto -> auto)
(define (turbo n)
  (lambda (a)
    (if (>= (auto-nafta a) n)
        (crea-auto (auto-nombre a) (+ (auto-velocidad a) n) (- (auto-nafta a) n))
        a)))

; firma: natural -> (auto -> auto)
(define (carga litros)
  (lambda (a)
    (crea-auto (auto-nombre a) (auto-velocidad a) (+ (auto-nafta a) litros))))

; firma: auto -> auto
(define (pinchadura a)
  (crea-auto (auto-nombre a) (quotient (auto-velocidad a) 2) (auto-nafta a)))

; Plegar a izquierda: el auto es el acumulado, y cada truco lo cambia.
; firma: (lista-de (auto -> auto)) auto -> auto
(define (con-trucos trucos a)
  (plegar-izquierda (lambda (auto-hasta-ahora truco) (truco auto-hasta-ahora))
                    a
                    trucos))

; firma: natural auto -> booleano
(define (puede-correr? largo a)
  (>= (* 10 (auto-nafta a)) largo))

; firma: natural (lista-de auto) -> (lista-de simbolo)
(define (llegada largo autos)
  (map auto-nombre
       (sort (filtrar (lambda (a) (puede-correr? largo a)) autos)
             (lambda (a b)
               (or (> (auto-velocidad a) (auto-velocidad b))
                   (and (= (auto-velocidad a) (auto-velocidad b))
                        (anterior-en-el-alfabeto? (auto-nombre a) (auto-nombre b))))))))

; Los autos que dejan los trucos, solo los que pueden correr; de ellos,
; el más rápido, y con un empate el primero.
; firma: (lista-de (auto -> auto)) natural auto -> (o-falso auto)
(define (mejor-truco trucos largo a)
  (let ((posibles (filtrar (lambda (b) (puede-correr? largo b))
                           (map (lambda (truco) (truco a)) trucos))))
    (if (null? posibles)
        #f
        (plegar-izquierda (lambda (mejor b)
                            (if (> (auto-velocidad b) (auto-velocidad mejor)) b mejor))
                          (car posibles)
                          (cdr posibles)))))
;;; alternativa fecha-por-fecha
; Las barreras de las dos partes (dadas).
; Primera parte, la liga de fantasía. Un jugador: su nombre, su puesto
; (arquero, defensor, volante o delantero), su club y su precio, en
; millones.
; firma: simbolo simbolo simbolo natural -> jugador
(define (crea-jugador nombre puesto club precio)
  (list nombre puesto club precio))

; firma: jugador -> simbolo
(define (jugador-nombre j) (car j))
; firma: jugador -> simbolo
(define (jugador-puesto j) (cadr j))
; firma: jugador -> simbolo
(define (jugador-club j) (caddr j))
; firma: jugador -> natural
(define (jugador-precio j) (cadddr j))

; Un puntaje: los puntos que obtuvo un jugador en una fecha de la liga.
; firma: natural simbolo entero -> puntaje
(define (crea-puntaje fecha nombre puntos)
  (list fecha nombre puntos))

; firma: puntaje -> natural
(define (puntaje-fecha p) (car p))
; firma: puntaje -> simbolo
(define (puntaje-nombre p) (cadr p))
; firma: puntaje -> entero
(define (puntaje-puntos p) (caddr p))

; Segunda parte, la carrera de autos. Un auto: su nombre, su velocidad,
; en kilómetros por hora, y los litros de nafta que tiene.
; firma: simbolo natural natural -> auto
(define (crea-auto nombre velocidad nafta)
  (list nombre velocidad nafta))

; firma: auto -> simbolo
(define (auto-nombre a) (car a))
; firma: auto -> natural
(define (auto-velocidad a) (cadr a))
; firma: auto -> natural
(define (auto-nafta a) (caddr a))

; Los datos de las dos partes. Los nombres y los números son
; inventados.
(define jugadores-de-la-liga
  (list (crea-jugador 'arce 'arquero 'rojos 6)
        (crea-jugador 'bravo 'arquero 'azules 4)
        (crea-jugador 'cano 'defensor 'rojos 5)
        (crea-jugador 'diaz 'defensor 'verdes 3)
        (crea-jugador 'espina 'defensor 'azules 5)
        (crea-jugador 'farias 'volante 'rojos 7)
        (crea-jugador 'gomez 'volante 'verdes 6)
        (crea-jugador 'heredia 'volante 'azules 4)
        (crea-jugador 'iriarte 'delantero 'rojos 9)
        (crea-jugador 'juncos 'delantero 'verdes 8)
        (crea-jugador 'lagos 'delantero 'azules 6)
        (crea-jugador 'moyano 'volante 'rojos 5)))

(define puntajes-de-la-liga
  (list (crea-puntaje 2 'arce 3)
        (crea-puntaje 1 'arce 6)
        (crea-puntaje 3 'arce 5)
        (crea-puntaje 2 'bravo 7)
        (crea-puntaje 1 'bravo 4)
        (crea-puntaje 3 'bravo 3)
        (crea-puntaje 2 'cano 4)
        (crea-puntaje 1 'cano 7)
        (crea-puntaje 3 'cano 6)
        (crea-puntaje 2 'diaz 6)
        (crea-puntaje 1 'diaz 5)
        (crea-puntaje 3 'diaz 5)
        (crea-puntaje 2 'espina 5)
        (crea-puntaje 1 'espina 7)
        (crea-puntaje 3 'espina 3)
        (crea-puntaje 2 'farias 6)
        (crea-puntaje 1 'farias 8)
        (crea-puntaje 3 'farias 4)
        (crea-puntaje 2 'gomez 9)
        (crea-puntaje 1 'gomez 6)
        (crea-puntaje 3 'gomez 3)
        (crea-puntaje 2 'heredia 5)
        (crea-puntaje 1 'heredia 3)
        (crea-puntaje 3 'heredia 8)
        (crea-puntaje 2 'iriarte 2)
        (crea-puntaje 1 'iriarte 10)
        (crea-puntaje 3 'iriarte 7)
        (crea-puntaje 2 'juncos 8)
        (crea-puntaje 1 'juncos 4)
        (crea-puntaje 3 'juncos 7)
        (crea-puntaje 2 'lagos 6)
        (crea-puntaje 1 'lagos 7)
        (crea-puntaje 3 'lagos 4)
        (crea-puntaje 2 'moyano 6)
        (crea-puntaje 1 'moyano 5)
        (crea-puntaje 3 'moyano 7)))

(define autos-de-la-carrera
  (list (crea-auto 'rayo 120 30)
        (crea-auto 'centella 110 50)
        (crea-auto 'trueno 120 20)
        (crea-auto 'brisa 90 60)
        (crea-auto 'relampago 130 8)))

; filtrar y todos?, de la sección 5.4, y los dos plegados, de la 5.6
; (dadas). R5RS trae map, pero no estas.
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

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; valor-de y sobrescrita, de la sección 3.9, conteo-por, de la etapa
; 8.5, y anterior-en-el-alfabeto?, del ejercicio 8-5-02 (dadas).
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

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: simbolo (lista-de puntaje) -> entero
(define (puntos-del-jugador nombre puntajes)
  (plegar-derecha + 0
                  (map puntaje-puntos
                       (filtrar (lambda (p) (eq? (puntaje-nombre p) nombre))
                                puntajes))))

; firma: simbolo (lista-de jugador) -> jugador
(define (jugador-de-nombre nombre jugadores)
  (cond ((null? jugadores) #f)
        ((eq? (jugador-nombre (car jugadores)) nombre) (car jugadores))
        (else (jugador-de-nombre nombre (cdr jugadores)))))

; Las tres condiciones: sin repetidos (cada nombre aparece una vez en el
; conteo), el precio y los clubes (ningún club cuenta más de 3).
; firma: (lista-de simbolo) natural (lista-de jugador) -> booleano
(define (equipo-valido? nombres presupuesto jugadores)
  (let ((del-equipo (map (lambda (n) (jugador-de-nombre n jugadores)) nombres)))
    (and (= (length (conteo-por (lambda (n) n) nombres)) (length nombres))
         (<= (plegar-derecha + 0 (map jugador-precio del-equipo)) presupuesto)
         (todos? (lambda (par) (<= (cdr par) 3))
                 (conteo-por jugador-club del-equipo)))))

; firma: simbolo (lista-de jugador) (lista-de puntaje) -> (lista-de simbolo)
(define (ranking-del-puesto puesto jugadores puntajes)
  (map jugador-nombre
       (sort (filtrar (lambda (j) (eq? (jugador-puesto j) puesto)) jugadores)
             (lambda (a b)
               (let ((pa (puntos-del-jugador (jugador-nombre a) puntajes))
                     (pb (puntos-del-jugador (jugador-nombre b) puntajes)))
                 (cond ((not (= pa pb)) (> pa pb))
                       ((not (= (jugador-precio a) (jugador-precio b)))
                        (< (jugador-precio a) (jugador-precio b)))
                       (else (anterior-en-el-alfabeto? (jugador-nombre a)
                                                       (jugador-nombre b)))))))))

; Las fechas en que juega el equipo, sin repetir, y la suma de cada una
; con filtrar: una pasada por los puntajes para cada fecha.
; firma: natural (lista-de simbolo) (lista-de puntaje) -> entero
(define (puntos-en-la-fecha fecha nombres puntajes)
  (plegar-derecha + 0
                  (map puntaje-puntos
                       (filtrar (lambda (p) (and (= (puntaje-fecha p) fecha)
                                                 (memq (puntaje-nombre p) nombres)))
                                puntajes))))

; firma: (lista-de simbolo) (lista-de puntaje) -> (o-falso natural)
(define (mejor-fecha nombres puntajes)
  (let ((fechas (sort (map car (conteo-por puntaje-fecha
                                           (filtrar (lambda (p) (memq (puntaje-nombre p) nombres))
                                                    puntajes)))
                      <)))
    (if (null? fechas)
        #f
        (plegar-izquierda (lambda (mejor f)
                            (if (> (puntos-en-la-fecha f nombres puntajes)
                                   (puntos-en-la-fecha mejor nombres puntajes))
                                f
                                mejor))
                          (car fechas)
                          (cdr fechas)))))

; firma: natural -> (auto -> auto)
(define (turbo n)
  (lambda (a)
    (if (>= (auto-nafta a) n)
        (crea-auto (auto-nombre a) (+ (auto-velocidad a) n) (- (auto-nafta a) n))
        a)))

; firma: natural -> (auto -> auto)
(define (carga litros)
  (lambda (a)
    (crea-auto (auto-nombre a) (auto-velocidad a) (+ (auto-nafta a) litros))))

; firma: auto -> auto
(define (pinchadura a)
  (crea-auto (auto-nombre a) (quotient (auto-velocidad a) 2) (auto-nafta a)))

; Plegar a izquierda: el auto es el acumulado, y cada truco lo cambia.
; firma: (lista-de (auto -> auto)) auto -> auto
(define (con-trucos trucos a)
  (plegar-izquierda (lambda (auto-hasta-ahora truco) (truco auto-hasta-ahora))
                    a
                    trucos))

; firma: natural auto -> booleano
(define (puede-correr? largo a)
  (>= (* 10 (auto-nafta a)) largo))

; firma: natural (lista-de auto) -> (lista-de simbolo)
(define (llegada largo autos)
  (map auto-nombre
       (sort (filtrar (lambda (a) (puede-correr? largo a)) autos)
             (lambda (a b)
               (or (> (auto-velocidad a) (auto-velocidad b))
                   (and (= (auto-velocidad a) (auto-velocidad b))
                        (anterior-en-el-alfabeto? (auto-nombre a) (auto-nombre b))))))))

; Los autos que dejan los trucos, solo los que pueden correr; de ellos,
; el más rápido, y con un empate el primero.
; firma: (lista-de (auto -> auto)) natural auto -> (o-falso auto)
(define (mejor-truco trucos largo a)
  (let ((posibles (filtrar (lambda (b) (puede-correr? largo b))
                           (map (lambda (truco) (truco a)) trucos))))
    (if (null? posibles)
        #f
        (plegar-izquierda (lambda (mejor b)
                            (if (> (auto-velocidad b) (auto-velocidad mejor)) b mejor))
                          (car posibles)
                          (cdr posibles)))))
;;; pruebas
(define jugadores-de-la-liga
  (list (crea-jugador 'arce 'arquero 'rojos 6)
        (crea-jugador 'bravo 'arquero 'azules 4)
        (crea-jugador 'cano 'defensor 'rojos 5)
        (crea-jugador 'diaz 'defensor 'verdes 3)
        (crea-jugador 'espina 'defensor 'azules 5)
        (crea-jugador 'farias 'volante 'rojos 7)
        (crea-jugador 'gomez 'volante 'verdes 6)
        (crea-jugador 'heredia 'volante 'azules 4)
        (crea-jugador 'iriarte 'delantero 'rojos 9)
        (crea-jugador 'juncos 'delantero 'verdes 8)
        (crea-jugador 'lagos 'delantero 'azules 6)
        (crea-jugador 'moyano 'volante 'rojos 5)))

(define puntajes-de-la-liga
  (list (crea-puntaje 2 'arce 3)
        (crea-puntaje 1 'arce 6)
        (crea-puntaje 3 'arce 5)
        (crea-puntaje 2 'bravo 7)
        (crea-puntaje 1 'bravo 4)
        (crea-puntaje 3 'bravo 3)
        (crea-puntaje 2 'cano 4)
        (crea-puntaje 1 'cano 7)
        (crea-puntaje 3 'cano 6)
        (crea-puntaje 2 'diaz 6)
        (crea-puntaje 1 'diaz 5)
        (crea-puntaje 3 'diaz 5)
        (crea-puntaje 2 'espina 5)
        (crea-puntaje 1 'espina 7)
        (crea-puntaje 3 'espina 3)
        (crea-puntaje 2 'farias 6)
        (crea-puntaje 1 'farias 8)
        (crea-puntaje 3 'farias 4)
        (crea-puntaje 2 'gomez 9)
        (crea-puntaje 1 'gomez 6)
        (crea-puntaje 3 'gomez 3)
        (crea-puntaje 2 'heredia 5)
        (crea-puntaje 1 'heredia 3)
        (crea-puntaje 3 'heredia 8)
        (crea-puntaje 2 'iriarte 2)
        (crea-puntaje 1 'iriarte 10)
        (crea-puntaje 3 'iriarte 7)
        (crea-puntaje 2 'juncos 8)
        (crea-puntaje 1 'juncos 4)
        (crea-puntaje 3 'juncos 7)
        (crea-puntaje 2 'lagos 6)
        (crea-puntaje 1 'lagos 7)
        (crea-puntaje 3 'lagos 4)
        (crea-puntaje 2 'moyano 6)
        (crea-puntaje 1 'moyano 5)
        (crea-puntaje 3 'moyano 7)))

(define autos-de-la-carrera
  (list (crea-auto 'rayo 120 30)
        (crea-auto 'centella 110 50)
        (crea-auto 'trueno 120 20)
        (crea-auto 'brisa 90 60)
        (crea-auto 'relampago 130 8)))
(define jugadores-de-la-copa
  (list (crea-jugador 'nunez 'arquero 'celestes 5)
        (crea-jugador 'ojeda 'arquero 'grises 5)
        (crea-jugador 'paez 'defensor 'celestes 4)
        (crea-jugador 'quiroga 'defensor 'grises 4)
        (crea-jugador 'rios 'volante 'celestes 6)
        (crea-jugador 'sosa 'volante 'grises 6)
        (crea-jugador 'toledo 'delantero 'celestes 8)
        (crea-jugador 'uriarte 'delantero 'grises 7)))
(define puntajes-de-la-copa
  (list (crea-puntaje 1 'nunez 4)
        (crea-puntaje 1 'ojeda 6)
        (crea-puntaje 1 'paez 5)
        (crea-puntaje 1 'quiroga 2)
        (crea-puntaje 1 'rios 7)
        (crea-puntaje 1 'sosa 5)
        (crea-puntaje 1 'toledo -2)
        (crea-puntaje 1 'uriarte 6)
        (crea-puntaje 2 'nunez 6)
        (crea-puntaje 2 'ojeda 4)
        (crea-puntaje 2 'paez 3)
        (crea-puntaje 2 'quiroga 6)
        (crea-puntaje 2 'rios 3)
        (crea-puntaje 2 'sosa 5)
        (crea-puntaje 2 'toledo 9)
        (crea-puntaje 2 'uriarte 5)))
(define autos-del-rally
  (list (crea-auto 'cometa 100 40)
        (crea-auto 'ventarron 140 15)
        (crea-auto 'tornado 100 25)
        (crea-auto 'nube 70 90)
        (crea-auto 'chispa 140 30)))
(probar "puntos-del-jugador de cada jugador de la liga" (map (lambda (j) (puntos-del-jugador (jugador-nombre j) puntajes-de-la-liga)) jugadores-de-la-liga) '(14 14 17 16 15 18 18 16 19 19 17 18))
(probar "puntos-del-jugador de cada jugador de la copa" (map (lambda (j) (puntos-del-jugador (jugador-nombre j) puntajes-de-la-copa)) jugadores-de-la-copa) '(10 10 8 8 10 10 7 11))
(probar "puntos-del-jugador sin puntajes" (puntos-del-jugador 'arce '()) 0)
(probar "puntos-del-jugador de un jugador de otra liga" (puntos-del-jugador 'toledo puntajes-de-la-liga) 0)
(probar "equipo-valido? ['bravo', 'diaz', 'gomez', 'juncos'] con 25" (equipo-valido? '(bravo diaz gomez juncos) 25 jugadores-de-la-liga) #t)
(probar "equipo-valido? ['bravo', 'diaz', 'gomez', 'juncos'] con 20" (equipo-valido? '(bravo diaz gomez juncos) 20 jugadores-de-la-liga) #f)
(probar "equipo-valido? ['bravo', 'diaz', 'gomez', 'juncos'] con 21" (equipo-valido? '(bravo diaz gomez juncos) 21 jugadores-de-la-liga) #t)
(probar "equipo-valido? ['arce', 'cano', 'farias', 'iriarte'] con 40" (equipo-valido? '(arce cano farias iriarte) 40 jugadores-de-la-liga) #f)
(probar "equipo-valido? ['arce', 'cano', 'farias', 'lagos'] con 40" (equipo-valido? '(arce cano farias lagos) 40 jugadores-de-la-liga) #t)
(probar "equipo-valido? ['bravo', 'diaz', 'bravo'] con 40" (equipo-valido? '(bravo diaz bravo) 40 jugadores-de-la-liga) #f)
(probar "equipo-valido? ['nunez', 'paez', 'rios', 'toledo', 'ojeda'] con 30" (equipo-valido? '(nunez paez rios toledo ojeda) 30 jugadores-de-la-copa) #f)
(probar "equipo-valido? ['nunez', 'paez', 'rios', 'toledo'] con 22" (equipo-valido? '(nunez paez rios toledo) 22 jugadores-de-la-copa) #f)
(probar "equipo-valido? [] con 0" (equipo-valido? '() 0 jugadores-de-la-liga) #t)
(probar "ranking-del-puesto arquero de la liga" (ranking-del-puesto 'arquero jugadores-de-la-liga puntajes-de-la-liga) '(bravo arce))
(probar "ranking-del-puesto defensor de la liga" (ranking-del-puesto 'defensor jugadores-de-la-liga puntajes-de-la-liga) '(cano diaz espina))
(probar "ranking-del-puesto volante de la liga" (ranking-del-puesto 'volante jugadores-de-la-liga puntajes-de-la-liga) '(moyano gomez farias heredia))
(probar "ranking-del-puesto delantero de la liga" (ranking-del-puesto 'delantero jugadores-de-la-liga puntajes-de-la-liga) '(juncos iriarte lagos))
(probar "ranking-del-puesto arquero de la copa" (ranking-del-puesto 'arquero jugadores-de-la-copa puntajes-de-la-copa) '(nunez ojeda))
(probar "ranking-del-puesto defensor de la copa" (ranking-del-puesto 'defensor jugadores-de-la-copa puntajes-de-la-copa) '(paez quiroga))
(probar "ranking-del-puesto volante de la copa" (ranking-del-puesto 'volante jugadores-de-la-copa puntajes-de-la-copa) '(rios sosa))
(probar "ranking-del-puesto delantero de la copa" (ranking-del-puesto 'delantero jugadores-de-la-copa puntajes-de-la-copa) '(uriarte toledo))
(probar "ranking-del-puesto de un puesto sin jugadores" (ranking-del-puesto 'suplente jugadores-de-la-liga puntajes-de-la-liga) '())
(probar "mejor-fecha de ['bravo', 'diaz', 'gomez', 'juncos']" (mejor-fecha '(bravo diaz gomez juncos) puntajes-de-la-liga) 2)
(probar "mejor-fecha de ['arce', 'iriarte', 'farias']" (mejor-fecha '(arce iriarte farias) puntajes-de-la-liga) 1)
(probar "mejor-fecha de ['heredia', 'moyano']" (mejor-fecha '(heredia moyano) puntajes-de-la-liga) 3)
(probar "mejor-fecha de ['nunez', 'ojeda']" (mejor-fecha '(nunez ojeda) puntajes-de-la-copa) 1)
(probar "mejor-fecha de ['toledo', 'rios']" (mejor-fecha '(toledo rios) puntajes-de-la-copa) 2)
(probar "mejor-fecha de ['paez', 'quiroga', 'uriarte']" (mejor-fecha '(paez quiroga uriarte) puntajes-de-la-copa) 2)
(probar "mejor-fecha de un equipo sin puntajes" (mejor-fecha '(toledo) puntajes-de-la-liga) #f)
(probar "turbo devuelve un procedimiento" (procedure? (turbo 10)) #t)
(probar "carga devuelve un procedimiento" (procedure? (carga 10)) #t)
(probar "turbo con nafta" ((turbo 10) (crea-auto 'rayo 120 30)) '(rayo 130 20))
(probar "turbo con justo la nafta" ((turbo 20) (crea-auto 'trueno 120 20)) '(trueno 140 0))
(probar "turbo sin nafta suficiente deja el auto igual" ((turbo 10) (crea-auto 'relampago 130 8)) '(relampago 130 8))
(probar "carga" ((carga 15) (crea-auto 'brisa 90 60)) '(brisa 90 75))
(probar "con-trucos (list (turbo 10) pinchadura) sobre rayo" (con-trucos (list (turbo 10) pinchadura) (crea-auto 'rayo 120 30)) '(rayo 65 20))
(probar "con-trucos (list pinchadura (turbo 10)) sobre rayo" (con-trucos (list pinchadura (turbo 10)) (crea-auto 'rayo 120 30)) '(rayo 70 20))
(probar "con-trucos (list (turbo 10) (carga 5) (turbo 10)) sobre relampago" (con-trucos (list (turbo 10) (carga 5) (turbo 10)) (crea-auto 'relampago 130 8)) '(relampago 140 3))
(probar "con-trucos (list (carga 5) (turbo 10) (turbo 10)) sobre relampago" (con-trucos (list (carga 5) (turbo 10) (turbo 10)) (crea-auto 'relampago 130 8)) '(relampago 140 3))
(probar "con-trucos '() sobre nube" (con-trucos '() (crea-auto 'nube 70 90)) '(nube 70 90))
(probar "puede-correr? 250 con 20 litros" (puede-correr? 250 (crea-auto 'trueno 120 20)) #f)
(probar "puede-correr? 200 con 20 litros" (puede-correr? 200 (crea-auto 'trueno 120 20)) #t)
(probar "puede-correr? 199 con 8 litros" (puede-correr? 199 (crea-auto 'relampago 130 8)) #f)
(probar "puede-correr? 0 con 0 litros" (puede-correr? 0 (crea-auto 'nube 70 0)) #t)
(probar "llegada de 250 km con autos-de-la-carrera" (llegada 250 autos-de-la-carrera) '(rayo centella brisa))
(probar "llegada de 200 km con autos-de-la-carrera" (llegada 200 autos-de-la-carrera) '(rayo trueno centella brisa))
(probar "llegada de 80 km con autos-de-la-carrera" (llegada 80 autos-de-la-carrera) '(relampago rayo trueno centella brisa))
(probar "llegada de 150 km con autos-del-rally" (llegada 150 autos-del-rally) '(chispa ventarron cometa tornado nube))
(probar "llegada de 300 km con autos-del-rally" (llegada 300 autos-del-rally) '(chispa cometa nube))
(probar "llegada de 1000 km con autos-del-rally" (llegada 1000 autos-del-rally) '())
(probar "mejor-truco (list (turbo 10) (carga 20) pinchadura) para 200 km con trueno" (mejor-truco (list (turbo 10) (carga 20) pinchadura) 200 (crea-auto 'trueno 120 20)) '(trueno 120 40))
(probar "mejor-truco (list (turbo 10) (carga 20) pinchadura (turbo 30)) para 200 km con trueno" (mejor-truco (list (turbo 10) (carga 20) pinchadura (turbo 30)) 200 (crea-auto 'trueno 120 20)) '(trueno 120 40))
(probar "mejor-truco (list (turbo 5) (turbo 20)) para 100 km con chispa" (mejor-truco (list (turbo 5) (turbo 20)) 100 (crea-auto 'chispa 140 30)) '(chispa 160 10))
(probar "mejor-truco (list (turbo 5) pinchadura) para 500 km con chispa" (mejor-truco (list (turbo 5) pinchadura) 500 (crea-auto 'chispa 140 30)) #f)
(probar "mejor-truco (list pinchadura (carga 40)) para 500 km con chispa" (mejor-truco (list pinchadura (carga 40)) 500 (crea-auto 'chispa 140 30)) '(chispa 140 70))
(probar "mejor-truco '() para 10 km con nube" (mejor-truco '() 10 (crea-auto 'nube 70 90)) #f)
