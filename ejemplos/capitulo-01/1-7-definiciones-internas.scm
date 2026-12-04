; fuentes: TSPL-3.5-ej1, C211-24-Lec17, FRBA-M6
; Un define al principio de un cuerpo liga un nombre solo en ese cuerpo.
(define (promedio-de-tres a b c)
  (define suma (+ a b c))
  (/ suma 3))
(promedio-de-tres 7 8 9)                      ; ⇒ 8
(promedio-de-tres 7 8 10)                     ; ⇒ 25/3

; Un procedimiento interno ve los parámetros del que lo contiene.
(define (precios-con-iva precio-1 precio-2 tasa)
  (define (con-iva p) (+ p (* p tasa)))
  (list (con-iva precio-1) (con-iva precio-2)))
(precios-con-iva 100 200 21/100)              ; ⇒ (121 242)

; Un define interno hace sombra a uno global, solo en su cuerpo.
(define (escalado n) (* n 10))
(let ((k 3))
  (define (escalado n) (* n k))
  (escalado 4))                               ; ⇒ 12
(escalado 4)                                  ; ⇒ 40

; Afuera del cuerpo, el nombre interno no existe.
suma                                          ; ⇒ error
