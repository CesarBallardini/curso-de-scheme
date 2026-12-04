; fuentes: TSPL-2.7-ej1, C311-a0-7, TEC-EX-05
; El valor absoluto con if: si n es negativo, su opuesto; si no, n.
(define (valor-absoluto n)
  (if (< n 0)
      (- 0 n)
      n))
(valor-absoluto 77)              ; ⇒ 77
(valor-absoluto -77)             ; ⇒ 77
(valor-absoluto 0)               ; ⇒ 0

; Cinco maneras más de escribir lo mismo.
(define (valor-absoluto-2 n)
  (if (>= n 0) n (- 0 n)))
(define (valor-absoluto-3 n)
  (if (not (< n 0)) n (- 0 n)))
(define (valor-absoluto-4 n)
  (if (or (> n 0) (= n 0)) n (- 0 n)))
(define (valor-absoluto-5 n)
  (if (= n 0) 0 (if (< n 0) (- 0 n) n)))
(define (valor-absoluto-6 n)
  ((if (>= n 0) + -) 0 n))
(list (valor-absoluto-2 -5) (valor-absoluto-3 -5) (valor-absoluto-4 -5)
      (valor-absoluto-5 -5) (valor-absoluto-6 -5))
; ⇒ (5 5 5 5 5)
(valor-absoluto-6 -5/2)          ; ⇒ 5/2
(valor-absoluto-6 3.5)           ; ⇒ 3.5

; La primitiva de R5RS.
(abs -12)                        ; ⇒ 12
