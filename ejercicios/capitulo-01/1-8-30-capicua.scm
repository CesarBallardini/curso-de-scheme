; fuentes: UCO-P3-E3, FRBA08-G3-1.19
;;; propuesto
; capicua? responde si un natural se lee igual de izquierda a derecha que de
; derecha a izquierda. Sin cadenas: con quotient y remainder.
; (capicua? 12321) ; ⇒ #t
; Sugerencia: invertido arma el número con las cifras al revés.
(define (invertido n)
  ...)
(define (capicua? n)
  ...)
;;; solucion
(define (invertido n)
  (let tomar ((resto n) (al-reves 0))
    (if (= resto 0)
        al-reves
        (tomar (quotient resto 10) (+ (* al-reves 10) (remainder resto 10))))))
(define (capicua? n)
  (= n (invertido n)))
;;; pruebas
(probar "(invertido 1234)" (invertido 1234) 4321)
(probar "(invertido 1200)" (invertido 1200) 21)
(probar "(capicua? 12321)" (capicua? 12321) #t)
(probar "(capicua? 1221)" (capicua? 1221) #t)
(probar "(capicua? 12345)" (capicua? 12345) #f)
(probar "(capicua? 7)" (capicua? 7) #t)
(probar "(capicua? 0)" (capicua? 0) #t)
(probar "(capicua? 120)" (capicua? 120) #f)
