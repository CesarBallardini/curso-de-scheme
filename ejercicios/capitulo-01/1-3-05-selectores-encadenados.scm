; fuentes: FRSF-carcdr-ej4, FRSF-carcdr-ej5, UA-P01-E4, TSPL-2.2.4, CS3-su98-mt1-P3, 61A-L5.1
; Para cada lista, escribir una expresión que use solo car, cdr y sus
; abreviaturas (cadr, cdar, ...) y que llegue al elemento pedido.
;;; contexto
(define l1 '(lunes martes miercoles jueves))
(define l2 '(a b (c d e)))
(define l3 '(((x)) y))
(define l4 '((1) (2 (3)) 4))
(define l5 '(1 (2 (3 (4 (5))))))
(define l6 '((a . b) c))
;;; escribir
; ? El símbolo jueves, de l1.
(cadddr l1)
; Sin abreviaturas: (car (cdr (cdr (cdr l1)))).
; ? El símbolo d, de l2.
(cadr (caddr l2))
; Sin abreviaturas: (car (cdr (car (cdr (cdr l2))))).
; ? El símbolo x, de l3.
(caaar l3)
; Sin abreviaturas: (car (car (car l3))).
; ? El número 3, de l4.
(car (cadr (cadr l4)))
; Sin abreviaturas: (car (car (cdr (car (cdr l4))))).
; ? El número 5, de l5.
(car (cadr (cadr (cadr (cadr l5)))))
; Sin abreviaturas: (car (car (cdr (car (cdr (car (cdr (car (cdr l5))))))))).
; ? El símbolo b, de l6.
(cdar l6)
; Sin abreviaturas: (cdr (car l6)).
