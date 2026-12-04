; fuentes: CS3-su98-mt1-P4
;;; propuesto
; comparacion recibe dos artículos (símbolos) con sus precios, y devuelve
; una frase como lista de símbolos y números:
;   (comparacion 'yerba 3200 'cafe 4100) ⇒ (cafe cuesta 900 mas que yerba)
;   (comparacion 'te 1200 'mate 1200) ⇒ (te y mate cuestan lo mismo)
; Completar cada ... del let*: diferencia es el primer precio menos el
; segundo; caro y barato son los artículos, y cuanto, cuánto más cuesta
; el caro.
(define (comparacion articulo-1 precio-1 articulo-2 precio-2)
  (let* ((diferencia ...)
         (caro ...)
         (barato ...)
         (cuanto ...))
    (if (= diferencia 0)
        (list articulo-1 'y articulo-2 'cuestan 'lo 'mismo)
        (list caro 'cuesta cuanto 'mas 'que barato))))
;;; solucion
(define (comparacion articulo-1 precio-1 articulo-2 precio-2)
  (let* ((diferencia (- precio-1 precio-2))
         (caro (if (> diferencia 0) articulo-1 articulo-2))
         (barato (if (> diferencia 0) articulo-2 articulo-1))
         (cuanto (abs diferencia)))
    (if (= diferencia 0)
        (list articulo-1 'y articulo-2 'cuestan 'lo 'mismo)
        (list caro 'cuesta cuanto 'mas 'que barato))))
;;; pruebas
(probar "el segundo es más caro" (comparacion 'yerba 3200 'cafe 4100) '(cafe cuesta 900 mas que yerba))
(probar "el primero es más caro" (comparacion 'cafe 4100 'yerba 3200) '(cafe cuesta 900 mas que yerba))
(probar "cuestan lo mismo" (comparacion 'te 1200 'mate 1200) '(te y mate cuestan lo mismo))
(probar "la diferencia es 1" (comparacion 'pan 1501 'leche 1500) '(pan cuesta 1 mas que leche))
(probar "precios con decimales" (comparacion 'pan 1500.5 'leche 1200) '(pan cuesta 300.5 mas que leche))
