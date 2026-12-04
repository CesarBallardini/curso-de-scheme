; fuentes: FRBA-G3-E1
;;; propuesto
; Una terna es una lista de tres elementos, como '(rojo 7 "si").
; primera, segunda y tercera reciben una terna y devuelven el elemento
; de esa posición.
(define (primera terna)
  ...)
(define (segunda terna)
  ...)
(define (tercera terna)
  ...)
;;; solucion
(define (primera terna)
  (car terna))
(define (segunda terna)
  (car (cdr terna)))
(define (tercera terna)
  (car (cdr (cdr terna))))
;;; pruebas
(probar "primera de (rojo 7 \"si\")" (primera '(rojo 7 "si")) 'rojo)
(probar "segunda de (rojo 7 \"si\")" (segunda '(rojo 7 "si")) 7)
(probar "tercera de (rojo 7 \"si\")" (tercera '(rojo 7 "si")) "si")
(probar "tercera, cuando es una lista" (tercera (list 1 2 '(3 4))) '(3 4))
(probar "las tres, en otro orden" (list (tercera '(a b c)) (segunda '(a b c)) (primera '(a b c))) '(c b a))
