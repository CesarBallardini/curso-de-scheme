; fuentes: HtDP2e-ej-263, HtDP2e-ej-265
;;; propuesto
; Completar cada traza: la lista de las expresiones por las que pasa la
; evaluación, desde la primera hasta el valor. Cada paso reemplaza una
; sola cosa: una subexpresión por su valor, o una variable local por su
; valor en el cuerpo. Las subexpresiones se evalúan de izquierda a
; derecha. Reemplazar cada ... por los pasos que faltan.

; Parte A. Un let.
(define pasos-a
  '((let ((a (+ 2 3)) (b 4)) (* a (- a b)))
    ...
    5))

; Parte B. Un define interno. Al aplicar diferencia-de-cuadrados, el
; cuerpo se escribe sin el define, con cuadrado como si fuera global.
(define (diferencia-de-cuadrados a b)
  (define (cuadrado n) (* n n))
  (- (cuadrado a) (cuadrado b)))

(define pasos-b
  '((diferencia-de-cuadrados 5 3)
    (- (cuadrado 5) (cuadrado 3))
    ...
    16))

; Parte C. Un let*, que primero se escribe como dos let anidados.
(define pasos-c
  '((let* ((a 2) (b (* a a))) (+ a b))
    (let ((a 2)) (let ((b (* a a))) (+ a b)))
    ...
    6))
;;; solucion
(define pasos-a
  '((let ((a (+ 2 3)) (b 4)) (* a (- a b)))
    (let ((a 5) (b 4)) (* a (- a b)))
    (* 5 (- 5 4))
    (* 5 1)
    5))

(define (diferencia-de-cuadrados a b)
  (define (cuadrado n) (* n n))
  (- (cuadrado a) (cuadrado b)))

(define pasos-b
  '((diferencia-de-cuadrados 5 3)
    (- (cuadrado 5) (cuadrado 3))
    (- (* 5 5) (cuadrado 3))
    (- 25 (cuadrado 3))
    (- 25 (* 3 3))
    (- 25 9)
    16))

(define pasos-c
  '((let* ((a 2) (b (* a a))) (+ a b))
    (let ((a 2)) (let ((b (* a a))) (+ a b)))
    (let ((b (* 2 2))) (+ 2 b))
    (let ((b 4)) (+ 2 b))
    (+ 2 4)
    6))
;;; pruebas
(probar "A: ya no queda ningún ..." (memq '... pasos-a) #f)
(probar "A: el let con los valores de sus variables" (if (member '(let ((a 5) (b 4)) (* a (- a b))) pasos-a) #t #f) #t)
(probar "A: el cuerpo con a y b reemplazadas" (if (member '(* 5 (- 5 4)) pasos-a) #t #f) #t)
(probar "A: la resta, ya calculada" (if (member '(* 5 1) pasos-a) #t #f) #t)
(probar "B: ya no queda ningún ..." (memq '... pasos-b) #f)
(probar "B: el primer cuadrado, aplicado" (if (member '(- (* 5 5) (cuadrado 3)) pasos-b) #t #f) #t)
(probar "B: el primer cuadrado, calculado" (if (member '(- 25 (cuadrado 3)) pasos-b) #t #f) #t)
(probar "B: los dos cuadrados, calculados" (if (member '(- 25 9) pasos-b) #t #f) #t)
(probar "C: ya no queda ningún ..." (memq '... pasos-c) #f)
(probar "C: el let de adentro, con a reemplazada" (if (member '(let ((b (* 2 2))) (+ 2 b)) pasos-c) #t #f) #t)
(probar "C: el let de adentro, con el valor de b" (if (member '(let ((b 4)) (+ 2 b)) pasos-c) #t #f) #t)
(probar "C: el cuerpo, con a y b reemplazadas" (if (member '(+ 2 4) pasos-c) #t #f) #t)
