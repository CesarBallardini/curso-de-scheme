; fuentes: 61A-L11.1, L21-ej16, ML-7.65
;;; contexto
; Los unos de la sección: un par cuyo cdr es la promesa de sí mismo.
(define unos (cons 1 (delay unos)))
;;; predecir
(delay (+ 1 2))                         ; ⇒ promesa
; delay no calcula la suma: arma una promesa, y eso es lo que responde el intérprete. El sitio la escribe #<<promise>>, y Racket, #<promise>.
(force (delay (+ 1 2)))                 ; ⇒ 3
; force cumple la promesa: calcula (+ 1 2).
(delay (car '()))                       ; ⇒ promesa
; Una promesa de un cálculo que daría error es una promesa como cualquier otra: el error recién aparecería al forzarla.
(define a-medias (cons 1 (delay (/ 1 0))))
(car a-medias)                          ; ⇒ 1
; Armar el par no dio error: la división quedó prometida en el cdr. El car se calculó al armarlo.
(cdr a-medias)                          ; ⇒ promesa
; El cdr es la promesa, sin cumplir.
(force (cdr a-medias))                  ; ⇒ error
; Forzarla calcula la división por cero.
(car unos)                              ; ⇒ 1
; El primero de los unos es el car del par.
(car (force (cdr unos)))                ; ⇒ 1
; El segundo: forzar el cdr da el resto, que es el mismo par, y su car es 1.
(force (delay (delay 5)))               ; ⇒ promesa
; force cumple una sola promesa: la de afuera, cuyo valor es la de adentro, todavía sin cumplir.
(force (force (delay (delay 5))))       ; ⇒ 5
; El segundo force cumple la promesa de adentro.
(let ((p (delay (* 3 3))))
  (+ (force p) (force p)))              ; ⇒ 18
; La promesa se fuerza dos veces, y las dos dan 9; la multiplicación se hace una sola vez, porque la segunda vez force devuelve el valor guardado. El valor no lo muestra; el costo, sí.
