; fuentes: ML-1.9, ML-1.7
;;; propuesto
; Parte A. suma-por-sucesor y resta-por-predecesor son las del ejercicio
; 1-8-05: suman y restan un natural b a cualquier entero a. suma-entera
; suma dos enteros cualesquiera, con una de las dos según el signo de b.
; Parte B. potencia es la de la sección 2.5, con exponente natural.
; potencia-entera admite también exponentes negativos: b elevado a -n es
; 1 sobre b elevado a n (con b distinto de 0).
; (suma-entera 5 -8) ; ⇒ -3
; (potencia-entera 2 -3) ; ⇒ 1/8
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (resta-por-predecesor a b)
  (if (zero? b)
      a
      (predecesor (resta-por-predecesor a (predecesor b)))))
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))

; firma: numero numero -> numero
(define (suma-entera a b)
  ...)

; firma: numero numero -> numero
(define (potencia-entera base n)
  ...)
;;; solucion
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (resta-por-predecesor a b)
  (if (zero? b)
      a
      (predecesor (resta-por-predecesor a (predecesor b)))))
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))

; firma: numero numero -> numero
(define (suma-entera a b)
  (if (< b 0)
      (resta-por-predecesor a (- b))
      (suma-por-sucesor a b)))

; firma: numero numero -> numero
(define (potencia-entera base n)
  (if (< n 0)
      (/ 1 (potencia base (- n)))
      (potencia base n)))
;;; pruebas
(probar "(suma-entera 5 -8)" (suma-entera 5 -8) -3)
(probar "(suma-entera 5 8)" (suma-entera 5 8) 13)
(probar "(suma-entera -5 -8)" (suma-entera -5 -8) -13)
(probar "(suma-entera -5 0)" (suma-entera -5 0) -5)
(probar "(suma-entera 0 -4)" (suma-entera 0 -4) -4)
(probar "(potencia-entera 2 -3)" (potencia-entera 2 -3) 1/8)
(probar "(potencia-entera 2 10)" (potencia-entera 2 10) 1024)
(probar "(potencia-entera 2/3 -2)" (potencia-entera 2/3 -2) 9/4)
(probar "(potencia-entera -2 -3)" (potencia-entera -2 -3) -1/8)
(probar "(potencia-entera 7 0)" (potencia-entera 7 0) 1)
