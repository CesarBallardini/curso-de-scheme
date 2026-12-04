; fuentes: CS2500-S23-Lab2-1
;;; propuesto
; Un gimnasio da 15 puntos de fidelidad por cada día que se va en el mes,
; pero nunca más de 300 por mes. puntos-del-mes recibe los días.
(define (puntos-del-mes dias)
  ...)
;;; solucion
(define (puntos-del-mes dias)
  (if (> (* 15 dias) 300)
      300
      (* 15 dias)))
;;; pruebas
(probar "ningún día" (puntos-del-mes 0) 0)
(probar "8 días" (puntos-del-mes 8) 120)
(probar "20 días: justo el tope" (puntos-del-mes 20) 300)
(probar "21 días" (puntos-del-mes 21) 300)
(probar "30 días" (puntos-del-mes 30) 300)
