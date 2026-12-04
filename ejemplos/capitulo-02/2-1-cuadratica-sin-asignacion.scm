; fuentes: TSPL-2.9-ej2, WFM-ej-ventajas-negativas, WFM-ej-analogia-goto, DP-Q5.1-1, DP-ej-factorial-con-efectos, MIC-ej-nombres-y-valores
; Las raíces de a·x² + b·x + c = 0, sin asignaciones: cada nombre recibe
; su valor una sola vez, y el cuerpo es una sola expresión.
(define (raices a b c)
  (let* ((menos-b (- b))
         (raiz-del-discriminante (sqrt (- (* b b) (* 4 a c))))
         (divisor (* 2 a)))
    (list (/ (+ menos-b raiz-del-discriminante) divisor)
          (/ (- menos-b raiz-del-discriminante) divisor))))

; x² − 5x + 6 = 0
(raices 1 -5 6)                                ; ⇒ (3.0 2.0)
; 2x² − 4x − 6 = 0
(raices 2 -4 -6)                               ; ⇒ (3.0 -1.0)
; x² + 2x + 1 = 0: una raíz doble
(raices 1 2 1)                                 ; ⇒ (-1.0 -1.0)
; x² + 1 = 0: sin raíces reales; sqrt de un negativo no es un número
(raices 1 0 1)                                 ; ⇒ (+nan.0 +nan.0)

; El valor de cada nombre, a la vista: la misma cuenta, paso a paso.
(let* ((a 1) (b -5) (c 6)
       (menos-b (- b))
       (raiz-del-discriminante (sqrt (- (* b b) (* 4 a c))))
       (divisor (* 2 a)))
  (list menos-b raiz-del-discriminante divisor))
; ⇒ (5 1.0 2)
