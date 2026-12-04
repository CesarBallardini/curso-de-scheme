; fuentes: TSPL-2.5.2, TSPL-2.6-ej2
;;; propuesto
; Sin usar list, cadr ni cddr:
; 1. lista recibe cualquier cantidad de argumentos y devuelve la lista de
;    todos ellos, como list.
(define lista
  ...)
; 2. segundo recibe una lista de dos o más elementos y devuelve el segundo,
;    como cadr.
(define (segundo l)
  ...)
; 3. sin-los-dos-primeros recibe una lista de dos o más elementos y
;    devuelve la lista sin los dos primeros, como cddr.
(define (sin-los-dos-primeros l)
  ...)
;;; solucion
(define lista
  (lambda elementos elementos))
(define (segundo l)
  (car (cdr l)))
(define (sin-los-dos-primeros l)
  (cdr (cdr l)))
;;; alternativa define-corto
(define (lista . elementos)
  elementos)
(define segundo
  (lambda (l) (car (cdr l))))
(define sin-los-dos-primeros
  (lambda (l) (cdr (cdr l))))
;;; pruebas
(probar "lista sin argumentos" (lista) '())
(probar "lista de tres" (lista 1 "dos" 'tres) (list 1 "dos" 'tres))
(probar "lista dentro de lista" (lista 'a (lista 'b 'c)) (list 'a (list 'b 'c)))
(probar "segundo de (a b c)" (segundo '(a b c)) 'b)
(probar "segundo de una lista de dos" (segundo (lista 1 2)) 2)
(probar "segundo, cuando es una lista" (segundo '(x (y z))) '(y z))
(probar "sin-los-dos-primeros de (a b c d)" (sin-los-dos-primeros '(a b c d)) '(c d))
(probar "sin-los-dos-primeros de una lista de dos" (sin-los-dos-primeros '(a b)) '())
