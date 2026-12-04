; fuentes: UCO-P3-E2
;;; propuesto
; cifra-en-posicion de un natural n y una posición p, contada desde la
; derecha: la posición 1 es la de las unidades. Si el número no tiene esa
; posición, o p no es positiva, devuelve -1.
; (cifra-en-posicion 4721 2) ; ⇒ 2
(define (cifra-en-posicion n p)
  ...)
;;; solucion
(define (cifra-en-posicion n p)
  (cond ((< p 1) -1)
        ((= p 1) (remainder n 10))
        ((< n 10) -1)
        (else (cifra-en-posicion (quotient n 10) (- p 1)))))
;;; pruebas
(probar "(cifra-en-posicion 4721 1)" (cifra-en-posicion 4721 1) 1)
(probar "(cifra-en-posicion 4721 2)" (cifra-en-posicion 4721 2) 2)
(probar "(cifra-en-posicion 4721 4)" (cifra-en-posicion 4721 4) 4)
(probar "(cifra-en-posicion 4721 5)" (cifra-en-posicion 4721 5) -1)
(probar "(cifra-en-posicion 4721 0)" (cifra-en-posicion 4721 0) -1)
(probar "(cifra-en-posicion 0 1)" (cifra-en-posicion 0 1) 0)
(probar "(cifra-en-posicion 7 2)" (cifra-en-posicion 7 2) -1)
