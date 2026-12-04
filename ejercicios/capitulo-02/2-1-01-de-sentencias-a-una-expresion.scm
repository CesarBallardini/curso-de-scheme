; fuentes: UA-T2-1.3
;;; propuesto
; precio-final: el mismo resultado que la función precio_final de C del
; enunciado, sin asignaciones. Cada cupón descuenta el 10 % del total que
; queda; si después de los cupones el total es menor que 30000, se suman
; 2500 de envío.
; (precio-final 4000 3 1) ; ⇒ 13300
(define (precio-final precio cantidad cupones)
  ...)
;;; solucion
(define (precio-final precio cantidad cupones)
  (let* ((subtotal (* precio cantidad))
         (con-cupones (let descontado ((total subtotal) (restantes cupones))
                        (if (= restantes 0)
                            total
                            (descontado (* total 9/10) (- restantes 1))))))
    (if (< con-cupones 30000)
        (+ con-cupones 2500)
        con-cupones)))
;;; alternativa con-auxiliar
(define (con-descuentos total cupones)
  (if (= cupones 0)
      total
      (con-descuentos (* total 9/10) (- cupones 1))))

(define (con-envio total)
  (if (< total 30000)
      (+ total 2500)
      total))

(define (precio-final precio cantidad cupones)
  (con-envio (con-descuentos (* precio cantidad) cupones)))
;;; alternativa con-potencia
(define (precio-final precio cantidad cupones)
  (let ((con-cupones (* precio cantidad (expt 9/10 cupones))))
    (if (< con-cupones 30000)
        (+ con-cupones 2500)
        con-cupones)))
;;; pruebas
(probar-aprox "(precio-final 4000 3 1)" (precio-final 4000 3 1) 13300 1e-6)
(probar-aprox "sin cupones ni envío" (precio-final 10000 4 0) 40000 1e-6)
(probar-aprox "dos cupones, sin envío" (precio-final 10000 4 2) 32400 1e-6)
(probar-aprox "el tercer cupón hace cobrar el envío" (precio-final 10000 4 3) 31660 1e-6)
(probar-aprox "justo 30000: sin envío" (precio-final 3000 10 0) 30000 1e-6)
(probar-aprox "una sola unidad, sin cupones" (precio-final 5000 1 0) 7500 1e-6)
(probar-aprox "un cupón sobre una compra chica" (precio-final 1000 1 1) 3400 1e-6)
