; fuentes: FRC-U4-d, TEC-EX-15+17, HtDP2e-ej-138, COMP210-S03-Lab03, DP-3.2-5, DP-5.2-11
;;; propuesto
; Los montos de una compra: una lista de números positivos.
; total: la suma de los montos.
; cantidad: cuántos montos hay.
; mostrada: una cadena con los montos separados por coma y espacio.
; (total '(1200 350 80)) ; ⇒ 1630
; (cantidad '(1200 350 80)) ; ⇒ 3
; (mostrada '(1200 350 80)) ; ⇒ "1200, 350, 80"

; firma: (lista-de numero) -> numero
(define (total l)
  ...)

; firma: (lista-de a) -> numero
(define (cantidad l)
  ...)

; firma: (lista-de numero) -> cadena
(define (mostrada l)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (total l)
  (if (null? l)
      0
      (+ (car l) (total (cdr l)))))

; firma: (lista-de a) -> numero
(define (cantidad l)
  (if (null? l)
      0
      (+ 1 (cantidad (cdr l)))))

; firma: (lista-de numero) -> cadena
(define (mostrada l)
  (cond ((null? l) "")
        ((null? (cdr l)) (number->string (car l)))
        (else (string-append (number->string (car l))
                             ", "
                             (mostrada (cdr l))))))
;;; pruebas
(probar "total de tres" (total '(1200 350 80)) 1630)
(probar "total de la vacía" (total '()) 0)
(probar "total de uno" (total '(45)) 45)
(probar "cantidad de tres" (cantidad '(1200 350 80)) 3)
(probar "cantidad de la vacía" (cantidad '()) 0)
(probar "mostrada de tres" (mostrada '(1200 350 80)) "1200, 350, 80")
(probar "mostrada de uno, sin coma" (mostrada '(45)) "45")
(probar "mostrada de la vacía" (mostrada '()) "")
(probar "mostrada con una fracción" (mostrada '(1/2 3)) "1/2, 3")
