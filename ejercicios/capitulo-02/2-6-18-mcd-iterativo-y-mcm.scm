; fuentes: UCO13-P3-E7, CHI-EJ-1.4..1.10, FRBA08-G3-1.16
;;; propuesto
; El mcd de Euclides, del ejemplo 2-6-mcd.
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; A. El mismo mcd, con un let con nombre de dos variables, x e y, que
;    cambian a la vez en cada vuelta.
; (mcd-iterativo 48 18) ; ⇒ 6
; firma: numero numero -> numero
(define (mcd-iterativo a b)
  ...)

; B. mcm, el mínimo común múltiplo de dos naturales positivos: probar los
;    múltiplos del mayor, uno tras otro, hasta que el menor divida a uno.
; (mcm 4 6) ; ⇒ 12
; firma: numero numero -> numero
(define (mcm a b)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> numero
(define (mcd-iterativo a b)
  (let paso ((x a) (y b))
    (if (= y 0)
        x
        (paso y (remainder x y)))))

; firma: numero numero -> numero
(define (mcm a b)
  (let ((mayor (max a b))
        (menor (min a b)))
    (let siguiente ((multiplo mayor))
      (if (= (remainder multiplo menor) 0)
          multiplo
          (siguiente (+ multiplo mayor))))))
;;; alternativa con-el-mcd
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> numero
(define (mcd-iterativo a b)
  (let paso ((x a) (y b))
    (if (= y 0)
        x
        (paso y (remainder x y)))))

; El producto de los dos es el mcd por el mcm.
; firma: numero numero -> numero
(define (mcm a b)
  (quotient (* a b) (mcd a b)))
;;; pruebas
(probar "A: (mcd-iterativo 48 18)" (mcd-iterativo 48 18) 6)
(probar "A: (mcd-iterativo 18 48)" (mcd-iterativo 18 48) 6)
(probar "A: (mcd-iterativo 100 75)" (mcd-iterativo 100 75) 25)
(probar "A: (mcd-iterativo 5 5)" (mcd-iterativo 5 5) 5)
(probar "A: (mcd-iterativo 9 0)" (mcd-iterativo 9 0) 9)
(probar "A: (mcd-iterativo 1071 462), igual que mcd" (mcd-iterativo 1071 462) (mcd 1071 462))
(probar "B: (mcm 4 6)" (mcm 4 6) 12)
(probar "B: (mcm 6 4)" (mcm 6 4) 12)
(probar "B: (mcm 5 5)" (mcm 5 5) 5)
(probar "B: (mcm 7 3)" (mcm 7 3) 21)
(probar "B: (mcm 1 9)" (mcm 1 9) 9)
(probar "B: (mcm 12 18)" (mcm 12 18) 36)
