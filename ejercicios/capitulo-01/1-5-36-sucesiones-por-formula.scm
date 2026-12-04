; fuentes: UCO-P1-E7
;;; propuesto
; 1. capital recibe un capital inicial, una tasa de interés por año (0.05
;    es el 5 %) y una cantidad de años, y devuelve el capital al final,
;    con interés compuesto: inicial · (1 + tasa)^años.
(define (capital inicial tasa anios)
  ...)
; 2. fibonacci recibe n y devuelve el término n de la sucesión de
;    Fibonacci (0, 1, 1, 2, 3, 5, …, con el término 0 igual a 0), con la
;    fórmula de Binet:  (φⁿ − ψⁿ) / √5,  φ = (1 + √5)/2,  ψ = (1 − √5)/2.
(define (fibonacci n)
  ...)
; 3. cociente-fibonacci recibe n y devuelve el término n+1 dividido por
;    el término n. Para n grande, se acerca a φ.
(define (cociente-fibonacci n)
  ...)
;;; solucion
(define (capital inicial tasa anios)
  (* inicial (expt (+ 1 tasa) anios)))
(define (fibonacci n)
  (/ (- (expt (/ (+ 1 (sqrt 5)) 2) n)
        (expt (/ (- 1 (sqrt 5)) 2) n))
     (sqrt 5)))
(define (cociente-fibonacci n)
  (/ (fibonacci (+ n 1)) (fibonacci n)))
;;; alternativa con-constantes
(define (capital inicial tasa anios)
  (* inicial (expt (+ 1 tasa) anios)))
(define raiz-de-5 (sqrt 5))
(define fi (/ (+ 1 raiz-de-5) 2))
(define psi (/ (- 1 raiz-de-5) 2))
(define (fibonacci n)
  (/ (- (expt fi n) (expt psi n)) raiz-de-5))
(define (cociente-fibonacci n)
  (/ (fibonacci (+ n 1)) (fibonacci n)))
;;; pruebas
(probar-aprox "capital: 1000 al 5 % por 10 años" (capital 1000 0.05 10) 1628.894626777442 1e-6)
(probar-aprox "capital: sin años" (capital 1000 0.05 0) 1000 1e-9)
(probar-aprox "capital: 500 al 100 % por 3 años" (capital 500 1 3) 4000 1e-9)
(probar-aprox "fibonacci 0" (fibonacci 0) 0 1e-9)
(probar-aprox "fibonacci 1" (fibonacci 1) 1 1e-9)
(probar-aprox "fibonacci 10" (fibonacci 10) 55 1e-6)
(probar-aprox "fibonacci 20" (fibonacci 20) 6765 1e-6)
(probar-aprox "cociente 1: 1/1" (cociente-fibonacci 1) 1 1e-9)
(probar-aprox "cociente 5: 8/5" (cociente-fibonacci 5) 1.6 1e-9)
(probar-aprox "cociente 30, cerca de φ" (cociente-fibonacci 30) 1.618033988749895 1e-9)
