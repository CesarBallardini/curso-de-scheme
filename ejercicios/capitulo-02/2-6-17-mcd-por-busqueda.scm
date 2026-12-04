; fuentes: HtDP2e-ej-438, HtDP2e-ej-443
;;; propuesto
; mcd-por-busqueda: el máximo común divisor de dos naturales positivos,
; probando los candidatos desde el menor de los dos hacia abajo, hasta
; encontrar el primero que divide a los dos.
; (mcd-por-busqueda 12 18) ; ⇒ 6
; firma: numero numero -> numero
(define (mcd-por-busqueda a b)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (mcd-por-busqueda a b)
  (let buscar ((d (min a b)))
    (if (and (= (remainder a d) 0) (= (remainder b d) 0))
        d
        (buscar (- d 1)))))
;;; alternativa con-auxiliar
; El mayor divisor común de a y b que no pasa de d.
; firma: numero numero numero -> numero
(define (divisor-comun-desde a b d)
  (if (and (= (remainder a d) 0) (= (remainder b d) 0))
      d
      (divisor-comun-desde a b (- d 1))))

; firma: numero numero -> numero
(define (mcd-por-busqueda a b)
  (divisor-comun-desde a b (min a b)))
;;; pruebas
(probar "(mcd-por-busqueda 12 18)" (mcd-por-busqueda 12 18) 6)
(probar "(mcd-por-busqueda 18 12)" (mcd-por-busqueda 18 12) 6)
(probar "(mcd-por-busqueda 35 64), sin divisores comunes" (mcd-por-busqueda 35 64) 1)
(probar "(mcd-por-busqueda 7 7)" (mcd-por-busqueda 7 7) 7)
(probar "(mcd-por-busqueda 5 100), uno divide al otro" (mcd-por-busqueda 5 100) 5)
(probar "(mcd-por-busqueda 1071 462)" (mcd-por-busqueda 1071 462) 21)
(probar "(mcd-por-busqueda 1 9)" (mcd-por-busqueda 1 9) 1)
