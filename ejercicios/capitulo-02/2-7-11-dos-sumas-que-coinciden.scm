; fuentes: C311-a0-11
;;; propuesto
; La suma por sucesores del ejercicio 1-8-05 recurre sobre el segundo
; argumento. suma-sobre-el-primero hace la misma suma recurriendo sobre
; el primero: si a es 0, la suma es b; si no, es el sucesor de la suma
; del predecesor de a y b.
; (suma-sobre-el-primero 3 4) ; ⇒ 7
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

; firma: numero numero -> numero
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))

; firma: numero numero -> numero
(define (suma-sobre-el-primero a b)
  ...)
;;; solucion
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

; firma: numero numero -> numero
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))

; firma: numero numero -> numero
(define (suma-sobre-el-primero a b)
  (if (zero? a)
      b
      (sucesor (suma-sobre-el-primero (predecesor a) b))))
;;; alternativa pasando-de-a-uno
; Pasa las unidades de a una de a a b: a + b = (a - 1) + (b + 1).
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

; firma: numero numero -> numero
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))

; firma: numero numero -> numero
(define (suma-sobre-el-primero a b)
  (if (zero? a)
      b
      (suma-sobre-el-primero (predecesor a) (sucesor b))))
;;; pruebas
(probar "(suma-sobre-el-primero 3 4)" (suma-sobre-el-primero 3 4) 7)
(probar "(suma-sobre-el-primero 0 5)" (suma-sobre-el-primero 0 5) 5)
(probar "(suma-sobre-el-primero 6 0)" (suma-sobre-el-primero 6 0) 6)
(probar "(suma-sobre-el-primero 0 0)" (suma-sobre-el-primero 0 0) 0)
(probar "coincide con suma-por-sucesor en una tabla de pares"
        (map (lambda (par)
               (= (suma-sobre-el-primero (car par) (cdr par))
                  (suma-por-sucesor (car par) (cdr par))))
             '((0 . 0) (1 . 0) (0 . 1) (2 . 9) (9 . 2) (12 . 30) (45 . 45)))
        '(#t #t #t #t #t #t #t))
(probar "(suma-sobre-el-primero 100 250)" (suma-sobre-el-primero 100 250) 350)
