; fuentes: HtDP2e-ej-47
;;; propuesto
; Un medidor de felicidad marca un nivel entre 0 y 100.
; 1. acotado recibe un número y lo lleva al intervalo [0, 100]: si es
;    menor que 0 devuelve 0; si es mayor que 100, 100; si no, el número.
(define (acotado nivel)
  ...)
; 2. tras-un-segundo: con cada segundo que pasa, el nivel baja 0.5, sin
;    bajar de 0.
(define (tras-un-segundo nivel)
  ...)
; 3. tras-una-tecla: la tecla arriba sube el nivel 10; la tecla abajo lo
;    baja 5; cualquier otra tecla lo deja igual. Siempre queda en [0, 100].
;    Las teclas son símbolos.
(define (tras-una-tecla nivel tecla)
  ...)
;;; solucion
(define (acotado nivel)
  (cond ((< nivel 0) 0)
        ((> nivel 100) 100)
        (else nivel)))

(define (tras-un-segundo nivel)
  (acotado (- nivel 0.5)))

(define (tras-una-tecla nivel tecla)
  (case tecla
    ((arriba) (acotado (+ nivel 10)))
    ((abajo) (acotado (- nivel 5)))
    (else nivel)))
;;; pruebas
(probar "acotado: -3" (acotado -3) 0)
(probar "acotado: 140" (acotado 140) 100)
(probar "acotado: 42" (acotado 42) 42)
(probar-aprox "un segundo desde 50" (tras-un-segundo 50) 49.5 1e-9)
(probar-aprox "un segundo desde 0.2" (tras-un-segundo 0.2) 0 1e-9)
(probar "arriba desde 50" (tras-una-tecla 50 'arriba) 60)
(probar "arriba desde 95" (tras-una-tecla 95 'arriba) 100)
(probar "abajo desde 50" (tras-una-tecla 50 'abajo) 45)
(probar "abajo desde 3" (tras-una-tecla 3 'abajo) 0)
(probar "otra tecla" (tras-una-tecla 50 'espacio) 50)
