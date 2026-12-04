; fuentes: CS2500-S23-Lab10-mp2
(define (cuadrado x)
  (* x x))

; La potencia de 1-8-09: el exponente baja de a uno.
; firma: numero numero -> numero
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))

; La potencia rápida: con un exponente par, la base elevada a n es el
; cuadrado de la base elevada a la mitad de n.
; firma: numero numero -> numero
(define (potencia-rapida base n)
  (cond ((zero? n) 1)
        ((even? n) (cuadrado (potencia-rapida base (quotient n 2))))
        (else (* base (potencia-rapida base (- n 1))))))

(potencia-rapida 3 10)                         ; ⇒ 59049
(potencia 3 10)                                ; ⇒ 59049

; La traza, de a una llamada a potencia-rapida por línea.
(cuadrado (potencia-rapida 3 5))               ; ⇒ 59049
(cuadrado (* 3 (potencia-rapida 3 4)))         ; ⇒ 59049
(cuadrado (* 3 (cuadrado (potencia-rapida 3 2)))) ; ⇒ 59049
(cuadrado (* 3 (cuadrado (cuadrado (potencia-rapida 3 1))))) ; ⇒ 59049
(cuadrado (* 3 (cuadrado (cuadrado (* 3 (potencia-rapida 3 0)))))) ; ⇒ 59049
(cuadrado (* 3 (cuadrado (cuadrado (* 3 1)))))  ; ⇒ 59049
(cuadrado (* 3 (cuadrado (cuadrado 3))))       ; ⇒ 59049
(cuadrado (* 3 (cuadrado 9)))                  ; ⇒ 59049
(cuadrado (* 3 81))                            ; ⇒ 59049
(cuadrado 243)                                 ; ⇒ 59049

; Los exponentes de las llamadas: 10, 5, 4, 2, 1, 0. Cada uno es menor
; que el anterior, y ninguno es negativo.
(list (quotient 10 2) (- 5 1) (quotient 4 2) (quotient 2 2) (- 1 1)) ; ⇒ (5 4 2 1 0)

; Con un exponente grande, la diferencia se nota: 2 elevado a 1000 hace
; 1001 llamadas con potencia y 16 con potencia-rapida.
(= (potencia-rapida 2 1000) (potencia 2 1000)) ; ⇒ #t
(potencia-rapida 1/2 5)                        ; ⇒ 1/32
