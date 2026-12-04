; fuentes: CA-2.4
;;; propuesto
; cuadrado calcula n² para un natural n sin multiplicar n por n. Si n es
; par, n² es 4 veces (n/2)². Si es impar, n² es (n − 1)² más 2n − 1.
; Completar los huecos.
(define (cuadrado n)
  (cond ((= n 0) 0)
        ((even? n) (* 4 (cuadrado ...)))
        (else (+ (cuadrado ...) ...))))
;;; solucion
(define (cuadrado n)
  (cond ((= n 0) 0)
        ((even? n) (* 4 (cuadrado (quotient n 2))))
        (else (+ (cuadrado (- n 1)) (- (* 2 n) 1)))))
;;; pruebas
(probar "(cuadrado 0)" (cuadrado 0) 0)
(probar "(cuadrado 1)" (cuadrado 1) 1)
(probar "(cuadrado 6)" (cuadrado 6) 36)
(probar "(cuadrado 7)" (cuadrado 7) 49)
(probar "(cuadrado 64)" (cuadrado 64) 4096)
(probar "(cuadrado 99)" (cuadrado 99) 9801)
