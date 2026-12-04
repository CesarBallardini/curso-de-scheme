; fuentes: PY-sp18-hw08.sign, TSPL-2.7-ej9
;;; propuesto
; signo recibe un número real y devuelve -1 si es negativo, 0 si es cero
; y 1 si es positivo.
(define (signo x)
  ...)
;;; solucion
(define (signo x)
  (cond ((< x 0) -1)
        ((= x 0) 0)
        (else 1)))
;;; alternativa con-if
(define (signo x)
  (if (< x 0)
      -1
      (if (> x 0)
          1
          0)))
;;; pruebas
(probar "signo de -7" (signo -7) -1)
(probar "signo de 0" (signo 0) 0)
(probar "signo de 42" (signo 42) 1)
(probar "signo de -1/2" (signo -1/2) -1)
(probar "signo de 0.001" (signo 0.001) 1)
(probar "signo de -0.25" (signo -0.25) -1)
