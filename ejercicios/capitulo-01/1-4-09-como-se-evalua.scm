; fuentes: TSPL-2.3.1, TSPL-2.2.8
;;; propuesto
; La aplicación es
;   ((car (cddr (list + - * /))) (+ 1 5) 7)

; Parte A. El valor del operador es un procedimiento primitivo: escribir
; su nombre, citado ('max, por ejemplo).
(define nombre-del-operador ...)

; Parte B. La lista de los valores de los operandos, en orden.
(define valores-de-los-operandos ...)

; Parte C. La traza: la lista de las expresiones por las que pasa la
; evaluación, desde la aplicación hasta su valor. Cada paso reemplaza
; una subexpresión por su valor. Un procedimiento se escribe con su
; nombre, y una lista de procedimientos, con list: (list * /).
(define pasos
  '(((car (cddr (list + - * /))) (+ 1 5) 7)
    ...))

; Parte D. ¿Qué se evalúa primero, el operador o los operandos?
; Responder 'operador, 'operandos o 'no-especificado.
(define orden ...)
;;; solucion
(define nombre-del-operador '*)

(define valores-de-los-operandos '(6 7))

(define pasos
  '(((car (cddr (list + - * /))) (+ 1 5) 7)
    ((car (list * /)) (+ 1 5) 7)
    (* (+ 1 5) 7)
    (* 6 7)
    42))

(define orden 'no-especificado)
;;; alternativa operandos-primero
(define nombre-del-operador '*)

(define valores-de-los-operandos '(6 7))

(define pasos
  '(((car (cddr (list + - * /))) (+ 1 5) 7)
    ((car (cddr (list + - * /))) 6 7)
    ((car (list * /)) 6 7)
    (* 6 7)
    42))

(define orden 'no-especificado)
;;; pruebas
(probar "A: el nombre del operador" (equal? nombre-del-operador (car (cddr '(+ - * /)))) #t)
(probar "B: los valores de los operandos" (equal? valores-de-los-operandos (list (+ 1 5) 7)) #t)
(probar "C: la traza es una lista de al menos cuatro pasos" (and (list? pasos) (>= (length pasos) 4)) #t)
(probar "C: el primer paso es la aplicación" (car pasos) '((car (cddr (list + - * /))) (+ 1 5) 7))
(probar "C: el último paso es el valor" (equal? (list-ref pasos (- (length pasos) 1)) ((car (cddr (list + - * /))) (+ 1 5) 7)) #t)
(probar "C: el penúltimo paso aplica el procedimiento a los valores" (equal? (list-ref pasos (- (length pasos) 2)) (cons nombre-del-operador valores-de-los-operandos)) #t)
(probar "D: el orden" (equal? orden 'no-especificado) #t)
