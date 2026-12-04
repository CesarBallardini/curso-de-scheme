; fuentes: CS3-sp97-mt1-P1
;;; propuesto
; categoria recibe un entero no negativo y devuelve chico si es menor que
; 10, mediano si va de 10 a 99, y grande si es 100 o más. Escribirlo de
; modo que ninguna llamada haga más de dos comparaciones.
(define (categoria n)
  ...)
;;; solucion
(define (categoria n)
  (cond ((< n 10) 'chico)
        ((< n 100) 'mediano)
        (else 'grande)))
;;; pruebas
(probar "0" (categoria 0) 'chico)
(probar "9" (categoria 9) 'chico)
(probar "10" (categoria 10) 'mediano)
(probar "99" (categoria 99) 'mediano)
(probar "100" (categoria 100) 'grande)
(probar "12345" (categoria 12345) 'grande)
