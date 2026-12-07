; fuentes: USM-T4-1
;;; propuesto
; A. biseccion: recibe una función f y devuelve la función que recibe
;    los extremos a y b de un intervalo y una cantidad n de iteraciones,
;    y busca un cero de f entre a y b:
;    - si f(a) y f(b) tienen el mismo signo, y ninguno es 0, el intervalo
;      no sirve, y devuelve #f;
;    - si no, mira el punto medio m del intervalo. Si n es 0 o f(m) es 0,
;      devuelve m. Si no, sigue con la mitad donde f cambia de signo
;      (la de a, si f(a) y f(m) no tienen el mismo signo), y con n - 1.
; B. raiz-cuadrada-aproximada: la raíz cuadrada de x >= 0 como el cero
;    de y² - x entre 0.0 y el mayor de 1 y x, con n iteraciones de
;    biseccion. Con los extremos inexactos, el resultado es inexacto.
; ((biseccion (lambda (x) (- x 1/3))) 0 1 3) ; ⇒ 5/16
; ((biseccion (lambda (x) (+ (* x x) 1))) -1 1 10) ; ⇒ #f
; (raiz-cuadrada-aproximada 2 40) ; ⇒ 1.41421356237..., con error menor que 1e-9

; firma: (numero -> numero) -> (numero numero natural -> (o-falso numero))
(define (biseccion f)
  ...)

; firma: numero natural -> numero
(define (raiz-cuadrada-aproximada x n)
  ...)
;;; solucion
; aproximacion hace las n iteraciones; la lambda comprueba una sola vez
; que el intervalo sirva. Las dos ven la f que recibió biseccion.
; firma: (numero -> numero) -> (numero numero natural -> (o-falso numero))
(define (biseccion f)
  (define (aproximacion a b n)
    (let ((medio (/ (+ a b) 2)))
      (cond ((or (= n 0) (= (f medio) 0)) medio)
            ((<= (* (f a) (f medio)) 0) (aproximacion a medio (- n 1)))
            (else (aproximacion medio b (- n 1))))))
  (lambda (a b n)
    (if (> (* (f a) (f b)) 0)
        #f
        (aproximacion a b n))))

; firma: numero natural -> numero
(define (raiz-cuadrada-aproximada x n)
  ((biseccion (lambda (y) (- (* y y) x))) 0.0 (exact->inexact (max 1 x)) n))
;;; alternativa de-primer-orden
; Primero, con todos los datos juntos; después, biseccion solo separa f
; del intervalo y las iteraciones.
; firma: (numero -> numero) numero numero natural -> (o-falso numero)
(define (cero-aproximado f a b n)
  (define (aproximacion a b n)
    (let ((medio (/ (+ a b) 2)))
      (cond ((or (= n 0) (= (f medio) 0)) medio)
            ((<= (* (f a) (f medio)) 0) (aproximacion a medio (- n 1)))
            (else (aproximacion medio b (- n 1))))))
  (if (> (* (f a) (f b)) 0)
      #f
      (aproximacion a b n)))

; firma: (numero -> numero) -> (numero numero natural -> (o-falso numero))
(define (biseccion f)
  (lambda (a b n) (cero-aproximado f a b n)))

; firma: numero natural -> numero
(define (raiz-cuadrada-aproximada x n)
  ((biseccion (lambda (y) (- (* y y) x))) 0.0 (exact->inexact (max 1 x)) n))
;;; alternativa con-let-con-nombre
; La iteración, con un let con nombre dentro de la lambda, como en
; raiz-por-biseccion del ejercicio 1-8-34.
; firma: (numero -> numero) -> (numero numero natural -> (o-falso numero))
(define (biseccion f)
  (lambda (a b n)
    (if (> (* (f a) (f b)) 0)
        #f
        (let aproximacion ((a a) (b b) (n n))
          (let ((medio (/ (+ a b) 2)))
            (cond ((or (= n 0) (= (f medio) 0)) medio)
                  ((<= (* (f a) (f medio)) 0) (aproximacion a medio (- n 1)))
                  (else (aproximacion medio b (- n 1)))))))))

; firma: numero natural -> numero
(define (raiz-cuadrada-aproximada x n)
  ((biseccion (lambda (y) (- (* y y) x))) 0.0 (exact->inexact (max 1 x)) n))
;;; pruebas
(probar "A: el ejemplo de la fuente, que acierta en el primer medio"
        ((biseccion (lambda (x) (+ (* x x) (* 2 x) -3))) 0 2 10) 1)
(probar "A: sin iteraciones, el punto medio" ((biseccion (lambda (x) (- x 1/3))) 0 1 0) 1/2)
(probar "A: una iteración" ((biseccion (lambda (x) (- x 1/3))) 0 1 1) 1/4)
(probar "A: tres iteraciones" ((biseccion (lambda (x) (- x 1/3))) 0 1 3) 5/16)
(probar "A: una función decreciente" ((biseccion (lambda (x) (- 1/3 x))) 0 1 3) 5/16)
(probar "A: el cero en un extremo" ((biseccion (lambda (x) x)) 0 1 5) 1/64)
(probar "A: el intervalo no sirve" ((biseccion (lambda (x) (+ (* x x) 1))) -1 1 10) #f)
(probar "A: no sirve, aunque haya ceros adentro"
        ((biseccion (lambda (x) (- (* x x) 1/4))) -1 1 10) #f)
(probar-aprox "A: un cero inexacto, la mitad de pi" ((biseccion cos) 1.0 2.0 40)
              1.5707963267948966 1e-9)
(probar-aprox "A: el cubo de x menos 5" ((biseccion (lambda (x) (- (* x x x) 5))) 1.0 2.0 45)
              1.709975946676697 1e-9)
(probar "A: dos bisecciones a la vez"
        (let ((tercio (biseccion (lambda (x) (- x 1/3))))
              (doble (biseccion (lambda (x) (- (* 2 x) 1)))))
          (list (tercio 0 1 2) (doble 0 4 1) (tercio 1 2 5)))
        '(3/8 1 #f))
(probar "A: el resultado es un procedimiento" (procedure? (biseccion cos)) #t)
(probar-aprox "B: la raíz de 2" (raiz-cuadrada-aproximada 2 40) 1.4142135623730951 1e-9)
(probar-aprox "B: la raíz de 9" (raiz-cuadrada-aproximada 9 45) 3 1e-9)
(probar-aprox "B: la raíz de 1/4" (raiz-cuadrada-aproximada 1/4 40) 0.5 1e-9)
(probar-aprox "B: la raíz de 0" (raiz-cuadrada-aproximada 0 40) 0 1e-9)
(probar-aprox "B: sin iteraciones" (raiz-cuadrada-aproximada 4 0) 2 1e-9)
