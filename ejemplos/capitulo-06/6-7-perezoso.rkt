#lang lazy
; Esto no es R5RS: es el lenguaje perezoso de Racket, que evalúa por
; necesidad (orden normal, y cada argumento se calcula una sola vez). El
; archivo existe para el recuadro de la sección 6.7, que lo muestra: con
; él, los términos de la sección corren tal como se escriben en el
; cálculo lambda. No corre en el sitio; se prueba con Racket 9.0.

; Y = λf.(λx.(f (x x)) λx.(f (x x)))
(define combinador-y
  (lambda (f) ((lambda (x) (f (x x))) (lambda (x) (f (x x))))))

; Θ = (A A), con A = λx.λy.(y ((x x) y))
(define theta
  ((lambda (x) (lambda (y) (y ((x x) y))))
   (lambda (x) (lambda (y) (y ((x x) y))))))

; La fábrica del largo, la misma de la sección.
(define fabrica-de-largo
  (lambda (largo)
    (lambda (l)
      (if (null? l)
          0
          (+ 1 (largo (cdr l)))))))

; Ω = (ω ω), sin forma normal.
(define omega
  ((lambda (x) (x x)) (lambda (x) (x x))))

; K = λx.λy.x
(define k
  (lambda (x) (lambda (y) x)))

; !! fuerza el resultado entero; sin él, Racket escribiría promesas.
(!! (list ((combinador-y fabrica-de-largo) '(a b c))
          ((theta fabrica-de-largo) '(a b c d))
          ((k 'a) omega)))
