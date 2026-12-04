; fuentes: CS2500-S23-HW1-5
;;; propuesto
; Una materia tiene n trabajos prácticos, que juntos valen 100 puntos.
; Todos valen lo mismo, salvo el primero, que vale una fracción p de lo
; que vale cada uno de los otros (p = 1/2: la mitad).
; 1. peso-de-los-otros recibe n y p, y devuelve lo que vale cada uno de
;    los trabajos que no son el primero.
(define (peso-de-los-otros n p)
  ...)
; 2. peso-del-primero recibe n y p, y devuelve lo que vale el primero.
(define (peso-del-primero n p)
  ...)
;;; solucion
(define (peso-de-los-otros n p)
  (/ 100 (+ p (- n 1))))
(define (peso-del-primero n p)
  (* p (peso-de-los-otros n p)))
;;; pruebas
(probar-aprox "dos trabajos iguales: los otros" (peso-de-los-otros 2 1) 50 1e-9)
(probar-aprox "dos trabajos iguales: el primero" (peso-del-primero 2 1) 50 1e-9)
(probar-aprox "cinco trabajos, p = 1/2: los otros" (peso-de-los-otros 5 1/2) 200/9 1e-9)
(probar-aprox "cinco trabajos, p = 1/2: el primero" (peso-del-primero 5 1/2) 100/9 1e-9)
(probar-aprox "cuatro trabajos, p = 2: el primero" (peso-del-primero 4 2) 40 1e-9)
(probar-aprox "todo suma 100: seis trabajos, p = 3/4" (+ (peso-del-primero 6 3/4) (* 5 (peso-de-los-otros 6 3/4))) 100 1e-9)
