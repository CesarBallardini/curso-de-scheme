; fuentes: CS2500-S23-Lab5-13, CS2500-S23-Lab5-14, CS2500-S23-Lab5-15, CS2500-S23-HW5-1c, CS2500-S23-HW5-1e
;;; propuesto
; Una pelota que se mueve es una lista (x y vx vy color): su posición, su
; velocidad (cuánto cambian x e y en cada paso) y su color. La pantalla
; es un cuadrado de 300 por 300, con y creciendo hacia abajo.
; movidas: cada pelota después de un paso: x más vx, y más vy.
; con-gravedad: cada pelota con 1 sumado a su vy.
; coordenadas-x: la x de cada pelota.
; las-de-adentro: las pelotas cuya posición está en la pantalla, bordes
; incluidos.
; las-de-color: las pelotas de un color dado.
; (movidas (list (pelota 10 20 3 -1 'roja))) ; ⇒ ((13 19 3 -1 roja))

; firma: numero numero numero numero simbolo -> pelota
(define (pelota x y vx vy color)
  (list x y vx vy color))

(define (pelota-x p) (car p))
(define (pelota-y p) (car (cdr p)))
(define (pelota-vx p) (car (cdr (cdr p))))
(define (pelota-vy p) (car (cdr (cdr (cdr p)))))
(define (pelota-color p) (car (cdr (cdr (cdr (cdr p))))))

(define lado-de-la-pantalla 300)

; firma: (lista-de pelota) -> (lista-de pelota)
(define (movidas l)
  ...)

; firma: (lista-de pelota) -> (lista-de pelota)
(define (con-gravedad l)
  ...)

; firma: (lista-de pelota) -> (lista-de numero)
(define (coordenadas-x l)
  ...)

; firma: (lista-de pelota) -> (lista-de pelota)
(define (las-de-adentro l)
  ...)

; firma: simbolo (lista-de pelota) -> (lista-de pelota)
(define (las-de-color c l)
  ...)
;;; solucion
; firma: numero numero numero numero simbolo -> pelota
(define (pelota x y vx vy color)
  (list x y vx vy color))

(define (pelota-x p) (car p))
(define (pelota-y p) (car (cdr p)))
(define (pelota-vx p) (car (cdr (cdr p))))
(define (pelota-vy p) (car (cdr (cdr (cdr p)))))
(define (pelota-color p) (car (cdr (cdr (cdr (cdr p))))))

(define lado-de-la-pantalla 300)

; movida: una pelota después de un paso.
; firma: pelota -> pelota
(define (movida p)
  (pelota (+ (pelota-x p) (pelota-vx p))
          (+ (pelota-y p) (pelota-vy p))
          (pelota-vx p)
          (pelota-vy p)
          (pelota-color p)))

; firma: (lista-de pelota) -> (lista-de pelota)
(define (movidas l)
  (if (null? l)
      '()
      (cons (movida (car l)) (movidas (cdr l)))))

; firma: pelota -> pelota
(define (acelerada p)
  (pelota (pelota-x p) (pelota-y p) (pelota-vx p) (+ (pelota-vy p) 1) (pelota-color p)))

; firma: (lista-de pelota) -> (lista-de pelota)
(define (con-gravedad l)
  (if (null? l)
      '()
      (cons (acelerada (car l)) (con-gravedad (cdr l)))))

; firma: (lista-de pelota) -> (lista-de numero)
(define (coordenadas-x l)
  (if (null? l)
      '()
      (cons (pelota-x (car l)) (coordenadas-x (cdr l)))))

; firma: pelota -> booleano
(define (adentro? p)
  (and (<= 0 (pelota-x p) lado-de-la-pantalla)
       (<= 0 (pelota-y p) lado-de-la-pantalla)))

; firma: (lista-de pelota) -> (lista-de pelota)
(define (las-de-adentro l)
  (cond ((null? l) '())
        ((adentro? (car l)) (cons (car l) (las-de-adentro (cdr l))))
        (else (las-de-adentro (cdr l)))))

; firma: simbolo (lista-de pelota) -> (lista-de pelota)
(define (las-de-color c l)
  (cond ((null? l) '())
        ((eq? (pelota-color (car l)) c) (cons (car l) (las-de-color c (cdr l))))
        (else (las-de-color c (cdr l)))))
;;; pruebas
(define roja (pelota 10 20 3 -1 'roja))
(define azul (pelota 299 150 5 0 'azul))
(define verde (pelota 100 0 0 -2 'verde))
(probar "movidas" (movidas (list roja azul)) '((13 19 3 -1 roja) (304 150 5 0 azul)))
(probar "movidas de ninguna" (movidas '()) '())
(probar "con gravedad" (con-gravedad (list roja verde)) '((10 20 3 0 roja) (100 0 0 -1 verde)))
(probar "coordenadas x" (coordenadas-x (list roja azul verde)) '(10 299 100))
(probar "adentro" (las-de-adentro (list roja azul verde)) (list roja azul verde))
(probar "una salió" (las-de-adentro (movidas (list roja azul verde))) (list (pelota 13 19 3 -1 'roja)))
(probar "de color" (las-de-color 'azul (list roja azul verde)) (list azul))
(probar "de ningún color" (las-de-color 'negra (list roja azul)) '())
