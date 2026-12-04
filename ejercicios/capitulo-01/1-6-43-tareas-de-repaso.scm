; fuentes: CS017-F07-HW1
;;; propuesto
; 1. La condición «x está entre 1 y 10, o es 100», escrita en prefija.
;    aceptado? recibe x y la evalúa.
(define (aceptado? x)
  ...)

; 2. Un envío cuesta $3000 hasta 1 kg; $5000 si pesa más de 1 kg y hasta
;    5 kg; y si pesa más de 5 kg, $5000 más $1000 por cada kilo que pasa
;    de 5. costo-de-envio recibe el peso en kilos.
(define (costo-de-envio peso)
  ...)
;;; solucion
(define (aceptado? x)
  (or (and (>= x 1) (<= x 10))
      (= x 100)))

(define (costo-de-envio peso)
  (cond ((<= peso 1) 3000)
        ((<= peso 5) 5000)
        (else (+ 5000 (* 1000 (- peso 5))))))
;;; pruebas
(probar "1 está entre 1 y 10" (aceptado? 1) #t)
(probar "10 está entre 1 y 10" (aceptado? 10) #t)
(probar "100 se acepta" (aceptado? 100) #t)
(probar "11 no se acepta" (aceptado? 11) #f)
(probar "0 no se acepta" (aceptado? 0) #f)
(probar "envío de 1/2 kg" (= (costo-de-envio 1/2) 3000) #t)
(probar "envío de 1 kg" (= (costo-de-envio 1) 3000) #t)
(probar "envío de 3 kg" (= (costo-de-envio 3) 5000) #t)
(probar "envío de 5 kg" (= (costo-de-envio 5) 5000) #t)
(probar "envío de 8 kg" (= (costo-de-envio 8) 8000) #t)
(probar "envío de 6.5 kg" (= (costo-de-envio 6.5) 6500) #t)
