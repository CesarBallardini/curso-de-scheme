; fuentes: PRE-1.4
;;; propuesto
; mayor-ganancia recibe lo que vendieron y lo que gastaron dos negocios, y
; devuelve la mayor de las dos ganancias (ventas menos gastos). Nombrar
; las dos ganancias con un let.
(define (mayor-ganancia ventas-1 gastos-1 ventas-2 gastos-2)
  ...)
;;; solucion
(define (mayor-ganancia ventas-1 gastos-1 ventas-2 gastos-2)
  (let ((ganancia-1 (- ventas-1 gastos-1))
        (ganancia-2 (- ventas-2 gastos-2)))
    (if (> ganancia-1 ganancia-2)
        ganancia-1
        ganancia-2)))
;;; pruebas
(probar "gana más el primero" (mayor-ganancia 1000 400 900 600) 600)
(probar "gana más el segundo" (mayor-ganancia 1000 900 800 100) 700)
(probar "las dos ganancias son iguales" (mayor-ganancia 500 100 900 500) 400)
(probar "los dos pierden: la pérdida menor" (mayor-ganancia 100 300 50 100) -50)
(probar "vende más el que gana menos" (mayor-ganancia 5000 4900 300 50) 250)
