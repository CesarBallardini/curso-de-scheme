; fuentes: TSPL-2.4.3
;;; propuesto
; En cada procedimiento, un let de adentro hace sombra a una variable del
; de afuera. Reescribir cada uno cambiando nombres de variables, de modo
; que ninguna quede sombreada y el valor sea el mismo.

; 1. (define (cuadrado-del-impar n)
;      (let ((x (* n 2)))
;        (let ((x (+ x 1)))
;          (* x x))))
(define (cuadrado-del-impar n)
  ...)

; 2. (define (intercambiados a b)
;      (let ((x a) (y b))
;        (let ((x y) (y x))
;          (list x y))))
(define (intercambiados a b)
  ...)

; 3. (define (once-veces n)
;      (let ((x n))
;        (+ (let ((x (* x 10))) x)
;           x)))
(define (once-veces n)
  ...)
;;; solucion
(define (cuadrado-del-impar n)
  (let ((doble (* n 2)))
    (let ((impar (+ doble 1)))
      (* impar impar))))

(define (intercambiados a b)
  (let ((x a) (y b))
    (let ((nueva-x y) (nueva-y x))
      (list nueva-x nueva-y))))

(define (once-veces n)
  (let ((x n))
    (+ (let ((diez-x (* x 10))) diez-x)
       x)))
;;; pruebas
(probar "1: (cuadrado-del-impar 0)" (cuadrado-del-impar 0) 1)
(probar "1: (cuadrado-del-impar 3)" (cuadrado-del-impar 3) 49)
(probar "1: (cuadrado-del-impar -2)" (cuadrado-del-impar -2) 9)
(probar "2: (intercambiados 1 2)" (intercambiados 1 2) '(2 1))
(probar "2: (intercambiados 'a 'b)" (intercambiados 'a 'b) '(b a))
(probar "2: (intercambiados \"x\" 0)" (intercambiados "x" 0) '(0 "x"))
(probar "3: (once-veces 2)" (once-veces 2) 22)
(probar "3: (once-veces -3)" (once-veces -3) -33)
(probar "3: (once-veces 1/11)" (once-veces 1/11) 1)
