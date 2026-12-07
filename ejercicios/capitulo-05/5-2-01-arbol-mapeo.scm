; fuentes: 61A-H5.5
;;; propuesto
; A. arbol-mapeo: un árbol n-ario de la misma forma que a, con f
;    aplicada al valor de cada nodo. Con map sobre los hijos, sin una
;    función aparte para el bosque.
; B. cuadrados-nario, del ejemplo 5-2-map-en-arboles, en una línea, con
;    arbol-mapeo.
; (arbol-mapeo (lambda (x) (* 10 x)) '(1 (2) (3 (4)))) ; ⇒ (10 (20) (30 (40)))

; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  ...)

; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (cuadrados-nario a)
  ...)
;;; solucion
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  (crea-nodo (f (nodo-valor a))
             (map (lambda (hijo) (arbol-mapeo f hijo))
                  (nodo-hijos a))))

; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (cuadrados-nario a)
  (arbol-mapeo (lambda (x) (* x x)) a))
;;; alternativa con-define-interno
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; La función que se aplica a cada nodo, con nombre: un define interno
; que ve a f, así map recibe una función de un solo argumento.
; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  (define (mapeado n)
    (crea-nodo (f (nodo-valor n))
               (map mapeado (nodo-hijos n))))
  (mapeado a))

; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (cuadrados-nario a)
  (arbol-mapeo (lambda (x) (* x x)) a))
;;; alternativa con-bosque
; La versión de la sección 4.4, con la recursión mutua: una función
; para el árbol y otra para el bosque. Da lo mismo, con el doble de
; código.
; firma: a (bosque-de a) -> (arbol-nario-de a)
(define (crea-nodo v hijos)
  (cons v hijos))

; firma: (arbol-nario-de a) -> a
(define (nodo-valor a)
  (car a))

; firma: (arbol-nario-de a) -> (bosque-de a)
(define (nodo-hijos a)
  (cdr a))

; firma: (a -> b) (arbol-nario-de a) -> (arbol-nario-de b)
(define (arbol-mapeo f a)
  (crea-nodo (f (nodo-valor a))
             (bosque-mapeo f (nodo-hijos a))))

; firma: (a -> b) (bosque-de a) -> (bosque-de b)
(define (bosque-mapeo f b)
  (if (null? b)
      '()
      (cons (arbol-mapeo f (car b))
            (bosque-mapeo f (cdr b)))))

; firma: (arbol-nario-de numero) -> (arbol-nario-de numero)
(define (cuadrados-nario a)
  (arbol-mapeo (lambda (x) (* x x)) a))
;;; pruebas
(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

; Una familia: cada valor es un par (nombre . año de nacimiento).
(define familia
  (crea-nodo '("Rosa" . 1948)
             (list (crea-nodo '("Julio" . 1970)
                              (list (crea-nodo '("Lara" . 1996) '())
                                    (crea-nodo '("Tomás" . 1999) '())))
                   (crea-nodo '("Irene" . 1974)
                              (list (crea-nodo '("Nahuel" . 2003)
                                               (list (crea-nodo '("Sol" . 2025) '())))))
                   (crea-nodo '("Mario" . 1980) '()))))

(probar "A: el ejemplo" (arbol-mapeo (lambda (x) (* 10 x)) '(1 (2) (3 (4))))
        '(10 (20) (30 (40))))
(probar "A: una hoja" (arbol-mapeo (lambda (x) (+ x 1)) (crea-nodo 7 '())) '(8))
(probar "A: el árbol numeros, sumando uno" (arbol-mapeo (lambda (x) (+ x 1)) numeros)
        '(6 (4 (2) (5) (3)) (9) (7 (8))))
(probar "A: un procedimiento primitivo" (arbol-mapeo - numeros)
        '(-5 (-3 (-1) (-4) (-2)) (-8) (-6 (-7))))
(probar "A: de números a booleanos" (arbol-mapeo even? numeros)
        '(#f (#f (#f) (#t) (#t)) (#t) (#t (#f))))
(probar "A: los nombres de la familia" (arbol-mapeo car familia)
        '("Rosa" ("Julio" ("Lara") ("Tomás")) ("Irene" ("Nahuel" ("Sol"))) ("Mario")))
(probar "A: las edades en 2026" (arbol-mapeo (lambda (p) (- 2026 (cdr p))) familia)
        '(78 (56 (30) (27)) (52 (23 (1))) (46)))
(probar "A: la misma forma" (arbol-mapeo (lambda (x) 'nodo) '(a (b (c)) (d)))
        '(nodo (nodo (nodo)) (nodo)))
(probar "A: el árbol original no cambia"
        (let ((nuevo (arbol-mapeo - numeros))) numeros)
        '(5 (3 (1) (4) (2)) (8) (6 (7))))
(probar "B: los cuadrados de numeros" (cuadrados-nario numeros)
        '(25 (9 (1) (16) (4)) (64) (36 (49))))
(probar "B: una hoja" (cuadrados-nario (crea-nodo -3 '())) '(9))
