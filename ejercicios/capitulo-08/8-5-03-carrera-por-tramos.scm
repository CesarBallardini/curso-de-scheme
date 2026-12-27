; fuentes: MK-CH-1..11
;;; propuesto
; Las barreras de un ciclista y de una etapa (dadas).
; Un ciclista: su nombre, su potencia (los kilómetros por hora que hace
; en el llano), su peso en kilos y su resistencia en la subida, de 1 a
; 10.
; firma: simbolo natural natural natural -> ciclista
(define (crea-ciclista nombre potencia peso resistencia)
  (list nombre potencia peso resistencia))

; firma: ciclista -> simbolo
(define (ciclista-nombre c) (car c))
; firma: ciclista -> natural
(define (ciclista-potencia c) (cadr c))
; firma: ciclista -> natural
(define (ciclista-peso c) (caddr c))
; firma: ciclista -> natural
(define (ciclista-resistencia c) (cadddr c))

; Una etapa: su nombre, su largo en kilómetros y su desnivel, en
; centenas de metros de subida.
; firma: simbolo natural natural -> etapa
(define (crea-etapa nombre largo desnivel)
  (list nombre largo desnivel))

; firma: etapa -> simbolo
(define (etapa-nombre e) (car e))
; firma: etapa -> natural
(define (etapa-largo e) (cadr e))
; firma: etapa -> natural
(define (etapa-desnivel e) (caddr e))

