; fuentes: CS2500-S23-Lab6-4, CS2500-S23-Lab6-9
;;; propuesto
; La torre de la sección 1.8 (ejercicio 1-8-05): el sucesor, el
; predecesor, la suma con sucesores y el producto con sumas.
; doble: el doble de un natural, solo con sucesor, predecesor y zero?.
; factorial: con producto-por-sumas, sin + ni *.
; (doble 7) ; ⇒ 14
; (factorial 5) ; ⇒ 120
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; firma: numero -> numero
(define (doble n)
  ...)

; firma: numero -> numero
(define (factorial n)
  ...)
;;; solucion
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; firma: numero -> numero
(define (doble n)
  (cond ((zero? n) 0)
        (else (sucesor (sucesor (doble (predecesor n)))))))

; firma: numero -> numero
(define (factorial n)
  (cond ((zero? n) 1)
        (else (producto-por-sumas n (factorial (predecesor n))))))
;;; alternativa doble-con-la-suma
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; firma: numero -> numero
(define (doble n)
  (suma-por-sucesor n n))

; firma: numero -> numero
(define (factorial n)
  (cond ((zero? n) 1)
        (else (producto-por-sumas n (factorial (predecesor n))))))
;;; pruebas
(probar "(doble 7)" (doble 7) 14)
(probar "(doble 0)" (doble 0) 0)
(probar "(doble 1)" (doble 1) 2)
(probar "(doble 50)" (doble 50) 100)
(probar "(factorial 5)" (factorial 5) 120)
(probar "(factorial 0)" (factorial 0) 1)
(probar "(factorial 1)" (factorial 1) 1)
(probar "(factorial 6)" (factorial 6) 720)
