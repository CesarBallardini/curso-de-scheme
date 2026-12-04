; fuentes: NAV-9.12, UA-P01-E6b
;;; propuesto
; Un punto es un par (x . y). distancia es la del ejercicio 1-5-03.
; 1. casi-iguales?: responde si dos números difieren en menos de 1e-9.
; 2. equilatero?: responde si tres puntos forman un triángulo equilátero,
;    comparando sus lados con casi-iguales?.
; 3. distancia-al-cuadrado: la distancia al cuadrado, sin sqrt: con
;    coordenadas exactas da un número exacto.
; 4. isosceles?: responde si el triángulo tiene al menos dos lados
;    iguales, comparando distancias al cuadrado con =, sin if ni cond:
;    solo con and, or y not.
; (isosceles? '(0 . 0) '(4 . 0) '(2 . 5)) ; ⇒ #t
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

; firma: numero numero -> booleano
(define (casi-iguales? a b)
  ...)

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> booleano
(define (equilatero? p q r)
  ...)

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (distancia-al-cuadrado p q)
  ...)

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> booleano
(define (isosceles? p q r)
  ...)
;;; solucion
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

; firma: numero numero -> booleano
(define (casi-iguales? a b)
  (< (abs (- a b)) 1e-9))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> booleano
(define (equilatero? p q r)
  (and (casi-iguales? (distancia p q) (distancia q r))
       (casi-iguales? (distancia q r) (distancia r p))))

; firma: (par-de numero numero) (par-de numero numero) -> numero
(define (distancia-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) -> booleano
(define (isosceles? p q r)
  (let ((a (distancia-al-cuadrado p q))
        (b (distancia-al-cuadrado q r))
        (c (distancia-al-cuadrado r p)))
    (or (= a b) (= b c) (= c a))))
;;; pruebas
(probar "(casi-iguales? 0.3 (+ 0.1 0.2))" (casi-iguales? 0.3 (+ 0.1 0.2)) #t)
(probar "(casi-iguales? 1 1.001)" (casi-iguales? 1 1.001) #f)
(probar "un equilátero con una coordenada irracional"
        (equilatero? '(0 . 0) '(2 . 0) (cons 1 (sqrt 3))) #t)
(probar "un isósceles no es equilátero" (equilatero? '(0 . 0) '(2 . 0) '(1 . 1)) #f)
(probar "(distancia-al-cuadrado '(1 . 2) '(4 . 6))"
        (distancia-al-cuadrado '(1 . 2) '(4 . 6)) 25)
(probar "exacta con racionales"
        (distancia-al-cuadrado '(0 . 0) '(1/2 . 1/3)) 13/36)
(probar "(isosceles? '(0 . 0) '(4 . 0) '(2 . 5))" (isosceles? '(0 . 0) '(4 . 0) '(2 . 5)) #t)
(probar "escaleno" (isosceles? '(0 . 0) '(4 . 0) '(1 . 3)) #f)
(probar "rectángulo e isósceles" (isosceles? '(0 . 0) '(3 . 0) '(0 . 3)) #t)
(probar "con racionales" (isosceles? '(0 . 0) '(1/2 . 0) '(1/4 . 1/3)) #t)
;;; contexto
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
;;; predecir
(= (+ 0.1 0.2) 0.3)                            ; ⇒ #f
; 0.1, 0.2 y 0.3 no tienen una representación binaria exacta: la suma queda en 0.30000000000000004.
(= (+ 1/10 2/10) 3/10)                         ; ⇒ #t
; Con racionales exactos, la suma es exactamente 3/10.
(* (sqrt 3) (sqrt 3))                          ; ⇒ 2.9999999999999996
; (sqrt 3) se redondea, y su cuadrado no es exactamente 3. Por eso la distancia de (0 . 0) a (1 . √3) no es exactamente 2.
(= (distancia '(0 . 0) '(2 . 0)) (distancia '(0 . 0) (cons 1 (sqrt 3)))) ; ⇒ #f
; Dos lados que en la geometría son iguales no son iguales para =: por eso equilatero? usa casi-iguales?.
