; fuentes: HtDP2e-ej-19, HtDP2e-ej-3
;;; propuesto
; 1. Una expresión: la cadena palabra con un guion bajo en la posición i
;    (las posiciones se cuentan desde 0).
(define palabra "rosario")
(define i 4)
(define con-guion ...)
; 2. Lo mismo, como procedimiento: con-guion-en recibe la cadena y la
;    posición.
(define (con-guion-en s i)
  ...)
;;; solucion
(define palabra "rosario")
(define i 4)
(define con-guion
  (string-append (substring palabra 0 i)
                 "_"
                 (substring palabra i (string-length palabra))))
(define (con-guion-en s i)
  (string-append (substring s 0 i)
                 "_"
                 (substring s i (string-length s))))
;;; pruebas
(probar "1: la palabra y la posición del bloque" con-guion (string-append (substring palabra 0 i) "_" (substring palabra i (string-length palabra))))
(probar "2: rosario, posición 4" (con-guion-en "rosario" 4) "rosa_rio")
(probar "2: al principio" (con-guion-en "rosario" 0) "_rosario")
(probar "2: al final" (con-guion-en "rosario" 7) "rosario_")
(probar "2: la cadena vacía, posición 0" (con-guion-en "" 0) "_")
(probar-error "2: una posición fuera de la cadena" (con-guion-en "sol" 4))