; Los ciclistas y las etapas de la vuelta del litoral. Los nombres y
; los números son inventados.
(define ciclistas-del-litoral
  (list (crea-ciclista 'acuna 42 68 7)
        (crea-ciclista 'benitez 39 61 9)
        (crea-ciclista 'cabral 44 74 5)
        (crea-ciclista 'duarte 40 65 8)
        (crea-ciclista 'escobar 41 70 6)))

(define vuelta-del-litoral
  (list (crea-etapa 'parana-santa-fe 30 0)
        (crea-etapa 'santa-fe-rafaela 96 2)
        (crea-etapa 'rafaela-esperanza 66 1)
        (crea-etapa 'subida-al-cerro 24 12)))

; filtrar, de la sección 5.4, los dos plegados, de la 5.6, y primeros,
; del ejercicio 3-2-08 (dadas). R5RS trae map, pero no estas.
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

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

; El tiempo de un ciclista en una etapa, en minutos, es la suma de dos
; cocientes enteros, cada uno con el producto calculado antes de dividir:
; (quotient (* 60 largo) potencia) más
; (quotient (* desnivel peso) resistencia).

; A. mejor-segun: recibe un comparador mejor? de dos argumentos, que da
;    #t si el primero es mejor que el segundo, y devuelve la función que
;    recibe una lista no vacía y da su mejor elemento; con un empate, el
;    primero de la lista.
;    ((mejor-segun <) '(5 3 8 3)) ; ⇒ 3
;    ((mejor-segun >) '(5 3 8 3)) ; ⇒ 8
; firma: (a a -> booleano) -> ((lista-de a) -> a)
(define (mejor-segun mejor?)
  ...)

; B. tiempo-en-etapa: el tiempo de un ciclista en una etapa.
;    (tiempo-en-etapa (car ciclistas-del-litoral) (cadr vuelta-del-litoral))
;    ; ⇒ 156
; firma: ciclista etapa -> natural
(define (tiempo-en-etapa c e)
  ...)

; C. tiempo-total: la suma de sus tiempos en las etapas.
;    (tiempo-total (car ciclistas-del-litoral) vuelta-del-litoral) ; ⇒ 451
; firma: ciclista (lista-de etapa) -> natural
(define (tiempo-total c etapas)
  ...)

; D. podio: los nombres de los tres ciclistas de menor tiempo total, del
;    primero al tercero; con el mismo tiempo, en orden alfabético.
;    (podio vuelta-del-litoral ciclistas-del-litoral)
;    ; ⇒ (benitez duarte acuna)
; firma: (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (podio etapas ciclistas)
  ...)

; E. ganador-de-etapa: el nombre del ciclista de menor tiempo en una
;    etapa; con un empate, el primero de la lista. Usar mejor-segun.
;    (ganador-de-etapa (car vuelta-del-litoral) ciclistas-del-litoral)
;    ; ⇒ cabral
; firma: etapa (lista-de ciclista) -> simbolo
(define (ganador-de-etapa e ciclistas)
  ...)

; F. mas-etapas-ganadas: el nombre del que ganó más etapas; con un empate,
;    el primero en orden alfabético. Hay al menos una etapa.
;    (mas-etapas-ganadas vuelta-del-litoral ciclistas-del-litoral)
;    ; ⇒ acuna
; firma: (lista-de etapa) (lista-de ciclista) -> simbolo
(define (mas-etapas-ganadas etapas ciclistas)
  ...)

; G. dentro-del-tiempo: los nombres de los que terminan la vuelta en un
;    tiempo total que no pasa del límite, en el orden de la lista.
;    (dentro-del-tiempo 450 vuelta-del-litoral ciclistas-del-litoral)
;    ; ⇒ (benitez duarte)
; firma: natural (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (dentro-del-tiempo limite etapas ciclistas)
  ...)

; H. estadisticas: la lista (mejor peor diferencia) de los tiempos
;    totales: el menor, el mayor y cuánto los separa.
;    (estadisticas vuelta-del-litoral ciclistas-del-litoral)
;    ; ⇒ (430 512 82)
; firma: (lista-de etapa) (lista-de ciclista) -> (lista natural natural natural)
(define (estadisticas etapas ciclistas)
  ...)

; I. carrera-pareja?: #t si, con los tiempos totales ordenados de menor a
;    mayor, cada uno es a lo sumo un 10 % más que el anterior.
;    (carrera-pareja? vuelta-del-litoral ciclistas-del-litoral) ; ⇒ #t
; firma: (lista-de etapa) (lista-de ciclista) -> booleano
(define (carrera-pareja? etapas ciclistas)
  ...)

; J. ciclista-ideal: el ciclista de nombre ideal, con la mayor potencia,
;    el menor peso y la mayor resistencia de la lista.
;    (ciclista-ideal ciclistas-del-litoral) ; ⇒ (ideal 44 61 9)
; firma: (lista-de ciclista) -> ciclista
(define (ciclista-ideal ciclistas)
  ...)
;;; solucion
; Las barreras de un ciclista y de una etapa (dadas).
; Un ciclista: su nombre, su potencia (los kilómetros por hora que hace
; en el llano), su peso en kilos y su resistencia en la subida, de 1 a
; 10.
; firma: simbolo natural natural natural -> ciclista
(define (crea-ciclista nombre potencia peso resistencia)
  (list nombre potencia peso resistencia))

; firma: ciclista -> simbolo
(define (ciclista-nombre c) (car c))
; firma: ciclista -> natural
(define (ciclista-potencia c) (cadr c))
; firma: ciclista -> natural
(define (ciclista-peso c) (caddr c))
; firma: ciclista -> natural
(define (ciclista-resistencia c) (cadddr c))

; Una etapa: su nombre, su largo en kilómetros y su desnivel, en
; centenas de metros de subida.
; firma: simbolo natural natural -> etapa
(define (crea-etapa nombre largo desnivel)
  (list nombre largo desnivel))

; firma: etapa -> simbolo
(define (etapa-nombre e) (car e))
; firma: etapa -> natural
(define (etapa-largo e) (cadr e))
; firma: etapa -> natural
(define (etapa-desnivel e) (caddr e))

; Los ciclistas y las etapas de la vuelta del litoral. Los nombres y
; los números son inventados.
(define ciclistas-del-litoral
  (list (crea-ciclista 'acuna 42 68 7)
        (crea-ciclista 'benitez 39 61 9)
        (crea-ciclista 'cabral 44 74 5)
        (crea-ciclista 'duarte 40 65 8)
        (crea-ciclista 'escobar 41 70 6)))

(define vuelta-del-litoral
  (list (crea-etapa 'parana-santa-fe 30 0)
        (crea-etapa 'santa-fe-rafaela 96 2)
        (crea-etapa 'rafaela-esperanza 66 1)
        (crea-etapa 'subida-al-cerro 24 12)))

; filtrar, de la sección 5.4, los dos plegados, de la 5.6, y primeros,
; del ejercicio 3-2-08 (dadas). R5RS trae map, pero no estas.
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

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

; El mejor hasta ahora se cambia solo por uno mejor: un empate deja al
; que llegó antes.
; firma: (a a -> booleano) -> ((lista-de a) -> a)
(define (mejor-segun mejor?)
  (lambda (lista)
    (plegar-izquierda (lambda (actual x) (if (mejor? x actual) x actual))
                      (car lista)
                      (cdr lista))))

; firma: ciclista etapa -> natural
(define (tiempo-en-etapa c e)
  (+ (quotient (* 60 (etapa-largo e)) (ciclista-potencia c))
     (quotient (* (etapa-desnivel e) (ciclista-peso c))
               (ciclista-resistencia c))))

; firma: ciclista (lista-de etapa) -> natural
(define (tiempo-total c etapas)
  (plegar-derecha + 0 (map (lambda (e) (tiempo-en-etapa c e)) etapas)))

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (podio etapas ciclistas)
  (map ciclista-nombre
       (primeros 3
                 (sort ciclistas
                       (lambda (a b)
                         (let ((ta (tiempo-total a etapas))
                               (tb (tiempo-total b etapas)))
                           (or (< ta tb)
                               (and (= ta tb)
                                    (anterior-en-el-alfabeto? (ciclista-nombre a)
                                                              (ciclista-nombre b))))))))))

; firma: etapa (lista-de ciclista) -> simbolo
(define (ganador-de-etapa e ciclistas)
  (ciclista-nombre
   ((mejor-segun (lambda (a b) (< (tiempo-en-etapa a e) (tiempo-en-etapa b e))))
    ciclistas)))

; Los ganadores de las etapas, contados por nombre.
; firma: (lista-de etapa) (lista-de ciclista) -> simbolo
(define (mas-etapas-ganadas etapas ciclistas)
  (car (car (sort (conteo-por (lambda (nombre) nombre)
                              (map (lambda (e) (ganador-de-etapa e ciclistas)) etapas))
                  antes-por-cantidad?))))

; firma: natural (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (dentro-del-tiempo limite etapas ciclistas)
  (map ciclista-nombre
       (filtrar (lambda (c) (<= (tiempo-total c etapas) limite)) ciclistas)))

; El menor y el mayor salen de mejor-segun con < y con >.
; firma: (lista-de etapa) (lista-de ciclista) -> (lista natural natural natural)
(define (estadisticas etapas ciclistas)
  (let ((tiempos (map (lambda (c) (tiempo-total c etapas)) ciclistas)))
    (let ((mejor ((mejor-segun <) tiempos))
          (peor ((mejor-segun >) tiempos)))
      (list mejor peor (- peor mejor)))))

; Cada tiempo, comparado con el siguiente: b es a lo sumo un 10 % más
; que a si 10 b no pasa de 11 a, sin dividir.
; firma: (lista-de natural) -> booleano
(define (cercanos? tiempos)
  (cond ((or (null? tiempos) (null? (cdr tiempos))) #t)
        ((<= (* 10 (cadr tiempos)) (* 11 (car tiempos))) (cercanos? (cdr tiempos)))
        (else #f)))

; firma: (lista-de etapa) (lista-de ciclista) -> booleano
(define (carrera-pareja? etapas ciclistas)
  (cercanos? (sort (map (lambda (c) (tiempo-total c etapas)) ciclistas) <)))

; firma: (lista-de ciclista) -> ciclista
(define (ciclista-ideal ciclistas)
  (crea-ciclista 'ideal
                 ((mejor-segun >) (map ciclista-potencia ciclistas))
                 ((mejor-segun <) (map ciclista-peso ciclistas))
                 ((mejor-segun >) (map ciclista-resistencia ciclistas))))
;;; alternativa con-recursion
; Las barreras de un ciclista y de una etapa (dadas).
; Un ciclista: su nombre, su potencia (los kilómetros por hora que hace
; en el llano), su peso en kilos y su resistencia en la subida, de 1 a
; 10.
; firma: simbolo natural natural natural -> ciclista
(define (crea-ciclista nombre potencia peso resistencia)
  (list nombre potencia peso resistencia))

; firma: ciclista -> simbolo
(define (ciclista-nombre c) (car c))
; firma: ciclista -> natural
(define (ciclista-potencia c) (cadr c))
; firma: ciclista -> natural
(define (ciclista-peso c) (caddr c))
; firma: ciclista -> natural
(define (ciclista-resistencia c) (cadddr c))

; Una etapa: su nombre, su largo en kilómetros y su desnivel, en
; centenas de metros de subida.
; firma: simbolo natural natural -> etapa
(define (crea-etapa nombre largo desnivel)
  (list nombre largo desnivel))

; firma: etapa -> simbolo
(define (etapa-nombre e) (car e))
; firma: etapa -> natural
(define (etapa-largo e) (cadr e))
; firma: etapa -> natural
(define (etapa-desnivel e) (caddr e))

; Los ciclistas y las etapas de la vuelta del litoral. Los nombres y
; los números son inventados.
(define ciclistas-del-litoral
  (list (crea-ciclista 'acuna 42 68 7)
        (crea-ciclista 'benitez 39 61 9)
        (crea-ciclista 'cabral 44 74 5)
        (crea-ciclista 'duarte 40 65 8)
        (crea-ciclista 'escobar 41 70 6)))

(define vuelta-del-litoral
  (list (crea-etapa 'parana-santa-fe 30 0)
        (crea-etapa 'santa-fe-rafaela 96 2)
        (crea-etapa 'rafaela-esperanza 66 1)
        (crea-etapa 'subida-al-cerro 24 12)))

; filtrar, de la sección 5.4, los dos plegados, de la 5.6, y primeros,
; del ejercicio 3-2-08 (dadas). R5RS trae map, pero no estas.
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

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

; El mejor del resto gana solo si es mejor que el primero: un empate
; deja al primero.
; firma: (a a -> booleano) -> ((lista-de a) -> a)
(define (mejor-segun mejor?)
  (lambda (lista)
    (if (null? (cdr lista))
        (car lista)
        (let ((del-resto ((mejor-segun mejor?) (cdr lista))))
          (if (mejor? del-resto (car lista))
              del-resto
              (car lista))))))

; firma: ciclista etapa -> natural
(define (tiempo-en-etapa c e)
  (+ (quotient (* 60 (etapa-largo e)) (ciclista-potencia c))
     (quotient (* (etapa-desnivel e) (ciclista-peso c))
               (ciclista-resistencia c))))

; firma: ciclista (lista-de etapa) -> natural
(define (tiempo-total c etapas)
  (plegar-derecha + 0 (map (lambda (e) (tiempo-en-etapa c e)) etapas)))

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (podio etapas ciclistas)
  (map ciclista-nombre
       (primeros 3
                 (sort ciclistas
                       (lambda (a b)
                         (let ((ta (tiempo-total a etapas))
                               (tb (tiempo-total b etapas)))
                           (or (< ta tb)
                               (and (= ta tb)
                                    (anterior-en-el-alfabeto? (ciclista-nombre a)
                                                              (ciclista-nombre b))))))))))

; firma: etapa (lista-de ciclista) -> simbolo
(define (ganador-de-etapa e ciclistas)
  (ciclista-nombre
   ((mejor-segun (lambda (a b) (< (tiempo-en-etapa a e) (tiempo-en-etapa b e))))
    ciclistas)))

; Los ganadores de las etapas, contados por nombre.
; firma: (lista-de etapa) (lista-de ciclista) -> simbolo
(define (mas-etapas-ganadas etapas ciclistas)
  (car (car (sort (conteo-por (lambda (nombre) nombre)
                              (map (lambda (e) (ganador-de-etapa e ciclistas)) etapas))
                  antes-por-cantidad?))))

; firma: natural (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (dentro-del-tiempo limite etapas ciclistas)
  (map ciclista-nombre
       (filtrar (lambda (c) (<= (tiempo-total c etapas) limite)) ciclistas)))

; El menor y el mayor salen de mejor-segun con < y con >.
; firma: (lista-de etapa) (lista-de ciclista) -> (lista natural natural natural)
(define (estadisticas etapas ciclistas)
  (let ((tiempos (map (lambda (c) (tiempo-total c etapas)) ciclistas)))
    (let ((mejor ((mejor-segun <) tiempos))
          (peor ((mejor-segun >) tiempos)))
      (list mejor peor (- peor mejor)))))

; Cada tiempo, comparado con el siguiente: b es a lo sumo un 10 % más
; que a si 10 b no pasa de 11 a, sin dividir.
; firma: (lista-de natural) -> booleano
(define (cercanos? tiempos)
  (cond ((or (null? tiempos) (null? (cdr tiempos))) #t)
        ((<= (* 10 (cadr tiempos)) (* 11 (car tiempos))) (cercanos? (cdr tiempos)))
        (else #f)))

; firma: (lista-de etapa) (lista-de ciclista) -> booleano
(define (carrera-pareja? etapas ciclistas)
  (cercanos? (sort (map (lambda (c) (tiempo-total c etapas)) ciclistas) <)))

; firma: (lista-de ciclista) -> ciclista
(define (ciclista-ideal ciclistas)
  (crea-ciclista 'ideal
                 ((mejor-segun >) (map ciclista-potencia ciclistas))
                 ((mejor-segun <) (map ciclista-peso ciclistas))
                 ((mejor-segun >) (map ciclista-resistencia ciclistas))))
;;; alternativa tiempos-ordenados
; Las barreras de un ciclista y de una etapa (dadas).
; Un ciclista: su nombre, su potencia (los kilómetros por hora que hace
; en el llano), su peso en kilos y su resistencia en la subida, de 1 a
; 10.
; firma: simbolo natural natural natural -> ciclista
(define (crea-ciclista nombre potencia peso resistencia)
  (list nombre potencia peso resistencia))

; firma: ciclista -> simbolo
(define (ciclista-nombre c) (car c))
; firma: ciclista -> natural
(define (ciclista-potencia c) (cadr c))
; firma: ciclista -> natural
(define (ciclista-peso c) (caddr c))
; firma: ciclista -> natural
(define (ciclista-resistencia c) (cadddr c))

; Una etapa: su nombre, su largo en kilómetros y su desnivel, en
; centenas de metros de subida.
; firma: simbolo natural natural -> etapa
(define (crea-etapa nombre largo desnivel)
  (list nombre largo desnivel))

; firma: etapa -> simbolo
(define (etapa-nombre e) (car e))
; firma: etapa -> natural
(define (etapa-largo e) (cadr e))
; firma: etapa -> natural
(define (etapa-desnivel e) (caddr e))

; Los ciclistas y las etapas de la vuelta del litoral. Los nombres y
; los números son inventados.
(define ciclistas-del-litoral
  (list (crea-ciclista 'acuna 42 68 7)
        (crea-ciclista 'benitez 39 61 9)
        (crea-ciclista 'cabral 44 74 5)
        (crea-ciclista 'duarte 40 65 8)
        (crea-ciclista 'escobar 41 70 6)))

(define vuelta-del-litoral
  (list (crea-etapa 'parana-santa-fe 30 0)
        (crea-etapa 'santa-fe-rafaela 96 2)
        (crea-etapa 'rafaela-esperanza 66 1)
        (crea-etapa 'subida-al-cerro 24 12)))

; filtrar, de la sección 5.4, los dos plegados, de la 5.6, y primeros,
; del ejercicio 3-2-08 (dadas). R5RS trae map, pero no estas.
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

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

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

; El mejor hasta ahora se cambia solo por uno mejor: un empate deja al
; que llegó antes.
; firma: (a a -> booleano) -> ((lista-de a) -> a)
(define (mejor-segun mejor?)
  (lambda (lista)
    (plegar-izquierda (lambda (actual x) (if (mejor? x actual) x actual))
                      (car lista)
                      (cdr lista))))

; firma: ciclista etapa -> natural
(define (tiempo-en-etapa c e)
  (+ (quotient (* 60 (etapa-largo e)) (ciclista-potencia c))
     (quotient (* (etapa-desnivel e) (ciclista-peso c))
               (ciclista-resistencia c))))

; firma: ciclista (lista-de etapa) -> natural
(define (tiempo-total c etapas)
  (plegar-derecha + 0 (map (lambda (e) (tiempo-en-etapa c e)) etapas)))

; firma: simbolo simbolo -> booleano
(define (anterior-en-el-alfabeto? a b)
  (string<? (symbol->string a) (symbol->string b)))

; firma: (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (podio etapas ciclistas)
  (map ciclista-nombre
       (primeros 3
                 (sort ciclistas
                       (lambda (a b)
                         (let ((ta (tiempo-total a etapas))
                               (tb (tiempo-total b etapas)))
                           (or (< ta tb)
                               (and (= ta tb)
                                    (anterior-en-el-alfabeto? (ciclista-nombre a)
                                                              (ciclista-nombre b))))))))))

; firma: etapa (lista-de ciclista) -> simbolo
(define (ganador-de-etapa e ciclistas)
  (ciclista-nombre
   ((mejor-segun (lambda (a b) (< (tiempo-en-etapa a e) (tiempo-en-etapa b e))))
    ciclistas)))

; Los ganadores de las etapas, contados por nombre.
; firma: (lista-de etapa) (lista-de ciclista) -> simbolo
(define (mas-etapas-ganadas etapas ciclistas)
  (car (car (sort (conteo-por (lambda (nombre) nombre)
                              (map (lambda (e) (ganador-de-etapa e ciclistas)) etapas))
                  antes-por-cantidad?))))

; firma: natural (lista-de etapa) (lista-de ciclista) -> (lista-de simbolo)
(define (dentro-del-tiempo limite etapas ciclistas)
  (map ciclista-nombre
       (filtrar (lambda (c) (<= (tiempo-total c etapas) limite)) ciclistas)))

; Con los tiempos ordenados, el mejor es el primero y el peor, el último.
; firma: (lista-de etapa) (lista-de ciclista) -> (lista natural natural natural)
(define (estadisticas etapas ciclistas)
  (let ((ordenados (sort (map (lambda (c) (tiempo-total c etapas)) ciclistas) <)))
    (let ((mejor (car ordenados))
          (peor (list-ref ordenados (- (length ordenados) 1))))
      (list mejor peor (- peor mejor)))))

; Cada tiempo, comparado con el siguiente: b es a lo sumo un 10 % más
; que a si 10 b no pasa de 11 a, sin dividir.
; firma: (lista-de natural) -> booleano
(define (cercanos? tiempos)
  (cond ((or (null? tiempos) (null? (cdr tiempos))) #t)
        ((<= (* 10 (cadr tiempos)) (* 11 (car tiempos))) (cercanos? (cdr tiempos)))
        (else #f)))

; firma: (lista-de etapa) (lista-de ciclista) -> booleano
(define (carrera-pareja? etapas ciclistas)
  (cercanos? (sort (map (lambda (c) (tiempo-total c etapas)) ciclistas) <)))

; firma: (lista-de ciclista) -> ciclista
(define (ciclista-ideal ciclistas)
  (crea-ciclista 'ideal
                 ((mejor-segun >) (map ciclista-potencia ciclistas))
                 ((mejor-segun <) (map ciclista-peso ciclistas))
                 ((mejor-segun >) (map ciclista-resistencia ciclistas))))
;;; pruebas
(define ciclistas-del-litoral
  (list (crea-ciclista 'acuna 42 68 7)
        (crea-ciclista 'benitez 39 61 9)
        (crea-ciclista 'cabral 44 74 5)
        (crea-ciclista 'duarte 40 65 8)
        (crea-ciclista 'escobar 41 70 6)))
(define vuelta-del-litoral
  (list (crea-etapa 'parana-santa-fe 30 0)
        (crea-etapa 'santa-fe-rafaela 96 2)
        (crea-etapa 'rafaela-esperanza 66 1)
        (crea-etapa 'subida-al-cerro 24 12)))
(define ciclistas-de-la-sierra
  (list (crea-ciclista 'funes 40 64 8)
        (crea-ciclista 'gauna 43 72 6)
        (crea-ciclista 'herrera 40 64 8)
        (crea-ciclista 'ibanez 38 58 10)
        (crea-ciclista 'juarez 45 78 4)
        (crea-ciclista 'ledesma 41 66 7)))
(define vuelta-de-la-sierra
  (list (crea-etapa 'cosquin-la-falda 40 6)
        (crea-etapa 'la-falda-capilla 52 9)
        (crea-etapa 'capilla-cruz-chica 18 14)
        (crea-etapa 'los-gigantes 30 20)
        (crea-etapa 'valle-de-punilla 120 3)))
(probar "mejor-segun devuelve un procedimiento" (procedure? (mejor-segun <)) #t)
(probar "mejor-segun con <" ((mejor-segun <) '(5 3 8 3)) 3)
(probar "mejor-segun con >" ((mejor-segun >) '(5 3 8 3)) 8)
(probar "mejor-segun de un solo elemento" ((mejor-segun <) '(7)) 7)
(probar "mejor-segun: con un empate, el primero de la lista" ((mejor-segun (lambda (a b) (> (string-length a) (string-length b)))) '("sol" "luna" "mar" "nube")) "luna")
(probar "mejor-segun: con un empate entre pares, el primero" ((mejor-segun (lambda (a b) (< (cdr a) (cdr b)))) '((x . 4) (y . 2) (z . 2))) '(y . 2))
(probar "tiempo-en-etapa del ciclista 1 en la etapa 2 del litoral" (tiempo-en-etapa (list-ref ciclistas-del-litoral 0) (list-ref vuelta-del-litoral 1)) 156)
(probar "tiempo-en-etapa del ciclista 1 en la etapa 4 del litoral" (tiempo-en-etapa (list-ref ciclistas-del-litoral 0) (list-ref vuelta-del-litoral 3)) 150)
(probar "tiempo-en-etapa del ciclista 3 en la etapa 2 del litoral" (tiempo-en-etapa (list-ref ciclistas-del-litoral 2) (list-ref vuelta-del-litoral 1)) 159)
(probar "tiempo-en-etapa del ciclista 3 en la etapa 4 del litoral" (tiempo-en-etapa (list-ref ciclistas-del-litoral 2) (list-ref vuelta-del-litoral 3)) 209)
(probar "tiempo-en-etapa del ciclista 1 en la etapa 2 de la sierra" (tiempo-en-etapa (list-ref ciclistas-de-la-sierra 0) (list-ref vuelta-de-la-sierra 1)) 150)
(probar "tiempo-en-etapa del ciclista 1 en la etapa 4 de la sierra" (tiempo-en-etapa (list-ref ciclistas-de-la-sierra 0) (list-ref vuelta-de-la-sierra 3)) 205)
(probar "tiempo-en-etapa del ciclista 3 en la etapa 2 de la sierra" (tiempo-en-etapa (list-ref ciclistas-de-la-sierra 2) (list-ref vuelta-de-la-sierra 1)) 150)
(probar "tiempo-en-etapa del ciclista 3 en la etapa 4 de la sierra" (tiempo-en-etapa (list-ref ciclistas-de-la-sierra 2) (list-ref vuelta-de-la-sierra 3)) 205)
(probar "tiempo-total de cada ciclista del litoral" (map (lambda (c) (tiempo-total c vuelta-del-litoral)) ciclistas-del-litoral) '(451 430 512 445 488))
(probar "tiempo-total de cada ciclista de la sierra" (map (lambda (c) (tiempo-total c vuelta-de-la-sierra)) ciclistas-de-la-sierra) '(806 984 806 709 1359 866))
(probar "tiempo-total sin etapas" (tiempo-total (car ciclistas-del-litoral) '()) 0)
(probar "podio del litoral" (podio vuelta-del-litoral ciclistas-del-litoral) '(benitez duarte acuna))
(probar "podio de la sierra" (podio vuelta-de-la-sierra ciclistas-de-la-sierra) '(ibanez funes herrera))
(probar "podio de dos ciclistas: los dos" (podio vuelta-del-litoral (list (cadr ciclistas-del-litoral) (car ciclistas-del-litoral))) '(benitez acuna))
(probar "ganador-de-etapa de cada etapa del litoral" (map (lambda (e) (ganador-de-etapa e ciclistas-del-litoral)) vuelta-del-litoral) '(cabral acuna acuna benitez))
(probar "ganador-de-etapa de cada etapa de la sierra" (map (lambda (e) (ganador-de-etapa e ciclistas-de-la-sierra)) vuelta-de-la-sierra) '(ibanez ibanez ibanez ibanez gauna))
(probar "ganador-de-etapa con un empate: el primero de la lista" (ganador-de-etapa (crea-etapa 'llano 40 0) (list (crea-ciclista 'ruiz 40 70 5) (crea-ciclista 'paz 40 60 9))) 'ruiz)
(probar "mas-etapas-ganadas del litoral" (mas-etapas-ganadas vuelta-del-litoral ciclistas-del-litoral) 'acuna)
(probar "mas-etapas-ganadas de la sierra" (mas-etapas-ganadas vuelta-de-la-sierra ciclistas-de-la-sierra) 'ibanez)
(probar "mas-etapas-ganadas con un empate: en orden alfabético" (mas-etapas-ganadas (list (list-ref vuelta-de-la-sierra 4) (list-ref vuelta-de-la-sierra 0)) ciclistas-de-la-sierra) 'gauna)
(probar "dentro-del-tiempo 450 en la del litoral" (dentro-del-tiempo 450 vuelta-del-litoral ciclistas-del-litoral) '(benitez duarte))
(probar "dentro-del-tiempo 430 en la del litoral" (dentro-del-tiempo 430 vuelta-del-litoral ciclistas-del-litoral) '(benitez))
(probar "dentro-del-tiempo 429 en la del litoral" (dentro-del-tiempo 429 vuelta-del-litoral ciclistas-del-litoral) '())
(probar "dentro-del-tiempo 1000 en la del litoral" (dentro-del-tiempo 1000 vuelta-del-litoral ciclistas-del-litoral) '(acuna benitez cabral duarte escobar))
(probar "dentro-del-tiempo 900 en la de la sierra" (dentro-del-tiempo 900 vuelta-de-la-sierra ciclistas-de-la-sierra) '(funes herrera ibanez ledesma))
(probar "estadisticas del litoral" (estadisticas vuelta-del-litoral ciclistas-del-litoral) '(430 512 82))
(probar "estadisticas de la sierra" (estadisticas vuelta-de-la-sierra ciclistas-de-la-sierra) '(709 1359 650))
(probar "estadisticas de un solo ciclista" (estadisticas vuelta-del-litoral (list (car ciclistas-del-litoral))) '(451 451 0))
(probar "carrera-pareja? del litoral" (carrera-pareja? vuelta-del-litoral ciclistas-del-litoral) #t)
(probar "carrera-pareja? de la sierra" (carrera-pareja? vuelta-de-la-sierra ciclistas-de-la-sierra) #f)
(probar "carrera-pareja? de un solo ciclista" (carrera-pareja? vuelta-de-la-sierra (list (car ciclistas-de-la-sierra))) #t)
(probar "carrera-pareja?: justo un 10 % más es parejo" (carrera-pareja? (list (crea-etapa 'llano 55 0)) (list (crea-ciclista 'ruiz 30 70 5) (crea-ciclista 'paz 33 60 9))) #t)
(probar "carrera-pareja? de los tres primeros de la sierra" (carrera-pareja? vuelta-de-la-sierra (primeros 3 ciclistas-de-la-sierra)) #f)
(probar "ciclista-ideal del litoral" (ciclista-ideal ciclistas-del-litoral) '(ideal 44 61 9))
(probar "ciclista-ideal de la sierra" (ciclista-ideal ciclistas-de-la-sierra) '(ideal 45 58 10))
