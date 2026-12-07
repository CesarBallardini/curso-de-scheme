; fuentes: PY-sp18-proj04.cons-all-zip, TSPL-2.8.7, DP-ej-zip
;;; propuesto
; Con map:
; A. antepuesto-a-cada-una: x delante de cada lista de listas (la función
;    del ejercicio 3-6-20, esta vez sin recursión).
; B. transpuesta-de-pares: de una lista de pares (a . b) al par cuyo car
;    es la lista de los a y cuyo cdr, la de los b. Sin recursión.
; C. transpuesta: de una matriz (una lista de filas del mismo largo, con
;    al menos una fila) a la lista de sus columnas. La primera columna es
;    la lista de los primeros de cada fila; las demás son las columnas de
;    lo que queda al quitar el primero de cada fila.
; (antepuesto-a-cada-una 0 '((1 2) () (3))) ; ⇒ ((0 1 2) (0) (0 3))
; (transpuesta-de-pares '((a . 1) (b . 2))) ; ⇒ ((a b) 1 2)
; (transpuesta '((1 2 3) (4 5 6))) ; ⇒ ((1 4) (2 5) (3 6))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  ...)

; firma: (lista-de (par-de a b)) -> (par-de (lista-de a) (lista-de b))
(define (transpuesta-de-pares pares)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  ...)
;;; solucion
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: (lista-de (par-de a b)) -> (par-de (lista-de a) (lista-de b))
(define (transpuesta-de-pares pares)
  (cons (map car pares) (map cdr pares)))

; Cuando las filas se quedan sin elementos, no hay más columnas.
; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (if (null? (car m))
      '()
      (cons (map car m)
            (transpuesta (map cdr m)))))
;;; alternativa apply-map-list
; map con varias listas arma, en cada posición, la lista de los elementos
; de esa posición: es una columna. apply le pasa las filas a map como
; argumentos separados: (apply map list '((1 2) (3 4))) es
; (map list '(1 2) '(3 4)).
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x listas)
  (map (lambda (l) (cons x l)) listas))

; firma: (lista-de (par-de a b)) -> (par-de (lista-de a) (lista-de b))
(define (transpuesta-de-pares pares)
  (cons (map car pares) (map cdr pares)))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (transpuesta m)
  (apply map list m))
;;; pruebas
(probar "A: el ejemplo" (antepuesto-a-cada-una 0 '((1 2) () (3))) '((0 1 2) (0) (0 3)))
(probar "A: ninguna lista" (antepuesto-a-cada-una 'x '()) '())
(probar "A: un símbolo" (antepuesto-a-cada-una 'a '((b) (c d))) '((a b) (a c d)))
(probar "A: una lista como elemento" (antepuesto-a-cada-una '(1) '(() (2)))
        '(((1)) ((1) 2)))
(probar "B: tres pares" (transpuesta-de-pares '((a . 1) (b . 2) (c . 3)))
        '((a b c) . (1 2 3)))
(probar "B: un par" (transpuesta-de-pares '((x . y))) '((x) . (y)))
(probar "B: ningún par" (transpuesta-de-pares '()) '(() . ()))
(probar "B: de vuelta con map y cons"
        (let ((t (transpuesta-de-pares '((a . 1) (b . 2)))))
          (map cons (car t) (cdr t)))
        '((a . 1) (b . 2)))
(probar "C: dos por tres" (transpuesta '((1 2 3) (4 5 6))) '((1 4) (2 5) (3 6)))
(probar "C: una fila" (transpuesta '((a b c))) '((a) (b) (c)))
(probar "C: una columna" (transpuesta '((a) (b) (c))) '((a b c)))
(probar "C: cuadrada" (transpuesta '((1 2) (3 4))) '((1 3) (2 4)))
(probar "C: filas vacías" (transpuesta '(() ())) '())
(probar "C: dos veces da la matriz"
        (transpuesta (transpuesta '((1 2 3) (4 5 6)))) '((1 2 3) (4 5 6)))
