; fuentes: UA-P02-E3, MIC-9.1
;;; propuesto
; menor-de-tres: el menor de tres números. Primero, menor, el menor de dos,
; por casos; después, menor-de-tres por composición de menor.
; (menor 7 3) ; ⇒ 3
; (menor-de-tres 4 9 2) ; ⇒ 2

; firma: numero numero -> numero
(define (menor a b)
  ...)

; firma: numero numero numero -> numero
(define (menor-de-tres a b c)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (menor a b)
  (if (< a b) a b))

; firma: numero numero numero -> numero
(define (menor-de-tres a b c)
  (menor a (menor b c)))
;;; alternativa con-if-anidados
; firma: numero numero -> numero
(define (menor a b)
  (if (< a b) a b))

; firma: numero numero numero -> numero
(define (menor-de-tres a b c)
  (if (< a b)
      (if (< a c) a c)
      (if (< b c) b c)))
;;; alternativa con-min
; firma: numero numero -> numero
(define (menor a b)
  (min a b))

; firma: numero numero numero -> numero
(define (menor-de-tres a b c)
  (min a b c))
;;; pruebas
(probar "(menor 7 3)" (menor 7 3) 3)
(probar "(menor 3 7)" (menor 3 7) 3)
(probar "(menor 5 5)" (menor 5 5) 5)
(probar "(menor-de-tres 4 9 2), el menor al final" (menor-de-tres 4 9 2) 2)
(probar "el menor al principio" (menor-de-tres 1 9 4) 1)
(probar "el menor en el medio" (menor-de-tres 8 -3 5) -3)
(probar "con dos iguales" (menor-de-tres 6 2 2) 2)
(probar "los tres iguales" (menor-de-tres 7 7 7) 7)
(probar "con racionales" (menor-de-tres 1/2 1/3 2/3) 1/3)
