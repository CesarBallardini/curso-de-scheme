; fuentes: HtDP2e-ej-123, CS017-F18-HW2-5
;;; propuesto
; Reescribir cada procedimiento con cond, sin usar if.
; 1. Esta es la versión con if:
;    (define (tarifa edad)
;      (if (< edad 3)
;          0
;          (if (< edad 12)
;              500
;              (if (>= edad 65)
;                  400
;                  900))))
(define (tarifa edad)
  ...)

; 2. Y esta:
;    (define (saludo hora)
;      (if (< hora 12)
;          "buen dia"
;          (if (< hora 20)
;              "buenas tardes"
;              "buenas noches")))
(define (saludo hora)
  ...)
;;; solucion
(define (tarifa edad)
  (cond ((< edad 3) 0)
        ((< edad 12) 500)
        ((>= edad 65) 400)
        (else 900)))

(define (saludo hora)
  (cond ((< hora 12) "buen dia")
        ((< hora 20) "buenas tardes")
        (else "buenas noches")))
;;; pruebas
(probar "tarifa a los 2 años" (tarifa 2) 0)
(probar "tarifa a los 3 años" (tarifa 3) 500)
(probar "tarifa a los 11 años" (tarifa 11) 500)
(probar "tarifa a los 12 años" (tarifa 12) 900)
(probar "tarifa a los 64 años" (tarifa 64) 900)
(probar "tarifa a los 65 años" (tarifa 65) 400)
(probar "saludo a las 9" (saludo 9) "buen dia")
(probar "saludo a las 12" (saludo 12) "buenas tardes")
(probar "saludo a las 20" (saludo 20) "buenas noches")
