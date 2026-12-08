; fuentes: 61A-H2.1g
;;; propuesto
; A. mejora-iterativa: recibe una prueba buena? y un paso mejora, y
;    devuelve la función que toma una conjetura y la mejora una y otra
;    vez hasta que cumple buena?. Con un proceso iterativo.
;    ((mejora-iterativa (lambda (n) (> n 100)) (lambda (n) (* 2 n))) 1)
;                                              ; ⇒ 128
; B. raiz: la raíz cuadrada de la sección 1.8, con mejora-iterativa:
;    desde 1.0, mejorar e con el promedio de e y x/e hasta que e² diste
;    de x menos de 0.001.
;    (raiz 9)                                  ; ⇒ 3.00009155413138
; C. punto-fijo: un punto fijo de f, un x con (f x) igual a x, desde x0:
;    mejorar x con f hasta que x y (f x) disten menos que tolerancia, y
;    devolver ese x.
;    (punto-fijo (lambda (x) (+ 1 (/ 1 x))) 1.0) ; ⇒ 1.6180371352785146
; D. mejorada-hasta, la del ejemplo 5-8-metodo-de-newton, en una línea
;    con mejora-iterativa.

; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

(define tolerancia 0.00001)

; firma: (a -> booleano) (a -> a) -> (a -> a)
(define (mejora-iterativa buena? mejora)
  ...)

; firma: numero -> numero
(define (raiz x)
  ...)

; firma: (numero -> numero) numero -> numero
(define (punto-fijo f x0)
  ...)

