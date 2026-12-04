; fuentes: FRBA-G1-E10
;;; propuesto
; Un sensor mide el nivel de un río, en centímetros, tres veces por día.
; mayor-de-tres y menor-de-tres: con max y min de dos argumentos, sin if.
; dispersion: la diferencia entre la mayor y la menor lectura del día.
; dia-parejo?: la dispersión es menor que 30. dia-loco?: es mayor que 100.
; dia-normal?: ni parejo ni loco, definido con las otras dos.
; (dispersion 320 345 310) ; ⇒ 35

; firma: numero numero numero -> numero
(define (mayor-de-tres a b c)
  ...)

; firma: numero numero numero -> numero
(define (menor-de-tres a b c)
  ...)

; firma: numero numero numero -> numero
(define (dispersion a b c)
  ...)

; firma: numero numero numero -> booleano
(define (dia-parejo? a b c)
  ...)

; firma: numero numero numero -> booleano
(define (dia-loco? a b c)
  ...)

; firma: numero numero numero -> booleano
(define (dia-normal? a b c)
  ...)
;;; solucion
; firma: numero numero numero -> numero
(define (mayor-de-tres a b c)
  (max a (max b c)))

; firma: numero numero numero -> numero
(define (menor-de-tres a b c)
  (min a (min b c)))

; firma: numero numero numero -> numero
(define (dispersion a b c)
  (- (mayor-de-tres a b c) (menor-de-tres a b c)))

; firma: numero numero numero -> booleano
(define (dia-parejo? a b c)
  (< (dispersion a b c) 30))

; firma: numero numero numero -> booleano
(define (dia-loco? a b c)
  (> (dispersion a b c) 100))

; firma: numero numero numero -> booleano
(define (dia-normal? a b c)
  (not (or (dia-parejo? a b c) (dia-loco? a b c))))
;;; pruebas
(probar "(mayor-de-tres 320 345 310)" (mayor-de-tres 320 345 310) 345)
(probar "(menor-de-tres 320 345 310)" (menor-de-tres 320 345 310) 310)
(probar "(dispersion 320 345 310)" (dispersion 320 345 310) 35)
(probar "tres lecturas iguales" (dispersion 300 300 300) 0)
(probar "un día parejo" (dia-parejo? 300 310 305) #t)
(probar "35 no es parejo" (dia-parejo? 320 345 310) #f)
(probar "un día loco" (dia-loco? 250 400 300) #t)
(probar "35 es normal" (dia-normal? 320 345 310) #t)
(probar "un día loco no es normal" (dia-normal? 250 400 300) #f)
(probar "un día parejo no es normal" (dia-normal? 300 310 305) #f)
(probar "30 justo es normal" (dia-normal? 300 330 315) #t)
(probar "100 justo es normal" (dia-normal? 300 400 350) #t)
