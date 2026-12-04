; fuentes: UCO13-P3-E9, HtDP2e-ej-505
;;; propuesto
; sin-divisores-desde?: si n no tiene ningún divisor entre d y la raíz de
; n, con un proceso iterativo: d es el candidato a divisor, y sube de a
; uno mientras d · d no pase a n.
; Invariante: n no tiene ningún divisor entre 2 y d - 1.
; primo?: si un natural n es primo, con sin-divisores-desde?.
; (primo? 97) ; ⇒ #t

; firma: natural natural -> booleano
(define (sin-divisores-desde? n d)
  ...)

; firma: natural -> booleano
(define (primo? n)
  ...)
;;; solucion
; Invariante: n no tiene ningún divisor entre 2 y d - 1.
; firma: natural natural -> booleano
(define (sin-divisores-desde? n d)
  (cond ((> (* d d) n) #t)
        ((= (remainder n d) 0) #f)
        (else (sin-divisores-desde? n (+ d 1)))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (sin-divisores-desde? n 2)))
;;; alternativa con-let-con-nombre
; firma: natural natural -> booleano
(define (sin-divisores-desde? n d)
  (cond ((> (* d d) n) #t)
        ((= (remainder n d) 0) #f)
        (else (sin-divisores-desde? n (+ d 1)))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (let probar-con ((d 2))
         (cond ((> (* d d) n) #t)
               ((= (remainder n d) 0) #f)
               (else (probar-con (+ d 1)))))))
;;; pruebas
(probar "97 es primo" (primo? 97) #t)
(probar "2 es primo" (primo? 2) #t)
(probar "1 no es primo" (primo? 1) #f)
(probar "0 no es primo" (primo? 0) #f)
(probar "91 es 7 por 13" (primo? 91) #f)
(probar "un cuadrado" (primo? 49) #f)
(probar "un primo de siete cifras" (primo? 1000003) #t)
(probar "sin divisores desde 5" (sin-divisores-desde? 35 6) #t)
