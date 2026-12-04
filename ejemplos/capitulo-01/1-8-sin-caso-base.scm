; fuentes: TSPL-2.8-ej1, TLS-eternity, CA-ej-cuadrado-que-no-termina
; Estas definiciones no se llaman con los argumentos que no terminan:
; la sección muestra esas llamadas en bloques que se cortan con Detener.

; Primera manera: se llama a sí misma con el mismo argumento.
(define (eterna x)
  (eterna x))

; Segunda manera: tiene caso base, pero se aleja de él.
(define (cuenta-hacia-arriba n)
  (if (= n 0)
      'listo
      (cuenta-hacia-arriba (+ n 1))))
(cuenta-hacia-arriba 0)                       ; ⇒ listo

; La versión que se acerca al caso base termina.
(define (cuenta-hacia-abajo n)
  (if (= n 0)
      'listo
      (cuenta-hacia-abajo (- n 1))))
(cuenta-hacia-abajo 5)                        ; ⇒ listo
(cuenta-hacia-abajo 0)                        ; ⇒ listo
