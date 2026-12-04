; fuentes: CS2500-S23-Lab6-10
;;; propuesto
; cuadrado-por-sumas: el cuadrado de un natural n, sin multiplicar. De la
; identidad (n + 1)² = n² + 2n + 1 sale un caso recursivo: el cuadrado de
; n a partir del cuadrado de n - 1. Sin *, sin expt y sin cuadrado.
; (cuadrado-por-sumas 5) ; ⇒ 25
; firma: numero -> numero
(define (cuadrado-por-sumas n)
  ...)
;;; solucion
; firma: numero -> numero
(define (cuadrado-por-sumas n)
  (if (zero? n)
      0
      (+ (cuadrado-por-sumas (- n 1)) n n -1)))
;;; alternativa impares
; n² es la suma de los n primeros impares: 1 + 3 + 5 + … + (2n − 1).
; firma: numero -> numero
(define (cuadrado-por-sumas n)
  (let sumar ((k 0) (impar 1) (total 0))
    (if (= k n)
        total
        (sumar (+ k 1) (+ impar 2) (+ total impar)))))
;;; pruebas
(probar "(cuadrado-por-sumas 5)" (cuadrado-por-sumas 5) 25)
(probar "(cuadrado-por-sumas 0)" (cuadrado-por-sumas 0) 0)
(probar "(cuadrado-por-sumas 1)" (cuadrado-por-sumas 1) 1)
(probar "(cuadrado-por-sumas 12)" (cuadrado-por-sumas 12) 144)
(probar "(cuadrado-por-sumas 100)" (cuadrado-por-sumas 100) 10000)
(probar "los cuadrados de 0 a 6"
        (map cuadrado-por-sumas '(0 1 2 3 4 5 6))
        '(0 1 4 9 16 25 36))
