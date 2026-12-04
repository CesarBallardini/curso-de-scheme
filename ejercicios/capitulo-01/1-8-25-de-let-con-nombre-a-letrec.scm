; fuentes: TSPL-3.2.2
;;; propuesto
; factores devuelve los factores primos de n ≥ 1, de menor a mayor, con un
; let con nombre:
(define (factores n)
  (let f ((n n) (i 2))
    (cond ((>= i n) (list n))
          ((integer? (/ n i)) (cons i (f (/ n i) i)))
          (else (f n (+ i 1))))))
; Escribir factores-con-letrec: el mismo procedimiento, con un letrec y sin
; let con nombre.
(define (factores-con-letrec n)
  ...)
;;; solucion
(define (factores n)
  (let f ((n n) (i 2))
    (cond ((>= i n) (list n))
          ((integer? (/ n i)) (cons i (f (/ n i) i)))
          (else (f n (+ i 1))))))
(define (factores-con-letrec n)
  (letrec ((f (lambda (n i)
                (cond ((>= i n) (list n))
                      ((integer? (/ n i)) (cons i (f (/ n i) i)))
                      (else (f n (+ i 1)))))))
    (f n 2)))
;;; pruebas
(probar "(factores-con-letrec 60)" (factores-con-letrec 60) '(2 2 3 5))
(probar "(factores-con-letrec 97)" (factores-con-letrec 97) '(97))
(probar "(factores-con-letrec 1)" (factores-con-letrec 1) '(1))
(probar "(factores-con-letrec 72)" (factores-con-letrec 72) '(2 2 2 3 3))
(probar "las dos versiones coinciden" (equal? (factores 360) (factores-con-letrec 360)) #t)