; firma: (a -> booleano) (a -> a) a -> a
(define (mejorada-hasta buena? mejora x)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

(define tolerancia 0.00001)

; A. El define interno nombra la función que se devuelve, como en
; version-repetida: así puede llamarse a sí misma, en posición de cola.
; firma: (a -> booleano) (a -> a) -> (a -> a)
(define (mejora-iterativa buena? mejora)
  (define (mejorada x)
    (if (buena? x)
        x
        (mejorada (mejora x))))
  mejorada)

; B. La prueba y el paso de la sección 1.8, como argumentos.
; firma: numero -> numero
(define (raiz x)
  ((mejora-iterativa (lambda (e) (< (abs (- (* e e) x)) 0.001))
                     (lambda (e) (promedio e (/ x e))))
   1.0))

; C. La prueba compara x con su imagen; el paso es f.
; firma: (numero -> numero) numero -> numero
(define (punto-fijo f x0)
  ((mejora-iterativa (lambda (x) (< (abs (- x (f x))) tolerancia))
                     f)
   x0))

; D. La función fabricada, aplicada en seguida a x.
; firma: (a -> booleano) (a -> a) a -> a
(define (mejorada-hasta buena? mejora x)
  ((mejora-iterativa buena? mejora) x))
;;; alternativa con-mejorada-hasta
; Al revés: mejorada-hasta, recursiva, y mejora-iterativa, la que fija
; la prueba y el paso y espera la conjetura.
; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

(define tolerancia 0.00001)

; firma: (a -> booleano) (a -> a) a -> a
(define (mejorada-hasta buena? mejora x)
  (if (buena? x)
      x
      (mejorada-hasta buena? mejora (mejora x))))

; firma: (a -> booleano) (a -> a) -> (a -> a)
(define (mejora-iterativa buena? mejora)
  (lambda (x) (mejorada-hasta buena? mejora x)))

; firma: numero -> numero
(define (raiz x)
  ((mejora-iterativa (lambda (e) (< (abs (- (* e e) x)) 0.001))
                     (lambda (e) (promedio e (/ x e))))
   1.0))

; firma: (numero -> numero) numero -> numero
(define (punto-fijo f x0)
  ((mejora-iterativa (lambda (x) (< (abs (- x (f x))) tolerancia))
                     f)
   x0))
;;; alternativa pidiendo-otra-vez-la-funcion
; Sin define interno: la lambda que se devuelve, si la conjetura no
; alcanza, vuelve a pedir la función a la fábrica y se la aplica a la
; conjetura mejorada. Sigue siendo una llamada de cola.
; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

(define tolerancia 0.00001)

; firma: (a -> booleano) (a -> a) -> (a -> a)
(define (mejora-iterativa buena? mejora)
  (lambda (x)
    (if (buena? x)
        x
        ((mejora-iterativa buena? mejora) (mejora x)))))

; firma: numero -> numero
(define (raiz x)
  ((mejora-iterativa (lambda (e) (< (abs (- (* e e) x)) 0.001))
                     (lambda (e) (promedio e (/ x e))))
   1.0))

; firma: (numero -> numero) numero -> numero
(define (punto-fijo f x0)
  ((mejora-iterativa (lambda (x) (< (abs (- x (f x))) tolerancia))
                     f)
   x0))

; firma: (a -> booleano) (a -> a) a -> a
(define (mejorada-hasta buena? mejora x)
  ((mejora-iterativa buena? mejora) x))
;;; pruebas
(probar "A: devuelve un procedimiento"
        (procedure? (mejora-iterativa even? (lambda (n) (+ n 1))))
        #t)
(probar "A: duplicar hasta pasar de 100"
        ((mejora-iterativa (lambda (n) (> n 100)) (lambda (n) (* 2 n))) 1)
        128)
(probar "A: si ya alcanza, queda igual"
        ((mejora-iterativa (lambda (n) (> n 100)) (lambda (n) (* 2 n))) 500)
        500)
(probar "A: sobre listas, hasta que quede uno"
        ((mejora-iterativa (lambda (l) (null? (cdr l))) cdr) '(a b c d))
        '(d))
(probar "A: restar 7 hasta que sea menor que 7"
        ((mejora-iterativa (lambda (n) (< n 7)) (lambda (n) (- n 7))) 45)
        3)
(probar "A: dos a la vez"
        (let ((f (mejora-iterativa (lambda (n) (> n 50)) (lambda (n) (* 3 n))))
              (g (mejora-iterativa (lambda (n) (> n 50)) (lambda (n) (+ n 20)))))
          (list (f 2) (g 2) (f 60)))
        '(54 62 60))
(probar "A: cien mil pasos no agotan la memoria"
        ((mejora-iterativa (lambda (n) (= n 0)) (lambda (n) (- n 1))) 100000)
        0)
(probar-aprox "B: la raíz de 9" (raiz 9) 3.00009155413138 1e-12)
(probar-aprox "B: la raíz de 2" (raiz 2) 1.4142156862745097 1e-12)
(probar "B: el cuadrado dista de x menos de 0.001"
        (< (abs (- (* (raiz 30) (raiz 30)) 30)) 0.001)
        #t)
(probar-aprox "C: el número de oro"
              (punto-fijo (lambda (x) (+ 1 (/ 1 x))) 1.0)
              1.6180371352785146
              1e-12)
(probar "C: con exactos, una fracción"
        (punto-fijo (lambda (x) (+ 1 (/ 1 x))) 1)
        610/377)
(probar-aprox "C: la raíz de 2 por promedio amortiguado"
              (punto-fijo (lambda (y) (promedio y (/ 2 y))) 1.0)
              1.4142156862745097
              1e-12)
(probar "C: un punto fijo desde el principio"
        (punto-fijo (lambda (x) (* x x)) 1)
        1)
(probar "C: la mitad de x más 3 se queda en 6"
        (< (abs (- (punto-fijo (lambda (x) (+ (/ x 2) 3)) 0.0) 6)) 0.0001)
        #t)
(probar "D: duplicar hasta pasar de 100"
        (mejorada-hasta (lambda (n) (> n 100)) (lambda (n) (* 2 n)) 3)
        192)
(probar "D: sobre listas"
        (mejorada-hasta (lambda (l) (< (length l) 3)) cdr '(1 2 3 4 5))
        '(4 5))
(probar "D: ya buena"
        (mejorada-hasta pair? car (list 7))
        '(7))
(probar-error "D: el paso no sirve para el valor"
              (mejorada-hasta (lambda (n) (> n 10)) car 1))
