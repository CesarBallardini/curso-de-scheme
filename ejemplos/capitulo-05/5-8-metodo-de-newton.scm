; fuentes: UCO-T4-EJ3
; La mejora iterativa como funcional: mejorar una aproximación hasta que
; sea suficientemente buena. Con la derivada de la sección 5.1, el método
; de Newton encuentra un cero de una función cualquiera.

; x mejorada con mejora, una y otra vez, hasta que cumpla buena?.
; firma: (a -> booleano) (a -> a) a -> a
(define (mejorada-hasta buena? mejora x)
  (if (buena? x)
      x
      (mejorada-hasta buena? mejora (mejora x))))

; La raíz cuadrada de la sección 1.8 es un caso: la prueba y la mejora
; pasan como argumentos.
; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero numero -> numero
(define (promedio a b)
  (/ (+ a b) 2))

; firma: numero -> numero
(define (raiz x)
  (mejorada-hasta (lambda (e) (< (abs (- (cuadrado e) x)) 0.001))
                  (lambda (e) (promedio e (/ x e)))
                  1.0))

(raiz 9)                                       ; ⇒ 3.00009155413138

; La derivada de la sección 5.1.
(define dx 0.00001)

; firma: (numero -> numero) -> (numero -> numero)
(define (derivada f)
  (lambda (x)
    (/ (- (f (+ x dx)) (f x))
       dx)))

; Un paso de Newton: seguir la recta tangente en x hasta donde corta el
; eje, en x - f(x)/f'(x).
; firma: (numero -> numero) -> (numero -> numero)
(define (paso-de-newton f)
  (lambda (x)
    (- x (/ (f x) ((derivada f) x)))))

; Tres pasos para la raíz de 2, un cero de y² - 2: las cifras correctas
; casi se duplican en cada paso (1.41421356... es la raíz).
(define paso (paso-de-newton (lambda (y) (- (* y y) 2))))
(paso 1.0)                                     ; ⇒ 1.4999975000090175
(paso (paso 1.0))                              ; ⇒ 1.416666805550865
(paso (paso (paso 1.0)))                       ; ⇒ 1.4142156951657834

; Un cero de f: mejorar con el paso de Newton hasta que f casi se anule.
; La prueba compara con una tolerancia, nunca con (= (f x) 0).
(define tolerancia 0.0000001)

; firma: (numero -> numero) numero -> numero
(define (cero-por-newton f x0)
  (mejorada-hasta (lambda (x) (< (abs (f x)) tolerancia))
                  (paso-de-newton f)
                  x0))

; firma: numero -> numero
(define (raiz-cuadrada a)
  (cero-por-newton (lambda (y) (- (* y y) a)) 1.0))

; firma: numero -> numero
(define (raiz-cubica a)
  (cero-por-newton (lambda (y) (- (* y y y) a)) 1.0))

(raiz-cuadrada 2)                              ; ⇒ 1.4142135623822438
(raiz-cuadrada 9)                              ; ⇒ 3.0000000015508212
(raiz-cubica 27)                               ; ⇒ 3.0000000000019176
(raiz-cubica 2)                                ; ⇒ 1.2599210501174294

; Los inexactos no se comparan con =: se pregunta si están cerca.
(< (abs (- (raiz-cuadrada 2) (sqrt 2))) 0.000001) ; ⇒ #t

; El ejemplo con el que Newton presentó su método: x³ - 2x - 5 = 0.
(cero-por-newton (lambda (x) (- (* x x x) (* 2 x) 5)) 2)
                                               ; ⇒ 2.094551481792528
