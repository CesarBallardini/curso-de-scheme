; fuentes: C211-24-lab15c, C311-F15-a1-D2
;;; propuesto
(define (cuadrado x) (* x x))

; La potencia de 1-8-09, estructural: el exponente baja de a uno.
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))

; La potencia rápida del ejemplo 2-6-potencia-rapida, generativa.
(define (potencia-rapida base n)
  (cond ((zero? n) 1)
        ((even? n) (cuadrado (potencia-rapida base (quotient n 2))))
        (else (* base (potencia-rapida base (- n 1))))))

; Una variante que parte el exponente a la mitad, pero llama dos veces.
(define (potencia-mitad-dos-veces base n)
  (cond ((zero? n) 1)
        ((even? n) (* (potencia-mitad-dos-veces base (quotient n 2))
                      (potencia-mitad-dos-veces base (quotient n 2))))
        (else (* base (potencia-mitad-dos-veces base (- n 1))))))

; A. Cuántas multiplicaciones hace cada una con el exponente n (el
;    cuadrado cuenta como una). La de potencia ya está escrita.
; firma: numero -> numero
(define (multiplicaciones-de-potencia n)
  n)
; firma: numero -> numero
(define (multiplicaciones-de-potencia-rapida n)
  ...)
; firma: numero -> numero
(define (multiplicaciones-mitad-dos-veces n)
  ...)

; B. El capital que se junta en anios años, con interés compuesto: cada
;    año se multiplica por (1 + tasa). Con potencia-rapida.
; (capital-final 1000 1/10 3) ; ⇒ 1331
; firma: numero numero numero -> numero
(define (capital-final capital tasa anios)
  ...)
;;; solucion
(define (cuadrado x) (* x x))
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))
(define (potencia-rapida base n)
  (cond ((zero? n) 1)
        ((even? n) (cuadrado (potencia-rapida base (quotient n 2))))
        (else (* base (potencia-rapida base (- n 1))))))
(define (potencia-mitad-dos-veces base n)
  (cond ((zero? n) 1)
        ((even? n) (* (potencia-mitad-dos-veces base (quotient n 2))
                      (potencia-mitad-dos-veces base (quotient n 2))))
        (else (* base (potencia-mitad-dos-veces base (- n 1))))))

; firma: numero -> numero
(define (multiplicaciones-de-potencia n)
  n)

; firma: numero -> numero
(define (multiplicaciones-de-potencia-rapida n)
  (cond ((zero? n) 0)
        ((even? n) (+ 1 (multiplicaciones-de-potencia-rapida (quotient n 2))))
        (else (+ 1 (multiplicaciones-de-potencia-rapida (- n 1))))))

; firma: numero -> numero
(define (multiplicaciones-mitad-dos-veces n)
  (cond ((zero? n) 0)
        ((even? n) (+ 1 (* 2 (multiplicaciones-mitad-dos-veces (quotient n 2)))))
        (else (+ 1 (multiplicaciones-mitad-dos-veces (- n 1))))))

; firma: numero numero numero -> numero
(define (capital-final capital tasa anios)
  (* capital (potencia-rapida (+ 1 tasa) anios)))
;;; pruebas
(probar "A: rápida, exponente 10" (multiplicaciones-de-potencia-rapida 10) 5)
(probar "A: rápida, exponente 0" (multiplicaciones-de-potencia-rapida 0) 0)
(probar "A: rápida, exponente 1024" (multiplicaciones-de-potencia-rapida 1024) 11)
(probar "A: rápida, exponente 1000" (multiplicaciones-de-potencia-rapida 1000) 15)
(probar "A: la mitad dos veces, exponente 10" (multiplicaciones-mitad-dos-veces 10) 17)
(probar "A: la mitad dos veces, exponente 16" (multiplicaciones-mitad-dos-veces 16) 31)
(probar "A: la mitad dos veces, exponente 1" (multiplicaciones-mitad-dos-veces 1) 1)
(probar "A: las tres potencias dan lo mismo"
        (list (potencia 3 10) (potencia-mitad-dos-veces 3 10))
        (list (potencia-rapida 3 10) (potencia-rapida 3 10)))
(probar "B: (capital-final 1000 1/10 3)" (capital-final 1000 1/10 3) 1331)
(probar "B: (capital-final 100 1 10), duplicar diez veces" (capital-final 100 1 10) 102400)
(probar "B: (capital-final 500 1/10 0)" (capital-final 500 1/10 0) 500)
(probar "B: igual que con potencia"
        (capital-final 1000 3/100 25)
        (* 1000 (potencia 103/100 25)))
