; fuentes: FRSF-parcial-2C2022-ej1d
; Se evalúan tres expresiones, que se llaman e1, e2 y e3 en este orden.
;;; predecir
; Parte A. El valor de cada expresión, como lo escribe el intérprete.
(append (cadddr '(a b c (d))) '(e))   ; ⇒ (d e)
(cons (cadddr '(a b c (d))) '(e))     ; ⇒ ((d) e)
(cons (cadddr '(a b c (d))) 'e)       ; ⇒ ((d) . e)
;;; clasificar
; Parte B. Elegir la afirmación correcta:
;   1. Las tres producen el mismo resultado.
;   2. Las tres producen una lista.
;   3. e3 produce un par que no es una lista, y e1 y e2 producen listas.
;   4. e1 y e2 producen el mismo resultado.
;   5. Ninguna de las anteriores.
; opciones: 1, 2, 3, 4, 5
"La afirmación correcta es la número…"   ; ⇒ 3
