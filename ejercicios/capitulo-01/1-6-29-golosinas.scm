; fuentes: CS017-F18-HW2-4
;;; propuesto
; golosina traduce al castellano el nombre de una golosina en inglés:
; lollipop es chupetin, gum es chicle y cotton-candy es
; algodon-de-azucar. Cualquier otro símbolo da desconocida.
(define (golosina nombre)
  ...)
;;; solucion
(define (golosina nombre)
  (case nombre
    ((lollipop) 'chupetin)
    ((gum) 'chicle)
    ((cotton-candy) 'algodon-de-azucar)
    (else 'desconocida)))
;;; pruebas
(probar "lollipop" (golosina 'lollipop) 'chupetin)
(probar "gum" (golosina 'gum) 'chicle)
(probar "cotton-candy" (golosina 'cotton-candy) 'algodon-de-azucar)
(probar "otra" (golosina 'chocolate) 'desconocida)
