; fuentes: HtDP2e-ej-28, HtDP2e-ej-29, HtDP2e-ej-30
;;; propuesto
; El cine del ejemplo 2-5-cine.
; 1. sensibilidad: cuántas personas más van por cada peso que baja el
;    precio, como constante derivada de otras dos. Reescribir asistentes
;    con ella.
; 2. mejor-precio: recibe una función de ganancia y una lista de precios,
;    y devuelve el precio de la lista con la mayor ganancia. Se puede armar
;    una lista de asociación (ganancia . precio) con map, buscar la mayor
;    ganancia con apply y max, y el precio con assv.
; 3. ganancia-sin-costo-fijo: otro modelo de costos, sin costo fijo y con
;    300 pesos por persona.
; (mejor-precio ganancia '(1000 2000 3000 4000)) ; ⇒ 3000
(define precio-base 5000)
(define asistentes-base 120)
(define rebaja 100)
(define asistentes-por-rebaja 15)
(define costo-fijo 180000)
(define costo-por-asistente 40)

(define sensibilidad ...)

; firma: numero -> numero
(define (asistentes precio)
  ...)

(define (ingresos precio)
  (* precio (asistentes precio)))
(define (costo precio)
  (+ costo-fijo (* costo-por-asistente (asistentes precio))))
(define (ganancia precio)
  (- (ingresos precio) (costo precio)))

; firma: (numero -> numero) (lista-de numero) -> numero
(define (mejor-precio ganancia-de precios)
  ...)

; firma: numero -> numero
(define (ganancia-sin-costo-fijo precio)
  ...)
;;; solucion
(define precio-base 5000)
(define asistentes-base 120)
(define rebaja 100)
(define asistentes-por-rebaja 15)
(define costo-fijo 180000)
(define costo-por-asistente 40)

(define sensibilidad (/ asistentes-por-rebaja rebaja))

; firma: numero -> numero
(define (asistentes precio)
  (+ asistentes-base (* (- precio-base precio) sensibilidad)))

(define (ingresos precio)
  (* precio (asistentes precio)))
(define (costo precio)
  (+ costo-fijo (* costo-por-asistente (asistentes precio))))
(define (ganancia precio)
  (- (ingresos precio) (costo precio)))

; firma: (numero -> numero) (lista-de numero) -> numero
(define (mejor-precio ganancia-de precios)
  (let ((tabla (map (lambda (precio) (cons (ganancia-de precio) precio))
                    precios)))
    (cdr (assv (apply max (map car tabla)) tabla))))

; firma: numero -> numero
(define (ganancia-sin-costo-fijo precio)
  (- (ingresos precio) (* 300 (asistentes precio))))
;;; pruebas
(probar "sensibilidad" sensibilidad 3/20)
(probar "(asistentes 4000)" (asistentes 4000) 270)
(probar "(ganancia 3000), como antes" (ganancia 3000) 1063200)
(probar "(mejor-precio ganancia '(1000 2000 3000 4000))"
        (mejor-precio ganancia '(1000 2000 3000 4000)) 3000)
(probar "un solo precio" (mejor-precio ganancia '(2500)) 2500)
(probar "entre precios cercanos"
        (mejor-precio ganancia '(2850 2900 2950 3000)) 2900)
(probar "(ganancia-sin-costo-fijo 3000)" (ganancia-sin-costo-fijo 3000) 1134000)
(probar "(ganancia-sin-costo-fijo 5000)" (ganancia-sin-costo-fijo 5000) 564000)
(probar "el mejor precio cambia con el modelo"
        (mejor-precio ganancia-sin-costo-fijo '(2850 2900 2950 3000 3050 3100)) 3050)
