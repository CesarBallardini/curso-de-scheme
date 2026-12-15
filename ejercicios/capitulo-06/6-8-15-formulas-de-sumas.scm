; fuentes: ML-3.60, CA-2.16
; Demostrar, por inducción sobre n, que para todo natural n
;   A. (suma-hasta n) = (/ (* n (+ n 1)) 2), la fórmula de Gauss;
;   B. (suma-de-cuadrados n) = (/ (* n (+ n 1) (+ (* 2 n) 1)) 6);
;   C. (suma-de-potencias-de x n) = (/ (- (expt x (+ n 1)) 1) (- x 1)),
;      para todo número x distinto de 1.
;;; contexto
; suma-hasta, de la sección 1.8 (la del ejercicio 3-10-03): 1 + 2 + … + n.
; firma: natural -> natural
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))

; suma-de-cuadrados, del ejercicio 1-8-10: 1² + 2² + … + n².
; firma: natural -> natural
(define (suma-de-cuadrados k)
  (if (= k 0)
      0
      (+ (* k k) (suma-de-cuadrados (- k 1)))))

; suma-de-potencias-de: x⁰ + x¹ + … + xⁿ, como la suma del ★ 6-8-02 con
; x en el lugar del 2.
; firma: numero natural -> numero
(define (suma-de-potencias-de x n)
  (if (= n 0)
      1
      (+ (suma-de-potencias-de x (- n 1)) (expt x n))))

; producto-de-intervalo, del ejercicio 3-10-17: m · (m + 1) ⋯ n, con un
; acumulador; y factorial, de la sección 1.8.
; firma: natural natural natural -> natural
(define (producto-por-intervalo a m n)
  (if (> m n)
      a
      (producto-por-intervalo (* a m) (+ m 1) n)))

; firma: natural natural -> natural
(define (producto-de-intervalo m n)
  (producto-por-intervalo 1 m n))

; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; Los testigos de las filas «escribir»: el paso con n = 6, y x = 3/2.
(define n 6)
(define x 3/2)
(define m 3)

; vale-hasta?, del ejemplo 6-8-naturales, para la última tabla.
; firma: (natural -> booleano) natural -> booleano
(define (vale-hasta? propiedad n)
  (if (= n 0)
      (propiedad 0)
      (and (propiedad n)
           (vale-hasta? propiedad (- n 1)))))
