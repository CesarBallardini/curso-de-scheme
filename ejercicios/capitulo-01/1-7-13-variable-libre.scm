; fuentes: CS3-sp92-mt2-P3a, CS3-sp92-mt2-P3b
;;; propuesto
; Un registro de lluvia es un par (mes . milímetros): '(mayo . 10).
;
; Parte C. Escribir relevante? con un segundo parámetro, meses, y
; lluvia-si-relevante, que se lo pasa: devuelve los milímetros del
; registro si su mes está en la lista meses, y 0 si no.
(define (relevante? registro meses)
  ...)
(define (lluvia-si-relevante registro meses)
  ...)
;;; solucion
(define (relevante? registro meses)
  (memq (car registro) meses))

(define (lluvia-si-relevante registro meses)
  (if (relevante? registro meses)
      (cdr registro)
      0))
;;; pruebas
(probar "C: mayo está entre los meses" (lluvia-si-relevante '(mayo . 10) '(mayo junio)) 10)
(probar "C: junio está entre los meses" (lluvia-si-relevante '(junio . 14) '(mayo junio)) 14)
(probar "C: enero no está" (lluvia-si-relevante '(enero . 60) '(mayo junio)) 0)
(probar "C: ninguna lista de meses" (lluvia-si-relevante '(marzo . 36) '()) 0)
(probar "C: relevante? cuando el mes no está" (relevante? '(abril . 24) '(enero)) #f)
(probar "C: relevante? cuando el mes está" (if (relevante? '(abril . 24) '(marzo abril)) #t #f) #t)
;;; predecir
; Parte A. Una sesión nueva, con un auxiliar que usa una variable meses
; que no es suya.
(define (relevante? registro)
  (memq (car registro) meses))
(define (lluvia-si-relevante registro meses)
  (if (relevante? registro) (cdr registro) 0))
(lluvia-si-relevante '(mayo . 10) '(mayo junio)) ; ⇒ error
;;; predecir
; Parte B. La misma sesión, con una definición global de meses agregada
; antes de la última línea.
(define meses '(enero))
(lluvia-si-relevante '(mayo . 10) '(mayo junio)) ; ⇒ 0
