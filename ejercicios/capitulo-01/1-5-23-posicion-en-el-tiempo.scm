; fuentes: C211-24-ps3a, P1-1
;;; propuesto
; Un proyectil sale del suelo con rapidez v (en m/s) y un ángulo
; (en radianes) sobre la horizontal. g es la aceleración de la gravedad.
(define g 9.8)
; 1. Las componentes de la velocidad inicial: v·cos(ángulo) y
;    v·sin(ángulo).
(define (velocidad-horizontal v angulo)
  ...)
(define (velocidad-vertical v angulo)
  ...)
; 2. La altura y la distancia recorrida a los t segundos:
;    altura = vy·t − g·t²/2      distancia = vx·t
(define (altura v angulo t)
  ...)
(define (distancia-recorrida v angulo t)
  ...)
; 3. Una partícula se mueve sobre una recta con aceleración a, velocidad
;    inicial v0 y posición inicial x0. Su posición a los t segundos es
;    x0 + v0·t + a·t²/2.
(define (posicion a v0 x0 t)
  ...)
;;; solucion
(define g 9.8)
(define (velocidad-horizontal v angulo)
  (* v (cos angulo)))
(define (velocidad-vertical v angulo)
  (* v (sin angulo)))
(define (altura v angulo t)
  (- (* (velocidad-vertical v angulo) t)
     (/ (* g t t) 2)))
(define (distancia-recorrida v angulo t)
  (* (velocidad-horizontal v angulo) t))
(define (posicion a v0 x0 t)
  (+ x0 (* v0 t) (/ (* a t t) 2)))
;;; pruebas
(probar-aprox "vx con ángulo 0" (velocidad-horizontal 20 0) 20 1e-9)
(probar-aprox "vy con ángulo 0" (velocidad-vertical 20 0) 0 1e-9)
(probar-aprox "vx a 60°" (velocidad-horizontal 10 (/ (* 4 (atan 1)) 3)) 5 1e-9)
(probar-aprox "vy a 30°" (velocidad-vertical 10 (/ (* 4 (atan 1)) 6)) 5 1e-9)
(probar-aprox "altura a 90°, 1 s" (altura 20 (* 2 (atan 1)) 1) 15.1 1e-9)
(probar-aprox "altura a 90°, 2 s" (altura 20 (* 2 (atan 1)) 2) 20.4 1e-9)
(probar-aprox "distancia con ángulo 0, 3 s" (distancia-recorrida 20 0 3) 60 1e-9)
(probar-aprox "posición sin aceleración" (posicion 0 3 10 4) 22 1e-9)
(probar-aprox "posición desde el reposo" (posicion 2 0 0 5) 25 1e-9)
(probar-aprox "posición con todo" (posicion -1 6 2 4) 18 1e-9)
