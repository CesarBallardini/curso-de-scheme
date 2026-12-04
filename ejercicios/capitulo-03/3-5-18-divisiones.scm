; fuentes: CS2500-S23-HW6-4
;;; propuesto
; cocientes: n dividido por cada elemento de l; donde el elemento es 0, el
; símbolo division-por-cero en lugar del cociente.
; (cocientes 12 '(3 0 5)) ; ⇒ (4 division-por-cero 12/5)

; firma: numero (lista-de numero) -> (lista-de (numero o simbolo))
(define (cocientes n l)
  ...)
;;; solucion
; firma: numero numero -> numero o simbolo
(define (cociente n d)
  (if (= d 0)
      'division-por-cero
      (/ n d)))

; firma: numero (lista-de numero) -> (lista-de (numero o simbolo))
(define (cocientes n l)
  (if (null? l)
      '()
      (cons (cociente n (car l))
            (cocientes n (cdr l)))))
;;; pruebas
(probar "con un cero" (cocientes 12 '(3 0 5)) '(4 division-por-cero 12/5))
(probar "sin ceros" (cocientes 1 '(2 4)) '(1/2 1/4))
(probar "solo ceros" (cocientes 5 '(0 0)) '(division-por-cero division-por-cero))
(probar "la vacía" (cocientes 5 '()) '())
(probar "cero dividido" (cocientes 0 '(7 0)) '(0 division-por-cero))
