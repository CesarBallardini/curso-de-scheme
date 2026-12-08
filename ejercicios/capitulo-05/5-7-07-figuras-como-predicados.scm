; fuentes: HtDP2e-ej-296, HtDP2e-ej-297
;;; propuesto
; - distancia: la distancia entre dos puntos p y q, la raíz cuadrada de
;   la suma de los cuadrados de las diferencias de sus coordenadas.
; - circulo-con-distancia: el mismo círculo como predicado que circulo,
;   del ejemplo 5-7-conjuntos-como-predicados, escrito con distancia:
;   los puntos cuya distancia al centro es menor o igual que el radio.
; (distancia (crea-punto 1 2) (crea-punto 4 6))   ; 5.0 en el navegador
; (pertenece? (crea-punto 4 4) (circulo-con-distancia (crea-punto 1 0) 5))
;                                                          ; ⇒ #t

; La barrera de puntos de la sección 4.1.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; El círculo del ejemplo, que compara los cuadrados.
; firma: punto numero -> (punto -> booleano)
(define (circulo centro radio)
  (lambda (p)
    (<= (+ (cuadrado (- (punto-x p) (punto-x centro)))
           (cuadrado (- (punto-y p) (punto-y centro))))
        (cuadrado radio))))

; firma: punto punto -> numero
(define (distancia p q)
  ...)

; firma: punto numero -> (punto -> booleano)
(define (circulo-con-distancia centro radio)
  ...)
;;; solucion
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: punto numero -> (punto -> booleano)
(define (circulo centro radio)
  (lambda (p)
    (<= (+ (cuadrado (- (punto-x p) (punto-x centro)))
           (cuadrado (- (punto-y p) (punto-y centro))))
        (cuadrado radio))))

; Pitágoras: los dos catetos son las diferencias de las coordenadas.
; firma: punto punto -> numero
(define (distancia p q)
  (sqrt (+ (cuadrado (- (punto-x q) (punto-x p)))
           (cuadrado (- (punto-y q) (punto-y p))))))

; firma: punto numero -> (punto -> booleano)
(define (circulo-con-distancia centro radio)
  (lambda (p)
    (<= (distancia p centro) radio)))
