; fuentes: MK-GP-1..14
;;; propuesto
; 1. vocal-cerrada? recibe un carácter en minúscula y responde si es una
;    de las vocales cerradas, i o u. Usar case.
(define (vocal-cerrada? c)
  ...)

; 2. En el juego del «setenta», cada carta de la baraja española vale
;    puntos según su número: el 7 vale 21; el 6, 18; el 1, 16; el 5, 15;
;    el 4, 14; el 3, 13; el 2, 12; y las figuras (10, 11 y 12), 10.
;    puntos-setenta recibe el número de la carta y devuelve sus puntos.
;    Usar case.
(define (puntos-setenta numero)
  ...)
;;; solucion
(define (vocal-cerrada? c)
  (case c
    ((#\i #\u) #t)
    (else #f)))

(define (puntos-setenta numero)
  (case numero
    ((7) 21)
    ((6) 18)
    ((1) 16)
    ((5) 15)
    ((4) 14)
    ((3) 13)
    ((2) 12)
    ((10 11 12) 10)
    (else 0)))
;;; pruebas
(probar "i es cerrada" (vocal-cerrada? #\i) #t)
(probar "u es cerrada" (vocal-cerrada? #\u) #t)
(probar "a no es cerrada" (vocal-cerrada? #\a) #f)
(probar "e no es cerrada" (vocal-cerrada? #\e) #f)
(probar "el 7" (puntos-setenta 7) 21)
(probar "el 6" (puntos-setenta 6) 18)
(probar "el 1" (puntos-setenta 1) 16)
(probar "el 5" (puntos-setenta 5) 15)
(probar "el 4" (puntos-setenta 4) 14)
(probar "el 3" (puntos-setenta 3) 13)
(probar "el 2" (puntos-setenta 2) 12)
(probar "el 10" (puntos-setenta 10) 10)
(probar "el 11" (puntos-setenta 11) 10)
(probar "el 12" (puntos-setenta 12) 10)
