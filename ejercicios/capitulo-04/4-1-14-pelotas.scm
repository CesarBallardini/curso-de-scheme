; fuentes: CS2500-S23-Lab5-6, CS2500-S23-Lab5-9, CS2500-S23-Lab5-10, CS2500-S23-Lab5-11, HtDP2e-mp-5.4, HtDP2e-ej-67, HtDP2e-mp-5.6-d, HtDP2e-ej-75, CS2500-S23-HW4-3f, CS2500-S23-Lab6-11, CS2500-S23-Lab8-1, CS2500-S23-Lab8-mp4, CS2500-S23-Lab8-mp6
;;; propuesto
; Una pelota se mueve por una pantalla de 400 por 300, con el origen abajo
; a la izquierda. Su posición es un punto, y su velocidad,
; (velocidad dx dy), dice cuánto se mueve en cada tic del reloj: dx a la
; derecha y dy hacia arriba. Una pelota es (pelota posicion velocidad).
; Los registros ya están escritos. Escribir:
; A. fuera-de-pantalla?: si la pelota salió de la pantalla (el borde
;    todavía es pantalla).
; B. punto-movido y pelota-movida ya están escritas, y la segunda usa a la
;    primera. Escribir sus casos de prueba: casos-de-punto-movido, una
;    lista de casos (punto velocidad resultado), y casos-de-pelota-movida,
;    una lista de casos (pelota resultado), con los resultados calculados
;    a mano. Al menos tres casos en cada lista, y alguno con una velocidad
;    negativa.
; C. pelota-con-gravedad: la pelota con la velocidad vertical rebajada en
;    gravedad unidades; la posición no cambia.
; D. Un anillo, (anillo centro radio), crece una unidad en cada tic.
;    anillo-agrandado: el anillo un tic después.
; E. Un mundo, (mundo tiempo pelotas), cuenta los tics y tiene una lista
;    de pelotas. mundo-siguiente: el mundo un tic después, con una unidad
;    más de tiempo y cada pelota movida.
; (fuera-de-pantalla? (crea-pelota (crea-punto 401 10) (crea-velocidad 1 0)))
; ; ⇒ #t
; (pelota-con-gravedad (crea-pelota (crea-punto 5 5) (crea-velocidad 2 3)))
; ; ⇒ (pelota (punto 5 5) (velocidad 2 2))

