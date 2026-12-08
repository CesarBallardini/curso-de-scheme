; fuentes: DP-3.3-7
;;; propuesto
; Piedra, papel o tijera, como en el ejercicio 3-4-31, pero para
; cualquier cantidad de personas, que pueden sumarse o dejar de jugar en
; cualquier ronda. En una ronda, cada uno juega contra cada uno de los
; demás: gana un punto por cada uno al que le gana y pierde uno por cada
; uno con el que pierde. Sin recursión propia.
; A. puntos-de-ronda: los pares (nombre . puntos) de una ronda, en el
;    orden de la ronda.
; B. tabla-de-puntajes: recibe una lista de rondas y devuelve la tabla
;    de los puntajes acumulados (nombre . puntaje), con los jugadores en
;    el orden en que jugaron por primera vez. Un plegado lleva la tabla
;    de ronda en ronda; quien llega empieza con 0, y quien no juega una
;    ronda conserva su puntaje.
; C. lideres: los nombres de los que tienen el mayor puntaje al final,
;    en el orden de la tabla (hay al menos una ronda no vacía).
; D. tabla-con-computadora: recibe las rondas y una semilla; en cada
;    ronda juega también la computadora, que se suma al final de la ronda
;    con la jugada (list-ref '(piedra papel tijera) k), donde
;    (aleatorio semilla 3) da (k . semilla-nueva), y la ronda siguiente
;    sortea con semilla-nueva. Devuelve la tabla de puntajes.
; (puntos-de-ronda '((ana . papel) (beto . papel) (carla . tijera)))
; ; ⇒ ((ana . -1) (beto . -1) (carla . 2))
; (tabla-de-puntajes rondas)   ; ⇒ ((ana . 0) (beto . -3) (carla . 2) (dario . 1))
; (lideres rondas)             ; ⇒ (carla)

; le-gana? y resultado, del ejercicio 3-4-31.
; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (or (and (eq? a 'piedra) (eq? b 'tijera))
      (and (eq? a 'tijera) (eq? b 'papel))
      (and (eq? a 'papel) (eq? b 'piedra))))

; firma: simbolo simbolo -> numero
(define (resultado a b)
  (cond ((le-gana? a b) 1)
        ((le-gana? b a) -1)
        (else 0)))

; plegar-izquierda y plegar-derecha, de la sección; reduccion-izquierda,
; del ★ 5-6-02; filtrar, de la 5.4; valor-de y sobrescrita, de la 3.9,
; y sumada, del ejercicio 3-9-36.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; Una ronda es la lista de los pares (nombre . jugada) de quienes juegan
; esa ronda. Cada ronda juega quien quiere: ana y beto empiezan, carla
; llega en la segunda y dario en la tercera.
(define rondas
  '(((ana . piedra) (beto . tijera))
    ((ana . papel) (beto . papel) (carla . tijera))
    ((carla . piedra) (beto . tijera) (dario . papel) (ana . piedra))))

; firma: (lista-de (par-de simbolo simbolo)) -> (tabla-de simbolo entero)
(define (puntos-de-ronda ronda)
  ...)

; firma: (lista-de (lista-de (par-de simbolo simbolo))) -> (tabla-de simbolo entero)
(define (tabla-de-puntajes rondas)
  ...)

; firma: (lista-de (lista-de (par-de simbolo simbolo))) -> (lista-de simbolo)
(define (lideres rondas)
  ...)

; firma: (lista-de (lista-de (par-de simbolo simbolo))) entero -> (tabla-de simbolo entero)
(define (tabla-con-computadora rondas semilla)
  ...)
;;; solucion
; le-gana? y resultado, del ejercicio 3-4-31.
; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (or (and (eq? a 'piedra) (eq? b 'tijera))
      (and (eq? a 'tijera) (eq? b 'papel))
      (and (eq? a 'papel) (eq? b 'piedra))))

; firma: simbolo simbolo -> numero
(define (resultado a b)
  (cond ((le-gana? a b) 1)
        ((le-gana? b a) -1)
        (else 0)))

; plegar-izquierda y plegar-derecha, de la sección; reduccion-izquierda,
; del ★ 5-6-02; filtrar, de la 5.4; valor-de y sobrescrita, de la 3.9,
; y sumada, del ejercicio 3-9-36.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; Una ronda es la lista de los pares (nombre . jugada) de quienes juegan
; esa ronda. Cada ronda juega quien quiere: ana y beto empiezan, carla
; llega en la segunda y dario en la tercera.
(define rondas
  '(((ana . piedra) (beto . tijera))
    ((ana . papel) (beto . papel) (carla . tijera))
    ((carla . piedra) (beto . tijera) (dario . papel) (ana . piedra))))

