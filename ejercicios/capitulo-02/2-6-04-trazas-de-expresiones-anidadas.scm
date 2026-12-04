; fuentes: HtDP2e-ej-21, HtDP2e-ej-22, HtDP2e-ej-121, C211-24-ps2a, CA-1.16, CS2500-S23-Lab1-12
;;; propuesto
(define (doble x) (+ x x))
(define (cubo x) (* x x x))
(define (distancia-al-origen x y) (sqrt (+ (* x x) (* y y))))
; La altura que alcanza una escalera apoyada en una pared, con su pie a
; distancia base de la pared: un cateto, a partir de la hipotenusa.
(define (altura-en-la-pared escalera base)
  (sqrt (- (* escalera escalera) (* base base))))

; Cada traza es una lista citada de expresiones, de la de partida al
; valor, con los operandos de izquierda a derecha. Un paso por regla,
; salvo que el nombre de un procedimiento y su aplicación van en un solo
; paso. Un símbolo que es el valor final se escribe citado: 'mediano.
(define traza-a
  '((doble (doble 5))
    ...))
(define traza-b
  '((+ (doble 5) (doble 5))
    ...))
(define traza-c
  '((distancia-al-origen 3 4)
    ...))
(define traza-d
  '((cubo (cubo 2))
    ...))
(define traza-e
  '((altura-en-la-pared 5 3)
    ...))
(define traza-f
  '((cond ((> (* 2 3) 10) 'grande) ((> (* 2 3) 5) 'mediano) (else 'chico))
    ...))
;;; solucion
(define (doble x) (+ x x))
(define (cubo x) (* x x x))
(define (distancia-al-origen x y) (sqrt (+ (* x x) (* y y))))
(define (altura-en-la-pared escalera base)
  (sqrt (- (* escalera escalera) (* base base))))

(define traza-a
  '((doble (doble 5))
    (doble (+ 5 5))
    (doble 10)
    (+ 10 10)
    20))
(define traza-b
  '((+ (doble 5) (doble 5))
    (+ (+ 5 5) (doble 5))
    (+ 10 (doble 5))
    (+ 10 (+ 5 5))
    (+ 10 10)
    20))
(define traza-c
  '((distancia-al-origen 3 4)
    (sqrt (+ (* 3 3) (* 4 4)))
    (sqrt (+ 9 (* 4 4)))
    (sqrt (+ 9 16))
    (sqrt 25)
    5))
(define traza-d
  '((cubo (cubo 2))
    (cubo (* 2 2 2))
    (cubo 8)
    (* 8 8 8)
    512))
(define traza-e
  '((altura-en-la-pared 5 3)
    (sqrt (- (* 5 5) (* 3 3)))
    (sqrt (- 25 (* 3 3)))
    (sqrt (- 25 9))
    (sqrt 16)
    4))
(define traza-f
  '((cond ((> (* 2 3) 10) 'grande) ((> (* 2 3) 5) 'mediano) (else 'chico))
    (cond ((> 6 10) 'grande) ((> (* 2 3) 5) 'mediano) (else 'chico))
    (cond (#f 'grande) ((> (* 2 3) 5) 'mediano) (else 'chico))
    (cond ((> (* 2 3) 5) 'mediano) (else 'chico))
    (cond ((> 6 5) 'mediano) (else 'chico))
    (cond (#t 'mediano) (else 'chico))
    'mediano))
;;; pruebas
(probar "A termina en 20" (list-ref traza-a (- (length traza-a) 1)) 20)
(probar "A pasa por (doble 10)" (and (member '(doble 10) traza-a) #t) #t)
(probar "A pasa por (+ 10 10)" (and (member '(+ 10 10) traza-a) #t) #t)
(probar "B termina en 20" (list-ref traza-b (- (length traza-b) 1)) 20)
(probar "B calcula (+ 5 5) dos veces"
        (and (member '(+ (+ 5 5) (doble 5)) traza-b) (member '(+ 10 (+ 5 5)) traza-b) #t)
        #t)
(probar "C termina en 5 (o 5.0)" (= (list-ref traza-c (- (length traza-c) 1)) 5) #t)
(probar "C pasa por el cuerpo con 3 y 4"
        (and (member '(sqrt (+ (* 3 3) (* 4 4))) traza-c) #t)
        #t)
(probar "C pasa por (sqrt 25)" (and (member '(sqrt 25) traza-c) #t) #t)
(probar "D termina en 512" (list-ref traza-d (- (length traza-d) 1)) 512)
(probar "D pasa por (cubo 8) y por (* 8 8 8)"
        (and (member '(cubo 8) traza-d) (member '(* 8 8 8) traza-d) #t)
        #t)
(probar "E termina en 4 (o 4.0)" (= (list-ref traza-e (- (length traza-e) 1)) 4) #t)
(probar "E pasa por (sqrt (- 25 9))" (and (member '(sqrt (- 25 9)) traza-e) #t) #t)
(probar "F termina en 'mediano" (list-ref traza-f (- (length traza-f) 1)) ''mediano)
(probar "F tacha la primera cláusula"
        (and (member '(cond ((> (* 2 3) 5) 'mediano) (else 'chico)) traza-f) #t)
        #t)
(probar "F no evalúa 'chico" (and (member '(cond (else 'chico)) traza-f) #t) #f)
