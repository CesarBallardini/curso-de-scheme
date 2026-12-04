; fuentes: FRBA-G1-E11
;;; propuesto
; Un vivero vende pinos. Un pino pesa 4 kg por cada centímetro de altura
; hasta los 250 cm, y 3 kg por cada centímetro que pase de 250.
; Una fábrica de muebles compra pinos que pesen entre 500 y 1200 kg, los
; dos incluidos.
; peso-del-pino: el peso, en kg, de un pino de la altura dada, en cm.
; sirve?: responde si un peso le sirve a la fábrica.
; pino-que-sirve?: responde si un pino de la altura dada le sirve.
; (peso-del-pino 300) ; ⇒ 1150

; firma: numero -> numero
(define (peso-del-pino altura)
  ...)

; firma: numero -> booleano
(define (sirve? peso)
  ...)

; firma: numero -> booleano
(define (pino-que-sirve? altura)
  ...)
;;; solucion
; firma: numero -> numero
(define (peso-del-pino altura)
  (if (<= altura 250)
      (* 4 altura)
      (+ (* 4 250) (* 3 (- altura 250)))))

; firma: numero -> booleano
(define (sirve? peso)
  (<= 500 peso 1200))

; firma: numero -> booleano
(define (pino-que-sirve? altura)
  (sirve? (peso-del-pino altura)))
;;; alternativa con-min-y-max
; firma: numero -> numero
(define (peso-del-pino altura)
  (+ (* 4 (min altura 250))
     (* 3 (max 0 (- altura 250)))))

; firma: numero -> booleano
(define (sirve? peso)
  (<= 500 peso 1200))

; firma: numero -> booleano
(define (pino-que-sirve? altura)
  (sirve? (peso-del-pino altura)))
;;; pruebas
(probar "(peso-del-pino 100)" (peso-del-pino 100) 400)
(probar "(peso-del-pino 250), el borde" (peso-del-pino 250) 1000)
(probar "(peso-del-pino 300)" (peso-del-pino 300) 1150)
(probar "(peso-del-pino 400)" (peso-del-pino 400) 1450)
(probar "(sirve? 800)" (sirve? 800) #t)
(probar "los bordes sirven" (list (sirve? 500) (sirve? 1200)) '(#t #t))
(probar "(sirve? 1300)" (sirve? 1300) #f)
(probar "(sirve? 400)" (sirve? 400) #f)
(probar "(pino-que-sirve? 125)" (pino-que-sirve? 125) #t)
(probar "(pino-que-sirve? 100)" (pino-que-sirve? 100) #f)
(probar "(pino-que-sirve? 300)" (pino-que-sirve? 300) #t)
(probar "(pino-que-sirve? 350)" (pino-que-sirve? 350) #f)
