; fuentes: HtDP2e-ej-20, HtDP2e-ej-4
;;; propuesto
; 1. Una expresión: la cadena palabra sin el carácter de la posición i
;    (las posiciones se cuentan desde 0).
(define palabra "carta")
(define i 1)
(define sin-uno ...)
; 2. Lo mismo, como procedimiento: sin-caracter recibe la cadena y la
;    posición.
(define (sin-caracter s i)
  ...)
;;; solucion
(define palabra "carta")
(define i 1)
(define sin-uno
  (string-append (substring palabra 0 i)
                 (substring palabra (+ i 1) (string-length palabra))))
(define (sin-caracter s i)
  (string-append (substring s 0 i)
                 (substring s (+ i 1) (string-length s))))
;;; pruebas
(probar "1: la palabra y la posición del bloque" sin-uno (string-append (substring palabra 0 i) (substring palabra (+ i 1) (string-length palabra))))
(probar "2: carta, posición 1" (sin-caracter "carta" 1) "crta")
(probar "2: el primero" (sin-caracter "carta" 0) "arta")
(probar "2: el último" (sin-caracter "carta" 4) "cart")
(probar "2: el único carácter" (sin-caracter "a" 0) "")
(probar-error "2: la cadena vacía no tiene posición 0" (sin-caracter "" 0))
(probar-error "2: la posición 5 de \"carta\" no existe" (sin-caracter "carta" 5))
