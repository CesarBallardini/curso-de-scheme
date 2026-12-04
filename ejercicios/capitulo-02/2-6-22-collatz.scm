; fuentes: C311-a1-21
;;; propuesto
; La regla de Collatz: un par n pasa a n/2, y un impar n, a 3n + 1. Se
; cree que, desde cualquier natural positivo, se llega a 1.
; Cada caso recibe la función que se usa si el caso no corresponde, y
; devuelve una función de un número.
(define (caso-uno siguiente)
  (lambda (x) (if (= x 1) 1 (siguiente x))))
(define (caso-par siguiente)
  (lambda (x)
    (if (and (> x 0) (even? x))
        (collatz (quotient x 2))
        (siguiente x))))
(define (caso-impar siguiente)
  (lambda (x)
    (if (and (> x 0) (odd? x))
        (collatz (+ (* 3 x) 1))
        (siguiente x))))
(define (fuera-del-dominio x) #f)

; A. collatz, en una línea y sin lambda: combinar los casos para que
;    (collatz n) valga 1 para todo natural positivo que llega a 1, y #f
;    para 0 y los negativos.
(define collatz
  ...)

; B. Cuántos pasos de la regla hacen falta para llegar de n a 1.
; (pasos-hasta-uno 6) ; ⇒ 8
; firma: numero -> numero
(define (pasos-hasta-uno n)
  ...)
;;; solucion
(define (caso-uno siguiente)
  (lambda (x) (if (= x 1) 1 (siguiente x))))
(define (caso-par siguiente)
  (lambda (x)
    (if (and (> x 0) (even? x))
        (collatz (quotient x 2))
        (siguiente x))))
(define (caso-impar siguiente)
  (lambda (x)
    (if (and (> x 0) (odd? x))
        (collatz (+ (* 3 x) 1))
        (siguiente x))))
(define (fuera-del-dominio x) #f)

(define collatz (caso-uno (caso-par (caso-impar fuera-del-dominio))))

; firma: numero -> numero
(define (pasos-hasta-uno n)
  (cond ((= n 1) 0)
        ((even? n) (+ 1 (pasos-hasta-uno (quotient n 2))))
        (else (+ 1 (pasos-hasta-uno (+ (* 3 n) 1))))))
;;; pruebas
(probar "A: (collatz 1)" (collatz 1) 1)
(probar "A: (collatz 6)" (collatz 6) 1)
(probar "A: (collatz 27)" (collatz 27) 1)
(probar "A: (collatz 0), fuera del dominio" (collatz 0) #f)
(probar "A: (collatz -5), fuera del dominio" (collatz -5) #f)
(probar "B: (pasos-hasta-uno 6)" (pasos-hasta-uno 6) 8)
(probar "B: (pasos-hasta-uno 1)" (pasos-hasta-uno 1) 0)
(probar "B: (pasos-hasta-uno 7)" (pasos-hasta-uno 7) 16)
(probar "B: (pasos-hasta-uno 27)" (pasos-hasta-uno 27) 111)
(probar "B: (pasos-hasta-uno 1024)" (pasos-hasta-uno 1024) 10)
