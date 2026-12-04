; fuentes: 61A-H4.3
;;; propuesto
; con-la-paridad-del-primero recibe uno o más enteros y devuelve la lista de
; los que tienen la misma paridad que el primero, el primero incluido, en el
; mismo orden.
; (con-la-paridad-del-primero 1 2 3 4 5) ; ⇒ (1 3 5)
(define (con-la-paridad-del-primero primero . resto)
  ...)
;;; solucion
(define (con-la-paridad-del-primero primero . resto)
  (cons primero
        (let filtrar ((l resto))
          (cond ((null? l) '())
                ((equal? (even? (car l)) (even? primero))
                 (cons (car l) (filtrar (cdr l))))
                (else (filtrar (cdr l)))))))
;;; pruebas
(probar "(con-la-paridad-del-primero 1 2 3 4 5)" (con-la-paridad-del-primero 1 2 3 4 5) '(1 3 5))
(probar "(con-la-paridad-del-primero 2 3 4 5 6 7)" (con-la-paridad-del-primero 2 3 4 5 6 7) '(2 4 6))
(probar "(con-la-paridad-del-primero 7)" (con-la-paridad-del-primero 7) '(7))
(probar "(con-la-paridad-del-primero -3 4 -5 6)" (con-la-paridad-del-primero -3 4 -5 6) '(-3 -5))
