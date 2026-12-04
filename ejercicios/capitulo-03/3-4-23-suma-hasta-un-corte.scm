; fuentes: CS3-fa05-mt1-P2
;;; propuesto
; suma-hasta-el-corte: la suma de los números de l hasta el primero que no
; es positivo, sin incluirlo. Los que vienen después del corte no cuentan.
; (suma-hasta-el-corte '(4 6 2 0 5 8)) ; ⇒ 12

; firma: (lista-de numero) -> numero
(define (suma-hasta-el-corte l)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (suma-hasta-el-corte l)
  (cond ((null? l) 0)
        ((<= (car l) 0) 0)
        (else (+ (car l) (suma-hasta-el-corte (cdr l))))))
;;; pruebas
(probar "corte con un cero" (suma-hasta-el-corte '(4 6 2 0 5 8)) 12)
(probar "corte con un negativo" (suma-hasta-el-corte '(3 -1 10)) 3)
(probar "sin corte" (suma-hasta-el-corte '(1 2 3)) 6)
(probar "corte al principio" (suma-hasta-el-corte '(-2 7 7)) 0)
(probar "la vacía" (suma-hasta-el-corte '()) 0)
(probar "con fracciones" (suma-hasta-el-corte '(1/2 1/4 0 9)) 3/4)
