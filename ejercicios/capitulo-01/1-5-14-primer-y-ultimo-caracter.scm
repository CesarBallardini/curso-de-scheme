; fuentes: HtDP2e-ej-13, HtDP2e-ej-14
;;; propuesto
; Las dos reciben una cadena no vacía.
; 1. primer-caracter: su primer carácter.
(define (primer-caracter s)
  ...)
; 2. ultimo-caracter: su último carácter.
(define (ultimo-caracter s)
  ...)
;;; solucion
(define (primer-caracter s)
  (string-ref s 0))
(define (ultimo-caracter s)
  (string-ref s (- (string-length s) 1)))
;;; alternativa con-listas
(define (primer-caracter s)
  (car (string->list s)))
(define (ultimo-caracter s)
  (list-ref (string->list s) (- (string-length s) 1)))
;;; pruebas
(probar "primero de \"mate\"" (primer-caracter "mate") #\m)
(probar "último de \"mate\"" (ultimo-caracter "mate") #\e)
(probar "primero de \"a\"" (primer-caracter "a") #\a)
(probar "último de \"a\"" (ultimo-caracter "a") #\a)
(probar "último de \"Paraná\"" (ultimo-caracter "Paraná") #\á)
(probar "primero de \" hola\" es un espacio" (primer-caracter " hola") #\space)
