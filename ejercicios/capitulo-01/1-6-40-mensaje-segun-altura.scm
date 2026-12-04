; fuentes: HtDP2e-mp-4.4-b
;;; propuesto
; Un dron informa su estado según la altura en metros: "en tierra" si es
; 0; "vuelo bajo" si es mayor que 0 y menor que 30; "vuelo alto" desde 30
; hasta 120, inclusive; y "fuera de limite" si pasa de 120.
; estado-del-dron recibe una altura no negativa.
(define (estado-del-dron altura)
  ...)
;;; solucion
(define (estado-del-dron altura)
  (cond ((= altura 0) "en tierra")
        ((< altura 30) "vuelo bajo")
        ((<= altura 120) "vuelo alto")
        (else "fuera de limite")))
;;; pruebas
(probar "0 metros" (estado-del-dron 0) "en tierra")
(probar "0.5 metros" (estado-del-dron 0.5) "vuelo bajo")
(probar "29 metros" (estado-del-dron 29) "vuelo bajo")
(probar "30 metros" (estado-del-dron 30) "vuelo alto")
(probar "120 metros" (estado-del-dron 120) "vuelo alto")
(probar "121 metros" (estado-del-dron 121) "fuera de limite")
