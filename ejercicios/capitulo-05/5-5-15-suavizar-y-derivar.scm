; fuentes: UCO-P3-E11, UCO13-P3-E11, UCO-T4-EJ2
;;; propuesto
; derivada y dx, del ejemplo 5-1-derivada; dos-veces, del ejemplo
; 5-1-dos-veces; componer y seccion-derecha, de la sección 5.5.
; A. suavizada: recibe una función de números f y un paso h, y devuelve
;    la función que en x vale el promedio de f en x - h, x y x + h.
; B. segunda-diferencia: recibe f y h, y devuelve la función que en x
;    vale f(x + h) - 2 f(x) + f(x - h).
; C. segunda-derivada: la derivada de la derivada de f, definida con
;    componer y derivada, sin lambda.
; D. doblemente-suavizada: recibe f y h, y devuelve la suavizada de la
;    suavizada de f, con el mismo h. Con dos-veces.
; ((suavizada abs 1) 0)                ; ⇒ 2/3
; ((segunda-diferencia cuadrado 1) 10) ; ⇒ 2
; ((segunda-derivada cuadrado) 3)      ; aproximadamente 2
; ((doblemente-suavizada abs 1) 0)     ; ⇒ 8/9

(define dx 0.00001)

; firma: (numero -> numero) -> (numero -> numero)
(define (derivada f)
  (lambda (x)
    (/ (- (f (+ x dx)) (f x))
       dx)))

; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (cubo x)
  (* x x x))

; firma: (numero -> numero) numero -> (numero -> numero)
(define (suavizada f h)
  ...)

; firma: (numero -> numero) numero -> (numero -> numero)
(define (segunda-diferencia f h)
  ...)

; firma: (numero -> numero) -> (numero -> numero)
(define segunda-derivada
  ...)

; firma: (numero -> numero) numero -> (numero -> numero)
(define (doblemente-suavizada f h)
  ...)
;;; solucion
(define dx 0.00001)

; firma: (numero -> numero) -> (numero -> numero)
(define (derivada f)
  (lambda (x)
    (/ (- (f (+ x dx)) (f x))
       dx)))

; firma: (a -> a) -> (a -> a)
(define (dos-veces f)
  (lambda (x) (f (f x))))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (cubo x)
  (* x x x))

; La lambda espera x; f y h quedan guardados en ella.
; firma: (numero -> numero) numero -> (numero -> numero)
(define (suavizada f h)
  (lambda (x)
    (/ (+ (f (- x h)) (f x) (f (+ x h)))
       3)))

; firma: (numero -> numero) numero -> (numero -> numero)
(define (segunda-diferencia f h)
  (lambda (x)
    (+ (f (+ x h)) (* -2 (f x)) (f (- x h)))))

; derivada después de derivada: recibe f y da la derivada de su derivada.
; firma: (numero -> numero) -> (numero -> numero)
(define segunda-derivada
  (componer derivada derivada))

; La sección fija el paso: (seccion-derecha suavizada h) recibe una
; función y la suaviza. dos-veces la aplica dos veces.
; firma: (numero -> numero) numero -> (numero -> numero)
(define (doblemente-suavizada f h)
  ((dos-veces (seccion-derecha suavizada h)) f))
;;; alternativa nombrando-los-datos
; Sin componer, dos-veces ni secciones: cada función nombra lo que
; recibe.
(define dx 0.00001)

; firma: (numero -> numero) -> (numero -> numero)
(define (derivada f)
  (lambda (x)
    (/ (- (f (+ x dx)) (f x))
       dx)))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (cubo x)
  (* x x x))

; El promedio de tres números, con su propio nombre.
; firma: numero numero numero -> numero
(define (promedio-de-tres a b c)
  (/ (+ a b c) 3))

; firma: (numero -> numero) numero -> (numero -> numero)
(define (suavizada f h)
  (lambda (x)
    (promedio-de-tres (f (- x h)) (f x) (f (+ x h)))))

; La diferencia hacia adelante en x, menos la de x - h.
; firma: (numero -> numero) numero -> (numero -> numero)
(define (segunda-diferencia f h)
  (lambda (x)
    (- (- (f (+ x h)) (f x))
       (- (f x) (f (- x h))))))

; firma: (numero -> numero) -> (numero -> numero)
(define (segunda-derivada f)
  (derivada (derivada f)))

; firma: (numero -> numero) numero -> (numero -> numero)
(define (doblemente-suavizada f h)
  (suavizada (suavizada f h) h))
;;; pruebas
(probar "A: el valor absoluto en 0" ((suavizada abs 1) 0) 2/3)
(probar "A: el cuadrado en 3" ((suavizada cuadrado 1) 3) 29/3)
(probar "A: una recta no cambia" ((suavizada (lambda (x) (+ (* 2 x) 1)) 5) 7) 15)
(probar "A: un escalón" ((suavizada (lambda (x) (if (< x 0) 0 3)) 1) 0) 2)
(probar-aprox "A: con inexactos" ((suavizada cuadrado 0.5) 1.0) 1.1666666666666667 1e-9)
(probar "A: dos pasos a la vez"
        (let ((s1 (suavizada abs 1)) (s2 (suavizada abs 2)))
          (list (s1 0) (s2 0)))
        '(2/3 4/3))

(probar "B: la del cuadrado es 2 h²" ((segunda-diferencia cuadrado 1) 10) 2)
(probar "B: con otro paso" ((segunda-diferencia cuadrado 3) -4) 18)
(probar "B: el cubo" ((segunda-diferencia cubo 1) 2) 12)
(probar "B: una recta da 0" ((segunda-diferencia (lambda (x) (- 5 x)) 2) 9) 0)
(probar "B: dividida por h², la segunda derivada de x³ en 5"
        (/ ((segunda-diferencia cubo 1/10) 5) 1/100)
        30)
(probar "B: dos a la vez"
        (let ((d1 (segunda-diferencia cubo 1)) (d2 (segunda-diferencia abs 1)))
          (list (d1 0) (d2 0)))
        '(0 2))

(probar-aprox "C: la del cubo en 5 es 30" ((segunda-derivada cubo) 5) 30 0.01)
(probar-aprox "C: la del cuadrado es 2" ((segunda-derivada cuadrado) 3) 2 0.01)
(probar-aprox "C: la de una recta es 0" ((segunda-derivada (lambda (x) (+ (* 4 x) 1))) 1) 0 0.01)
(probar-aprox "C: dos a la vez"
              (let ((c (segunda-derivada cubo)) (q (segunda-derivada cuadrado)))
                (- (c 1) (q 1)))
              4 0.01)

(probar "D: el valor absoluto en 0" ((doblemente-suavizada abs 1) 0) 8/9)
(probar "D: el cuadrado en 0" ((doblemente-suavizada cuadrado 1) 0) 4/3)
(probar "D: una recta no cambia" ((doblemente-suavizada (lambda (x) (* 3 x)) 2) 5) 15)
(probar "D: dos pasos a la vez"
        (let ((s1 (doblemente-suavizada cuadrado 1)) (s2 (doblemente-suavizada cuadrado 2)))
          (list (s1 0) (s2 0)))
        '(4/3 16/3))
