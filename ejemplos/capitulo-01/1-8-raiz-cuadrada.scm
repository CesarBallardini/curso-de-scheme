; fuentes: L2-ej5, TEC-EX-14, UCO-T4-EJ3, RFSE-ej-raiz-newton
; La raíz cuadrada de Newton: mejorar la estimación hasta que alcance.
(define (cuadrado x) (* x x))
(define (promedio a b) (/ (+ a b) 2))
(define (suficiente? estimacion x)
  (< (abs (- (cuadrado estimacion) x)) 0.001))
(define (mejorada estimacion x)
  (promedio estimacion (/ x estimacion)))
(define (raiz-desde estimacion x)
  (if (suficiente? estimacion x)
      estimacion
      (raiz-desde (mejorada estimacion x) x)))
(define (raiz x)
  (raiz-desde 1.0 x))
(mejorada 1.0 9)                              ; ⇒ 5.0
(mejorada 5.0 9)                              ; ⇒ 3.4
(suficiente? 3.0 9)                           ; ⇒ #t
(suficiente? 3.4 9)                           ; ⇒ #f
(raiz 9)                                      ; ⇒ 3.00009155413138
(raiz 2)                                      ; ⇒ 1.4142156862745097
