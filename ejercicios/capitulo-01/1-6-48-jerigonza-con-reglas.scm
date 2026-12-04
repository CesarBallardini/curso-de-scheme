; fuentes: CS2500-S23-Lab2-6
;;; propuesto
; La jerigonza del ejercicio 1-5-31 y vocal? del ejercicio 1-6-11:
(define (en-jerigonza palabra)
  (string-append (substring palabra 1 (string-length palabra))
                 (substring palabra 0 1)
                 "ay"))
(define (vocal? c)
  (case (char-downcase c)
    ((#\a #\e #\i #\o #\u) #t)
    (else #f)))

; en-jerigonza-con-reglas recibe una palabra. Si es la cadena vacía, la
; devuelve igual; si empieza con vocal, le agrega "way" al final; si no,
; la pasa a jerigonza como en 1-5-31.
(define (en-jerigonza-con-reglas palabra)
  ...)
;;; solucion
(define (en-jerigonza palabra)
  (string-append (substring palabra 1 (string-length palabra))
                 (substring palabra 0 1)
                 "ay"))
(define (vocal? c)
  (case (char-downcase c)
    ((#\a #\e #\i #\o #\u) #t)
    (else #f)))

(define (en-jerigonza-con-reglas palabra)
  (cond ((= (string-length palabra) 0) palabra)
        ((vocal? (string-ref palabra 0)) (string-append palabra "way"))
        (else (en-jerigonza palabra))))
;;; pruebas
(probar "arbol" (en-jerigonza-con-reglas "arbol") "arbolway")
(probar "Uva" (en-jerigonza-con-reglas "Uva") "Uvaway")
(probar "mate" (en-jerigonza-con-reglas "mate") "atemay")
(probar "sol" (en-jerigonza-con-reglas "sol") "olsay")
(probar "la cadena vacía" (en-jerigonza-con-reglas "") "")
