; fuentes: NAV-12.1
;;; propuesto
; raiz recibe un número x no negativo y, optativamente, un grado n. Sin el
; grado devuelve la raíz cuadrada de x; con él, la raíz n-ésima, que es x
; elevado a 1/n.
(define (raiz x . grado)
  ...)
;;; solucion
(define (raiz x . grado)
  (if (null? grado)
      (sqrt x)
      (expt x (/ 1 (car grado)))))
;;; pruebas
(probar-aprox "raíz cuadrada de 16" (raiz 16) 4 1e-9)
(probar-aprox "raíz cuadrada de 2" (raiz 2) 1.4142135623730951 1e-9)
(probar-aprox "raíz cúbica de 27" (raiz 27 3) 3 1e-9)
(probar-aprox "raíz quinta de 32" (raiz 32 5) 2 1e-9)
(probar-aprox "raíz cuarta de 81" (raiz 81 4) 3 1e-9)
(probar-aprox "con grado 2, la cuadrada" (raiz 49 2) 7 1e-9)
