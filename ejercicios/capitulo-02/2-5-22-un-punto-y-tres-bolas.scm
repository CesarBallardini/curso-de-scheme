; fuentes: UCO-P2-E7
;;; propuesto
; Tres figuras con centro en el origen: el rombo de vértices (±1, 0) y
; (0, ±1), la circunferencia de radio 1 y el cuadrado de vértices (±1, ±1).
; El rombo está dentro del círculo, y el círculo dentro del cuadrado. Son
; los puntos a distancia 1 del origen con tres distancias distintas, las del
; ejercicio 1-5-27: Manhattan (el rombo), euclídea (la circunferencia) y
; Chebyshev (el cuadrado). Un punto es un par (x . y).
; 1. en-algun-borde?, dentro-del-rombo?, dentro-del-circulo? y
;    dentro-del-cuadrado?: dentro quiere decir a distancia menor que 1.
; 2. region: borde (sobre alguna de las tres figuras), rombo, circulo (dentro
;    del círculo y fuera del rombo), cuadrado (dentro del cuadrado y fuera
;    del círculo) o afuera, con los cuatro predicados.
; (region '(1/2 . 3/5)) ; ⇒ circulo
(define origen '(0 . 0))
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (distancia-manhattan p q)
  (+ (abs (- (car q) (car p)))
     (abs (- (cdr q) (cdr p)))))
(define (distancia-chebyshev p q)
  (max (abs (- (car q) (car p)))
       (abs (- (cdr q) (cdr p)))))

; firma: (par-de numero numero) -> booleano
(define (en-algun-borde? p)
  ...)

; firma: (par-de numero numero) -> booleano
(define (dentro-del-rombo? p)
  ...)

; firma: (par-de numero numero) -> booleano
(define (dentro-del-circulo? p)
  ...)

; firma: (par-de numero numero) -> booleano
(define (dentro-del-cuadrado? p)
  ...)

; firma: (par-de numero numero) -> simbolo
(define (region p)
  ...)
;;; solucion
(define origen '(0 . 0))
(define (distancia-euclidea p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (distancia-manhattan p q)
  (+ (abs (- (car q) (car p)))
     (abs (- (cdr q) (cdr p)))))
(define (distancia-chebyshev p q)
  (max (abs (- (car q) (car p)))
       (abs (- (cdr q) (cdr p)))))

; firma: (par-de numero numero) -> booleano
(define (en-algun-borde? p)
  (or (= (distancia-manhattan origen p) 1)
      (= (distancia-euclidea origen p) 1)
      (= (distancia-chebyshev origen p) 1)))

; firma: (par-de numero numero) -> booleano
(define (dentro-del-rombo? p)
  (< (distancia-manhattan origen p) 1))

; firma: (par-de numero numero) -> booleano
(define (dentro-del-circulo? p)
  (< (distancia-euclidea origen p) 1))

; firma: (par-de numero numero) -> booleano
(define (dentro-del-cuadrado? p)
  (< (distancia-chebyshev origen p) 1))

; firma: (par-de numero numero) -> simbolo
(define (region p)
  (cond ((en-algun-borde? p) 'borde)
        ((dentro-del-rombo? p) 'rombo)
        ((dentro-del-circulo? p) 'circulo)
        ((dentro-del-cuadrado? p) 'cuadrado)
        (else 'afuera)))
;;; pruebas
(probar "(region '(1/2 . 3/5))" (region '(1/2 . 3/5)) 'circulo)
(probar "el origen" (region '(0 . 0)) 'rombo)
(probar "cerca del origen" (region '(1/4 . -1/4)) 'rombo)
(probar "sobre un lado del rombo" (region '(1/2 . 1/2)) 'borde)
(probar "sobre la circunferencia" (region '(3/5 . 4/5)) 'borde)
(probar "sobre un lado del cuadrado" (region '(1 . 1/2)) 'borde)
(probar "en una esquina del cuadrado" (region '(-9/10 . 9/10)) 'cuadrado)
(probar "afuera" (region '(2 . 0)) 'afuera)
(probar "(dentro-del-circulo? '(1/2 . 3/5))" (dentro-del-circulo? '(1/2 . 3/5)) #t)
(probar "(dentro-del-rombo? '(1/2 . 3/5))" (dentro-del-rombo? '(1/2 . 3/5)) #f)
(probar "(dentro-del-cuadrado? '(9/10 . 9/10))" (dentro-del-cuadrado? '(9/10 . 9/10)) #t)
(probar "(en-algun-borde? '(0 . -1))" (en-algun-borde? '(0 . -1)) #t)