(define ancho-de-pantalla 400)
(define alto-de-pantalla 300)
(define gravedad 1)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero numero -> velocidad
(define (crea-velocidad dx dy)
  (list 'velocidad dx dy))

; firma: velocidad -> numero
(define (velocidad-dx v)
  (cadr v))

; firma: velocidad -> numero
(define (velocidad-dy v)
  (caddr v))

; firma: punto velocidad -> pelota
(define (crea-pelota posicion velocidad)
  (list 'pelota posicion velocidad))

; firma: pelota -> punto
(define (pelota-posicion b)
  (cadr b))

; firma: pelota -> velocidad
(define (pelota-velocidad b)
  (caddr b))

; firma: punto numero -> anillo
(define (crea-anillo centro radio)
  (list 'anillo centro radio))

; firma: anillo -> punto
(define (anillo-centro a)
  (cadr a))

; firma: anillo -> numero
(define (anillo-radio a)
  (caddr a))

; firma: natural (lista-de pelota) -> mundo
(define (crea-mundo tiempo pelotas)
  (list 'mundo tiempo pelotas))

; firma: mundo -> natural
(define (mundo-tiempo m)
  (cadr m))

; firma: mundo -> (lista-de pelota)
(define (mundo-pelotas m)
  (caddr m))

; A.
; firma: pelota -> booleano
(define (fuera-de-pantalla? b)
  ...)

; B. Dos funciones que cooperan.
; firma: punto velocidad -> punto
(define (punto-movido p v)
  (crea-punto (+ (punto-x p) (velocidad-dx v))
              (+ (punto-y p) (velocidad-dy v))))

; firma: pelota -> pelota
(define (pelota-movida b)
  (crea-pelota (punto-movido (pelota-posicion b) (pelota-velocidad b))
               (pelota-velocidad b)))

(define casos-de-punto-movido
  (list (list (crea-punto 1 2) (crea-velocidad 3 4) (crea-punto 4 6))
        ...))

(define casos-de-pelota-movida
  (list ...))

; C.
; firma: pelota -> pelota
(define (pelota-con-gravedad b)
  ...)

; D.
; firma: anillo -> anillo
(define (anillo-agrandado a)
  ...)

; E. La plantilla de una función que consume un mundo:
; (define (f m)
;   (... (mundo-tiempo m) ... (... (mundo-pelotas m) ...)))
; firma: mundo -> mundo
(define (mundo-siguiente m)
  ...)
;;; solucion
(define ancho-de-pantalla 400)
(define alto-de-pantalla 300)
(define gravedad 1)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero numero -> velocidad
(define (crea-velocidad dx dy)
  (list 'velocidad dx dy))

; firma: velocidad -> numero
(define (velocidad-dx v)
  (cadr v))

; firma: velocidad -> numero
(define (velocidad-dy v)
  (caddr v))

; firma: punto velocidad -> pelota
(define (crea-pelota posicion velocidad)
  (list 'pelota posicion velocidad))

; firma: pelota -> punto
(define (pelota-posicion b)
  (cadr b))

; firma: pelota -> velocidad
(define (pelota-velocidad b)
  (caddr b))

; firma: punto numero -> anillo
(define (crea-anillo centro radio)
  (list 'anillo centro radio))

; firma: anillo -> punto
(define (anillo-centro a)
  (cadr a))

; firma: anillo -> numero
(define (anillo-radio a)
  (caddr a))

; firma: natural (lista-de pelota) -> mundo
(define (crea-mundo tiempo pelotas)
  (list 'mundo tiempo pelotas))

; firma: mundo -> natural
(define (mundo-tiempo m)
  (cadr m))

; firma: mundo -> (lista-de pelota)
(define (mundo-pelotas m)
  (caddr m))

; A. Afuera, si se pasa de alguno de los cuatro bordes.
; firma: pelota -> booleano
(define (fuera-de-pantalla? b)
  (let ((x (punto-x (pelota-posicion b)))
        (y (punto-y (pelota-posicion b))))
    (or (< x 0) (> x ancho-de-pantalla)
        (< y 0) (> y alto-de-pantalla))))

; B.
; firma: punto velocidad -> punto
(define (punto-movido p v)
  (crea-punto (+ (punto-x p) (velocidad-dx v))
              (+ (punto-y p) (velocidad-dy v))))

; firma: pelota -> pelota
(define (pelota-movida b)
  (crea-pelota (punto-movido (pelota-posicion b) (pelota-velocidad b))
               (pelota-velocidad b)))

; Uno común, uno con velocidades negativas, uno quieto y uno que cruza
; un borde.
(define casos-de-punto-movido
  (list (list (crea-punto 1 2) (crea-velocidad 3 4) (crea-punto 4 6))
        (list (crea-punto 10 10) (crea-velocidad -2 -5) (crea-punto 8 5))
        (list (crea-punto 7 9) (crea-velocidad 0 0) (crea-punto 7 9))
        (list (crea-punto 399 0) (crea-velocidad 5 -1) (crea-punto 404 -1))))

; La velocidad pasa sin cambiar; la posición se mueve con punto-movido.
(define casos-de-pelota-movida
  (list (list (crea-pelota (crea-punto 1 2) (crea-velocidad 3 4))
              (crea-pelota (crea-punto 4 6) (crea-velocidad 3 4)))
        (list (crea-pelota (crea-punto 50 80) (crea-velocidad -10 2))
              (crea-pelota (crea-punto 40 82) (crea-velocidad -10 2)))
        (list (crea-pelota (crea-punto 0 0) (crea-velocidad 0 0))
              (crea-pelota (crea-punto 0 0) (crea-velocidad 0 0)))))

; C. Una pelota nueva: la misma posición, la velocidad con otro dy.
; firma: pelota -> pelota
(define (pelota-con-gravedad b)
  (crea-pelota (pelota-posicion b)
               (crea-velocidad (velocidad-dx (pelota-velocidad b))
                               (- (velocidad-dy (pelota-velocidad b)) gravedad))))

; D.
; firma: anillo -> anillo
(define (anillo-agrandado a)
  (crea-anillo (anillo-centro a) (+ (anillo-radio a) 1)))

; E. La lista de pelotas pide su propia función, con la recursión del
; capítulo 3.
; firma: (lista-de pelota) -> (lista-de pelota)
(define (pelotas-movidas pelotas)
  (if (null? pelotas)
      '()
      (cons (pelota-movida (car pelotas)) (pelotas-movidas (cdr pelotas)))))

; firma: mundo -> mundo
(define (mundo-siguiente m)
  (crea-mundo (+ (mundo-tiempo m) 1)
              (pelotas-movidas (mundo-pelotas m))))
;;; alternativa con-entre
(define ancho-de-pantalla 400)
(define alto-de-pantalla 300)
(define gravedad 1)

; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero numero -> velocidad
(define (crea-velocidad dx dy)
  (list 'velocidad dx dy))

; firma: velocidad -> numero
(define (velocidad-dx v)
  (cadr v))

; firma: velocidad -> numero
(define (velocidad-dy v)
  (caddr v))

; firma: punto velocidad -> pelota
(define (crea-pelota posicion velocidad)
  (list 'pelota posicion velocidad))

; firma: pelota -> punto
(define (pelota-posicion b)
  (cadr b))

; firma: pelota -> velocidad
(define (pelota-velocidad b)
  (caddr b))

; firma: punto numero -> anillo
(define (crea-anillo centro radio)
  (list 'anillo centro radio))

; firma: anillo -> punto
(define (anillo-centro a)
  (cadr a))

; firma: anillo -> numero
(define (anillo-radio a)
  (caddr a))

; firma: natural (lista-de pelota) -> mundo
(define (crea-mundo tiempo pelotas)
  (list 'mundo tiempo pelotas))

; firma: mundo -> natural
(define (mundo-tiempo m)
  (cadr m))

; firma: mundo -> (lista-de pelota)
(define (mundo-pelotas m)
  (caddr m))

; A. Al revés: adentro si cada coordenada está entre 0 y el borde, y
; afuera si no. <= con tres argumentos pregunta las dos cotas juntas.
; firma: punto -> booleano
(define (en-pantalla? p)
  (and (<= 0 (punto-x p) ancho-de-pantalla)
       (<= 0 (punto-y p) alto-de-pantalla)))

; firma: pelota -> booleano
(define (fuera-de-pantalla? b)
  (not (en-pantalla? (pelota-posicion b))))

; B.
; firma: punto velocidad -> punto
(define (punto-movido p v)
  (crea-punto (+ (punto-x p) (velocidad-dx v))
              (+ (punto-y p) (velocidad-dy v))))

; firma: pelota -> pelota
(define (pelota-movida b)
  (crea-pelota (punto-movido (pelota-posicion b) (pelota-velocidad b))
               (pelota-velocidad b)))

(define casos-de-punto-movido
  (list (list (crea-punto 0 0) (crea-velocidad 1 1) (crea-punto 1 1))
        (list (crea-punto 3 3) (crea-velocidad -3 0) (crea-punto 0 3))
        (list (crea-punto 20 30) (crea-velocidad 2 -7) (crea-punto 22 23))))

(define casos-de-pelota-movida
  (list (list (crea-pelota (crea-punto 0 0) (crea-velocidad 1 1))
              (crea-pelota (crea-punto 1 1) (crea-velocidad 1 1)))
        (list (crea-pelota (crea-punto 200 150) (crea-velocidad 0 -6))
              (crea-pelota (crea-punto 200 144) (crea-velocidad 0 -6)))
        (list (crea-pelota (crea-punto 5 5) (crea-velocidad -5 -5))
              (crea-pelota (crea-punto 0 0) (crea-velocidad -5 -5)))))

; C. Con let, la velocidad se lee una sola vez.
; firma: pelota -> pelota
(define (pelota-con-gravedad b)
  (let ((v (pelota-velocidad b)))
    (crea-pelota (pelota-posicion b)
                 (crea-velocidad (velocidad-dx v) (- (velocidad-dy v) gravedad)))))

; D.
; firma: anillo -> anillo
(define (anillo-agrandado a)
  (crea-anillo (anillo-centro a) (+ 1 (anillo-radio a))))

; E.
; firma: (lista-de pelota) -> (lista-de pelota)
(define (pelotas-movidas pelotas)
  (cond ((null? pelotas) '())
        (else (cons (pelota-movida (car pelotas))
                    (pelotas-movidas (cdr pelotas))))))

; firma: mundo -> mundo
(define (mundo-siguiente m)
  (crea-mundo (+ 1 (mundo-tiempo m)) (pelotas-movidas (mundo-pelotas m))))
;;; pruebas
(define (pelota-en x y dx dy)
  (crea-pelota (crea-punto x y) (crea-velocidad dx dy)))

(probar "A: en el medio, adentro" (fuera-de-pantalla? (pelota-en 200 150 3 3)) #f)
(probar "A: en un borde, adentro" (fuera-de-pantalla? (pelota-en 400 0 3 3)) #f)
(probar "A: a la derecha, afuera" (fuera-de-pantalla? (pelota-en 401 10 1 0)) #t)
(probar "A: a la izquierda, afuera" (fuera-de-pantalla? (pelota-en -1 10 1 0)) #t)
(probar "A: arriba, afuera" (fuera-de-pantalla? (pelota-en 10 301 0 1)) #t)
(probar "A: abajo, afuera" (fuera-de-pantalla? (pelota-en 10 -2 0 -1)) #t)

; B: cada caso tiene que estar bien calculado, y los casos tienen que
; alcanzar.
(define (punto-movido-de-referencia p v)
  (crea-punto (+ (punto-x p) (velocidad-dx v)) (+ (punto-y p) (velocidad-dy v))))
(define (pelota-movida-de-referencia b)
  (crea-pelota (punto-movido-de-referencia (pelota-posicion b) (pelota-velocidad b))
               (pelota-velocidad b)))
(define (casos-de-punto-bien? casos)
  (or (null? casos)
      (and (equal? (punto-movido-de-referencia (car (car casos)) (cadr (car casos)))
                   (caddr (car casos)))
           (casos-de-punto-bien? (cdr casos)))))
(define (casos-de-pelota-bien? casos)
  (or (null? casos)
      (and (equal? (pelota-movida-de-referencia (car (car casos))) (cadr (car casos)))
           (casos-de-pelota-bien? (cdr casos)))))
(define (velocidad-negativa? v)
  (or (< (velocidad-dx v) 0) (< (velocidad-dy v) 0)))
(define (alguno-de-punto-negativo? casos)
  (and (pair? casos)
       (or (velocidad-negativa? (cadr (car casos)))
           (alguno-de-punto-negativo? (cdr casos)))))
(define (alguno-de-pelota-negativo? casos)
  (and (pair? casos)
       (or (velocidad-negativa? (pelota-velocidad (car (car casos))))
           (alguno-de-pelota-negativo? (cdr casos)))))

(probar "B: los resultados de punto-movido están bien" (casos-de-punto-bien? casos-de-punto-movido) #t)
(probar "B: al menos tres casos de punto-movido" (>= (length casos-de-punto-movido) 3) #t)
(probar "B: un caso de punto-movido con velocidad negativa" (alguno-de-punto-negativo? casos-de-punto-movido) #t)
(probar "B: los resultados de pelota-movida están bien" (casos-de-pelota-bien? casos-de-pelota-movida) #t)
(probar "B: al menos tres casos de pelota-movida" (>= (length casos-de-pelota-movida) 3) #t)
(probar "B: un caso de pelota-movida con velocidad negativa" (alguno-de-pelota-negativo? casos-de-pelota-movida) #t)

(probar "C: la gravedad baja dy" (pelota-con-gravedad (pelota-en 5 5 2 3)) (pelota-en 5 5 2 2))
(probar "C: una pelota quieta empieza a caer" (pelota-con-gravedad (pelota-en 9 100 0 0)) (pelota-en 9 100 0 -1))
(probar "C: dos tics de gravedad" (pelota-con-gravedad (pelota-con-gravedad (pelota-en 0 0 4 -2))) (pelota-en 0 0 4 -4))
(probar "C: la original no cambia"
        (let ((b (pelota-en 5 5 2 3)))
          (list (pelota-con-gravedad b) b))
        (list (pelota-en 5 5 2 2) (pelota-en 5 5 2 3)))

(probar "D: un anillo crece" (anillo-agrandado (crea-anillo (crea-punto 3 4) 10)) (crea-anillo (crea-punto 3 4) 11))
(probar "D: un anillo de radio 0" (anillo-agrandado (crea-anillo (crea-punto 0 0) 0)) (crea-anillo (crea-punto 0 0) 1))
(probar "D: dos tics" (anillo-radio (anillo-agrandado (anillo-agrandado (crea-anillo (crea-punto 1 1) 5)))) 7)

(probar "E: un mundo sin pelotas" (mundo-siguiente (crea-mundo 0 '())) (crea-mundo 1 '()))
(probar "E: un mundo con una pelota"
        (mundo-siguiente (crea-mundo 7 (list (pelota-en 1 2 3 4))))
        (crea-mundo 8 (list (pelota-en 4 6 3 4))))
(probar "E: un mundo con tres pelotas, en orden"
        (mundo-siguiente (crea-mundo 41 (list (pelota-en 0 0 1 1) (pelota-en 10 10 -2 0) (pelota-en 5 5 0 -5))))
        (crea-mundo 42 (list (pelota-en 1 1 1 1) (pelota-en 8 10 -2 0) (pelota-en 5 0 0 -5))))
(probar "E: dos tics"
        (mundo-siguiente (mundo-siguiente (crea-mundo 0 (list (pelota-en 0 0 2 3)))))
        (crea-mundo 2 (list (pelota-en 4 6 2 3))))
;;; contexto
(define (crea-punto x y)
  (list 'punto x y))

(define (crea-velocidad dx dy)
  (list 'velocidad dx dy))

(define (crea-pelota posicion velocidad)
  (list 'pelota posicion velocidad))
;;; escribir
; ? La pelota que está en el punto (10, 20) y en cada tic se mueve 3 a la
;   derecha y 2 hacia abajo.
(crea-pelota (crea-punto 10 20) (crea-velocidad 3 -2))
; La velocidad hacia abajo es un dy negativo: el eje y crece hacia arriba.
; ? Una pelota quieta en el centro de la pantalla de 400 por 300.
(crea-pelota (crea-punto 200 150) (crea-velocidad 0 0))
; Quieta es velocidad cero en los dos ejes; el centro es la mitad de cada lado.
; ? Una pelota que cae en línea recta, 4 unidades por tic, desde el borde de
;   arriba de la pantalla, en x = 50.
(crea-pelota (crea-punto 50 300) (crea-velocidad 0 -4))
; El borde de arriba es y = 300; caer en línea recta es dx = 0.