;;; clasificar
; Los tres casos base, n = 0. Elegir lo que justifica cada igualdad, o «no
; vale» si es falsa.
; opciones: definición de suma-hasta, definición de suma-de-cuadrados, definición de suma-de-potencias-de, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-hasta 0) = 0"                                                     ; ⇒ definición de suma-hasta
; La primera rama del if: la suma de ningún número.
"0 = (/ (* 0 (+ 0 1)) 2)"                                                ; ⇒ aritmética
; 0 · 1 / 2 es 0. La suma de cuadrados es igual: 0 = 0 · 1 · 1 / 6.
"(suma-de-potencias-de x 0) = 0"                                         ; ⇒ no vale
; La suma empieza en x⁰, que es 1: con n = 0 tiene un término, no ninguno. La definición da 1.
"(suma-de-potencias-de x 0) = 1"                                         ; ⇒ definición de suma-de-potencias-de
; La primera rama del if.
"1 = (/ (- (expt x (+ 0 1)) 1) (- x 1))"                                 ; ⇒ aritmética
; x¹ − 1 dividido por x − 1 es 1, porque x no es 1: con x = 1 la división es por cero.
;;; clasificar
; A, paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (suma-hasta (- n 1)) = (/ (* (- n 1) n) 2).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-hasta, definición de suma-de-cuadrados, definición de suma-de-potencias-de, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-hasta n) = (+ (suma-hasta (- n 1)) 1)"                            ; ⇒ no vale
; La definición suma n, no 1: así se contarían los términos en lugar de sumarlos. Con n = 6, 16 en lugar de 21.
"(suma-hasta n) = (+ n (suma-hasta (- n 1)))"                            ; ⇒ definición de suma-hasta
; La segunda rama del if, porque n no es 0.
"(+ n (suma-hasta (- n 1))) = (+ n (/ (* (- n 1) n) 2))"                 ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por la fórmula con n − 1 en el lugar de n.
"(+ n (/ (* (- n 1) n) 2)) = (/ (+ (* 2 n) (* (- n 1) n)) 2)"            ; ⇒ aritmética
; Denominador común.
"(/ (+ (* 2 n) (* (- n 1) n)) 2) = (/ (* n (+ n 1)) 2)"                  ; ⇒ aritmética
; 2n + (n − 1)n es n(2 + n − 1), que es n(n + 1).
;;; clasificar
; B, paso: n mayor que 0, y la hipótesis inductiva para n − 1,
;   (suma-de-cuadrados (- n 1)) = (/ (* (- n 1) n (- (* 2 n) 1)) 6).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-hasta, definición de suma-de-cuadrados, definición de suma-de-potencias-de, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-cuadrados n) = (+ (* n n) (suma-de-cuadrados (- n 1)))"        ; ⇒ definición de suma-de-cuadrados
; La segunda rama del if.
"(+ (* n n) (suma-de-cuadrados (- n 1))) = (+ (* n n) (/ (* n (+ n 1) (+ (* 2 n) 1)) 6))" ; ⇒ no vale
; Es la fórmula para n, lo que se quiere demostrar, y no para n − 1: además de circular, es falsa. Con n = 6, 36 + 91 = 127 y no 91.
"(+ (* n n) (suma-de-cuadrados (- n 1))) = (+ (* n n) (/ (* (- n 1) n (- (* 2 n) 1)) 6))" ; ⇒ hipótesis inductiva
; La fórmula con n − 1 en el lugar de n: n − 1, (n − 1) + 1 = n y 2(n − 1) + 1 = 2n − 1.
"(+ (* n n) (/ (* (- n 1) n (- (* 2 n) 1)) 6)) = (/ (* n (+ (* 2 n n) (* 3 n) 1)) 6)" ; ⇒ aritmética
; Se saca n de factor común: n(6n + (n − 1)(2n − 1))/6, y 6n + 2n² − 3n + 1 es 2n² + 3n + 1.
"(/ (* n (+ (* 2 n n) (* 3 n) 1)) 6) = (/ (* n (+ n 1) (+ (* 2 n) 1)) 6)" ; ⇒ aritmética
; 2n² + 3n + 1 se factoriza como (n + 1)(2n + 1).
;;; clasificar
; C, paso: n mayor que 0, x distinto de 1, y la hipótesis inductiva para
; n − 1,
;   (suma-de-potencias-de x (- n 1)) = (/ (- (expt x n) 1) (- x 1)).
; Elegir lo que justifica cada igualdad, o «no vale» si es falsa
; o usa lo que se quiere demostrar.
; opciones: definición de suma-hasta, definición de suma-de-cuadrados, definición de suma-de-potencias-de, hipótesis inductiva, propiedad ya probada, aritmética, no vale
"(suma-de-potencias-de x n) = (+ (suma-de-potencias-de x (- n 1)) (expt x n))" ; ⇒ definición de suma-de-potencias-de
; La segunda rama del if.
"(+ (suma-de-potencias-de x (- n 1)) (expt x n)) = (+ (/ (- (expt x n) 1) (- x 1)) (expt x n))" ; ⇒ hipótesis inductiva
; La llamada sobre n − 1, reemplazada por la fórmula para n − 1.
"(+ (/ (- (expt x n) 1) (- x 1)) (expt x n)) = (/ (- (* 2 (expt x n)) 1) (- x 1))" ; ⇒ no vale
; Vale con x = 2, el ★ 6-8-02, donde x − 1 es 1; con otro x no: el xⁿ que se suma no está dividido por x − 1. Con x = 3/2 y n = 6, 697/16 en lugar de 2059/64.
"(+ (/ (- (expt x n) 1) (- x 1)) (expt x n)) = (/ (+ (- (expt x n) 1) (* (- x 1) (expt x n))) (- x 1))" ; ⇒ aritmética
; Denominador común, x − 1, que no es 0.
"(/ (+ (- (expt x n) 1) (* (- x 1) (expt x n))) (- x 1)) = (/ (- (expt x (+ n 1)) 1) (- x 1))" ; ⇒ aritmética
; xⁿ − 1 + xⁿ⁺¹ − xⁿ es xⁿ⁺¹ − 1.
;;; escribir
; Con los testigos del contexto: n = 6, x = 3/2 y m = 3.
; ? Lo que queda de (+ n (suma-hasta (- n 1))) después de aplicar la
;   hipótesis inductiva de A.
(+ n (/ (* (- n 1) n) 2))
; 6 + 15 = 21. Una respuesta con la fórmula de n, (/ (* n (+ n 1)) 2), da 6 + 21 = 27.
; ? El lado derecho de B para n, escrito con n.
(/ (* n (+ n 1) (+ (* 2 n) 1)) 6)
; 6 · 7 · 13 / 6 = 91, que es 1 + 4 + 9 + 16 + 25 + 36.
; ? Lo que queda de (+ (suma-de-potencias-de x (- n 1)) (expt x n)) después
;   de aplicar la hipótesis inductiva de C.
(+ (/ (- (expt x n) 1) (- x 1)) (expt x n))
; Con x = 3/2 y n = 6: 1330/64 + 729/64 = 2059/64. Una respuesta con (expt x (+ n 1)) en la hipótesis usa la fórmula de n, y da otro número.
; ? El producto (producto-de-intervalo m n), escrito con factorial.
(/ (factorial n) (factorial (- m 1)))
; 3 · 4 · 5 · 6 es 6! sin los factores de 1 a m − 1: 720 / 2 = 360. Una respuesta con (factorial m) en el denominador saca también el 3, y da 120.
;;; predecir
; A y B, comprobadas en los naturales de 0 a 200.
(vale-hasta? (lambda (k) (= (suma-hasta k) (/ (* k (+ k 1)) 2))) 200) ; ⇒ #t
; Doscientos uno casos; la demostración vale para todos los naturales.
(vale-hasta? (lambda (k) (= (suma-de-cuadrados k) (/ (* k (+ k 1) (+ (* 2 k) 1)) 6))) 200) ; ⇒ #t
; Lo mismo: probar no es demostrar.
; C, con x = 3/2 y n de 0 a 40, y con n = 5 y cada entero x de -10 a 10.
(vale-hasta? (lambda (k) (= (suma-de-potencias-de 3/2 k) (/ (- (expt 3/2 (+ k 1)) 1) (- 3/2 1)))) 40) ; ⇒ #t
; Con racionales exactos la igualdad es exacta: con 1.5 inexacto podría fallar por redondeo, y no por la fórmula.
(vale-hasta? (lambda (i) (or (= (- i 10) 1) (= (suma-de-potencias-de (- i 10) 5) (/ (- (expt (- i 10) 6) 1) (- (- i 10) 1))))) 20) ; ⇒ #t
; El or salta x = 1, donde la fórmula divide por cero: con x = 1 la suma vale n + 1, y la fórmula no dice nada.
