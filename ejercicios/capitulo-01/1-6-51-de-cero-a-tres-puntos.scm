; fuentes: NAV-12.8
;;; propuesto
; Cada punto es un par (x . y).
; 1. distancia recibe dos puntos y devuelve la distancia entre ellos.
(define (distancia p q)
  ...)
; 2. area-del-triangulo recibe tres puntos y devuelve el área del
;    triángulo que forman:
;    |(x2 - x1)·(y3 - y1) - (x3 - x1)·(y2 - y1)| / 2
(define (area-del-triangulo p q r)
  ...)
; 3. medida recibe de cero a tres puntos. Sin puntos, devuelve la lista
;    vacía; con uno, el punto; con dos, la distancia; con tres, el área.
;    Con más, devuelve #f.
(define (medida . puntos)
  ...)
;;; solucion
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

(define (area-del-triangulo p q r)
  (/ (abs (- (* (- (car q) (car p)) (- (cdr r) (cdr p)))
             (* (- (car r) (car p)) (- (cdr q) (cdr p)))))
     2))

(define (medida . puntos)
  (cond ((null? puntos) '())
        ((null? (cdr puntos)) (car puntos))
        ((null? (cddr puntos)) (distancia (car puntos) (cadr puntos)))
        ((null? (cdddr puntos))
         (area-del-triangulo (car puntos) (cadr puntos) (caddr puntos)))
        (else #f)))
;;; pruebas
(probar-aprox "distancia de (1 . 2) a (4 . 6)" (distancia '(1 . 2) '(4 . 6)) 5 1e-9)
(probar "área de (0 . 0), (4 . 0) y (0 . 3)" (= (area-del-triangulo '(0 . 0) '(4 . 0) '(0 . 3)) 6) #t)
(probar "área en el otro sentido" (= (area-del-triangulo '(0 . 0) '(0 . 3) '(4 . 0)) 6) #t)
(probar "sin puntos" (medida) '())
(probar "un punto" (medida '(2 . 5)) '(2 . 5))
(probar-aprox "dos puntos" (medida '(0 . 0) '(3 . 4)) 5 1e-9)
(probar "tres puntos" (= (medida '(1 . 1) '(3 . 1) '(1 . 4)) 3) #t)
(probar "cuatro puntos" (medida '(0 . 0) '(1 . 0) '(1 . 1) '(0 . 1)) #f)
