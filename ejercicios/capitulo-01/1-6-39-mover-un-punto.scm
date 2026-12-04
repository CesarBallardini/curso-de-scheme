; fuentes: HtDP2e-mp-4.3, PF-1..7
;;; propuesto
; 1. movido recibe un punto (x . y) y una dirección, norte, sur, este u
;    oeste, y devuelve el punto que queda a un paso en esa dirección: el
;    norte suma 1 a la y; el este, 1 a la x. Con otra dirección, el punto
;    no se mueve.
(define (movido punto direccion)
  ...)
; 2. al-noreste devuelve el punto a un paso al norte y uno al este, usando
;    movido.
(define (al-noreste punto)
  ...)
;;; solucion
(define (movido punto direccion)
  (case direccion
    ((norte) (cons (car punto) (+ (cdr punto) 1)))
    ((sur) (cons (car punto) (- (cdr punto) 1)))
    ((este) (cons (+ (car punto) 1) (cdr punto)))
    ((oeste) (cons (- (car punto) 1) (cdr punto)))
    (else punto)))

(define (al-noreste punto)
  (movido (movido punto 'norte) 'este))
;;; pruebas
(probar "al norte" (movido '(2 . 3) 'norte) '(2 . 4))
(probar "al sur" (movido '(2 . 3) 'sur) '(2 . 2))
(probar "al este" (movido '(2 . 3) 'este) '(3 . 3))
(probar "al oeste" (movido '(2 . 3) 'oeste) '(1 . 3))
(probar "otra dirección" (movido '(2 . 3) 'arriba) '(2 . 3))
(probar "al noreste" (al-noreste '(0 . 0)) '(1 . 1))
(probar "al noreste desde (-1 . 5)" (al-noreste '(-1 . 5)) '(0 . 6))
