; fuentes: HtDP2e-ej-18, HtDP2e-ej-2
;;; propuesto
; 1. Una expresión: las cadenas primera y segunda, unidas por un guion
;    bajo.
(define primera "mate")
(define segunda "cocido")
(define unidas ...)
; 2. Lo mismo, como procedimiento: unidas-por-guion recibe dos cadenas.
(define (unidas-por-guion a b)
  ...)
;;; solucion
(define primera "mate")
(define segunda "cocido")
(define unidas (string-append primera "_" segunda))
(define (unidas-por-guion a b)
  (string-append a "_" b))
;;; pruebas
(probar "1: las cadenas del bloque" unidas (string-append primera "_" segunda))
(probar "2: mate y cocido" (unidas-por-guion "mate" "cocido") "mate_cocido")
(probar "2: santa y fe" (unidas-por-guion "santa" "fe") "santa_fe")
(probar "2: la primera vacía" (unidas-por-guion "" "x") "_x")
(probar "2: las dos vacías" (unidas-por-guion "" "") "_")
