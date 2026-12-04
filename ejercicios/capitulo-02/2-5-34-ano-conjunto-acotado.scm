; fuentes: DP-3.1-15
;;; propuesto
; Los mundiales de fútbol se jugaron cada cuatro años desde 1978 hasta
; 2022. anio-de-mundial?: responde si un año está en ese conjunto.
; sede-del-mundial: la sede del mundial de ese año, como cadena, por
; enumeración. Para un año fuera del conjunto no está definida: no hace
; falta una cláusula else.
;   1978 Argentina, 1982 España, 1986 México, 1990 Italia,
;   1994 Estados Unidos, 1998 Francia, 2002 Corea del Sur y Japón,
;   2006 Alemania, 2010 Sudáfrica, 2014 Brasil, 2018 Rusia, 2022 Catar.
; (sede-del-mundial 1986) ; ⇒ "México"

; firma: numero -> booleano
(define (anio-de-mundial? anio)
  ...)

; firma: numero -> cadena
(define (sede-del-mundial anio)
  ...)
;;; solucion
; firma: numero -> booleano
(define (anio-de-mundial? anio)
  (and (<= 1978 anio 2022)
       (= (remainder (- anio 1978) 4) 0)))

; firma: numero -> cadena
(define (sede-del-mundial anio)
  (case anio
    ((1978) "Argentina")
    ((1982) "España")
    ((1986) "México")
    ((1990) "Italia")
    ((1994) "Estados Unidos")
    ((1998) "Francia")
    ((2002) "Corea del Sur y Japón")
    ((2006) "Alemania")
    ((2010) "Sudáfrica")
    ((2014) "Brasil")
    ((2018) "Rusia")
    ((2022) "Catar")))
;;; pruebas
(probar "(anio-de-mundial? 1986)" (anio-de-mundial? 1986) #t)
(probar "(anio-de-mundial? 1987)" (anio-de-mundial? 1987) #f)
(probar "antes del conjunto" (anio-de-mundial? 1974) #f)
(probar "después del conjunto" (anio-de-mundial? 2026) #f)
(probar "los bordes" (list (anio-de-mundial? 1978) (anio-de-mundial? 2022)) '(#t #t))
(probar "(sede-del-mundial 1986)" (sede-del-mundial 1986) "México")
(probar "(sede-del-mundial 1978)" (sede-del-mundial 1978) "Argentina")
(probar "(sede-del-mundial 2002)" (sede-del-mundial 2002) "Corea del Sur y Japón")
(probar "(sede-del-mundial 2022)" (sede-del-mundial 2022) "Catar")
