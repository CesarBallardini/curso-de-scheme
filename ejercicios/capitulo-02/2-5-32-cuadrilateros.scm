; fuentes: UCO-P2-E12
;;; propuesto
; Cuatro puntos a, b, c, d, en el orden en que se recorre un cuadrilátero
; convexo, con coordenadas exactas. Sus lados son ab, bc, cd y da.
; tipo-de-cuadrilatero devuelve uno de diez símbolos:
; - paralelogramos (ab paralelo a cd y bc paralelo a da):
;   cuadrado (lados iguales y ángulos rectos), rectangulo (ángulos rectos,
;   lados desiguales), rombo (lados iguales, sin ángulos rectos) y
;   romboide (ni lo uno ni lo otro);
; - trapecios (un solo par de lados paralelos, las bases; los otros dos
;   son los lados no paralelos): trapecio-rectangulo (un lado no paralelo
;   perpendicular a las bases), trapecio-isosceles (los lados no paralelos
;   iguales) y trapecio-escaleno;
; - sin lados paralelos: cometa (dos pares de lados contiguos iguales),
;   cometa-oblicua (un solo par de lados contiguos iguales) y trapezoide.
; Dadas: paralelos? y perpendiculares? (ejercicio 1-6-35) y
; lado-al-cuadrado (2-5-23). Con los casos más restrictivos primero.
; (tipo-de-cuadrilatero '(0 . 0) '(2 . 0) '(2 . 2) '(0 . 2)) ; ⇒ cuadrado
(define (paralelos? p1 p2 q1 q2)
  (= (* (- (car p2) (car p1)) (- (cdr q2) (cdr q1)))
     (* (- (cdr p2) (cdr p1)) (- (car q2) (car q1)))))
(define (perpendiculares? p1 p2 q1 q2)
  (= (+ (* (- (car p2) (car p1)) (- (car q2) (car q1)))
        (* (- (cdr p2) (cdr p1)) (- (cdr q2) (cdr q1))))
     0))
(define (lado-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) (par-de numero numero) -> simbolo
(define (tipo-de-cuadrilatero a b c d)
  ...)
;;; solucion
(define (paralelos? p1 p2 q1 q2)
  (= (* (- (car p2) (car p1)) (- (cdr q2) (cdr q1)))
     (* (- (cdr p2) (cdr p1)) (- (car q2) (car q1)))))
(define (perpendiculares? p1 p2 q1 q2)
  (= (+ (* (- (car p2) (car p1)) (- (car q2) (car q1)))
        (* (- (cdr p2) (cdr p1)) (- (cdr q2) (cdr q1))))
     0))
(define (lado-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))

; El tipo de un paralelogramo abcd.
(define (tipo-de-paralelogramo a b c d)
  (let ((recto (perpendiculares? a b b c))
        (lados-iguales (= (lado-al-cuadrado a b) (lado-al-cuadrado b c))))
    (cond ((and recto lados-iguales) 'cuadrado)
          (recto 'rectangulo)
          (lados-iguales 'rombo)
          (else 'romboide))))

; El tipo de un trapecio con bases ab y cd; bc y da son los otros lados.
(define (tipo-de-trapecio a b c d)
  (cond ((or (perpendiculares? a b b c) (perpendiculares? a b d a))
         'trapecio-rectangulo)
        ((= (lado-al-cuadrado b c) (lado-al-cuadrado d a)) 'trapecio-isosceles)
        (else 'trapecio-escaleno)))

; El tipo de un cuadrilátero sin lados paralelos.
(define (tipo-sin-paralelos a b c d)
  (let ((ab (lado-al-cuadrado a b)) (bc (lado-al-cuadrado b c))
        (cd (lado-al-cuadrado c d)) (da (lado-al-cuadrado d a)))
    (cond ((or (and (= ab bc) (= cd da)) (and (= bc cd) (= da ab))) 'cometa)
          ((or (= ab bc) (= bc cd) (= cd da) (= da ab)) 'cometa-oblicua)
          (else 'trapezoide))))

; firma: (par-de numero numero) (par-de numero numero) (par-de numero numero) (par-de numero numero) -> simbolo
(define (tipo-de-cuadrilatero a b c d)
  (let ((ab-cd (paralelos? a b c d))
        (bc-da (paralelos? b c d a)))
    (cond ((and ab-cd bc-da) (tipo-de-paralelogramo a b c d))
          (ab-cd (tipo-de-trapecio a b c d))
          (bc-da (tipo-de-trapecio b c d a))
          (else (tipo-sin-paralelos a b c d)))))
;;; pruebas
(probar "cuadrado" (tipo-de-cuadrilatero '(0 . 0) '(2 . 0) '(2 . 2) '(0 . 2)) 'cuadrado)
(probar "cuadrado girado" (tipo-de-cuadrilatero '(0 . 0) '(3 . 1) '(2 . 4) '(-1 . 3)) 'cuadrado)
(probar "rectángulo" (tipo-de-cuadrilatero '(0 . 0) '(4 . 0) '(4 . 2) '(0 . 2)) 'rectangulo)
(probar "rombo" (tipo-de-cuadrilatero '(0 . 0) '(5 . 0) '(8 . 4) '(3 . 4)) 'rombo)
(probar "romboide" (tipo-de-cuadrilatero '(0 . 0) '(4 . 0) '(5 . 2) '(1 . 2)) 'romboide)
(probar "trapecio rectángulo" (tipo-de-cuadrilatero '(0 . 0) '(4 . 0) '(2 . 2) '(0 . 2)) 'trapecio-rectangulo)
(probar "trapecio isósceles" (tipo-de-cuadrilatero '(0 . 0) '(6 . 0) '(4 . 2) '(2 . 2)) 'trapecio-isosceles)
(probar "trapecio isósceles, empezando por otro vértice"
        (tipo-de-cuadrilatero '(6 . 0) '(4 . 2) '(2 . 2) '(0 . 0)) 'trapecio-isosceles)
(probar "trapecio escaleno" (tipo-de-cuadrilatero '(0 . 0) '(6 . 0) '(5 . 2) '(2 . 2)) 'trapecio-escaleno)
(probar "cometa" (tipo-de-cuadrilatero '(0 . 0) '(2 . 1) '(0 . 4) '(-2 . 1)) 'cometa)
(probar "cometa oblicua" (tipo-de-cuadrilatero '(0 . 0) '(4 . 0) '(4 . 4) '(-1 . 3)) 'cometa-oblicua)
(probar "trapezoide" (tipo-de-cuadrilatero '(0 . 0) '(5 . 0) '(4 . 3) '(1 . 5)) 'trapezoide)
