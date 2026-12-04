; fuentes: CS2500-S23-HW2-1
;;; propuesto
; repetida? recibe una cadena y responde si está formada por una mitad
; repetida dos veces, como "tictic" o "abab".
(define (repetida? cadena)
  ...)
;;; solucion
(define (repetida? cadena)
  (and (even? (string-length cadena))
       (string=? (substring cadena 0 (quotient (string-length cadena) 2))
                 (substring cadena (quotient (string-length cadena) 2)
                            (string-length cadena)))))
;;; pruebas
(probar "tictic" (repetida? "tictic") #t)
(probar "abab" (repetida? "abab") #t)
(probar "aa" (repetida? "aa") #t)
(probar "abba" (repetida? "abba") #f)
(probar "abcab" (repetida? "abcab") #f)
(probar "a" (repetida? "a") #f)
(probar "la cadena vacía" (repetida? "") #t)
