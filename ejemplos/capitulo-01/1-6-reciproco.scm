; fuentes: TSPL-2.7-ej2, TSPL-2.1-ej4, TSPL-2.7-ej4, TSPL-2.7-ej7, TSPL-2.7-ej8
; El recíproco de n es 1/n, salvo cuando n es cero.
(define (reciproco n)
  (if (= n 0)
      'sin-reciproco
      (/ 1 n)))
(reciproco 4)                    ; ⇒ 1/4
(reciproco 1/3)                  ; ⇒ 3
(reciproco 0.5)                  ; ⇒ 2.0
(reciproco 0)                    ; ⇒ sin-reciproco
(reciproco (reciproco 5))        ; ⇒ 5

; Con and: #f cuando n es cero.
(define (reciproco-o-falso n)
  (and (not (= n 0))
       (/ 1 n)))
(reciproco-o-falso 4)            ; ⇒ 1/4
(reciproco-o-falso 0)            ; ⇒ #f

; Antes de comparar con 0, comprobar que el argumento es un número.
(define (reciproco-seguro x)
  (if (and (number? x) (not (= x 0)))
      (/ 1 x)
      #f))
(reciproco-seguro 5)             ; ⇒ 1/5
(reciproco-seguro 0)             ; ⇒ #f
(reciproco-seguro 'cinco)        ; ⇒ #f
(reciproco-seguro "5")           ; ⇒ #f

; Un procedimiento que hiciera el trabajo de if.
(define (si condicion consecuencia alternativa)
  (if condicion consecuencia alternativa))
(si (> 2 1) 'mayor 'menor)       ; ⇒ mayor
(si (= 0 0) 'sin-reciproco (/ 1 0))   ; ⇒ error
