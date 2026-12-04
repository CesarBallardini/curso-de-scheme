; fuentes: CHI-EJ-1.4..1.10, HtDP2e-ej-418, TLS-potencia, CA-2.1
;;; propuesto
; Parte B. potencia de una base y un exponente natural, sin expt:
; (potencia 2 10) ; ⇒ 1024. Cualquier base elevada a 0 vale 1.
(define (potencia base exponente)
  ...)
; Parte C. La misma potencia, escrita solo con producto-por-sumas (dado):
; sin * en el cuerpo.
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (+ a (producto-por-sumas a (- b 1)))))
(define (potencia-por-sumas base exponente)
  ...)
;;; solucion
(define (potencia base exponente)
  (if (= exponente 0)
      1
      (* base (potencia base (- exponente 1)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (+ a (producto-por-sumas a (- b 1)))))
(define (potencia-por-sumas base exponente)
  (if (= exponente 0)
      1
      (producto-por-sumas base (potencia-por-sumas base (- exponente 1)))))
;;; pruebas
(probar "B: (potencia 2 10)" (potencia 2 10) 1024)
(probar "B: (potencia 5 0)" (potencia 5 0) 1)
(probar "B: (potencia 0 0)" (potencia 0 0) 1)
(probar "B: (potencia 0 3)" (potencia 0 3) 0)
(probar "B: (potencia 1/2 3)" (potencia 1/2 3) 1/8)
(probar "B: (potencia 2.0 10)" (potencia 2.0 10) 1024.0)
(probar "B: (potencia 1.5 3)" (potencia 1.5 3) 3.375)
(probar "C: (potencia-por-sumas 3 4)" (potencia-por-sumas 3 4) 81)
(probar "C: (potencia-por-sumas 7 0)" (potencia-por-sumas 7 0) 1)
(probar "C: (potencia-por-sumas 2 8)" (potencia-por-sumas 2 8) 256)
;;; predecir
; Parte A. Antes de escribir potencia: con esta definición, predecir.
(define (potencia base exponente)
  (if (= exponente 0)
      1
      (* base (potencia base (- exponente 1)))))
(potencia 5 0)                           ; ⇒ 1
(potencia 3 2)                           ; ⇒ 9
(potencia 2 5)                           ; ⇒ 32
(potencia 2 -1)                          ; ⇒ no-termina
