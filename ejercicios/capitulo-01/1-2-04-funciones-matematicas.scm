; fuentes: UCO-P1-E6
;;; propuesto
; Parte A. Con estas constantes, escribir en Scheme cada fórmula, usando
; abs, sqrt, exp, log, expt, sin, atan y min.
(define a 2)
(define b 3)
(define c -4)
(define pi (acos -1.0))

; 1. |a² − b²|
(define formula-1 ...)
; 2. √(b² − 4ac)
(define formula-2 ...)
; 3. (3a − 2b + c)²
(define formula-3 ...)
; 4. ln(e elevado a la a)
(define formula-4 ...)
; 5. (a + b) elevado a la c
(define formula-5 ...)
; 6. sen(π/2)
(define formula-6 ...)
; 7. el arco tangente de a/b, con atan de dos argumentos
(define formula-7 ...)
; 8. el mínimo de 2a, 3b y 4c
(define formula-8 ...)
;;; solucion
(define a 2)
(define b 3)
(define c -4)
(define pi (acos -1.0))

(define formula-1 (abs (- (* a a) (* b b))))
(define formula-2 (sqrt (- (* b b) (* 4 a c))))
(define formula-3 (expt (+ (* 3 a) (* -2 b) c) 2))
(define formula-4 (log (exp a)))
(define formula-5 (expt (+ a b) c))
(define formula-6 (sin (/ pi 2)))
(define formula-7 (atan a b))
(define formula-8 (min (* 2 a) (* 3 b) (* 4 c)))
;;; alternativa otras-formas
(define a 2)
(define b 3)
(define c -4)
(define pi (acos -1.0))

(define formula-1 (abs (- (expt a 2) (expt b 2))))
(define formula-2 (sqrt (- (expt b 2) (* 4 a c))))
(define formula-3 (* (+ (* 3 a) (- (* 2 b)) c) (+ (* 3 a) (- (* 2 b)) c)))
(define formula-4 (log (expt (exp 1) a)))
(define formula-5 (/ 1 (expt (+ a b) (- c))))
(define formula-6 (sin (* pi 1/2)))
(define formula-7 (atan (/ a b)))
(define formula-8 (min (* 4 c) (* 3 b) (* 2 a)))
;;; pruebas
(probar-aprox "A1: |a² − b²|" formula-1 5 1e-9)
(probar-aprox "A2: √(b² − 4ac)" formula-2 (sqrt 41) 1e-9)
(probar-aprox "A3: (3a − 2b + c)²" formula-3 16 1e-9)
(probar-aprox "A4: ln(e elevado a la a)" formula-4 2 1e-9)
(probar-aprox "A5: (a + b) elevado a la c" formula-5 1/625 1e-12)
(probar-aprox "A6: sen(π/2)" formula-6 1 1e-9)
(probar-aprox "A7: el arco tangente de a/b" formula-7 0.5880026035475675 1e-9)
(probar-aprox "A8: el mínimo de 2a, 3b y 4c" formula-8 -16 1e-9)
;;; predecir
; Parte B. El valor de cada expresión, como lo escribe el intérprete.
(floor -2.7)      ; ⇒ -3.0
(ceiling -2.7)    ; ⇒ -2.0
(truncate -2.7)   ; ⇒ -2.0
(round -2.5)      ; ⇒ -2.0
(round 7.5)       ; ⇒ 8.0
(modulo 13 -4)    ; ⇒ -3
(remainder 13 -4) ; ⇒ 1
(gcd 12 18 -30)   ; ⇒ 6
