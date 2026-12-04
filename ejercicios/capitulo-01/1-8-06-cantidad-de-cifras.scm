; fuentes: UCO-P3-E1, 6090-HW3, CA-ej-cantidad-de-cifras
;;; propuesto
; Parte A. cantidad-de-cifras de un entero, por recursión: el 0 tiene una
; cifra, y un negativo tiene las de su opuesto. Usar quotient.
; (cantidad-de-cifras 4721) ; ⇒ 4
(define (cantidad-de-cifras n)
  ...)
; Parte B. La misma cuenta, iterativa, con un let con nombre y un contador.
(define (cantidad-de-cifras-iterativa n)
  ...)
;;; solucion
(define (cantidad-de-cifras n)
  (cond ((< n 0) (cantidad-de-cifras (- n)))
        ((< n 10) 1)
        (else (+ 1 (cantidad-de-cifras (quotient n 10))))))
(define (cantidad-de-cifras-iterativa n)
  (let contar ((resto (abs n)) (cuenta 1))
    (if (< resto 10)
        cuenta
        (contar (quotient resto 10) (+ cuenta 1)))))
;;; pruebas
(probar "A: (cantidad-de-cifras 4721)" (cantidad-de-cifras 4721) 4)
(probar "A: (cantidad-de-cifras 0)" (cantidad-de-cifras 0) 1)
(probar "A: (cantidad-de-cifras 9)" (cantidad-de-cifras 9) 1)
(probar "A: (cantidad-de-cifras 10)" (cantidad-de-cifras 10) 2)
(probar "A: (cantidad-de-cifras -305)" (cantidad-de-cifras -305) 3)
(probar "B: (cantidad-de-cifras-iterativa 4721)" (cantidad-de-cifras-iterativa 4721) 4)
(probar "B: (cantidad-de-cifras-iterativa 0)" (cantidad-de-cifras-iterativa 0) 1)
(probar "B: (cantidad-de-cifras-iterativa -305)" (cantidad-de-cifras-iterativa -305) 3)
(probar "B: (cantidad-de-cifras-iterativa 1000000)" (cantidad-de-cifras-iterativa 1000000) 7)
