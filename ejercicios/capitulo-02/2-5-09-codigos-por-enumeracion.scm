; fuentes: UCO-P2-E3
;;; propuesto
; Cada provincia argentina tiene una letra como código (la de las patentes
; viejas y la de la norma ISO 3166-2:AR). codigo-del-noa recibe una
; provincia del noroeste, como símbolo, y devuelve su letra, con case:
;   jujuy Y, salta A, tucuman T, catamarca K, santiago-del-estero G,
;   la-rioja F.
; Para una provincia de otra región, devuelve #f.
; (codigo-del-noa 'salta) ; ⇒ #\A

; firma: simbolo -> caracter
(define (codigo-del-noa provincia)
  ...)
;;; solucion
; firma: simbolo -> caracter
(define (codigo-del-noa provincia)
  (case provincia
    ((jujuy) #\Y)
    ((salta) #\A)
    ((tucuman) #\T)
    ((catamarca) #\K)
    ((santiago-del-estero) #\G)
    ((la-rioja) #\F)
    (else #f)))
;;; alternativa con-cond
; firma: simbolo -> caracter
(define (codigo-del-noa provincia)
  (cond ((eq? provincia 'jujuy) #\Y)
        ((eq? provincia 'salta) #\A)
        ((eq? provincia 'tucuman) #\T)
        ((eq? provincia 'catamarca) #\K)
        ((eq? provincia 'santiago-del-estero) #\G)
        ((eq? provincia 'la-rioja) #\F)
        (else #f)))
;;; pruebas
(probar "(codigo-del-noa 'salta)" (codigo-del-noa 'salta) #\A)
(probar "jujuy" (codigo-del-noa 'jujuy) #\Y)
(probar "tucuman" (codigo-del-noa 'tucuman) #\T)
(probar "catamarca" (codigo-del-noa 'catamarca) #\K)
(probar "santiago-del-estero" (codigo-del-noa 'santiago-del-estero) #\G)
(probar "la-rioja" (codigo-del-noa 'la-rioja) #\F)
(probar "otra región" (codigo-del-noa 'santa-fe) #f)
