; fuentes: CS2500-S23-Lab10-3, CS2500-S23-Lab10-5
;;; propuesto
; Un camino es una lista de direcciones: n (norte), s (sur), e (este) y
; o (oeste). Cada dirección es un paso de largo 1.
; girado: el camino con cada dirección girada un cuarto de vuelta en el
; sentido de las agujas del reloj: n pasa a e, e a s, s a o y o a n.
; puntos-visitados: la lista de los puntos (x y) por los que pasa el camino
; que sale de un punto dado, empezando por él. El norte suma 1 a y, y el
; este suma 1 a x.
; (girado '(n n e)) ; ⇒ (e e s)
; (puntos-visitados '(0 0) '(n e)) ; ⇒ ((0 0) (0 1) (1 1))

; firma: (lista-de direccion) -> (lista-de direccion)
(define (girado camino)
  ...)

; firma: punto (lista-de direccion) -> (lista-de punto)
(define (puntos-visitados desde camino)
  ...)
;;; solucion
; firma: direccion -> direccion
(define (direccion-girada d)
  (cond ((eq? d 'n) 'e)
        ((eq? d 'e) 's)
        ((eq? d 's) 'o)
        (else 'n)))

; firma: (lista-de direccion) -> (lista-de direccion)
(define (girado camino)
  (if (null? camino)
      '()
      (cons (direccion-girada (car camino)) (girado (cdr camino)))))

; movido: el punto al que se llega desde p con un paso en la dirección d.
; firma: punto direccion -> punto
(define (movido p d)
  (let ((x (car p))
        (y (car (cdr p))))
    (cond ((eq? d 'n) (list x (+ y 1)))
          ((eq? d 's) (list x (- y 1)))
          ((eq? d 'e) (list (+ x 1) y))
          (else (list (- x 1) y)))))

; El primer punto es el de partida; los demás son los que visita el resto
; del camino, saliendo del punto al que lleva el primer paso.
; firma: punto (lista-de direccion) -> (lista-de punto)
(define (puntos-visitados desde camino)
  (if (null? camino)
      (list desde)
      (cons desde
            (puntos-visitados (movido desde (car camino)) (cdr camino)))))
;;; pruebas
(probar "girado" (girado '(n n e)) '(e e s))
(probar "girado, las cuatro" (girado '(n e s o)) '(e s o n))
(probar "cuatro giros vuelven" (girado (girado (girado (girado '(n s o))))) '(n s o))
(probar "girado, sin pasos" (girado '()) '())
(probar "visitados" (puntos-visitados '(0 0) '(n e)) '((0 0) (0 1) (1 1)))
(probar "visitados, ida y vuelta" (puntos-visitados '(2 3) '(o s e n)) '((2 3) (1 3) (1 2) (2 2) (2 3)))
(probar "visitados, sin pasos" (puntos-visitados '(5 5) '()) '((5 5)))
