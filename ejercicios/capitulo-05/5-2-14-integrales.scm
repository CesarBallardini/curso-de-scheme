; fuentes: UCO13-P3-E5, UCO-P3-E9
;;; propuesto
; sumatoria, del ejemplo 5-2-sumatoria, ya escrita. Las dos integrales
; parten [a, b] en n partes iguales, de ancho h = (b - a)/n, con los
; puntos x_k = a + k·h para k = 0, 1, ..., n; y_k es f(x_k).
; A. integral-por-trapecios: h · (y_0/2 + y_1 + ... + y_(n-1) + y_n/2).
; B. integral-por-simpson, con n par:
;    h/3 · (y_0 + 4y_1 + 2y_2 + 4y_3 + ... + 2y_(n-2) + 4y_(n-1) + y_n).
; Con argumentos exactos, el resultado es exacto.
; (integral-por-trapecios (lambda (x) (* x x x)) 0 1 4) ; ⇒ 17/64
; (integral-por-simpson (lambda (x) (* x x x)) 0 1 2) ; ⇒ 1/4

; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; firma: (numero -> numero) numero numero natural-positivo -> numero
(define (integral-por-trapecios f a b n)
  ...)

; firma: (numero -> numero) numero numero natural-positivo -> numero
(define (integral-por-simpson f a b n)
  ...)
;;; solucion
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; A. Los puntos de adentro, de k = 1 a n - 1, con peso 1; los dos
; extremos, con peso 1/2. La suma recorre los índices k, no los x.
; firma: (numero -> numero) numero numero natural-positivo -> numero
(define (integral-por-trapecios f a b n)
  (let ((h (/ (- b a) n)))
    (* h (+ (/ (f a) 2)
            (sumatoria (lambda (k) (f (+ a (* k h))))
                       1
                       (lambda (k) (+ k 1))
                       (- n 1))
            (/ (f b) 2)))))

; B. El peso de y_k: 1 en los extremos, 4 en los impares, 2 en los pares
; de adentro.
; firma: natural natural -> natural
(define (coeficiente-de-simpson k n)
  (cond ((or (= k 0) (= k n)) 1)
        ((odd? k) 4)
        (else 2)))

; firma: (numero -> numero) numero numero natural-positivo -> numero
(define (integral-por-simpson f a b n)
  (let ((h (/ (- b a) n)))
    (* (/ h 3)
       (sumatoria (lambda (k) (* (coeficiente-de-simpson k n)
                                 (f (+ a (* k h)))))
                  0
                  (lambda (k) (+ k 1))
                  n))))
;;; alternativa sobre-x-y-dos-sumatorias
; Los trapecios, sumando sobre los x en lugar de los índices: de a + h
; en adelante, con paso h. La cota es b - h/2 y no b - h: con inexactos,
; el último x puede pasarse de b - h por un error de redondeo, y ese
; término se perdería. Simpson, como en SICP: los extremos, y dos
; sumatorias de 2 en 2, la de los impares (peso 4) y la de los pares de
; adentro (peso 2).
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

; firma: (numero -> numero) numero numero natural-positivo -> numero
(define (integral-por-trapecios f a b n)
  (let ((h (/ (- b a) n)))
    (* h (+ (/ (+ (f a) (f b)) 2)
            (sumatoria f (+ a h) (lambda (x) (+ x h)) (- b (/ h 2)))))))

; firma: (numero -> numero) numero numero natural-positivo -> numero
(define (integral-por-simpson f a b n)
  (let ((h (/ (- b a) n)))
    (let ((y (lambda (k) (f (+ a (* k h)))))
          (de-a-dos (lambda (k) (+ k 2))))
      (* (/ h 3)
         (+ (y 0)
            (* 4 (sumatoria y 1 de-a-dos (- n 1)))
            (* 2 (sumatoria y 2 de-a-dos (- n 2)))
            (y n))))))
