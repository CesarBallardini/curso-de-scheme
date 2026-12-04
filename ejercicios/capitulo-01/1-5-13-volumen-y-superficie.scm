; fuentes: HtDP2e-ej-12
;;; propuesto
; Un cubo de lado dado.
; 1. volumen-cubo: el volumen.
(define (volumen-cubo lado)
  ...)
; 2. superficie-cubo: el área de sus seis caras.
(define (superficie-cubo lado)
  ...)
;;; solucion
(define (volumen-cubo lado)
  (* lado lado lado))
(define (superficie-cubo lado)
  (* 6 lado lado))
;;; pruebas
(probar-aprox "volumen, lado 2" (volumen-cubo 2) 8 1e-9)
(probar-aprox "volumen, lado 3" (volumen-cubo 3) 27 1e-9)
(probar-aprox "volumen, lado 1/2" (volumen-cubo 1/2) 1/8 1e-9)
(probar-aprox "superficie, lado 2" (superficie-cubo 2) 24 1e-9)
(probar-aprox "superficie, lado 3" (superficie-cubo 3) 54 1e-9)
(probar-aprox "superficie, lado 1/2" (superficie-cubo 1/2) 3/2 1e-9)
