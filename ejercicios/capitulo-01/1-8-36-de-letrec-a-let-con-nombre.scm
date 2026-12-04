; fuentes: TSPL-3.2.3
;;; propuesto
; par-y-impar devuelve, con dos predicados que se llaman entre sí, la
; lista de las respuestas a «¿es par?» y «¿es impar?»:
(define (par-y-impar n)
  (letrec ((par? (lambda (k) (if (= k 0) #t (impar? (- k 1)))))
           (impar? (lambda (k) (if (= k 0) #f (par? (- k 1))))))
    (list (par? n) (impar? n))))
; ¿Se puede escribir con un único let con nombre, en lugar del letrec?
; Si se puede, escribir par-y-impar-con-nombre con el mismo resultado.
; La respuesta razonada va en la solución.
(define (par-y-impar-con-nombre n)
  ...)
;;; solucion
(define (par-y-impar n)
  (letrec ((par? (lambda (k) (if (= k 0) #t (impar? (- k 1)))))
           (impar? (lambda (k) (if (= k 0) #f (par? (- k 1))))))
    (list (par? n) (impar? n))))
(define (par-y-impar-con-nombre n)
  (let ((es-par (let alternar ((k n) (par-ahora? #t))
                  (if (= k 0)
                      par-ahora?
                      (alternar (- k 1) (not par-ahora?))))))
    (list es-par (not es-par))))
;;; pruebas
(probar "(par-y-impar-con-nombre 10)" (par-y-impar-con-nombre 10) '(#t #f))
(probar "(par-y-impar-con-nombre 7)" (par-y-impar-con-nombre 7) '(#f #t))
(probar "(par-y-impar-con-nombre 0)" (par-y-impar-con-nombre 0) '(#t #f))
(probar "(par-y-impar-con-nombre 1)" (par-y-impar-con-nombre 1) '(#f #t))
(probar "coinciden con la versión de letrec" (equal? (par-y-impar 25) (par-y-impar-con-nombre 25)) #t)