;;; pruebas
(define pi (* 4 (atan 1)))
(probar "A: x³ en [0, 1], n = 4" (integral-por-trapecios (lambda (x) (* x x x)) 0 1 4) 17/64)
(probar "A: x³ en [0, 1], n = 2" (integral-por-trapecios (lambda (x) (* x x x)) 0 1 2) 5/16)
(probar "A: x² en [0, 3], n = 3" (integral-por-trapecios (lambda (x) (* x x)) 0 3 3) 19/2)
(probar "A: una recta, exacta con cualquier n"
        (integral-por-trapecios (lambda (x) (+ (* 2 x) 1)) 1 3 5) 10)
(probar "A: una recta, con un solo trapecio"
        (integral-por-trapecios (lambda (x) (+ (* 2 x) 1)) 1 3 1) 10)
(probar-aprox "A: 4/(1 + x²) en [0, 1], que da π, n = 100"
              (integral-por-trapecios (lambda (x) (/ 4 (+ 1 (* x x)))) 0 1 100) pi 1e-4)
(probar-aprox "A: sin en [0, π], n = 1000" (integral-por-trapecios sin 0 pi 1000) 2 1e-5)
(probar-aprox "A: 1/x en [1, 2], n = 100"
              (integral-por-trapecios (lambda (x) (/ 1 x)) 1 2 100) 0.6931471805599453 1e-4)
(probar "B: x³ en [0, 1], n = 2" (integral-por-simpson (lambda (x) (* x x x)) 0 1 2) 1/4)
(probar "B: x³ en [0, 1], n = 100" (integral-por-simpson (lambda (x) (* x x x)) 0 1 100) 1/4)
(probar "B: x² en [0, 3], n = 6" (integral-por-simpson (lambda (x) (* x x)) 0 3 6) 9)
(probar "B: una recta" (integral-por-simpson (lambda (x) (+ (* 2 x) 1)) 1 3 4) 10)
(probar "B: x⁴ en [0, 1], n = 2: no es exacta"
        (integral-por-simpson (lambda (x) (* x x x x)) 0 1 2) 5/24)
(probar-aprox "B: 4/(1 + x²) en [0, 1], que da π, n = 10"
              (integral-por-simpson (lambda (x) (/ 4 (+ 1 (* x x)))) 0 1 10) pi 1e-6)
(probar-aprox "B: sin en [0, π], n = 100" (integral-por-simpson sin 0 pi 100) 2 1e-6)
(probar-aprox "B: 1/x en [1, 2], n = 100"
              (integral-por-simpson (lambda (x) (/ 1 x)) 1 2 100) 0.6931471805599453 1e-8)
(probar "B: más cerca de π que los trapecios, con n = 10"
        (let ((g (lambda (x) (/ 4 (+ 1 (* x x))))))
          (< (abs (- (integral-por-simpson g 0 1 10) pi))
             (abs (- (integral-por-trapecios g 0 1 10) pi))))
        #t)
;;; clasificar
; ¿Con qué método da la integral exacta, con argumentos exactos y
; cualquier n (par, para Simpson)?
; opciones: los dos, solo Simpson, ninguno
"Una constante, f(x) = 7" ; ⇒ los dos
; El área es un rectángulo: cada trapecio la calcula sin error.
"Una recta, f(x) = 2x + 1" ; ⇒ los dos
; Cada trapecio coincide con el área bajo la recta en su parte.
"Una parábola, f(x) = x²" ; ⇒ solo Simpson
; Los trapecios quedan por encima de la curva: con n = 3 en [0, 3], 19/2
; en lugar de 9. Simpson aproxima cada par de partes con una parábola, y
; aquí la parábola es la misma función.
"Una cúbica, f(x) = x³" ; ⇒ solo Simpson
; Simpson acierta también con las cúbicas: el error de la parábola en
; una mitad se cancela con el de la otra. Con n = 2 en [0, 1], 1/4.
"f(x) = x⁴" ; ⇒ ninguno
; Con n = 2 en [0, 1], Simpson da 5/24 en lugar de 1/5. Con más partes
; el error baja, pero no llega a 0.
