; fuentes: CS017-F07-HW4-5, CS017-F17-HW5-3
;;; propuesto
; pares-invertidos: cada par con punto de l con sus dos componentes
; intercambiadas.
; invertidos-uno-si-y-uno-no: lo mismo, pero solo con el primer par, el
; tercero, el quinto y así; los otros quedan como están.
; (pares-invertidos '((1 . "uno") (2 . "dos"))) ; ⇒ (("uno" . 1) ("dos" . 2))
; (invertidos-uno-si-y-uno-no '((a . b) (c . d) (e . f))) ; ⇒ ((b . a) (c . d) (f . e))

; firma: (lista-de (par-de a b)) -> (lista-de (par-de b a))
(define (pares-invertidos l)
  ...)

; firma: (lista-de (par-de a a)) -> (lista-de (par-de a a))
(define (invertidos-uno-si-y-uno-no l)
  ...)
;;; solucion
; firma: (par-de a b) -> (par-de b a)
(define (invertido p)
  (cons (cdr p) (car p)))

; firma: (lista-de (par-de a b)) -> (lista-de (par-de b a))
(define (pares-invertidos l)
  (if (null? l)
      '()
      (cons (invertido (car l)) (pares-invertidos (cdr l)))))

; Se avanza de a dos: el primero se invierte, el segundo se copia.
; firma: (lista-de (par-de a a)) -> (lista-de (par-de a a))
(define (invertidos-uno-si-y-uno-no l)
  (cond ((null? l) '())
        ((null? (cdr l)) (list (invertido (car l))))
        (else (cons (invertido (car l))
                    (cons (car (cdr l))
                          (invertidos-uno-si-y-uno-no (cdr (cdr l))))))))
;;; alternativa dos-funciones
; firma: (par-de a b) -> (par-de b a)
(define (invertido p)
  (cons (cdr p) (car p)))

; firma: (lista-de (par-de a b)) -> (lista-de (par-de b a))
(define (pares-invertidos l)
  (if (null? l)
      '()
      (cons (invertido (car l)) (pares-invertidos (cdr l)))))

; Dos funciones que se llaman una a la otra: una invierte el primero, la
; otra lo copia.
; firma: (lista-de (par-de a a)) -> (lista-de (par-de a a))
(define (invertidos-uno-si-y-uno-no l)
  (if (null? l)
      '()
      (cons (invertido (car l)) (copiados-uno-si-y-uno-no (cdr l)))))

; firma: (lista-de (par-de a a)) -> (lista-de (par-de a a))
(define (copiados-uno-si-y-uno-no l)
  (if (null? l)
      '()
      (cons (car l) (invertidos-uno-si-y-uno-no (cdr l)))))
;;; pruebas
(probar "invertidos" (pares-invertidos '((1 . "uno") (2 . "dos"))) '(("uno" . 1) ("dos" . 2)))
(probar "invertidos de ninguno" (pares-invertidos '()) '())
(probar "par de listas" (pares-invertidos (list (cons '(1) '(2)))) '(((2) 1)))
(probar "uno sí y uno no, impar" (invertidos-uno-si-y-uno-no '((a . b) (c . d) (e . f))) '((b . a) (c . d) (f . e)))
(probar "uno sí y uno no, par" (invertidos-uno-si-y-uno-no '(("a" . "b") ("c" . "d"))) '(("b" . "a") ("c" . "d")))
(probar "uno sí y uno no, uno" (invertidos-uno-si-y-uno-no '((1 . 2))) '((2 . 1)))
(probar "uno sí y uno no, ninguno" (invertidos-uno-si-y-uno-no '()) '())
