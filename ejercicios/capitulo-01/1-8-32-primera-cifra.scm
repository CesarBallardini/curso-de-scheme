; fuentes: FRBA08-G3-1.24
;;; propuesto
; Sin cadenas, con quotient y remainder, para un natural n.
; A. primera-cifra: la cifra de más a la izquierda.
; (primera-cifra 4721) ; ⇒ 4
(define (primera-cifra n)
  ...)
; B. sin-primera-cifra: el número que queda sin esa cifra; (4021 queda 21).
; (sin-primera-cifra 4721) ; ⇒ 721
(define (sin-primera-cifra n)
  ...)
;;; solucion
(define (primera-cifra n)
  (if (< n 10)
      n
      (primera-cifra (quotient n 10))))
(define (sin-primera-cifra n)
  (if (< n 10)
      0
      (let ((sin-la-primera (sin-primera-cifra (quotient n 10))))
        (+ (* sin-la-primera 10) (remainder n 10)))))
;;; pruebas
(probar "A: (primera-cifra 4721)" (primera-cifra 4721) 4)
(probar "A: (primera-cifra 9)" (primera-cifra 9) 9)
(probar "A: (primera-cifra 0)" (primera-cifra 0) 0)
(probar "A: (primera-cifra 10)" (primera-cifra 10) 1)
(probar "B: (sin-primera-cifra 4721)" (sin-primera-cifra 4721) 721)
(probar "B: (sin-primera-cifra 4021)" (sin-primera-cifra 4021) 21)
(probar "B: (sin-primera-cifra 7)" (sin-primera-cifra 7) 0)
(probar "B: (sin-primera-cifra 10)" (sin-primera-cifra 10) 0)
