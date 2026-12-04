; fuentes: UCO-P2-E4
;;; propuesto
; Un vector del plano se da por dos puntos, su origen y su extremo; cada
; punto es un par (x . y). El ángulo entre dos vectores v y w es
;   acos( (v·w) / (|v|·|w|) )
; donde v·w es el producto escalar y |v| la longitud.
; 1. producto-escalar recibe los cuatro puntos: p1 y p2 de v, q1 y q2 de w.
(define (producto-escalar p1 p2 q1 q2)
  ...)
; 2. longitud recibe los dos puntos de un vector.
(define (longitud p1 p2)
  ...)
; 3. angulo recibe los cuatro puntos y devuelve el ángulo en radianes, o
;    #f si alguno de los vectores es nulo (su origen y su extremo son el
;    mismo punto).
(define (angulo p1 p2 q1 q2)
  ...)
;;; solucion
(define (producto-escalar p1 p2 q1 q2)
  (+ (* (- (car p2) (car p1)) (- (car q2) (car q1)))
     (* (- (cdr p2) (cdr p1)) (- (cdr q2) (cdr q1)))))

(define (longitud p1 p2)
  (sqrt (producto-escalar p1 p2 p1 p2)))

(define (angulo p1 p2 q1 q2)
  (if (or (= (longitud p1 p2) 0) (= (longitud q1 q2) 0))
      #f
      (acos (/ (producto-escalar p1 p2 q1 q2)
               (* (longitud p1 p2) (longitud q1 q2))))))
;;; pruebas
(probar "producto escalar" (producto-escalar '(0 . 0) '(1 . 2) '(1 . 1) '(4 . 0)) 1)
(probar-aprox "longitud" (longitud '(1 . 1) '(4 . 5)) 5 1e-9)
(probar-aprox "perpendiculares" (angulo '(0 . 0) '(1 . 0) '(0 . 0) '(0 . 1)) 1.5707963267948966 1e-9)
(probar-aprox "opuestos" (angulo '(0 . 0) '(1 . 0) '(0 . 0) '(-2 . 0)) 3.141592653589793 1e-9)
(probar-aprox "45 grados" (angulo '(0 . 0) '(1 . 0) '(5 . 5) '(6 . 6)) 0.7853981633974483 1e-9)
(probar-aprox "misma dirección" (angulo '(0 . 0) '(3 . 4) '(1 . 1) '(7 . 9)) 0 1e-6)
(probar "un vector nulo" (angulo '(2 . 2) '(2 . 2) '(0 . 0) '(1 . 0)) #f)