;;; alternativa con-let
; Las diferencias se nombran una vez, y el círculo pasa la pregunta a
; una sección: los puntos con distancia al centro que no pasa el radio.
; firma: numero numero -> punto
(define (crea-punto x y)
  (list 'punto x y))

; firma: punto -> numero
(define (punto-x p)
  (cadr p))

; firma: punto -> numero
(define (punto-y p)
  (caddr p))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: punto numero -> (punto -> booleano)
(define (circulo centro radio)
  (lambda (p)
    (<= (+ (cuadrado (- (punto-x p) (punto-x centro)))
           (cuadrado (- (punto-y p) (punto-y centro))))
        (cuadrado radio))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: punto punto -> numero
(define (distancia p q)
  (let ((dx (- (punto-x q) (punto-x p)))
        (dy (- (punto-y q) (punto-y p))))
    (sqrt (+ (* dx dx) (* dy dy)))))

; firma: punto numero -> (punto -> booleano)
(define (circulo-con-distancia centro radio)
  (componer (lambda (d) (<= d radio))
            (lambda (p) (distancia p centro))))
;;; pruebas
(probar-aprox "del origen a (3.0, 4)" (distancia (crea-punto 0 0) (crea-punto 3.0 4)) 5.0 1e-9)
(probar-aprox "del origen a (1, 2)" (distancia (crea-punto 0 0) (crea-punto 1 2)) 2.23606797749979 1e-9)
(probar-aprox "con coordenadas negativas" (distancia (crea-punto -2 -1) (crea-punto 3 2)) 5.830951894845301 1e-9)
(probar-aprox "un punto consigo mismo" (distancia (crea-punto 5.5 -3) (crea-punto 5.5 -3)) 0.0 1e-9)
(probar-aprox "una diagonal" (distancia (crea-punto 0 0) (crea-punto 1 1)) (sqrt 2) 1e-9)
(probar-aprox "con racionales" (distancia (crea-punto 1/2 0) (crea-punto 0 1)) 1.118033988749895 1e-9)
(probar-aprox "no importa el orden"
              (distancia (crea-punto 7 1) (crea-punto 2 9))
              (distancia (crea-punto 2 9) (crea-punto 7 1))
              1e-9)
(probar-error "un punto sin la barrera" (distancia '(3 4) (crea-punto 0 0)))
(define puntos
  (list (crea-punto 0 0) (crea-punto 3 4) (crea-punto 4 4) (crea-punto -5 0)
        (crea-punto 1 -5) (crea-punto 7 0) (crea-punto 4 -4)))
(probar "un círculo de centro (1, 0) y radio 5"
        (map (circulo-con-distancia (crea-punto 1 0) 5) puntos)
        '(#t #t #t #f #t #f #t))
(probar "lo mismo que circulo, con centro (1, 0) y radio 5"
        (map (circulo-con-distancia (crea-punto 1 0) 5) puntos)
        (map (circulo (crea-punto 1 0) 5) puntos))
(probar "lo mismo que circulo, con centro (-2, 1) y radio 3"
        (map (circulo-con-distancia (crea-punto -2 1) 3) puntos)
        (map (circulo (crea-punto -2 1) 3) puntos))
(probar "con pertenece?"
        (pertenece? (crea-punto 4 4) (circulo-con-distancia (crea-punto 1 0) 5))
        #t)
(probar "dos círculos a la vez, cada uno con su centro y su radio"
        (let ((chico (circulo-con-distancia (crea-punto 0 0) 1))
              (grande (circulo-con-distancia (crea-punto 0 0) 10)))
          (list (chico (crea-punto 3 4)) (grande (crea-punto 3 4))))
        '(#f #t))
;;; contexto
; Las figuras del ejemplo 5-7-conjuntos-como-predicados.
(define (crea-punto x y)
  (list 'punto x y))
(define (punto-x p)
  (cadr p))
(define (punto-y p)
  (caddr p))
(define (cuadrado x)
  (* x x))
(define (pertenece? x c)
  (c x))
(define (circulo centro radio)
  (lambda (p)
    (<= (+ (cuadrado (- (punto-x p) (punto-x centro)))
           (cuadrado (- (punto-y p) (punto-y centro))))
        (cuadrado radio))))
(define (rectangulo esquina ancho alto)
  (lambda (p)
    (and (<= (punto-x esquina) (punto-x p) (+ (punto-x esquina) ancho))
         (<= (punto-y esquina) (punto-y p) (+ (punto-y esquina) alto)))))
(define (union a b)
  (lambda (x) (or (a x) (b x))))
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))
(define (complemento c)
  (lambda (x) (not (c x))))
(define (diferencia a b)
  (interseccion a (complemento b)))
(define rueda (circulo (crea-punto 0 0) 2))
(define tabla (rectangulo (crea-punto 1 -1) 6 2))
(define carro (union rueda tabla))
(define arandela (diferencia rueda (circulo (crea-punto 0 0) 1)))
;;; predecir
(pertenece? (crea-punto 2 0) rueda)                ; ⇒ #t
; El borde: 2² + 0² = 4 y el radio al cuadrado también es 4. Como circulo compara con <=, el borde es parte de la rueda.
(pertenece? (crea-punto -1 -1) rueda)              ; ⇒ #t
; 1 + 1 = 2, que no pasa de 4: adentro.
(pertenece? (crea-punto 1 2) rueda)                ; ⇒ #f
; 1 + 4 = 5, más que 4: afuera, aunque cada coordenada sola no pase del radio.
(pertenece? (crea-punto 3/2 3/2) rueda)            ; ⇒ #f
; 9/4 + 9/4 = 9/2, más que 4. El cuadrado de lado 4 que rodea a la rueda tiene esquinas que quedan afuera.
(pertenece? (crea-punto 7 1) tabla)                ; ⇒ #t
; La esquina de arriba a la derecha: x = 1 + 6 = 7 e y = -1 + 2 = 1. Las desigualdades son <=, y las esquinas son parte.
(pertenece? (crea-punto 7 2) tabla)                ; ⇒ #f
; La x está en [1, 7], pero la y pasa de 1.
(pertenece? (crea-punto 0 0) tabla)                ; ⇒ #f
; La tabla empieza en x = 1.
(pertenece? (crea-punto 0 0) carro)                ; ⇒ #t
; No está en la tabla, pero sí en la rueda, y la unión pregunta con or.
(pertenece? (crea-punto 4 -1) carro)               ; ⇒ #t
; En el borde de abajo de la tabla.
(pertenece? (crea-punto 8 0) carro)                ; ⇒ #f
; Ni en la rueda ni en la tabla, que termina en x = 7.
(pertenece? (crea-punto 1 0) arandela)             ; ⇒ #f
; Está en la rueda, pero también en el círculo de radio 1, que incluye su borde: la diferencia lo quita.
(pertenece? (crea-punto 1 1) arandela)             ; ⇒ #t
; 1 + 1 = 2: más que 1 y no más que 4. Está entre los dos bordes.
(pertenece? (crea-punto 0 0) arandela)             ; ⇒ #f
; El centro es el agujero.
(pertenece? (crea-punto 2 1) arandela)             ; ⇒ #f
; 4 + 1 = 5: fuera de la rueda, y por eso fuera de la arandela.
(carro (crea-punto 6 0))                           ; ⇒ #t
; Es lo mismo que (pertenece? (crea-punto 6 0) carro): una figura es un procedimiento que se aplica al punto.
(pertenece? '(2 0) rueda)                          ; ⇒ error
; '(2 0) no es un punto de la barrera: punto-x da 0 (el cadr), y punto-y pide el caddr de una lista de dos elementos.
carro                                              ; ⇒ procedimiento
; La unión devuelve una lambda.
