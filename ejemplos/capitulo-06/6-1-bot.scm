; fuentes: TLS-looking, TFP-ej-mcd
; Una búsqueda que sigue la lista como un mapa. Las llamadas que no
; terminan no están en este archivo: la sección las muestra en un bloque
; que se corta con Detener.

; k-esimo, de la sección 1.8: el elemento de la posición k, desde 1.
(define (k-esimo l k)
  (if (= k 1)
      (car l)
      (k-esimo (cdr l) (- k 1))))

; Se empieza por el primer elemento. Un número dice en qué posición
; seguir; cualquier otro dato es el final del camino, y se compara con
; el buscado.
(define (buscado? a l)
  (sigue-buscando a (k-esimo l 1) l))

(define (sigue-buscando a x l)
  (if (number? x)
      (sigue-buscando a (k-esimo l x) l)
      (eq? x a)))

; Posiciones 1, 6, 7, 3 y 4: el camino termina en oro.
(define mapa '(6 2 4 oro 5 7 3))
(buscado? 'oro mapa)                        ; ⇒ #t
(buscado? 'plata mapa)                      ; ⇒ #f
(buscado? 'oro '(3 cobre oro))              ; ⇒ #t
(buscado? 'oro '(2 cobre oro))              ; ⇒ #f

; Una posición que no existe: la lista se acaba y k-esimo pide el car de
; la lista vacía. Es un error, no un cálculo sin fin.
(buscado? 'oro '(9 oro))                    ; ⇒ error

; La recursión de mcd tampoco es sobre una parte de su argumento, pero
; termina: el segundo argumento baja en cada llamada y no puede bajar
; para siempre.
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))
(mcd 84 36)                                 ; ⇒ 12
(mcd 36 84)                                 ; ⇒ 12
(mcd 17 5)                                  ; ⇒ 1
