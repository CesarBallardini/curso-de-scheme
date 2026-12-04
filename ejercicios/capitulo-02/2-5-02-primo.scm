; fuentes: L99-P31, UCO-P3-E4, CHI-EJ-1.4..1.10, 6090-HW3
;;; propuesto
; menor-divisor de un n ≥ 2: el menor divisor mayor que 1. Alcanza con
; probar 2, 3, 4, ... mientras d · d ≤ n; si ninguno divide a n, el menor
; divisor es n. primo? se define por composición: usa menor-divisor.
; (menor-divisor 91) ; ⇒ 7
; (primo? 97) ; ⇒ #t

; firma: numero -> numero
(define (menor-divisor n)
  ...)

; firma: numero -> booleano
(define (primo? n)
  ...)
;;; solucion
; firma: numero -> numero
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))
;;; alternativa con-auxiliar
; firma: numero numero -> numero
(define (divisor-desde n d)
  (cond ((> (* d d) n) n)
        ((= (remainder n d) 0) d)
        (else (divisor-desde n (+ d 1)))))

; firma: numero -> numero
(define (menor-divisor n)
  (divisor-desde n 2))

; firma: numero -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))
;;; pruebas
(probar "(menor-divisor 91)" (menor-divisor 91) 7)
(probar "(menor-divisor 2)" (menor-divisor 2) 2)
(probar "(menor-divisor 100)" (menor-divisor 100) 2)
(probar "(menor-divisor 97), un primo" (menor-divisor 97) 97)
(probar "(menor-divisor 49), el cuadrado de un primo" (menor-divisor 49) 7)
(probar "(menor-divisor 10201), el cuadrado de 101" (menor-divisor 10201) 101)
(probar "(primo? 97)" (primo? 97) #t)
(probar "(primo? 91)" (primo? 91) #f)
(probar "(primo? 2)" (primo? 2) #t)
(probar "(primo? 1)" (primo? 1) #f)
(probar "(primo? 0)" (primo? 0) #f)
(probar "(primo? 121), el cuadrado de 11" (primo? 121) #f)
(probar "(primo? 7919)" (primo? 7919) #t)
(probar "(primo? 1000003), un primo grande" (primo? 1000003) #t)
(probar "(primo? 999983)" (primo? 999983) #t)
(probar "(primo? 1018081), el cuadrado de 1009" (primo? 1018081) #f)
