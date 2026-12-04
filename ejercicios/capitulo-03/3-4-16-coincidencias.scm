; fuentes: CS017-F17-HW4-5
;;; propuesto
; coincidencias-iniciales: cuántas posiciones coinciden en a y b desde el
; principio, hasta el primer desacuerdo o hasta que una de las dos listas
; se termina.
; (coincidencias-iniciales '(do re mi fa) '(do re sol fa)) ; ⇒ 2

; firma: (lista-de a) (lista-de a) -> numero
(define (coincidencias-iniciales a b)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> numero
(define (coincidencias-iniciales a b)
  (cond ((or (null? a) (null? b)) 0)
        ((equal? (car a) (car b))
         (+ 1 (coincidencias-iniciales (cdr a) (cdr b))))
        (else 0)))
;;; pruebas
(probar "hasta el desacuerdo" (coincidencias-iniciales '(do re mi fa) '(do re sol fa)) 2)
(probar "después del desacuerdo no cuenta" (coincidencias-iniciales '(1 9 3) '(1 2 3)) 1)
(probar "desde el primero" (coincidencias-iniciales '(a b) '(z b)) 0)
(probar "iguales" (coincidencias-iniciales '(a b c) '(a b c)) 3)
(probar "una más corta" (coincidencias-iniciales '(a b) '(a b c d)) 2)
(probar "una vacía" (coincidencias-iniciales '() '(a)) 0)
(probar "con cadenas" (coincidencias-iniciales '("x" "y") '("x" "z")) 1)
