; fuentes: L4-ej10, 61A-H3.1a, PY-sp22-lab10.pow, FT98-PS9-T1, FT97-PS2, TFP-ej-potencia-bits
; Con un exponente par, b^n es el cuadrado de b^(n/2): una multiplicación
; parte el exponente por la mitad. La cantidad de multiplicaciones pasa
; de n a unas pocas veces log2 n.

; potencia: n multiplicaciones por b.
; firma: numero natural -> numero
(define (potencia b n)
  (if (= n 0)
      1
      (* b (potencia b (- n 1)))))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; potencia-rapida: con n par, el cuadrado de la potencia de la mitad;
; con n impar, b por la potencia de n - 1, que es par.
; firma: numero natural -> numero
(define (potencia-rapida b n)
  (cond ((= n 0) 1)
        ((even? n) (cuadrado (potencia-rapida b (quotient n 2))))
        (else (* b (potencia-rapida b (- n 1))))))

(potencia-rapida 2 10)                         ; ⇒ 1024
(potencia-rapida 3 5)                          ; ⇒ 243
(potencia-rapida 1/2 3)                        ; ⇒ 1/8
(= (potencia-rapida 7 45) (potencia 7 45) (expt 7 45)) ; ⇒ #t

; Los exponentes por los que pasa (potencia-rapida 2 10): 10, 5, 4, 2,
; 1 y 0. Cada renglón vale lo mismo.
(cuadrado (potencia-rapida 2 5))               ; ⇒ 1024
(cuadrado (* 2 (potencia-rapida 2 4)))         ; ⇒ 1024
(cuadrado (* 2 (cuadrado (potencia-rapida 2 2)))) ; ⇒ 1024
(cuadrado (* 2 (cuadrado (cuadrado (potencia-rapida 2 1))))) ; ⇒ 1024
(cuadrado (* 2 (cuadrado (cuadrado (* 2 (potencia-rapida 2 0)))))) ; ⇒ 1024

; Las cuentas: cada llamada que no es el caso base hace una
; multiplicación (cuadrado multiplica una vez).
; firma: natural -> natural
(define (multiplicaciones-de-potencia n)
  (if (= n 0)
      0
      (+ 1 (multiplicaciones-de-potencia (- n 1)))))

; firma: natural -> natural
(define (multiplicaciones-de-potencia-rapida n)
  (cond ((= n 0) 0)
        ((even? n) (+ 1 (multiplicaciones-de-potencia-rapida (quotient n 2))))
        (else (+ 1 (multiplicaciones-de-potencia-rapida (- n 1))))))

(multiplicaciones-de-potencia-rapida 10)       ; ⇒ 5
(map multiplicaciones-de-potencia-rapida '(1 2 4 8 16 1024)) ; ⇒ (1 2 3 4 5 11)
(map multiplicaciones-de-potencia-rapida '(7 15 1023)) ; ⇒ (5 7 19)
(list (multiplicaciones-de-potencia 1000) (multiplicaciones-de-potencia-rapida 1000)) ; ⇒ (1000 15)
(multiplicaciones-de-potencia-rapida 1000000)  ; ⇒ 26

; La versión iterativa lleva un factor a aparte.
; Invariante: (producto-por-potencia-rapida a b n) = a · b^n
; Con n par, a · b^n = a · (b·b)^(n/2); con n impar, (a·b) · b^(n - 1).
; firma: numero numero natural -> numero
(define (producto-por-potencia-rapida a b n)
  (cond ((= n 0) a)
        ((even? n) (producto-por-potencia-rapida a (cuadrado b) (quotient n 2)))
        (else (producto-por-potencia-rapida (* a b) b (- n 1)))))

; firma: numero natural -> numero
(define (potencia-rapida-iterativa b n)
  (producto-por-potencia-rapida 1 b n))

(potencia-rapida-iterativa 3 13)               ; ⇒ 1594323

; La traza: a · b^n vale 3^13 en cada renglón.
(producto-por-potencia-rapida 1 3 13)          ; ⇒ 1594323
(producto-por-potencia-rapida 3 3 12)          ; ⇒ 1594323
(producto-por-potencia-rapida 3 9 6)           ; ⇒ 1594323
(producto-por-potencia-rapida 3 81 3)          ; ⇒ 1594323
(producto-por-potencia-rapida 243 81 2)        ; ⇒ 1594323
(producto-por-potencia-rapida 243 6561 1)      ; ⇒ 1594323
(producto-por-potencia-rapida 1594323 6561 0)  ; ⇒ 1594323

; La misma idea multiplica con sumas: a · b es el doble de a · (b/2).
; firma: numero -> numero
(define (doble x)
  (+ x x))

; firma: numero natural -> numero
(define (producto-por-duplicacion a b)
  (cond ((= b 0) 0)
        ((even? b) (doble (producto-por-duplicacion a (quotient b 2))))
        (else (+ a (producto-por-duplicacion a (- b 1))))))

(producto-por-duplicacion 13 100)              ; ⇒ 1300
(producto-por-duplicacion 7 0)                 ; ⇒ 0
