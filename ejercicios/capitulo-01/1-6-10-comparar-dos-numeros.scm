; fuentes: PY-sp23-lab11.over-or-under
;;; propuesto
; comparacion recibe dos números a y b, y devuelve -1 si a es menor que
; b, 0 si son iguales y 1 si a es mayor. Escribirla con if.
(define (comparacion a b)
  ...)

; comparacion-2 hace lo mismo, escrita con cond.
(define (comparacion-2 a b)
  ...)
;;; solucion
(define (comparacion a b)
  (if (< a b)
      -1
      (if (= a b)
          0
          1)))

(define (comparacion-2 a b)
  (cond ((< a b) -1)
        ((= a b) 0)
        (else 1)))
;;; pruebas
(probar "if: 3 y 8" (comparacion 3 8) -1)
(probar "if: 8 y 8" (comparacion 8 8) 0)
(probar "if: 8 y 3" (comparacion 8 3) 1)
(probar "if: 1/2 y 0.5" (comparacion 1/2 0.5) 0)
(probar "cond: 3 y 8" (comparacion-2 3 8) -1)
(probar "cond: 8 y 8" (comparacion-2 8 8) 0)
(probar "cond: 8 y 3" (comparacion-2 8 3) 1)
(probar "cond: -2 y -5" (comparacion-2 -2 -5) 1)
