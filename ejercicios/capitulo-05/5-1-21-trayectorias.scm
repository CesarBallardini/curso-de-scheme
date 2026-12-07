; fuentes: CS2500-S23-Lab8-mp1, CS2500-S23-Lab8-mp2, CS2500-S23-Lab8-mp3, CS2500-S23-Lab8-5, CS2500-S23-Lab8-6, CS2500-S23-Lab8-11, CS2500-S23-Lab8-3
;;; propuesto
; Una posición es un par (x . y) de números exactos. Una trayectoria es
; una función del instante t (un natural) a la posición. Una pelota es el
; registro (pelota nombre trayectoria). Un generador recibe la posición
; de partida (x, y) y una velocidad, y devuelve una trayectoria.
; A. trayectoria-vertical: el generador de la pelota que parte de (x, y)
;    y sube velocidad en cada unidad de tiempo, sin moverse en x.
; B. posiciones: la lista de las posiciones de una trayectoria en los
;    instantes 0, 1, …, n.
; C. trayectoria-en-zigzag: x avanza velocidad en cada instante, y y vale
;    y en los instantes pares e y + velocidad en los impares.
;    trayectoria-en-espiral: en el instante t, la pelota está a distancia
;    velocidad · t de (x, y), sobre un eje: a la derecha si t deja resto 0
;    al dividirlo por 4, arriba si deja 1, a la izquierda si deja 2 y
;    abajo si deja 3. Cada instante, un cuarto de vuelta más y un poco más
;    lejos.
; D. generadores: la lista de los cuatro generadores, en el orden de
;    nombres-de-generadores. pelotas-desde: una pelota por generador, con
;    el nombre que le da nombres-de-generadores, todas desde (x, y) y con
;    la misma velocidad.
; E. ubicador: dado un instante t, la función que recibe una pelota y
;    devuelve su posición en t. posiciones-en: las posiciones de una lista
;    de pelotas en el instante t, con ubicador y map.
; ((trayectoria-vertical 20 0 3) 5) ; ⇒ (20 . 15)
; (posiciones (trayectoria-en-espiral 0 0 1) 3) ; ⇒ ((0 . 0) (0 . 1) (-2 . 0) (0 . -3))

