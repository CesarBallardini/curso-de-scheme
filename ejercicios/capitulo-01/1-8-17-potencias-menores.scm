; fuentes: FRSF-varios-ej3
;;; propuesto
; potencias-menores devuelve, en orden, las potencias de n (con n ≥ 2) que
; son menores que un límite, desde n^0.
; (potencias-menores 3 100) ; ⇒ (1 3 9 27 81)
(define (potencias-menores n limite)
  ...)
;;; solucion
(define (potencias-menores n limite)
  (let desde ((potencia 1))
    (if (>= potencia limite)
        '()
        (cons potencia (desde (* potencia n))))))
;;; pruebas
(probar "(potencias-menores 3 100)" (potencias-menores 3 100) '(1 3 9 27 81))
(probar "(potencias-menores 2 17)" (potencias-menores 2 17) '(1 2 4 8 16))
(probar "(potencias-menores 2 16)" (potencias-menores 2 16) '(1 2 4 8))
(probar "(potencias-menores 10 1)" (potencias-menores 10 1) '())
(probar "(potencias-menores 5 2)" (potencias-menores 5 2) '(1))