; Cada jugador suma lo que saca contra todos los de la ronda. Contra sí
; mismo empata, y suma 0: no hace falta sacarlo.
; firma: (lista-de (par-de simbolo simbolo)) -> (tabla-de simbolo entero)
(define (puntos-de-ronda ronda)
  (map (lambda (jugador)
         (cons (car jugador)
               (plegar-derecha + 0 (map (lambda (otro) (resultado (cdr jugador) (cdr otro)))
                                        ronda))))
       ronda))

; La tabla con los puntos de una ronda sumados: un plegado sobre la
; ronda, adentro de otro sobre las rondas.
; firma: (tabla-de simbolo entero) (lista-de (par-de simbolo simbolo)) -> (tabla-de simbolo entero)
(define (tabla-con-ronda tabla ronda)
  (plegar-izquierda (lambda (t par) (sumada (car par) (cdr par) t))
                    tabla
                    (puntos-de-ronda ronda)))

; firma: (lista-de (lista-de (par-de simbolo simbolo))) -> (tabla-de simbolo entero)
(define (tabla-de-puntajes rondas)
  (plegar-izquierda tabla-con-ronda '() rondas))

; firma: (lista-de (lista-de (par-de simbolo simbolo))) -> (lista-de simbolo)
(define (lideres rondas)
  (let* ((tabla (tabla-de-puntajes rondas))
         (mejor ((reduccion-izquierda max) (map cdr tabla))))
    (map car (filtrar (lambda (par) (= (cdr par) mejor)) tabla))))

; Lo acumulado es el par (tabla . semilla): cada ronda sortea la jugada
; de la computadora con la semilla que dejó la anterior.
; firma: (lista-de (lista-de (par-de simbolo simbolo))) entero -> (tabla-de simbolo entero)
(define (tabla-con-computadora rondas semilla)
  (car (plegar-izquierda
        (lambda (estado ronda)
          (let ((sorteo (aleatorio (cdr estado) 3)))
            (cons (tabla-con-ronda (car estado)
                                   (append ronda
                                           (list (cons 'computadora
                                                       (list-ref '(piedra papel tijera) (car sorteo))))))
                  (cdr sorteo))))
        (cons '() semilla)
        rondas)))
;;; alternativa todo-junto
; le-gana? y resultado, del ejercicio 3-4-31.
; firma: simbolo simbolo -> booleano
(define (le-gana? a b)
  (or (and (eq? a 'piedra) (eq? b 'tijera))
      (and (eq? a 'tijera) (eq? b 'papel))
      (and (eq? a 'papel) (eq? b 'piedra))))

; firma: simbolo simbolo -> numero
(define (resultado a b)
  (cond ((le-gana? a b) 1)
        ((le-gana? b a) -1)
        (else 0)))

; plegar-izquierda y plegar-derecha, de la sección; reduccion-izquierda,
; del ★ 5-6-02; filtrar, de la 5.4; valor-de y sobrescrita, de la 3.9,
; y sumada, del ejercicio 3-9-36.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> a) -> ((lista-de a) -> a)
(define (reduccion-izquierda f)
  (lambda (l) (plegar-izquierda f (car l) (cdr l))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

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

; firma: c numero (tabla-de c numero) -> (tabla-de c numero)
(define (sumada clave monto tabla)
  (sobrescrita clave (+ monto (valor-de clave tabla 0)) tabla))

; Una ronda es la lista de los pares (nombre . jugada) de quienes juegan
; esa ronda. Cada ronda juega quien quiere: ana y beto empiezan, carla
; llega en la segunda y dario en la tercera.
(define rondas
  '(((ana . piedra) (beto . tijera))
    ((ana . papel) (beto . papel) (carla . tijera))
    ((carla . piedra) (beto . tijera) (dario . papel) (ana . piedra))))

; Lo que saca un jugador en una ronda, con un solo plegado sobre los
; demás.
; firma: (lista-de (par-de simbolo simbolo)) -> (tabla-de simbolo entero)
(define (puntos-de-ronda ronda)
  (map (lambda (jugador)
         (cons (car jugador)
               (plegar-izquierda (lambda (suma otro) (+ suma (resultado (cdr jugador) (cdr otro))))
                                 0
                                 ronda)))
       ronda))

; Todas las rondas juntas: los puntos de cada una, uno detrás de otro,
; sumados en una sola tabla. Sumar ronda por ronda o todo junto da lo
; mismo, porque la suma no depende del orden.
; firma: (lista-de (lista-de (par-de simbolo simbolo))) -> (tabla-de simbolo entero)
(define (tabla-de-puntajes rondas)
  (plegar-izquierda (lambda (t par) (sumada (car par) (cdr par) t))
                    '()
                    (plegar-derecha (lambda (ronda resto) (append (puntos-de-ronda ronda) resto))
                                    '()
                                    rondas)))

; Un solo plegado sobre la tabla lleva el mejor puntaje y sus nombres,
; al revés.
; firma: (lista-de (lista-de (par-de simbolo simbolo))) -> (lista-de simbolo)
(define (lideres rondas)
  (let ((tabla (tabla-de-puntajes rondas)))
    (reverse
     (cdr (plegar-izquierda (lambda (mejores par)
                              (cond ((> (cdr par) (car mejores)) (list (cdr par) (car par)))
                                    ((= (cdr par) (car mejores))
                                     (cons (car mejores) (cons (car par) (cdr mejores))))
                                    (else mejores)))
                            (list (cdr (car tabla)) (car (car tabla)))
                            (cdr tabla))))))

; Primero se arman las rondas con la computadora, pasando la semilla con
; un plegado, y después se usa tabla-de-puntajes.
; firma: (lista-de (lista-de (par-de simbolo simbolo))) entero -> (tabla-de simbolo entero)
(define (tabla-con-computadora rondas semilla)
  (tabla-de-puntajes
   (reverse
    (car (plegar-izquierda
          (lambda (estado ronda)
            (let ((sorteo (aleatorio (cdr estado) 3)))
              (cons (cons (append ronda
                                  (list (cons 'computadora
                                              (list-ref '(piedra papel tijera) (car sorteo)))))
                          (car estado))
                    (cdr sorteo))))
          (cons '() semilla)
          rondas)))))
;;; pruebas
(probar "A: tres jugadores"
        (puntos-de-ronda '((ana . papel) (beto . papel) (carla . tijera)))
        '((ana . -1) (beto . -1) (carla . 2)))
(probar "A: cada ronda de las del bloque"
        (map puntos-de-ronda rondas)
        '(((ana . 1) (beto . -1))
          ((ana . -1) (beto . -1) (carla . 2))
          ((carla . 0) (beto . -1) (dario . 1) (ana . 0))))
(probar "A: uno solo no gana ni pierde" (puntos-de-ronda '((sola . piedra))) '((sola . 0)))
(probar "A: una ronda vacía" (puntos-de-ronda '()) '())

(probar "B: las rondas del bloque" (tabla-de-puntajes rondas) '((ana . 0) (beto . -3) (carla . 2) (dario . 1)))
(probar "B: una sola ronda" (tabla-de-puntajes (list (car rondas))) '((ana . 1) (beto . -1)))
(probar "B: quien no juega conserva su puntaje"
        (tabla-de-puntajes '(((a . piedra) (b . papel)) ((c . tijera)) ((b . piedra) (c . papel))))
        '((a . -1) (b . 0) (c . 1)))
(probar "B: sin rondas" (tabla-de-puntajes '()) '())

(probar "C: las rondas del bloque" (lideres rondas) '(carla))
(probar "C: todos empatados" (lideres '(((a . piedra) (b . piedra) (c . piedra)))) '(a b c))
(probar "C: uno solo"
        (lideres '(((a . piedra) (b . tijera)) ((b . papel) (a . tijera)) ((c . papel))))
        '(a))

(probar "D: semilla 7"
        (tabla-con-computadora rondas 7)
        '((ana . 0) (beto . -5) (computadora . 1) (carla . 2) (dario . 2)))
(probar "D: semilla 2026"
        (tabla-con-computadora rondas 2026)
        '((ana . 2) (beto . -3) (computadora . -3) (carla . 4) (dario . 0)))
(probar "D: la primera ronda, con tijera"
        (tabla-con-computadora (list (car rondas)) 13)
        '((ana . 2) (beto . -1) (computadora . -1)))
(probar "D: la computadora sola" (tabla-con-computadora '(() ()) 1) '((computadora . 0)))
