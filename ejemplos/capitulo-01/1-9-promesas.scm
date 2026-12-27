; fuentes: —
; delay y force: una promesa es un cálculo que se pospone.
(define promesa (delay (* 6 7)))
(force promesa)                            ; ⇒ 42
(force promesa)                            ; ⇒ 42

; Crear una promesa no evalúa su expresión: este error no ocurre nunca,
; porque la promesa no se fuerza.
(car (cons 'listo (delay (car '()))))      ; ⇒ listo

; Un flujo: un par cuyo cdr es una promesa.
(define (desde n) (cons n (delay (desde (+ n 1)))))
(define naturales (desde 1))
(car naturales)                            ; ⇒ 1
(car (force (cdr naturales)))              ; ⇒ 2
(car (force (cdr (force (cdr naturales))))) ; ⇒ 3
