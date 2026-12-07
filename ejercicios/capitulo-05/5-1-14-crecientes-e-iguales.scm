; fuentes: CA-5.19, HtDP2e-ej-245, HtDP2e-ej-282
;;; propuesto
; A. creciente-en?: si f es creciente en los enteros de a a b, con
;    a <= b: f(a) < f(a + 1) < … < f(b). Con a = b, #t.
; B. iguales-en?: si f y g dan el mismo número en cada elemento de la
;    lista puntos, comparados con =. Con la lista vacía, #t.
; C. precio-final, ya escrita, da el precio con el 21 % de impuesto.
;    Escribir precio-final-con-lambda, la misma función definida como un
;    nombre y una lambda: (define precio-final-con-lambda (lambda …)).
;    Después, comprobar con iguales-en? que las dos coinciden en entradas.
; (creciente-en? (lambda (x) (* x x)) 0 5) ; ⇒ #t
; (iguales-en? abs (lambda (x) x) '(0 1 2)) ; ⇒ #t

; firma: (entero -> numero) entero entero -> booleano
(define (creciente-en? f a b)
  ...)

; firma: (numero -> numero) (numero -> numero) (lista-de numero) -> booleano
(define (iguales-en? f g puntos)
  ...)

; firma: numero -> numero
(define (precio-final precio)
  (+ precio (* 21/100 precio)))

(define entradas '(0 1 10 99 1000 -5 7/2))

; firma: numero -> numero
(define precio-final-con-lambda
  ...)
;;; solucion
; Se compara cada valor con el del entero siguiente, de a hacia b.
; firma: (entero -> numero) entero entero -> booleano
(define (creciente-en? f a b)
  (or (= a b)
      (and (< (f a) (f (+ a 1)))
           (creciente-en? f (+ a 1) b))))

; firma: (numero -> numero) (numero -> numero) (lista-de numero) -> booleano
(define (iguales-en? f g puntos)
  (or (null? puntos)
      (and (= (f (car puntos)) (g (car puntos)))
           (iguales-en? f g (cdr puntos)))))

; firma: numero -> numero
(define (precio-final precio)
  (+ precio (* 21/100 precio)))

(define entradas '(0 1 10 99 1000 -5 7/2))

; firma: numero -> numero
(define precio-final-con-lambda
  (lambda (precio)
    (+ precio (* 21/100 precio))))
;;; alternativa con-if
; Las mismas preguntas, con if en lugar de or y and.
; firma: (entero -> numero) entero entero -> booleano
(define (creciente-en? f a b)
  (if (= a b)
      #t
      (if (< (f a) (f (+ a 1)))
          (creciente-en? f (+ a 1) b)
          #f)))

; firma: (numero -> numero) (numero -> numero) (lista-de numero) -> booleano
(define (iguales-en? f g puntos)
  (cond ((null? puntos) #t)
        ((= (f (car puntos)) (g (car puntos)))
         (iguales-en? f g (cdr puntos)))
        (else #f)))

; firma: numero -> numero
(define (precio-final precio)
  (+ precio (* 21/100 precio)))

(define entradas '(0 1 10 99 1000 -5 7/2))

; firma: numero -> numero
(define precio-final-con-lambda
  (lambda (precio)
    (* 121/100 precio)))
;;; alternativa con-el-valor-anterior
; Cada valor de f se calcula una vez: la llamada recibe el valor en a,
; que ya se calculó en el paso anterior.
; firma: (entero -> numero) entero entero -> booleano
(define (creciente-en? f a b)
  (let comparar ((x a) (valor (f a)))
    (or (= x b)
        (let ((siguiente (f (+ x 1))))
          (and (< valor siguiente)
               (comparar (+ x 1) siguiente))))))

; Con map de dos listas, de la sección 1.8: la lista de las respuestas
; de f, la de g, y la pregunta de si coinciden todas.
; firma: (numero -> numero) (numero -> numero) (lista-de numero) -> booleano
(define (iguales-en? f g puntos)
  (todos-verdaderos? (map = (map f puntos) (map g puntos))))

; firma: (lista-de booleano) -> booleano
(define (todos-verdaderos? l)
  (or (null? l)
      (and (car l) (todos-verdaderos? (cdr l)))))

; firma: numero -> numero
(define (precio-final precio)
  (+ precio (* 21/100 precio)))

(define entradas '(0 1 10 99 1000 -5 7/2))

; firma: numero -> numero
(define precio-final-con-lambda
  (lambda (precio)
    (+ precio (* 21/100 precio))))
;;; pruebas
(probar "A: el cuadrado en [0, 5]" (creciente-en? (lambda (x) (* x x)) 0 5) #t)
(probar "A: el cuadrado en [-3, 3]" (creciente-en? (lambda (x) (* x x)) -3 3) #f)
(probar "A: abs en [0, 10]" (creciente-en? abs 0 10) #t)
(probar "A: abs en [-1, 1]" (creciente-en? abs -1 1) #f)
(probar "A: el opuesto decrece" (creciente-en? - 1 4) #f)
(probar "A: el cubo en [-4, 4]" (creciente-en? (lambda (x) (* x x x)) -4 4) #t)
(probar "A: una constante no crece" (creciente-en? (lambda (x) 5) 1 3) #f)
(probar "A: un solo entero" (creciente-en? (lambda (x) 5) 7 7) #t)
(probar "A: deja de crecer en 3" (creciente-en? (lambda (x) (min x 3)) 0 5) #f)
(probar "A: hasta 3 crece" (creciente-en? (lambda (x) (min x 3)) 0 3) #t)
(probar "A: cae en el último entero"
        (creciente-en? (lambda (x) (if (= x 9) 0 x)) 1 9) #f)
(probar "A: el cociente por 2 repite valores" (creciente-en? (lambda (x) (quotient x 2)) 0 1) #f)
(probar "B: el cuadrado de dos maneras"
        (iguales-en? (lambda (x) (* x x)) (lambda (x) (expt x 2)) '(-3 0 1/2 5)) #t)
(probar "B: el doble de dos maneras"
        (iguales-en? (lambda (x) (* 2 x)) (lambda (x) (+ x x)) '(1 2 3 -8)) #t)
(probar "B: abs y la identidad, sin negativos" (iguales-en? abs (lambda (x) x) '(0 1 2)) #t)
(probar "B: abs y la identidad, con un negativo" (iguales-en? abs (lambda (x) x) '(0 -1 2)) #f)
(probar "B: la lista vacía" (iguales-en? abs - '()) #t)
(probar "B: distintas solo en el último punto"
        (iguales-en? (lambda (x) (if (= x 9) 0 x)) (lambda (x) x) '(1 5 9)) #f)
(probar "B: con =, 1/2 y 0.5 son iguales"
        (iguales-en? (lambda (x) (/ x 2)) (lambda (x) (* x 0.5)) '(1 2 3)) #t)
(probar "C: precio-final-con-lambda de 100" (precio-final-con-lambda 100) 121)
(probar "C: precio-final-con-lambda de 7/2" (precio-final-con-lambda 7/2) 847/200)
(probar "C: coinciden en entradas"
        (iguales-en? precio-final precio-final-con-lambda entradas) #t)
(probar "C: es un procedimiento" (procedure? precio-final-con-lambda) #t)
