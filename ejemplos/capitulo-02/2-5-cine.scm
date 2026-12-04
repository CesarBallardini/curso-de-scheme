; fuentes: HtDP2e-mp-2.3, UA-T2-1.2
; Por composición: cada función es una cuenta chica, y las grandes se arman
; con las chicas.

; Un objeto que cae desde una altura, con una velocidad inicial hacia abajo.
(define gravedad 9.8)

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; La velocidad al llegar al suelo: v² = v0² + 2 g h.
; firma: numero numero -> numero
(define (velocidad-final v0 altura)
  (sqrt (+ (cuadrado v0) (* 2 gravedad altura))))

; El tiempo que tarda la velocidad en pasar de v0 a la final.
; firma: numero numero -> numero
(define (tiempo-de-caida v0 altura)
  (/ (- (velocidad-final v0 altura) v0) gravedad))

(velocidad-final 0 19.6)                       ; ⇒ 19.6
(tiempo-de-caida 0 19.6)                       ; ⇒ 2.0
(tiempo-de-caida 0 44.1)                       ; ⇒ 3.0
(tiempo-de-caida 4.9 29.4)                     ; ⇒ 2.0

; El cine de la sección 1.5: a $5000 la entrada van 120 personas, cada
; $100 menos en el precio suma 15 personas, y cada función hace una cuenta.
(define precio-base 5000)
(define asistentes-base 120)
(define rebaja 100)
(define asistentes-por-rebaja 15)
(define costo-fijo 180000)
(define costo-por-asistente 40)

; firma: numero -> numero
(define (asistentes precio)
  (+ asistentes-base
     (* (- precio-base precio) (/ asistentes-por-rebaja rebaja))))

; firma: numero -> numero
(define (ingresos precio)
  (* precio (asistentes precio)))

; firma: numero -> numero
(define (costo precio)
  (+ costo-fijo (* costo-por-asistente (asistentes precio))))

; firma: numero -> numero
(define (ganancia precio)
  (- (ingresos precio) (costo precio)))

(asistentes 4000)                              ; ⇒ 270
(ganancia 5000)                                ; ⇒ 415200
(ganancia 4000)                                ; ⇒ 889200
(ganancia 3000)                                ; ⇒ 1063200
(map ganancia '(5000 4000 3000))               ; ⇒ (415200 889200 1063200)

; La misma ganancia en una sola fórmula: la cuenta de los asistentes
; aparece dos veces, escrita entera.
(define (ganancia-en-una-formula precio)
  (- (* precio (+ 120 (* (- 5000 precio) 15/100)))
     (+ 180000 (* 40 (+ 120 (* (- 5000 precio) 15/100))))))

(ganancia-en-una-formula 3000)                 ; ⇒ 1063200
(= (ganancia-en-una-formula 4321) (ganancia 4321)) ; ⇒ #t
