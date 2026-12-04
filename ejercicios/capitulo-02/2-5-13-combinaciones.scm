; fuentes: MITP-ps1-3
;;; propuesto
; combinaciones: la cantidad de maneras de elegir k elementos entre n,
; sin importar el orden: n! / (k! (n - k)!), con 0 ≤ k ≤ n.
; El factorial va en el bloque.
; (combinaciones 5 2) ; ⇒ 10
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))

; firma: numero numero -> numero
(define (combinaciones n k)
  ...)
;;; solucion
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))

; firma: numero numero -> numero
(define (combinaciones n k)
  (/ (factorial n)
     (* (factorial k) (factorial (- n k)))))
;;; alternativa de-a-uno
; C(n, k) = C(n, k - 1) · (n - k + 1) / k: la plantilla sobre k, sin
; calcular ningún factorial entero.
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))

; firma: numero numero -> numero
(define (combinaciones n k)
  (cond ((zero? k) 1)
        (else (/ (* (combinaciones n (- k 1)) (- n (- k 1))) k))))
;;; pruebas
(probar "(combinaciones 5 2)" (combinaciones 5 2) 10)
(probar "elegir ninguno" (combinaciones 10 0) 1)
(probar "elegir todos" (combinaciones 10 10) 1)
(probar "elegir uno" (combinaciones 7 1) 7)
(probar "simétrica" (combinaciones 9 7) (combinaciones 9 2))
(probar "manos de 5 cartas de un mazo de 52" (combinaciones 52 5) 2598960)
(probar "(combinaciones 100 50), exacto" (combinaciones 100 50) 100891344545564193334812497256)
