; fuentes: HtDP2e-ej-457
;;; propuesto
; meses-para-duplicar: cuántos meses tarda un capital en llegar al doble, o
; más, si cada mes crece una tasa fija (1/100 es el 1 % mensual). La
; auxiliar meses-hasta recibe el capital de este mes y el objetivo: si ya
; llegó, faltan 0 meses; si no, falta un mes más que con el capital del mes
; siguiente.
; (meses-para-duplicar 1000 1/10) ; ⇒ 8

; firma: numero numero numero -> numero
(define (meses-hasta capital objetivo tasa)
  ...)

; firma: numero numero -> numero
(define (meses-para-duplicar capital tasa)
  ...)
;;; solucion
; firma: numero numero numero -> numero
(define (meses-hasta capital objetivo tasa)
  (cond ((>= capital objetivo) 0)
        (else (+ 1 (meses-hasta (* capital (+ 1 tasa)) objetivo tasa)))))

; firma: numero numero -> numero
(define (meses-para-duplicar capital tasa)
  (meses-hasta capital (* 2 capital) tasa))
;;; pruebas
(probar "(meses-hasta 100 150 1/10)" (meses-hasta 100 150 1/10) 5)
(probar "ya llegó" (meses-hasta 200 150 1/10) 0)
(probar "(meses-para-duplicar 1000 1/10)" (meses-para-duplicar 1000 1/10) 8)
(probar "al 1 % mensual" (meses-para-duplicar 1000 1/100) 70)
(probar "al 100 % mensual, un mes" (meses-para-duplicar 500 1) 1)
(probar "al 50 % mensual" (meses-para-duplicar 500 1/2) 2)
(probar "no depende del capital" (meses-para-duplicar 7 1/100) (meses-para-duplicar 1000 1/100))
