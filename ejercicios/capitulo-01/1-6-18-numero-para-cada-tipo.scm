; fuentes: HtDP2e-ej-9
;;; propuesto
; medida recibe un valor de cualquier tipo y devuelve un número no
; negativo: el largo, si es una cadena; el valor absoluto, si es un
; número; 1 o 0, si es el booleano #t o #f; y 0 para cualquier otro valor.
(define (medida x)
  ...)
;;; solucion
(define (medida x)
  (cond ((string? x) (string-length x))
        ((number? x) (abs x))
        ((boolean? x) (if x 1 0))
        (else 0)))
;;; pruebas
(probar "una cadena" (medida "hola") 4)
(probar "la cadena vacía" (medida "") 0)
(probar "un número negativo" (medida -7/2) 7/2)
(probar "un número positivo" (medida 12) 12)
(probar "verdadero" (medida #t) 1)
(probar "falso" (medida #f) 0)
(probar "un símbolo" (medida 'hola) 0)
(probar "una lista" (medida '(1 2 3)) 0)
