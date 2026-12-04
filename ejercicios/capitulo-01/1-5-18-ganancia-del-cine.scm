; fuentes: HtDP2e-ej-27
;;; propuesto
; El programa de un cine: a $5000 la entrada van 120 personas, y cada
; $100 menos en el precio suma 15 personas. Cada función tiene esos
; números escritos adentro. Reemplazarlos por las constantes de abajo,
; completadas con sus valores, sin cambiar lo que calcula el programa.
(define precio-base ...)          ; 5000
(define asistentes-base ...)      ; 120
(define rebaja ...)               ; 100
(define asistentes-por-rebaja ...) ; 15
(define costo-fijo ...)           ; 180000
(define costo-por-asistente ...)  ; 40

(define (asistentes precio)
  (+ 120 (* (- 5000 precio) (/ 15 100))))
(define (ingresos precio)
  (* precio (asistentes precio)))
(define (costo precio)
  (+ 180000 (* 40 (asistentes precio))))
(define (ganancia precio)
  (- (ingresos precio) (costo precio)))
;;; solucion
(define precio-base 5000)
(define asistentes-base 120)
(define rebaja 100)
(define asistentes-por-rebaja 15)
(define costo-fijo 180000)
(define costo-por-asistente 40)

(define (asistentes precio)
  (+ asistentes-base
     (* (- precio-base precio) (/ asistentes-por-rebaja rebaja))))
(define (ingresos precio)
  (* precio (asistentes precio)))
(define (costo precio)
  (+ costo-fijo (* costo-por-asistente (asistentes precio))))
(define (ganancia precio)
  (- (ingresos precio) (costo precio)))
;;; pruebas
(probar "precio-base" precio-base 5000)
(probar "asistentes-base" asistentes-base 120)
(probar "rebaja y asistentes-por-rebaja" (list rebaja asistentes-por-rebaja) '(100 15))
(probar "costo-fijo y costo-por-asistente" (list costo-fijo costo-por-asistente) '(180000 40))
(probar "asistentes a $4000" (asistentes 4000) 270)
(probar "ganancia a $5000" (ganancia 5000) 415200)
(probar "ganancia a $4000" (ganancia 4000) 889200)
(probar "ganancia a $3000" (ganancia 3000) 1063200)
(probar "ganancia a $2000" (ganancia 2000) 937200)
