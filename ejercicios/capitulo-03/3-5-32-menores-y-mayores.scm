; fuentes: FRSF-guia2-ej20
;;; propuesto
; particion: el par (menores . mayores-o-iguales): la lista de los números
; de l menores que x y la de los mayores o iguales, cada una en el orden
; de l, en una sola pasada.
; (particion 5 '(7 2 5 9 1)) ; ⇒ ((2 1) 7 5 9)
; El par ((2 1) . (7 5 9)) se escribe ((2 1) 7 5 9).

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  ...)
;;; solucion
; El par del resto se arma una vez, con let, y el primero se suma a la
; lista que le corresponde.
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))
;;; alternativa dos-filtros
; Dos filtros: más fácil de leer, pero la lista se recorre dos veces.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (menores x l)
  (cond ((null? l) '())
        ((< (car l) x) (cons (car l) (menores x (cdr l))))
        (else (menores x (cdr l)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (mayores-o-iguales x l)
  (cond ((null? l) '())
        ((< (car l) x) (mayores-o-iguales x (cdr l)))
        (else (cons (car l) (mayores-o-iguales x (cdr l))))))

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (cons (menores x l) (mayores-o-iguales x l)))
;;; pruebas
(probar "partir" (particion 5 '(7 2 5 9 1)) '((2 1) 7 5 9))
(probar "los menores" (car (particion 5 '(7 2 5 9 1))) '(2 1))
(probar "los mayores o iguales" (cdr (particion 5 '(7 2 5 9 1))) '(7 5 9))
(probar "la vacía" (particion 0 '()) '(()))
(probar "todos menores" (particion 10 '(1 2)) '((1 2)))
(probar "todos mayores" (particion 0 '(1 2)) '(() 1 2))
