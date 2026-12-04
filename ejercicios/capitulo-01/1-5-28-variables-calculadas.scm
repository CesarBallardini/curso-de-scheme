; fuentes: UCO-P1-E4
;;; propuesto
; Completar cada ... con una expresión que use los nombres ya definidos,
; no con un número calculado a mano.

; Temperaturas de un día, en grados Celsius.
(define minima 11)
(define maxima 26)
(define amplitud ...)              ; la máxima menos la mínima
(define media ...)                 ; el promedio de la mínima y la máxima
(define maxima-fahrenheit ...)     ; la máxima en grados Fahrenheit: C × 9/5 + 32

; Una elección con tres listas.
(define votos-celeste 4250)
(define votos-verde 3120)
(define votos-naranja 1630)
(define votos-en-blanco 200)
(define votos-validos ...)         ; los de las tres listas
(define votos-emitidos ...)        ; los válidos más los en blanco
(define porcentaje-celeste ...)    ; sobre los votos válidos, de 0 a 100
(define porcentaje-verde ...)
(define porcentaje-naranja ...)
(define diferencia ...)            ; votos de la primera menos los de la segunda
(define porcentaje-en-blanco ...)  ; sobre los votos emitidos
;;; solucion
(define minima 11)
(define maxima 26)
(define amplitud (- maxima minima))
(define media (/ (+ minima maxima) 2))
(define maxima-fahrenheit (+ (* maxima 9/5) 32))

(define votos-celeste 4250)
(define votos-verde 3120)
(define votos-naranja 1630)
(define votos-en-blanco 200)
(define votos-validos (+ votos-celeste votos-verde votos-naranja))
(define votos-emitidos (+ votos-validos votos-en-blanco))
(define porcentaje-celeste (* 100 (/ votos-celeste votos-validos)))
(define porcentaje-verde (* 100 (/ votos-verde votos-validos)))
(define porcentaje-naranja (* 100 (/ votos-naranja votos-validos)))
(define diferencia (- votos-celeste votos-verde))
(define porcentaje-en-blanco (* 100 (/ votos-en-blanco votos-emitidos)))
;;; pruebas
(probar-aprox "amplitud" amplitud (- maxima minima) 1e-9)
(probar-aprox "media" media (/ (+ minima maxima) 2) 1e-9)
(probar-aprox "maxima-fahrenheit" maxima-fahrenheit (+ (* maxima 9/5) 32) 1e-9)
(probar-aprox "votos-validos" votos-validos (+ votos-celeste votos-verde votos-naranja) 1e-9)
(probar-aprox "votos-emitidos" votos-emitidos (+ votos-celeste votos-verde votos-naranja votos-en-blanco) 1e-9)
(probar-aprox "porcentaje-celeste" porcentaje-celeste (* 100 (/ votos-celeste (+ votos-celeste votos-verde votos-naranja))) 1e-9)
(probar-aprox "porcentaje-verde" porcentaje-verde (* 100 (/ votos-verde (+ votos-celeste votos-verde votos-naranja))) 1e-9)
(probar-aprox "porcentaje-naranja" porcentaje-naranja (* 100 (/ votos-naranja (+ votos-celeste votos-verde votos-naranja))) 1e-9)
(probar-aprox "los tres porcentajes suman 100" (+ porcentaje-celeste porcentaje-verde porcentaje-naranja) 100 1e-9)
(probar-aprox "diferencia" diferencia (- votos-celeste votos-verde) 1e-9)
(probar-aprox "porcentaje-en-blanco" porcentaje-en-blanco (* 100 (/ votos-en-blanco (+ votos-celeste votos-verde votos-naranja votos-en-blanco))) 1e-9)
