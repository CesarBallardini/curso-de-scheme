; fuentes: CA-2.9, CA-2.10, CA-2.11
;;; propuesto
; Sobre las cifras de un natural, con quotient y remainder. El 0 tiene una
; cifra, que es 0.
; A. cuantas-veces-la-cifra: cuántas veces aparece la cifra c en n.
; (cuantas-veces-la-cifra 7 7177) ; ⇒ 3
(define (cuantas-veces-la-cifra c n)
  ...)
; B. cuantas-impares: cuántas cifras impares tiene n.
; (cuantas-impares 12345) ; ⇒ 3
(define (cuantas-impares n)
  ...)
; C. suma-de-cifras: la suma de las cifras de n.
; (suma-de-cifras 4721) ; ⇒ 14
(define (suma-de-cifras n)
  ...)
;;; solucion
(define (cuantas-veces-la-cifra c n)
  (if (< n 10)
      (if (= n c) 1 0)
      (+ (if (= (remainder n 10) c) 1 0)
         (cuantas-veces-la-cifra c (quotient n 10)))))
(define (cuantas-impares n)
  (if (< n 10)
      (if (odd? n) 1 0)
      (+ (if (odd? (remainder n 10)) 1 0)
         (cuantas-impares (quotient n 10)))))
(define (suma-de-cifras n)
  (if (< n 10)
      n
      (+ (remainder n 10) (suma-de-cifras (quotient n 10)))))
;;; pruebas
(probar "A: (cuantas-veces-la-cifra 7 7177)" (cuantas-veces-la-cifra 7 7177) 3)
(probar "A: (cuantas-veces-la-cifra 0 1007)" (cuantas-veces-la-cifra 0 1007) 2)
(probar "A: (cuantas-veces-la-cifra 0 0)" (cuantas-veces-la-cifra 0 0) 1)
(probar "A: (cuantas-veces-la-cifra 5 1234)" (cuantas-veces-la-cifra 5 1234) 0)
(probar "B: (cuantas-impares 12345)" (cuantas-impares 12345) 3)
(probar "B: (cuantas-impares 0)" (cuantas-impares 0) 0)
(probar "B: (cuantas-impares 2468)" (cuantas-impares 2468) 0)
(probar "B: (cuantas-impares 9)" (cuantas-impares 9) 1)
(probar "C: (suma-de-cifras 4721)" (suma-de-cifras 4721) 14)
(probar "C: (suma-de-cifras 0)" (suma-de-cifras 0) 0)
(probar "C: (suma-de-cifras 1000)" (suma-de-cifras 1000) 1)