; firma: simbolo (natural -> posicion) -> pelota
(define (crea-pelota nombre trayectoria)
  (list 'pelota nombre trayectoria))

; firma: pelota -> simbolo
(define (pelota-nombre p)
  (cadr p))

; firma: pelota -> (natural -> posicion)
(define (pelota-trayectoria p)
  (caddr p))

; firma: a -> booleano
(define (pelota? x)
  (and (pair? x) (eq? (car x) 'pelota)))

; Tres pelotas de ejemplo: roja sube 3 por unidad de tiempo en x = 20;
; azul avanza 7 en x, y al llegar a 40 vuelve a empezar desde 0; quieta
; no se mueve.
(define roja (crea-pelota 'roja (lambda (t) (cons 20 (* 3 t)))))
(define azul (crea-pelota 'azul (lambda (t) (cons (modulo (* 7 t) 40) 100))))
(define quieta (crea-pelota 'quieta (lambda (t) (cons 5 5))))

; El generador de la pelota que avanza velocidad en x en cada instante.
; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-horizontal x y velocidad)
  (lambda (t)
    (cons (+ x (* velocidad t)) y)))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-vertical x y velocidad)
  ...)

; firma: (natural -> posicion) natural -> (lista-de posicion)
(define (posiciones trayectoria n)
  ...)

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-en-zigzag x y velocidad)
  ...)

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-en-espiral x y velocidad)
  ...)

; firma: (lista-de (numero numero numero -> (natural -> posicion)))
(define generadores
  ...)

(define nombres-de-generadores '(horizontal vertical zigzag espiral))

; firma: numero numero numero -> (lista-de pelota)
(define (pelotas-desde x y velocidad)
  ...)

; firma: natural -> (pelota -> posicion)
(define (ubicador t)
  ...)

; firma: natural (lista-de pelota) -> (lista-de posicion)
(define (posiciones-en t pelotas)
  ...)
;;; solucion
; firma: simbolo (natural -> posicion) -> pelota
(define (crea-pelota nombre trayectoria)
  (list 'pelota nombre trayectoria))

; firma: pelota -> simbolo
(define (pelota-nombre p)
  (cadr p))

; firma: pelota -> (natural -> posicion)
(define (pelota-trayectoria p)
  (caddr p))

; firma: a -> booleano
(define (pelota? x)
  (and (pair? x) (eq? (car x) 'pelota)))

(define roja (crea-pelota 'roja (lambda (t) (cons 20 (* 3 t)))))
(define azul (crea-pelota 'azul (lambda (t) (cons (modulo (* 7 t) 40) 100))))
(define quieta (crea-pelota 'quieta (lambda (t) (cons 5 5))))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-horizontal x y velocidad)
  (lambda (t)
    (cons (+ x (* velocidad t)) y)))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-vertical x y velocidad)
  (lambda (t)
    (cons x (+ y (* velocidad t)))))

; Los instantes se recorren de 0 a n con un let con nombre.
; firma: (natural -> posicion) natural -> (lista-de posicion)
(define (posiciones trayectoria n)
  (let desde ((t 0))
    (if (> t n)
        '()
        (cons (trayectoria t) (desde (+ t 1))))))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-en-zigzag x y velocidad)
  (lambda (t)
    (cons (+ x (* velocidad t))
          (if (even? t)
              y
              (+ y velocidad)))))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-en-espiral x y velocidad)
  (lambda (t)
    (let ((distancia (* velocidad t)))
      (case (modulo t 4)
        ((0) (cons (+ x distancia) y))
        ((1) (cons x (+ y distancia)))
        ((2) (cons (- x distancia) y))
        (else (cons x (- y distancia)))))))

; firma: (lista-de (numero numero numero -> (natural -> posicion)))
(define generadores
  (list trayectoria-horizontal
        trayectoria-vertical
        trayectoria-en-zigzag
        trayectoria-en-espiral))

(define nombres-de-generadores '(horizontal vertical zigzag espiral))

; El map de dos listas recorre a la vez los nombres y los generadores.
; firma: numero numero numero -> (lista-de pelota)
(define (pelotas-desde x y velocidad)
  (map (lambda (nombre generador)
         (crea-pelota nombre (generador x y velocidad)))
       nombres-de-generadores
       generadores))

; firma: natural -> (pelota -> posicion)
(define (ubicador t)
  (lambda (pelota)
    ((pelota-trayectoria pelota) t)))

; firma: natural (lista-de pelota) -> (lista-de posicion)
(define (posiciones-en t pelotas)
  (map (ubicador t) pelotas))
;;; alternativa con-lista-de-instantes
; firma: simbolo (natural -> posicion) -> pelota
(define (crea-pelota nombre trayectoria)
  (list 'pelota nombre trayectoria))

; firma: pelota -> simbolo
(define (pelota-nombre p)
  (cadr p))

; firma: pelota -> (natural -> posicion)
(define (pelota-trayectoria p)
  (caddr p))

; firma: a -> booleano
(define (pelota? x)
  (and (pair? x) (eq? (car x) 'pelota)))

(define roja (crea-pelota 'roja (lambda (t) (cons 20 (* 3 t)))))
(define azul (crea-pelota 'azul (lambda (t) (cons (modulo (* 7 t) 40) 100))))
(define quieta (crea-pelota 'quieta (lambda (t) (cons 5 5))))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-horizontal x y velocidad)
  (lambda (t)
    (cons (+ x (* velocidad t)) y)))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-vertical x y velocidad)
  (lambda (t)
    (cons x (+ y (* velocidad t)))))

; instantes: la lista (0 1 … n).
; firma: natural -> (lista-de natural)
(define (instantes n)
  (let hasta ((t n) (hechos '()))
    (if (< t 0)
        hechos
        (hasta (- t 1) (cons t hechos)))))

; La trayectoria es una función de un argumento: se la pasa a map tal cual.
; firma: (natural -> posicion) natural -> (lista-de posicion)
(define (posiciones trayectoria n)
  (map trayectoria (instantes n)))

; En los impares, (modulo t 2) es 1 y se suma una vez la velocidad.
; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-en-zigzag x y velocidad)
  (lambda (t)
    (cons (+ x (* velocidad t))
          (+ y (* velocidad (modulo t 2))))))

; Las cuatro direcciones, como pares (dx . dy), en el orden de la vuelta.
(define direcciones '((1 . 0) (0 . 1) (-1 . 0) (0 . -1)))

; firma: numero numero numero -> (natural -> posicion)
(define (trayectoria-en-espiral x y velocidad)
  (lambda (t)
    (let ((direccion (list-ref direcciones (modulo t 4)))
          (distancia (* velocidad t)))
      (cons (+ x (* distancia (car direccion)))
            (+ y (* distancia (cdr direccion)))))))

; firma: (lista-de (numero numero numero -> (natural -> posicion)))
(define generadores
  (list trayectoria-horizontal
        trayectoria-vertical
        trayectoria-en-zigzag
        trayectoria-en-espiral))

(define nombres-de-generadores '(horizontal vertical zigzag espiral))

; firma: numero numero numero -> (lista-de pelota)
(define (pelotas-desde x y velocidad)
  (map crea-pelota
       nombres-de-generadores
       (map (lambda (generador) (generador x y velocidad)) generadores)))

; firma: natural -> (pelota -> posicion)
(define (ubicador t)
  (lambda (pelota)
    ((pelota-trayectoria pelota) t)))

; firma: natural (lista-de pelota) -> (lista-de posicion)
(define (posiciones-en t pelotas)
  (map (ubicador t) pelotas))
;;; pruebas
(probar "A: en el instante 0, la partida" ((trayectoria-vertical 20 0 3) 0) '(20 . 0))
(probar "A: en el instante 5" ((trayectoria-vertical 20 0 3) 5) '(20 . 15))
(probar "A: con velocidad negativa, baja" ((trayectoria-vertical 0 100 -10) 4) '(0 . 60))
(probar "A: con velocidad racional" ((trayectoria-vertical 5 0 1/2) 3) '(5 . 3/2))
(probar "B: una horizontal" (posiciones (trayectoria-horizontal 0 7 2) 3)
        '((0 . 7) (2 . 7) (4 . 7) (6 . 7)))
(probar "B: solo el instante 0" (posiciones (trayectoria-horizontal 0 7 2) 0) '((0 . 7)))
(probar "B: una lambda" (posiciones (lambda (t) (cons t (* t t))) 4)
        '((0 . 0) (1 . 1) (2 . 4) (3 . 9) (4 . 16)))
(probar "B: la de la pelota azul" (posiciones (pelota-trayectoria azul) 6)
        '((0 . 100) (7 . 100) (14 . 100) (21 . 100) (28 . 100) (35 . 100) (2 . 100)))
(probar "C: zigzag desde el origen" (posiciones (trayectoria-en-zigzag 0 0 1) 4)
        '((0 . 0) (1 . 1) (2 . 0) (3 . 1) (4 . 0)))
(probar "C: zigzag desde (10, 5), de a 2" ((trayectoria-en-zigzag 10 5 2) 3) '(16 . 7))
(probar "C: espiral desde el origen" (posiciones (trayectoria-en-espiral 0 0 1) 5)
        '((0 . 0) (0 . 1) (-2 . 0) (0 . -3) (4 . 0) (0 . 5)))
(probar "C: espiral desde (10, 10), de a 2, en 2" ((trayectoria-en-espiral 10 10 2) 2) '(6 . 10))
(probar "C: espiral desde (10, 10), de a 2, en 7" ((trayectoria-en-espiral 10 10 2) 7) '(10 . -4))
(probar "C: espiral desde (10, 10), de a 2, en 8" ((trayectoria-en-espiral 10 10 2) 8) '(26 . 10))
(probar "D: cuatro generadores" (length generadores) 4)
(probar "D: los generadores, en orden" (map (lambda (g) ((g 1 1 1) 2)) generadores)
        '((3 . 1) (1 . 3) (3 . 1) (-1 . 1)))
(probar "D: los nombres" (map pelota-nombre (pelotas-desde 0 0 1))
        '(horizontal vertical zigzag espiral))
(probar "D: son pelotas" (map pelota? (pelotas-desde 1 2 3)) '(#t #t #t #t))
(probar "D: dónde están en el instante 3"
        (map (lambda (p) ((pelota-trayectoria p) 3)) (pelotas-desde 0 0 1))
        '((3 . 0) (0 . 3) (3 . 1) (0 . -3)))
(probar "E: el ubicador es un procedimiento" (procedure? (ubicador 3)) #t)
(probar "E: la roja en el instante 2" ((ubicador 2) roja) '(20 . 6))
(probar "E: las tres al principio" (posiciones-en 0 (list roja azul quieta))
        '((20 . 0) (0 . 100) (5 . 5)))
(probar "E: las tres en el instante 10" (posiciones-en 10 (list roja azul quieta))
        '((20 . 30) (30 . 100) (5 . 5)))
(probar "E: ninguna pelota" (posiciones-en 4 '()) '())
(probar "E: las de pelotas-desde" (posiciones-en 1 (pelotas-desde 5 5 2))
        '((7 . 5) (5 . 7) (7 . 7) (5 . 7)))
