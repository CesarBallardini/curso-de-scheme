; fuentes: CS3-fa02-mt2-P1a
;;; propuesto
; hasta-un-numero: aplica las diferencias absolutas del ejercicio 3-5-31 a
; una lista no vacía de números, y otra vez al resultado, y así hasta que
; queda un solo número, que devuelve.
; Completar los dos huecos (...).
; (diferencias-absolutas '(5 3 8 1)) ; ⇒ (2 5 7)
; (hasta-un-numero '(5 3 8 1)) ; ⇒ 1

; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (abs (- (car (cdr l)) (car l)))
            (diferencias-absolutas (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (hasta-un-numero l)
  (if (null? (cdr l))
      ...
      (hasta-un-numero ...)))
;;; solucion
; firma: (lista-de numero) -> (lista-de numero)
(define (diferencias-absolutas l)
  (if (or (null? l) (null? (cdr l)))
      '()
      (cons (abs (- (car (cdr l)) (car l)))
            (diferencias-absolutas (cdr l)))))

; La lista no se achica de a un elemento desde adelante: la llamada
; recibe otra lista, con uno menos.
; firma: (lista-no-vacia-de numero) -> numero
(define (hasta-un-numero l)
  (if (null? (cdr l))
      (car l)
      (hasta-un-numero (diferencias-absolutas l))))
;;; pruebas
(probar "cuatro números" (hasta-un-numero '(5 3 8 1)) 1)
(probar "uno solo" (hasta-un-numero '(7)) 7)
(probar "dos" (hasta-un-numero '(2 9)) 7)
(probar "todos iguales" (hasta-un-numero '(4 4 4)) 0)
(probar "cinco" (hasta-un-numero '(1 2 4 8 16)) 1)
