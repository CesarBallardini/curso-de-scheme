; fuentes: CA-12.13
;;; propuesto
; combinaciones, por la regla de Pascal: las maneras de elegir k entre n
; son las que dejan afuera el último (eligiendo k entre los otros n - 1)
; más las que lo eligen (eligiendo k - 1 entre los otros n - 1). La
; definición tiene tres casos base; uno sobra.
;   (define (combinaciones n k)
;     (cond ((< n k) 0)
;           ((= n k) 1)
;           ((= k 0) 1)
;           (else (+ (combinaciones (- n 1) (- k 1))
;                    (combinaciones (- n 1) k)))))
; Escribir combinaciones sin el caso (= n k), con los mismos valores.
; (combinaciones 5 2) ; ⇒ 10
; firma: numero numero -> numero
(define (combinaciones n k)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (combinaciones n k)
  (cond ((< n k) 0)
        ((= k 0) 1)
        (else (+ (combinaciones (- n 1) (- k 1))
                 (combinaciones (- n 1) k)))))
;;; pruebas
(probar "(combinaciones 5 2)" (combinaciones 5 2) 10)
(probar "elegir todos: (combinaciones 4 4)" (combinaciones 4 4) 1)
(probar "elegir todos de ninguno: (combinaciones 0 0)" (combinaciones 0 0) 1)
(probar "elegir ninguno: (combinaciones 6 0)" (combinaciones 6 0) 1)
(probar "más de los que hay: (combinaciones 3 5)" (combinaciones 3 5) 0)
(probar "(combinaciones 7 3)" (combinaciones 7 3) 35)
(probar "una fila del triángulo de Pascal"
        (map (lambda (k) (combinaciones 6 k)) '(0 1 2 3 4 5 6))
        '(1 6 15 20 15 6 1))
;;; contexto
; La definición sin el caso (= n k).
(define (combinaciones n k)
  (cond ((< n k) 0)
        ((= k 0) 1)
        (else (+ (combinaciones (- n 1) (- k 1))
                 (combinaciones (- n 1) k)))))
;;; clasificar
; Con la definición del enunciado, de tres casos base.
; opciones: sí, no
"¿Cambia algún valor si se borra el caso (= n k)?" ; ⇒ no
; Con n = k = 0 responde el caso (= k 0). Con n = k mayor que 0, la regla de Pascal da (combinaciones (- n 1) (- k 1)) más (combinaciones (- n 1) k): el segundo sumando es 0 por el caso (< n k), y el primero es otra vez un caso con n = k, uno más chico. Bajando de a uno se llega a (combinaciones 0 0), que vale 1.
"¿Cambia algún valor si se borra el caso (< n k)?" ; ⇒ sí
; Sin ese caso, (combinaciones 1 2) baja a (combinaciones 0 1) y (combinaciones 0 2), y (combinaciones 0 1) baja a (combinaciones -1 1), (combinaciones -2 1)…: k se queda en 1, n baja para siempre, y ningún caso base responde. La recursión no termina.
;;; predecir
; Con la definición sin el caso (= n k).
(combinaciones 3 3)                            ; ⇒ 1
; Sin el caso (= n k): 3 3 baja a 2 2 (y 2 3, que es 0), a 1 1, a 0 0, que vale 1 por el caso (= k 0).
(combinaciones 2 3)                            ; ⇒ 0
; Más de los que hay: el caso (< n k).
