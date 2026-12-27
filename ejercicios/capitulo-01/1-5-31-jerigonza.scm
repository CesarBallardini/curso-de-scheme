; fuentes: CS2500-S23-Lab2-3
;;; propuesto
; Una jerigonza al modo del pig latin inglés: la primera letra de la
; palabra pasa al final, y después se agrega "ay". La palabra tiene al
; menos una letra.
; (en-jerigonza "gato") vale "atogay".
(define (en-jerigonza palabra)
  ...)
;;; solucion
(define (en-jerigonza palabra)
  (string-append (substring palabra 1 (string-length palabra))
                 (substring palabra 0 1)
                 "ay"))
;;; alternativa con-string-ref
(define (en-jerigonza palabra)
  (string-append (substring palabra 1 (string-length palabra))
                 (string (string-ref palabra 0))
                 "ay"))
;;; pruebas
(probar "gato" (en-jerigonza "gato") "atogay")
(probar "mate" (en-jerigonza "mate") "atemay")
(probar "una letra" (en-jerigonza "a") "aay")
(probar "dos letras" (en-jerigonza "no") "onay")
(probar "rio" (en-jerigonza "rio") "ioray")
