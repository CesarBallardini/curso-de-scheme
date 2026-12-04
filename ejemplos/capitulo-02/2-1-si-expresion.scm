; fuentes: CA-ej-java-if-statement, TYS-1-ej5, DP-Q2.2-1, DP-ej-doble-semantica, DP-ej-efectos-benignos-y-malignos, DP-Q7.1-5
; El if de Scheme es una expresión: vale algo, y puede ir dentro de otra.
(define x -7)
(if (> x 0) x (- x))                           ; ⇒ 7
(* 2 (if (> x 0) x (- x)))                     ; ⇒ 14

; Un if como argumento de un procedimiento.
(define (aviso-de-stock n)
  (string-append "Quedan " (number->string n)
                 (if (= n 1) " caja" " cajas")))
(aviso-de-stock 1)                             ; ⇒ "Quedan 1 caja"
(aviso-de-stock 4)                             ; ⇒ "Quedan 4 cajas"

; Un if que elige el procedimiento que se aplica.
((if (> x 0) + -) 0 x)                         ; ⇒ 7

; Un if que elige el valor de un nombre local.
(define (tarifa edad)
  (let ((base (if (< edad 12) 500 900)))
    (list base (* base 2))))
(tarifa 8)                                     ; ⇒ (500 1000)
(tarifa 30)                                    ; ⇒ (900 1800)

; La rama que no se elige no se evalúa: (/ 1 0) no llega a dar error.
(if (> x 0) (/ 1 0) 'no-positivo)              ; ⇒ no-positivo
