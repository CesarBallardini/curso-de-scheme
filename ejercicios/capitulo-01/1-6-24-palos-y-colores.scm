; fuentes: C211-24-lab3
;;; propuesto
; 1. En la baraja francesa, corazones y diamantes son rojos, y picas y
;    tréboles son negros. color-del-palo recibe el palo (un símbolo) y
;    devuelve rojo o negro.
(define (color-del-palo palo)
  ...)

; 2. En el bridge, los palos se ordenan de menor a mayor: treboles,
;    diamantes, corazones y picas. rango-del-palo devuelve 1, 2, 3 o 4.
(define (rango-del-palo palo)
  ...)

; 3. Los colores del arco iris son, en orden, rojo, naranja, amarillo,
;    verde, azul, anil y violeta. color-siguiente devuelve el que sigue;
;    después de violeta vuelve rojo.
(define (color-siguiente color)
  ...)
;;; solucion
(define (color-del-palo palo)
  (case palo
    ((corazones diamantes) 'rojo)
    ((picas treboles) 'negro)
    (else 'desconocido)))

(define (rango-del-palo palo)
  (case palo
    ((treboles) 1)
    ((diamantes) 2)
    ((corazones) 3)
    ((picas) 4)
    (else 0)))

(define (color-siguiente color)
  (case color
    ((rojo) 'naranja)
    ((naranja) 'amarillo)
    ((amarillo) 'verde)
    ((verde) 'azul)
    ((azul) 'anil)
    ((anil) 'violeta)
    ((violeta) 'rojo)
    (else 'desconocido)))
;;; pruebas
(probar "corazones" (color-del-palo 'corazones) 'rojo)
(probar "diamantes" (color-del-palo 'diamantes) 'rojo)
(probar "picas" (color-del-palo 'picas) 'negro)
(probar "treboles" (color-del-palo 'treboles) 'negro)
(probar "rango de treboles" (rango-del-palo 'treboles) 1)
(probar "rango de diamantes" (rango-del-palo 'diamantes) 2)
(probar "rango de corazones" (rango-del-palo 'corazones) 3)
(probar "rango de picas" (rango-del-palo 'picas) 4)
(probar "después de rojo" (color-siguiente 'rojo) 'naranja)
(probar "después de naranja" (color-siguiente 'naranja) 'amarillo)
(probar "después de amarillo" (color-siguiente 'amarillo) 'verde)
(probar "después de verde" (color-siguiente 'verde) 'azul)
(probar "después de azul" (color-siguiente 'azul) 'anil)
(probar "después de anil" (color-siguiente 'anil) 'violeta)
(probar "después de violeta" (color-siguiente 'violeta) 'rojo)
