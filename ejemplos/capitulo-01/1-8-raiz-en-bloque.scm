; fuentes: L5-ej3, CHI-RAM-2, SICP-ej-raiz-por-aproximaciones
; La misma raíz, con los auxiliares dentro de raiz: x es libre en ellos.
(define (raiz x)
  (define (suficiente? estimacion)
    (< (abs (- (* estimacion estimacion) x)) 0.001))
  (define (mejorada estimacion)
    (/ (+ estimacion (/ x estimacion)) 2))
  (define (desde estimacion)
    (if (suficiente? estimacion)
        estimacion
        (desde (mejorada estimacion))))
  (desde 1.0))
(raiz 9)                                      ; ⇒ 3.00009155413138
(raiz 2)                                      ; ⇒ 1.4142156862745097
(raiz 16)                                     ; ⇒ 4.000000636692939
