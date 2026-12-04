; fuentes: L99-P13
;;; propuesto
; codificada-directa: la codificación modificada de l, como en el
; ejercicio 3-5-27, pero sin armar los paquetes de empaquetada: cada
; elemento se compara con lo que ya devolvió la recursión sobre el resto.
; Los elementos de l son átomos.
; (codificada-directa '(a a b c c c)) ; ⇒ ((2 a) b (3 c))

; firma: (lista-de atomo) -> (lista-de (corrida o atomo))
(define (codificada-directa l)
  ...)
;;; solucion
; elemento: el elemento de una corrida o de un átomo solo.
; firma: corrida o atomo -> atomo
(define (elemento c)
  (if (pair? c) (car (cdr c)) c))

; cantidad: cuántas veces lo repite.
; firma: corrida o atomo -> numero
(define (cantidad c)
  (if (pair? c) (car c) 1))

; firma: numero atomo -> corrida o atomo
(define (corrida n x)
  (if (= n 1) x (list n x)))

; Si el primero es el elemento de la primera corrida del resto, la
; corrida crece en uno; si no, el primero va solo delante.
; firma: (lista-de atomo) -> (lista-de (corrida o atomo))
(define (codificada-directa l)
  (if (null? l)
      '()
      (let ((del-resto (codificada-directa (cdr l))))
        (if (and (pair? del-resto)
                 (equal? (car l) (elemento (car del-resto))))
            (cons (corrida (+ 1 (cantidad (car del-resto))) (car l))
                  (cdr del-resto))
            (cons (car l) del-resto)))))
;;; pruebas
(probar "tramos" (codificada-directa '(a a b c c c)) '((2 a) b (3 c)))
(probar "la vacía" (codificada-directa '()) '())
(probar "sin repetidos" (codificada-directa '(x y z)) '(x y z))
(probar "todos iguales" (codificada-directa '(1 1 1 1)) '((4 1)))
(probar "vuelve a aparecer" (codificada-directa '(a a b a)) '((2 a) b a))
(probar "caracteres" (codificada-directa (string->list "aab")) '((2 #\a) #\b))
