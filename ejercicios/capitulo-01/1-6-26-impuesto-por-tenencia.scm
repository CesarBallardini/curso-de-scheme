; fuentes: CS2500-F14-Ex1-1
;;; propuesto
; Una ganancia por vender acciones paga el 30 % si se tuvieron menos de
; 365 días, y el 15 % si se tuvieron 365 días o más. Una ganancia de 0 o
; negativa (una pérdida) no paga. impuesto-a-la-ganancia recibe la
; ganancia y los días de tenencia.
(define (impuesto-a-la-ganancia ganancia dias)
  ...)
;;; solucion
(define (impuesto-a-la-ganancia ganancia dias)
  (cond ((<= ganancia 0) 0)
        ((< dias 365) (* 30/100 ganancia))
        (else (* 15/100 ganancia))))
;;; pruebas
(probar "1000 en 100 días" (= (impuesto-a-la-ganancia 1000 100) 300) #t)
(probar "1000 en 364 días" (= (impuesto-a-la-ganancia 1000 364) 300) #t)
(probar "1000 en 365 días" (= (impuesto-a-la-ganancia 1000 365) 150) #t)
(probar "2000 en 800 días" (= (impuesto-a-la-ganancia 2000 800) 300) #t)
(probar "una pérdida" (= (impuesto-a-la-ganancia -500 30) 0) #t)
(probar "ganancia cero" (= (impuesto-a-la-ganancia 0 400) 0) #t)
